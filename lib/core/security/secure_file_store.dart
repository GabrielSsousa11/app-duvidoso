import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

/// Armazena arquivos sensíveis (fotografias, anexos) criptografados com
/// AES-256-GCM (criptografia autenticada) no diretório privado do app.
///
/// Formato: nonce(12) | ciphertext | mac(16).
class SecureFileStore {
  SecureFileStore({required this.rootDir, required Future<List<int>> Function() keyProvider})
      // ignore: prefer_initializing_formals
      : _keyProvider = keyProvider;

  final Directory rootDir;
  final Future<List<int>> Function() _keyProvider;
  final _algo = AesGcm.with256bits();
  SecretKey? _key;

  Future<SecretKey> _secretKey() async => _key ??= SecretKey(await _keyProvider());

  Future<String> writeBytes(Uint8List data, {String folder = 'files', String ext = 'bin'}) async {
    final dir = Directory(p.join(rootDir.path, folder));
    await dir.create(recursive: true);
    final box = await _algo.encrypt(data, secretKey: await _secretKey());
    final path = p.join(dir.path, '${const Uuid().v4()}.$ext.enc');
    await File(path).writeAsBytes(box.concatenation(), flush: true);
    return path;
  }

  Future<Uint8List> readBytes(String path) async {
    final raw = await File(path).readAsBytes();
    final box = SecretBox.fromConcatenation(raw,
        nonceLength: _algo.nonceLength, macLength: _algo.macAlgorithm.macLength);
    final clear = await _algo.decrypt(box, secretKey: await _secretKey());
    return Uint8List.fromList(clear);
  }

  Future<void> delete(String path) async {
    final f = File(path);
    if (await f.exists()) await f.delete();
  }

  Future<void> wipeAll() async {
    if (await rootDir.exists()) await rootDir.delete(recursive: true);
  }
}

/// Apaga cópia temporária em texto claro (cache de câmera/galeria) após o
/// conteúdo ter sido gravado criptografado. Falhas são ignoradas.
Future<void> deleteTempFile(String path) async {
  try {
    final f = File(path);
    if (await f.exists()) await f.delete();
  } on Object {
    // melhor esforço
  }
}

/// Reprocessa a imagem removendo metadados (EXIF, GPS, modelo do aparelho)
/// e limitando a resolução. Não aplica nenhum filtro estético.
Uint8List sanitizeImage(Uint8List input, {int maxSide = 2048, int quality = 88}) {
  final decoded = img.decodeImage(input);
  if (decoded == null) {
    throw const FormatException('Arquivo de imagem inválido ou não suportado.');
  }
  var image = img.bakeOrientation(decoded);
  if (image.width > maxSide || image.height > maxSide) {
    image = image.width >= image.height
        ? img.copyResize(image, width: maxSide)
        : img.copyResize(image, height: maxSide);
  }
  image.exif = img.ExifData();
  return Uint8List.fromList(img.encodeJpg(image, quality: quality));
}

/// Validação de upload: aceita apenas imagens reais (checagem por assinatura,
/// não pela extensão) e limita o tamanho.
bool looksLikeSupportedImage(Uint8List bytes, {int maxBytes = 15 * 1024 * 1024}) {
  if (bytes.length < 12 || bytes.length > maxBytes) return false;
  final jpeg = bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF;
  final png = bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E && bytes[3] == 0x47;
  final webp = bytes[0] == 0x52 && bytes[1] == 0x49 && bytes[8] == 0x57 && bytes[9] == 0x45;
  final heic = bytes[4] == 0x66 && bytes[5] == 0x74 && bytes[6] == 0x79 && bytes[7] == 0x70;
  return jpeg || png || webp || heic;
}
