import Flutter
import LocalAuthentication
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OrthoSecurityPlugin") {
      OrthoSecurityPlugin.register(with: registrar)
    }
  }
}

/// Canal "com.ortholife.app/security" no iOS (Apple LocalAuthentication).
///
/// - capabilities: Face ID / Touch ID / Optic ID e se há código do aparelho;
/// - authenticate: `deviceOwnerAuthenticationWithBiometrics` (modo biometric)
///   ou `deviceOwnerAuthentication` (credencial do aparelho). No modo
///   biometric devolve `evaluatedPolicyDomainState` para o app detectar
///   mudanças nas biometrias cadastradas;
/// - setPrivacyCover: cobre a janela no seletor de apps;
/// - captureChanged: avisa o Dart quando a tela está sendo gravada/espelhada.
/// Nenhum dado biométrico chega ao app.
final class OrthoSecurityPlugin: NSObject, FlutterPlugin {
  private let channel: FlutterMethodChannel
  private var coverEnabled = true
  private var coverView: UIView?

  init(channel: FlutterMethodChannel) {
    self.channel = channel
    super.init()
    let nc = NotificationCenter.default
    nc.addObserver(self, selector: #selector(willResignActive), name: UIApplication.willResignActiveNotification, object: nil)
    nc.addObserver(self, selector: #selector(willResignActive), name: UIScene.willDeactivateNotification, object: nil)
    nc.addObserver(self, selector: #selector(didBecomeActive), name: UIApplication.didBecomeActiveNotification, object: nil)
    nc.addObserver(self, selector: #selector(didBecomeActive), name: UIScene.didActivateNotification, object: nil)
    nc.addObserver(self, selector: #selector(captureChanged), name: UIScreen.capturedDidChangeNotification, object: nil)
  }

  deinit {
    NotificationCenter.default.removeObserver(self)
  }

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "com.ortholife.app/security", binaryMessenger: registrar.messenger())
    let instance = OrthoSecurityPlugin(channel: channel)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let args = call.arguments as? [String: Any] ?? [:]
    switch call.method {
    case "capabilities":
      result(capabilities())
    case "authenticate":
      authenticate(args, result)
    case "enrollBiometric", "removeBiometric":
      // No iOS a vinculação é feita pelo domainState (guardado no Keychain pelo Dart).
      result(true)
    case "setSecure":
      // O iOS não oferece bloqueio de capturas como o FLAG_SECURE do Android.
      result(nil)
    case "setPrivacyCover":
      coverEnabled = (args["enabled"] as? Bool) ?? true
      result(nil)
    case "isCaptured":
      result(isCaptured())
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func capabilities() -> [String: Any] {
    let ctx = LAContext()
    var err: NSError?
    let ok = ctx.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &err)
    var type = "none"
    switch ctx.biometryType {
    case .faceID: type = "faceID"
    case .touchID: type = "touchID"
    case .none: type = "none"
    @unknown default: type = "opticID"
    }
    var status = "ok"
    if !ok {
      status = map(err)
      if status == "not_enrolled" { status = "none_enrolled" }
      if status == "unavailable" && type == "none" { status = "no_hardware" }
    }
    let device = LAContext().canEvaluatePolicy(.deviceOwnerAuthentication, error: nil)
    return ["platform": "ios", "biometry": type, "status": status, "device": device]
  }

  private func authenticate(_ args: [String: Any], _ result: @escaping FlutterResult) {
    let mode = args["mode"] as? String ?? "biometric"
    let reason = (args["subtitle"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "Desbloqueie o ORTHO LIFE"
    let ctx = LAContext()
    ctx.localizedCancelTitle = "Cancelar"
    let policy: LAPolicy = mode == "biometric" ? .deviceOwnerAuthenticationWithBiometrics : .deviceOwnerAuthentication
    if mode == "biometric" {
      ctx.localizedFallbackTitle = args["negative"] as? String ?? "Usar PIN"
    }
    var err: NSError?
    guard ctx.canEvaluatePolicy(policy, error: &err) else {
      result(["result": map(err)])
      return
    }
    ctx.evaluatePolicy(policy, localizedReason: reason) { success, error in
      DispatchQueue.main.async {
        if success {
          var out: [String: Any] = ["result": "success"]
          if mode == "biometric", let state = ctx.evaluatedPolicyDomainState {
            out["domainState"] = state.base64EncodedString()
          }
          result(out)
        } else {
          result(["result": self.map(error as NSError?)])
        }
      }
    }
  }

  private func map(_ error: NSError?) -> String {
    guard let e = error, e.domain == LAError.errorDomain, let code = LAError.Code(rawValue: e.code) else { return "error" }
    switch code {
    case .userCancel, .systemCancel, .appCancel: return "canceled"
    case .userFallback: return "fallback"
    case .biometryLockout: return "locked_out"
    case .biometryNotEnrolled: return "not_enrolled"
    case .biometryNotAvailable: return "unavailable"
    case .passcodeNotSet: return "no_credential"
    case .authenticationFailed: return "failed"
    default: return "error"
    }
  }

  // ---------------- Privacidade da tela ----------------

  private func keyWindow() -> UIWindow? {
    UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
      .first { $0.isKeyWindow }
  }

  @objc private func willResignActive() {
    guard coverEnabled, coverView == nil, let window = keyWindow() else { return }
    let cover = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterial))
    cover.frame = window.bounds
    cover.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(cover)
    coverView = cover
  }

  @objc private func didBecomeActive() {
    coverView?.removeFromSuperview()
    coverView = nil
  }

  private func isCaptured() -> Bool {
    keyWindow()?.windowScene?.screen.isCaptured ?? false
  }

  @objc private func captureChanged() {
    channel.invokeMethod("captureChanged", arguments: isCaptured())
  }
}
