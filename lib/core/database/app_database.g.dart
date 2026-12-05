// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PatientProfilesTable extends PatientProfiles
    with TableInfo<$PatientProfilesTable, PatientProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ageRangeMeta = const VerificationMeta(
    'ageRange',
  );
  @override
  late final GeneratedColumn<String> ageRange = GeneratedColumn<String>(
    'age_range',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treatmentStartMeta = const VerificationMeta(
    'treatmentStart',
  );
  @override
  late final GeneratedColumn<DateTime> treatmentStart =
      GeneratedColumn<DateTime>(
        'treatment_start',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _orthodontistNameMeta = const VerificationMeta(
    'orthodontistName',
  );
  @override
  late final GeneratedColumn<String> orthodontistName = GeneratedColumn<String>(
    'orthodontist_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clinicNameMeta = const VerificationMeta(
    'clinicName',
  );
  @override
  late final GeneratedColumn<String> clinicName = GeneratedColumn<String>(
    'clinic_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wakeMinutesMeta = const VerificationMeta(
    'wakeMinutes',
  );
  @override
  late final GeneratedColumn<int> wakeMinutes = GeneratedColumn<int>(
    'wake_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(420),
  );
  static const VerificationMeta _sleepMinutesMeta = const VerificationMeta(
    'sleepMinutes',
  );
  @override
  late final GeneratedColumn<int> sleepMinutes = GeneratedColumn<int>(
    'sleep_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1380),
  );
  static const VerificationMeta _avatarIconMeta = const VerificationMeta(
    'avatarIcon',
  );
  @override
  late final GeneratedColumn<String> avatarIcon = GeneratedColumn<String>(
    'avatar_icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('smile'),
  );
  static const VerificationMeta _avatarColorMeta = const VerificationMeta(
    'avatarColor',
  );
  @override
  late final GeneratedColumn<int> avatarColor = GeneratedColumn<int>(
    'avatar_color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF289775),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _guardianConsentMeta = const VerificationMeta(
    'guardianConsent',
  );
  @override
  late final GeneratedColumn<bool> guardianConsent = GeneratedColumn<bool>(
    'guardian_consent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("guardian_consent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    ageRange,
    treatmentStart,
    orthodontistName,
    clinicName,
    wakeMinutes,
    sleepMinutes,
    avatarIcon,
    avatarColor,
    photoPath,
    guardianConsent,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patient_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<PatientProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('age_range')) {
      context.handle(
        _ageRangeMeta,
        ageRange.isAcceptableOrUnknown(data['age_range']!, _ageRangeMeta),
      );
    } else if (isInserting) {
      context.missing(_ageRangeMeta);
    }
    if (data.containsKey('treatment_start')) {
      context.handle(
        _treatmentStartMeta,
        treatmentStart.isAcceptableOrUnknown(
          data['treatment_start']!,
          _treatmentStartMeta,
        ),
      );
    }
    if (data.containsKey('orthodontist_name')) {
      context.handle(
        _orthodontistNameMeta,
        orthodontistName.isAcceptableOrUnknown(
          data['orthodontist_name']!,
          _orthodontistNameMeta,
        ),
      );
    }
    if (data.containsKey('clinic_name')) {
      context.handle(
        _clinicNameMeta,
        clinicName.isAcceptableOrUnknown(data['clinic_name']!, _clinicNameMeta),
      );
    }
    if (data.containsKey('wake_minutes')) {
      context.handle(
        _wakeMinutesMeta,
        wakeMinutes.isAcceptableOrUnknown(
          data['wake_minutes']!,
          _wakeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('sleep_minutes')) {
      context.handle(
        _sleepMinutesMeta,
        sleepMinutes.isAcceptableOrUnknown(
          data['sleep_minutes']!,
          _sleepMinutesMeta,
        ),
      );
    }
    if (data.containsKey('avatar_icon')) {
      context.handle(
        _avatarIconMeta,
        avatarIcon.isAcceptableOrUnknown(data['avatar_icon']!, _avatarIconMeta),
      );
    }
    if (data.containsKey('avatar_color')) {
      context.handle(
        _avatarColorMeta,
        avatarColor.isAcceptableOrUnknown(
          data['avatar_color']!,
          _avatarColorMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('guardian_consent')) {
      context.handle(
        _guardianConsentMeta,
        guardianConsent.isAcceptableOrUnknown(
          data['guardian_consent']!,
          _guardianConsentMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PatientProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PatientProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      ageRange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}age_range'],
      )!,
      treatmentStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}treatment_start'],
      ),
      orthodontistName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}orthodontist_name'],
      ),
      clinicName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic_name'],
      ),
      wakeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wake_minutes'],
      )!,
      sleepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_minutes'],
      )!,
      avatarIcon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_icon'],
      )!,
      avatarColor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avatar_color'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      guardianConsent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}guardian_consent'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PatientProfilesTable createAlias(String alias) {
    return $PatientProfilesTable(attachedDatabase, alias);
  }
}

class PatientProfile extends DataClass implements Insertable<PatientProfile> {
  final String id;
  final String displayName;
  final String ageRange;
  final DateTime? treatmentStart;
  final String? orthodontistName;
  final String? clinicName;
  final int wakeMinutes;
  final int sleepMinutes;
  final String avatarIcon;
  final int avatarColor;
  final String? photoPath;
  final bool guardianConsent;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PatientProfile({
    required this.id,
    required this.displayName,
    required this.ageRange,
    this.treatmentStart,
    this.orthodontistName,
    this.clinicName,
    required this.wakeMinutes,
    required this.sleepMinutes,
    required this.avatarIcon,
    required this.avatarColor,
    this.photoPath,
    required this.guardianConsent,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    map['age_range'] = Variable<String>(ageRange);
    if (!nullToAbsent || treatmentStart != null) {
      map['treatment_start'] = Variable<DateTime>(treatmentStart);
    }
    if (!nullToAbsent || orthodontistName != null) {
      map['orthodontist_name'] = Variable<String>(orthodontistName);
    }
    if (!nullToAbsent || clinicName != null) {
      map['clinic_name'] = Variable<String>(clinicName);
    }
    map['wake_minutes'] = Variable<int>(wakeMinutes);
    map['sleep_minutes'] = Variable<int>(sleepMinutes);
    map['avatar_icon'] = Variable<String>(avatarIcon);
    map['avatar_color'] = Variable<int>(avatarColor);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['guardian_consent'] = Variable<bool>(guardianConsent);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PatientProfilesCompanion toCompanion(bool nullToAbsent) {
    return PatientProfilesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      ageRange: Value(ageRange),
      treatmentStart: treatmentStart == null && nullToAbsent
          ? const Value.absent()
          : Value(treatmentStart),
      orthodontistName: orthodontistName == null && nullToAbsent
          ? const Value.absent()
          : Value(orthodontistName),
      clinicName: clinicName == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicName),
      wakeMinutes: Value(wakeMinutes),
      sleepMinutes: Value(sleepMinutes),
      avatarIcon: Value(avatarIcon),
      avatarColor: Value(avatarColor),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      guardianConsent: Value(guardianConsent),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PatientProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PatientProfile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      ageRange: serializer.fromJson<String>(json['ageRange']),
      treatmentStart: serializer.fromJson<DateTime?>(json['treatmentStart']),
      orthodontistName: serializer.fromJson<String?>(json['orthodontistName']),
      clinicName: serializer.fromJson<String?>(json['clinicName']),
      wakeMinutes: serializer.fromJson<int>(json['wakeMinutes']),
      sleepMinutes: serializer.fromJson<int>(json['sleepMinutes']),
      avatarIcon: serializer.fromJson<String>(json['avatarIcon']),
      avatarColor: serializer.fromJson<int>(json['avatarColor']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      guardianConsent: serializer.fromJson<bool>(json['guardianConsent']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'ageRange': serializer.toJson<String>(ageRange),
      'treatmentStart': serializer.toJson<DateTime?>(treatmentStart),
      'orthodontistName': serializer.toJson<String?>(orthodontistName),
      'clinicName': serializer.toJson<String?>(clinicName),
      'wakeMinutes': serializer.toJson<int>(wakeMinutes),
      'sleepMinutes': serializer.toJson<int>(sleepMinutes),
      'avatarIcon': serializer.toJson<String>(avatarIcon),
      'avatarColor': serializer.toJson<int>(avatarColor),
      'photoPath': serializer.toJson<String?>(photoPath),
      'guardianConsent': serializer.toJson<bool>(guardianConsent),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PatientProfile copyWith({
    String? id,
    String? displayName,
    String? ageRange,
    Value<DateTime?> treatmentStart = const Value.absent(),
    Value<String?> orthodontistName = const Value.absent(),
    Value<String?> clinicName = const Value.absent(),
    int? wakeMinutes,
    int? sleepMinutes,
    String? avatarIcon,
    int? avatarColor,
    Value<String?> photoPath = const Value.absent(),
    bool? guardianConsent,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PatientProfile(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    ageRange: ageRange ?? this.ageRange,
    treatmentStart: treatmentStart.present
        ? treatmentStart.value
        : this.treatmentStart,
    orthodontistName: orthodontistName.present
        ? orthodontistName.value
        : this.orthodontistName,
    clinicName: clinicName.present ? clinicName.value : this.clinicName,
    wakeMinutes: wakeMinutes ?? this.wakeMinutes,
    sleepMinutes: sleepMinutes ?? this.sleepMinutes,
    avatarIcon: avatarIcon ?? this.avatarIcon,
    avatarColor: avatarColor ?? this.avatarColor,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    guardianConsent: guardianConsent ?? this.guardianConsent,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PatientProfile copyWithCompanion(PatientProfilesCompanion data) {
    return PatientProfile(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      ageRange: data.ageRange.present ? data.ageRange.value : this.ageRange,
      treatmentStart: data.treatmentStart.present
          ? data.treatmentStart.value
          : this.treatmentStart,
      orthodontistName: data.orthodontistName.present
          ? data.orthodontistName.value
          : this.orthodontistName,
      clinicName: data.clinicName.present
          ? data.clinicName.value
          : this.clinicName,
      wakeMinutes: data.wakeMinutes.present
          ? data.wakeMinutes.value
          : this.wakeMinutes,
      sleepMinutes: data.sleepMinutes.present
          ? data.sleepMinutes.value
          : this.sleepMinutes,
      avatarIcon: data.avatarIcon.present
          ? data.avatarIcon.value
          : this.avatarIcon,
      avatarColor: data.avatarColor.present
          ? data.avatarColor.value
          : this.avatarColor,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      guardianConsent: data.guardianConsent.present
          ? data.guardianConsent.value
          : this.guardianConsent,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PatientProfile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('ageRange: $ageRange, ')
          ..write('treatmentStart: $treatmentStart, ')
          ..write('orthodontistName: $orthodontistName, ')
          ..write('clinicName: $clinicName, ')
          ..write('wakeMinutes: $wakeMinutes, ')
          ..write('sleepMinutes: $sleepMinutes, ')
          ..write('avatarIcon: $avatarIcon, ')
          ..write('avatarColor: $avatarColor, ')
          ..write('photoPath: $photoPath, ')
          ..write('guardianConsent: $guardianConsent, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    ageRange,
    treatmentStart,
    orthodontistName,
    clinicName,
    wakeMinutes,
    sleepMinutes,
    avatarIcon,
    avatarColor,
    photoPath,
    guardianConsent,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PatientProfile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.ageRange == this.ageRange &&
          other.treatmentStart == this.treatmentStart &&
          other.orthodontistName == this.orthodontistName &&
          other.clinicName == this.clinicName &&
          other.wakeMinutes == this.wakeMinutes &&
          other.sleepMinutes == this.sleepMinutes &&
          other.avatarIcon == this.avatarIcon &&
          other.avatarColor == this.avatarColor &&
          other.photoPath == this.photoPath &&
          other.guardianConsent == this.guardianConsent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PatientProfilesCompanion extends UpdateCompanion<PatientProfile> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<String> ageRange;
  final Value<DateTime?> treatmentStart;
  final Value<String?> orthodontistName;
  final Value<String?> clinicName;
  final Value<int> wakeMinutes;
  final Value<int> sleepMinutes;
  final Value<String> avatarIcon;
  final Value<int> avatarColor;
  final Value<String?> photoPath;
  final Value<bool> guardianConsent;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PatientProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.ageRange = const Value.absent(),
    this.treatmentStart = const Value.absent(),
    this.orthodontistName = const Value.absent(),
    this.clinicName = const Value.absent(),
    this.wakeMinutes = const Value.absent(),
    this.sleepMinutes = const Value.absent(),
    this.avatarIcon = const Value.absent(),
    this.avatarColor = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.guardianConsent = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientProfilesCompanion.insert({
    required String id,
    required String displayName,
    required String ageRange,
    this.treatmentStart = const Value.absent(),
    this.orthodontistName = const Value.absent(),
    this.clinicName = const Value.absent(),
    this.wakeMinutes = const Value.absent(),
    this.sleepMinutes = const Value.absent(),
    this.avatarIcon = const Value.absent(),
    this.avatarColor = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.guardianConsent = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       displayName = Value(displayName),
       ageRange = Value(ageRange),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PatientProfile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? ageRange,
    Expression<DateTime>? treatmentStart,
    Expression<String>? orthodontistName,
    Expression<String>? clinicName,
    Expression<int>? wakeMinutes,
    Expression<int>? sleepMinutes,
    Expression<String>? avatarIcon,
    Expression<int>? avatarColor,
    Expression<String>? photoPath,
    Expression<bool>? guardianConsent,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (ageRange != null) 'age_range': ageRange,
      if (treatmentStart != null) 'treatment_start': treatmentStart,
      if (orthodontistName != null) 'orthodontist_name': orthodontistName,
      if (clinicName != null) 'clinic_name': clinicName,
      if (wakeMinutes != null) 'wake_minutes': wakeMinutes,
      if (sleepMinutes != null) 'sleep_minutes': sleepMinutes,
      if (avatarIcon != null) 'avatar_icon': avatarIcon,
      if (avatarColor != null) 'avatar_color': avatarColor,
      if (photoPath != null) 'photo_path': photoPath,
      if (guardianConsent != null) 'guardian_consent': guardianConsent,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? displayName,
    Value<String>? ageRange,
    Value<DateTime?>? treatmentStart,
    Value<String?>? orthodontistName,
    Value<String?>? clinicName,
    Value<int>? wakeMinutes,
    Value<int>? sleepMinutes,
    Value<String>? avatarIcon,
    Value<int>? avatarColor,
    Value<String?>? photoPath,
    Value<bool>? guardianConsent,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PatientProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      ageRange: ageRange ?? this.ageRange,
      treatmentStart: treatmentStart ?? this.treatmentStart,
      orthodontistName: orthodontistName ?? this.orthodontistName,
      clinicName: clinicName ?? this.clinicName,
      wakeMinutes: wakeMinutes ?? this.wakeMinutes,
      sleepMinutes: sleepMinutes ?? this.sleepMinutes,
      avatarIcon: avatarIcon ?? this.avatarIcon,
      avatarColor: avatarColor ?? this.avatarColor,
      photoPath: photoPath ?? this.photoPath,
      guardianConsent: guardianConsent ?? this.guardianConsent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (ageRange.present) {
      map['age_range'] = Variable<String>(ageRange.value);
    }
    if (treatmentStart.present) {
      map['treatment_start'] = Variable<DateTime>(treatmentStart.value);
    }
    if (orthodontistName.present) {
      map['orthodontist_name'] = Variable<String>(orthodontistName.value);
    }
    if (clinicName.present) {
      map['clinic_name'] = Variable<String>(clinicName.value);
    }
    if (wakeMinutes.present) {
      map['wake_minutes'] = Variable<int>(wakeMinutes.value);
    }
    if (sleepMinutes.present) {
      map['sleep_minutes'] = Variable<int>(sleepMinutes.value);
    }
    if (avatarIcon.present) {
      map['avatar_icon'] = Variable<String>(avatarIcon.value);
    }
    if (avatarColor.present) {
      map['avatar_color'] = Variable<int>(avatarColor.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (guardianConsent.present) {
      map['guardian_consent'] = Variable<bool>(guardianConsent.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('ageRange: $ageRange, ')
          ..write('treatmentStart: $treatmentStart, ')
          ..write('orthodontistName: $orthodontistName, ')
          ..write('clinicName: $clinicName, ')
          ..write('wakeMinutes: $wakeMinutes, ')
          ..write('sleepMinutes: $sleepMinutes, ')
          ..write('avatarIcon: $avatarIcon, ')
          ..write('avatarColor: $avatarColor, ')
          ..write('photoPath: $photoPath, ')
          ..write('guardianConsent: $guardianConsent, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreatmentDevicesTable extends TreatmentDevices
    with TableInfo<$TreatmentDevicesTable, TreatmentDevice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreatmentDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    label,
    startDate,
    active,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treatment_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreatmentDevice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreatmentDevice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreatmentDevice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TreatmentDevicesTable createAlias(String alias) {
    return $TreatmentDevicesTable(attachedDatabase, alias);
  }
}

class TreatmentDevice extends DataClass implements Insertable<TreatmentDevice> {
  final String id;
  final String type;
  final String? label;
  final DateTime? startDate;
  final bool active;
  final DateTime createdAt;
  const TreatmentDevice({
    required this.id,
    required this.type,
    this.label,
    this.startDate,
    required this.active,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    map['active'] = Variable<bool>(active);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TreatmentDevicesCompanion toCompanion(bool nullToAbsent) {
    return TreatmentDevicesCompanion(
      id: Value(id),
      type: Value(type),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      active: Value(active),
      createdAt: Value(createdAt),
    );
  }

  factory TreatmentDevice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreatmentDevice(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      label: serializer.fromJson<String?>(json['label']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
      active: serializer.fromJson<bool>(json['active']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'label': serializer.toJson<String?>(label),
      'startDate': serializer.toJson<DateTime?>(startDate),
      'active': serializer.toJson<bool>(active),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TreatmentDevice copyWith({
    String? id,
    String? type,
    Value<String?> label = const Value.absent(),
    Value<DateTime?> startDate = const Value.absent(),
    bool? active,
    DateTime? createdAt,
  }) => TreatmentDevice(
    id: id ?? this.id,
    type: type ?? this.type,
    label: label.present ? label.value : this.label,
    startDate: startDate.present ? startDate.value : this.startDate,
    active: active ?? this.active,
    createdAt: createdAt ?? this.createdAt,
  );
  TreatmentDevice copyWithCompanion(TreatmentDevicesCompanion data) {
    return TreatmentDevice(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      label: data.label.present ? data.label.value : this.label,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      active: data.active.present ? data.active.value : this.active,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentDevice(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('label: $label, ')
          ..write('startDate: $startDate, ')
          ..write('active: $active, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, type, label, startDate, active, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreatmentDevice &&
          other.id == this.id &&
          other.type == this.type &&
          other.label == this.label &&
          other.startDate == this.startDate &&
          other.active == this.active &&
          other.createdAt == this.createdAt);
}

class TreatmentDevicesCompanion extends UpdateCompanion<TreatmentDevice> {
  final Value<String> id;
  final Value<String> type;
  final Value<String?> label;
  final Value<DateTime?> startDate;
  final Value<bool> active;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TreatmentDevicesCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.label = const Value.absent(),
    this.startDate = const Value.absent(),
    this.active = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreatmentDevicesCompanion.insert({
    required String id,
    required String type,
    this.label = const Value.absent(),
    this.startDate = const Value.absent(),
    this.active = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       createdAt = Value(createdAt);
  static Insertable<TreatmentDevice> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? label,
    Expression<DateTime>? startDate,
    Expression<bool>? active,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (label != null) 'label': label,
      if (startDate != null) 'start_date': startDate,
      if (active != null) 'active': active,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreatmentDevicesCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String?>? label,
    Value<DateTime?>? startDate,
    Value<bool>? active,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return TreatmentDevicesCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      label: label ?? this.label,
      startDate: startDate ?? this.startDate,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentDevicesCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('label: $label, ')
          ..write('startDate: $startDate, ')
          ..write('active: $active, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrescriptionsTable extends Prescriptions
    with TableInfo<$PrescriptionsTable, Prescription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesIdMeta = const VerificationMeta(
    'seriesId',
  );
  @override
  late final GeneratedColumn<String> seriesId = GeneratedColumn<String>(
    'series_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hoursPerDayMeta = const VerificationMeta(
    'hoursPerDay',
  );
  @override
  late final GeneratedColumn<double> hoursPerDay = GeneratedColumn<double>(
    'hours_per_day',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changeEveryHoursMeta = const VerificationMeta(
    'changeEveryHours',
  );
  @override
  late final GeneratedColumn<double> changeEveryHours = GeneratedColumn<double>(
    'change_every_hours',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wearPeriodMeta = const VerificationMeta(
    'wearPeriod',
  );
  @override
  late final GeneratedColumn<String> wearPeriod = GeneratedColumn<String>(
    'wear_period',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleNoteMeta = const VerificationMeta(
    'scheduleNote',
  );
  @override
  late final GeneratedColumn<String> scheduleNote = GeneratedColumn<String>(
    'schedule_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewDateMeta = const VerificationMeta(
    'reviewDate',
  );
  @override
  late final GeneratedColumn<DateTime> reviewDate = GeneratedColumn<DateTime>(
    'review_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supersededAtMeta = const VerificationMeta(
    'supersededAt',
  );
  @override
  late final GeneratedColumn<DateTime> supersededAt = GeneratedColumn<DateTime>(
    'superseded_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _elasticTypeMeta = const VerificationMeta(
    'elasticType',
  );
  @override
  late final GeneratedColumn<String> elasticType = GeneratedColumn<String>(
    'elastic_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _elasticClassMeta = const VerificationMeta(
    'elasticClass',
  );
  @override
  late final GeneratedColumn<String> elasticClass = GeneratedColumn<String>(
    'elastic_class',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _elasticSizeMeta = const VerificationMeta(
    'elasticSize',
  );
  @override
  late final GeneratedColumn<String> elasticSize = GeneratedColumn<String>(
    'elastic_size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _elasticForceMeta = const VerificationMeta(
    'elasticForce',
  );
  @override
  late final GeneratedColumn<String> elasticForce = GeneratedColumn<String>(
    'elastic_force',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positioningMeta = const VerificationMeta(
    'positioning',
  );
  @override
  late final GeneratedColumn<String> positioning = GeneratedColumn<String>(
    'positioning',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changeProtocolMeta = const VerificationMeta(
    'changeProtocol',
  );
  @override
  late final GeneratedColumn<String> changeProtocol = GeneratedColumn<String>(
    'change_protocol',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changeSlotsMeta = const VerificationMeta(
    'changeSlots',
  );
  @override
  late final GeneratedColumn<String> changeSlots = GeneratedColumn<String>(
    'change_slots',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changesPerDayMeta = const VerificationMeta(
    'changesPerDay',
  );
  @override
  late final GeneratedColumn<int> changesPerDay = GeneratedColumn<int>(
    'changes_per_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    seriesId,
    version,
    kind,
    hoursPerDay,
    changeEveryHours,
    wearPeriod,
    scheduleNote,
    startDate,
    reviewDate,
    notes,
    source,
    authorName,
    createdAt,
    supersededAt,
    elasticType,
    elasticClass,
    elasticSize,
    elasticForce,
    positioning,
    changeProtocol,
    changeSlots,
    changesPerDay,
    status,
    endDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Prescription> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('series_id')) {
      context.handle(
        _seriesIdMeta,
        seriesId.isAcceptableOrUnknown(data['series_id']!, _seriesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('hours_per_day')) {
      context.handle(
        _hoursPerDayMeta,
        hoursPerDay.isAcceptableOrUnknown(
          data['hours_per_day']!,
          _hoursPerDayMeta,
        ),
      );
    }
    if (data.containsKey('change_every_hours')) {
      context.handle(
        _changeEveryHoursMeta,
        changeEveryHours.isAcceptableOrUnknown(
          data['change_every_hours']!,
          _changeEveryHoursMeta,
        ),
      );
    }
    if (data.containsKey('wear_period')) {
      context.handle(
        _wearPeriodMeta,
        wearPeriod.isAcceptableOrUnknown(data['wear_period']!, _wearPeriodMeta),
      );
    }
    if (data.containsKey('schedule_note')) {
      context.handle(
        _scheduleNoteMeta,
        scheduleNote.isAcceptableOrUnknown(
          data['schedule_note']!,
          _scheduleNoteMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('review_date')) {
      context.handle(
        _reviewDateMeta,
        reviewDate.isAcceptableOrUnknown(data['review_date']!, _reviewDateMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('superseded_at')) {
      context.handle(
        _supersededAtMeta,
        supersededAt.isAcceptableOrUnknown(
          data['superseded_at']!,
          _supersededAtMeta,
        ),
      );
    }
    if (data.containsKey('elastic_type')) {
      context.handle(
        _elasticTypeMeta,
        elasticType.isAcceptableOrUnknown(
          data['elastic_type']!,
          _elasticTypeMeta,
        ),
      );
    }
    if (data.containsKey('elastic_class')) {
      context.handle(
        _elasticClassMeta,
        elasticClass.isAcceptableOrUnknown(
          data['elastic_class']!,
          _elasticClassMeta,
        ),
      );
    }
    if (data.containsKey('elastic_size')) {
      context.handle(
        _elasticSizeMeta,
        elasticSize.isAcceptableOrUnknown(
          data['elastic_size']!,
          _elasticSizeMeta,
        ),
      );
    }
    if (data.containsKey('elastic_force')) {
      context.handle(
        _elasticForceMeta,
        elasticForce.isAcceptableOrUnknown(
          data['elastic_force']!,
          _elasticForceMeta,
        ),
      );
    }
    if (data.containsKey('positioning')) {
      context.handle(
        _positioningMeta,
        positioning.isAcceptableOrUnknown(
          data['positioning']!,
          _positioningMeta,
        ),
      );
    }
    if (data.containsKey('change_protocol')) {
      context.handle(
        _changeProtocolMeta,
        changeProtocol.isAcceptableOrUnknown(
          data['change_protocol']!,
          _changeProtocolMeta,
        ),
      );
    }
    if (data.containsKey('change_slots')) {
      context.handle(
        _changeSlotsMeta,
        changeSlots.isAcceptableOrUnknown(
          data['change_slots']!,
          _changeSlotsMeta,
        ),
      );
    }
    if (data.containsKey('changes_per_day')) {
      context.handle(
        _changesPerDayMeta,
        changesPerDay.isAcceptableOrUnknown(
          data['changes_per_day']!,
          _changesPerDayMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prescription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prescription(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      seriesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}series_id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      hoursPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hours_per_day'],
      ),
      changeEveryHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}change_every_hours'],
      ),
      wearPeriod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wear_period'],
      ),
      scheduleNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_note'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
      reviewDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}review_date'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      supersededAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}superseded_at'],
      ),
      elasticType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}elastic_type'],
      ),
      elasticClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}elastic_class'],
      ),
      elasticSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}elastic_size'],
      ),
      elasticForce: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}elastic_force'],
      ),
      positioning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}positioning'],
      ),
      changeProtocol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_protocol'],
      ),
      changeSlots: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_slots'],
      ),
      changesPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changes_per_day'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
    );
  }

  @override
  $PrescriptionsTable createAlias(String alias) {
    return $PrescriptionsTable(attachedDatabase, alias);
  }
}

class Prescription extends DataClass implements Insertable<Prescription> {
  final String id;
  final String seriesId;
  final int version;
  final String kind;
  final double? hoursPerDay;
  final double? changeEveryHours;
  final String? wearPeriod;
  final String? scheduleNote;
  final DateTime? startDate;
  final DateTime? reviewDate;
  final String? notes;
  final String source;
  final String? authorName;
  final DateTime createdAt;
  final DateTime? supersededAt;
  final String? elasticType;
  final String? elasticClass;
  final String? elasticSize;
  final String? elasticForce;
  final String? positioning;
  final String? changeProtocol;
  final String? changeSlots;
  final int? changesPerDay;
  final String status;
  final DateTime? endDate;
  const Prescription({
    required this.id,
    required this.seriesId,
    required this.version,
    required this.kind,
    this.hoursPerDay,
    this.changeEveryHours,
    this.wearPeriod,
    this.scheduleNote,
    this.startDate,
    this.reviewDate,
    this.notes,
    required this.source,
    this.authorName,
    required this.createdAt,
    this.supersededAt,
    this.elasticType,
    this.elasticClass,
    this.elasticSize,
    this.elasticForce,
    this.positioning,
    this.changeProtocol,
    this.changeSlots,
    this.changesPerDay,
    required this.status,
    this.endDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['series_id'] = Variable<String>(seriesId);
    map['version'] = Variable<int>(version);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || hoursPerDay != null) {
      map['hours_per_day'] = Variable<double>(hoursPerDay);
    }
    if (!nullToAbsent || changeEveryHours != null) {
      map['change_every_hours'] = Variable<double>(changeEveryHours);
    }
    if (!nullToAbsent || wearPeriod != null) {
      map['wear_period'] = Variable<String>(wearPeriod);
    }
    if (!nullToAbsent || scheduleNote != null) {
      map['schedule_note'] = Variable<String>(scheduleNote);
    }
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    if (!nullToAbsent || reviewDate != null) {
      map['review_date'] = Variable<DateTime>(reviewDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || authorName != null) {
      map['author_name'] = Variable<String>(authorName);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || supersededAt != null) {
      map['superseded_at'] = Variable<DateTime>(supersededAt);
    }
    if (!nullToAbsent || elasticType != null) {
      map['elastic_type'] = Variable<String>(elasticType);
    }
    if (!nullToAbsent || elasticClass != null) {
      map['elastic_class'] = Variable<String>(elasticClass);
    }
    if (!nullToAbsent || elasticSize != null) {
      map['elastic_size'] = Variable<String>(elasticSize);
    }
    if (!nullToAbsent || elasticForce != null) {
      map['elastic_force'] = Variable<String>(elasticForce);
    }
    if (!nullToAbsent || positioning != null) {
      map['positioning'] = Variable<String>(positioning);
    }
    if (!nullToAbsent || changeProtocol != null) {
      map['change_protocol'] = Variable<String>(changeProtocol);
    }
    if (!nullToAbsent || changeSlots != null) {
      map['change_slots'] = Variable<String>(changeSlots);
    }
    if (!nullToAbsent || changesPerDay != null) {
      map['changes_per_day'] = Variable<int>(changesPerDay);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    return map;
  }

  PrescriptionsCompanion toCompanion(bool nullToAbsent) {
    return PrescriptionsCompanion(
      id: Value(id),
      seriesId: Value(seriesId),
      version: Value(version),
      kind: Value(kind),
      hoursPerDay: hoursPerDay == null && nullToAbsent
          ? const Value.absent()
          : Value(hoursPerDay),
      changeEveryHours: changeEveryHours == null && nullToAbsent
          ? const Value.absent()
          : Value(changeEveryHours),
      wearPeriod: wearPeriod == null && nullToAbsent
          ? const Value.absent()
          : Value(wearPeriod),
      scheduleNote: scheduleNote == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleNote),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      reviewDate: reviewDate == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      source: Value(source),
      authorName: authorName == null && nullToAbsent
          ? const Value.absent()
          : Value(authorName),
      createdAt: Value(createdAt),
      supersededAt: supersededAt == null && nullToAbsent
          ? const Value.absent()
          : Value(supersededAt),
      elasticType: elasticType == null && nullToAbsent
          ? const Value.absent()
          : Value(elasticType),
      elasticClass: elasticClass == null && nullToAbsent
          ? const Value.absent()
          : Value(elasticClass),
      elasticSize: elasticSize == null && nullToAbsent
          ? const Value.absent()
          : Value(elasticSize),
      elasticForce: elasticForce == null && nullToAbsent
          ? const Value.absent()
          : Value(elasticForce),
      positioning: positioning == null && nullToAbsent
          ? const Value.absent()
          : Value(positioning),
      changeProtocol: changeProtocol == null && nullToAbsent
          ? const Value.absent()
          : Value(changeProtocol),
      changeSlots: changeSlots == null && nullToAbsent
          ? const Value.absent()
          : Value(changeSlots),
      changesPerDay: changesPerDay == null && nullToAbsent
          ? const Value.absent()
          : Value(changesPerDay),
      status: Value(status),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
    );
  }

  factory Prescription.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prescription(
      id: serializer.fromJson<String>(json['id']),
      seriesId: serializer.fromJson<String>(json['seriesId']),
      version: serializer.fromJson<int>(json['version']),
      kind: serializer.fromJson<String>(json['kind']),
      hoursPerDay: serializer.fromJson<double?>(json['hoursPerDay']),
      changeEveryHours: serializer.fromJson<double?>(json['changeEveryHours']),
      wearPeriod: serializer.fromJson<String?>(json['wearPeriod']),
      scheduleNote: serializer.fromJson<String?>(json['scheduleNote']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
      reviewDate: serializer.fromJson<DateTime?>(json['reviewDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      source: serializer.fromJson<String>(json['source']),
      authorName: serializer.fromJson<String?>(json['authorName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      supersededAt: serializer.fromJson<DateTime?>(json['supersededAt']),
      elasticType: serializer.fromJson<String?>(json['elasticType']),
      elasticClass: serializer.fromJson<String?>(json['elasticClass']),
      elasticSize: serializer.fromJson<String?>(json['elasticSize']),
      elasticForce: serializer.fromJson<String?>(json['elasticForce']),
      positioning: serializer.fromJson<String?>(json['positioning']),
      changeProtocol: serializer.fromJson<String?>(json['changeProtocol']),
      changeSlots: serializer.fromJson<String?>(json['changeSlots']),
      changesPerDay: serializer.fromJson<int?>(json['changesPerDay']),
      status: serializer.fromJson<String>(json['status']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'seriesId': serializer.toJson<String>(seriesId),
      'version': serializer.toJson<int>(version),
      'kind': serializer.toJson<String>(kind),
      'hoursPerDay': serializer.toJson<double?>(hoursPerDay),
      'changeEveryHours': serializer.toJson<double?>(changeEveryHours),
      'wearPeriod': serializer.toJson<String?>(wearPeriod),
      'scheduleNote': serializer.toJson<String?>(scheduleNote),
      'startDate': serializer.toJson<DateTime?>(startDate),
      'reviewDate': serializer.toJson<DateTime?>(reviewDate),
      'notes': serializer.toJson<String?>(notes),
      'source': serializer.toJson<String>(source),
      'authorName': serializer.toJson<String?>(authorName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'supersededAt': serializer.toJson<DateTime?>(supersededAt),
      'elasticType': serializer.toJson<String?>(elasticType),
      'elasticClass': serializer.toJson<String?>(elasticClass),
      'elasticSize': serializer.toJson<String?>(elasticSize),
      'elasticForce': serializer.toJson<String?>(elasticForce),
      'positioning': serializer.toJson<String?>(positioning),
      'changeProtocol': serializer.toJson<String?>(changeProtocol),
      'changeSlots': serializer.toJson<String?>(changeSlots),
      'changesPerDay': serializer.toJson<int?>(changesPerDay),
      'status': serializer.toJson<String>(status),
      'endDate': serializer.toJson<DateTime?>(endDate),
    };
  }

  Prescription copyWith({
    String? id,
    String? seriesId,
    int? version,
    String? kind,
    Value<double?> hoursPerDay = const Value.absent(),
    Value<double?> changeEveryHours = const Value.absent(),
    Value<String?> wearPeriod = const Value.absent(),
    Value<String?> scheduleNote = const Value.absent(),
    Value<DateTime?> startDate = const Value.absent(),
    Value<DateTime?> reviewDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    String? source,
    Value<String?> authorName = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> supersededAt = const Value.absent(),
    Value<String?> elasticType = const Value.absent(),
    Value<String?> elasticClass = const Value.absent(),
    Value<String?> elasticSize = const Value.absent(),
    Value<String?> elasticForce = const Value.absent(),
    Value<String?> positioning = const Value.absent(),
    Value<String?> changeProtocol = const Value.absent(),
    Value<String?> changeSlots = const Value.absent(),
    Value<int?> changesPerDay = const Value.absent(),
    String? status,
    Value<DateTime?> endDate = const Value.absent(),
  }) => Prescription(
    id: id ?? this.id,
    seriesId: seriesId ?? this.seriesId,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    hoursPerDay: hoursPerDay.present ? hoursPerDay.value : this.hoursPerDay,
    changeEveryHours: changeEveryHours.present
        ? changeEveryHours.value
        : this.changeEveryHours,
    wearPeriod: wearPeriod.present ? wearPeriod.value : this.wearPeriod,
    scheduleNote: scheduleNote.present ? scheduleNote.value : this.scheduleNote,
    startDate: startDate.present ? startDate.value : this.startDate,
    reviewDate: reviewDate.present ? reviewDate.value : this.reviewDate,
    notes: notes.present ? notes.value : this.notes,
    source: source ?? this.source,
    authorName: authorName.present ? authorName.value : this.authorName,
    createdAt: createdAt ?? this.createdAt,
    supersededAt: supersededAt.present ? supersededAt.value : this.supersededAt,
    elasticType: elasticType.present ? elasticType.value : this.elasticType,
    elasticClass: elasticClass.present ? elasticClass.value : this.elasticClass,
    elasticSize: elasticSize.present ? elasticSize.value : this.elasticSize,
    elasticForce: elasticForce.present ? elasticForce.value : this.elasticForce,
    positioning: positioning.present ? positioning.value : this.positioning,
    changeProtocol: changeProtocol.present
        ? changeProtocol.value
        : this.changeProtocol,
    changeSlots: changeSlots.present ? changeSlots.value : this.changeSlots,
    changesPerDay: changesPerDay.present
        ? changesPerDay.value
        : this.changesPerDay,
    status: status ?? this.status,
    endDate: endDate.present ? endDate.value : this.endDate,
  );
  Prescription copyWithCompanion(PrescriptionsCompanion data) {
    return Prescription(
      id: data.id.present ? data.id.value : this.id,
      seriesId: data.seriesId.present ? data.seriesId.value : this.seriesId,
      version: data.version.present ? data.version.value : this.version,
      kind: data.kind.present ? data.kind.value : this.kind,
      hoursPerDay: data.hoursPerDay.present
          ? data.hoursPerDay.value
          : this.hoursPerDay,
      changeEveryHours: data.changeEveryHours.present
          ? data.changeEveryHours.value
          : this.changeEveryHours,
      wearPeriod: data.wearPeriod.present
          ? data.wearPeriod.value
          : this.wearPeriod,
      scheduleNote: data.scheduleNote.present
          ? data.scheduleNote.value
          : this.scheduleNote,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      reviewDate: data.reviewDate.present
          ? data.reviewDate.value
          : this.reviewDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      source: data.source.present ? data.source.value : this.source,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      supersededAt: data.supersededAt.present
          ? data.supersededAt.value
          : this.supersededAt,
      elasticType: data.elasticType.present
          ? data.elasticType.value
          : this.elasticType,
      elasticClass: data.elasticClass.present
          ? data.elasticClass.value
          : this.elasticClass,
      elasticSize: data.elasticSize.present
          ? data.elasticSize.value
          : this.elasticSize,
      elasticForce: data.elasticForce.present
          ? data.elasticForce.value
          : this.elasticForce,
      positioning: data.positioning.present
          ? data.positioning.value
          : this.positioning,
      changeProtocol: data.changeProtocol.present
          ? data.changeProtocol.value
          : this.changeProtocol,
      changeSlots: data.changeSlots.present
          ? data.changeSlots.value
          : this.changeSlots,
      changesPerDay: data.changesPerDay.present
          ? data.changesPerDay.value
          : this.changesPerDay,
      status: data.status.present ? data.status.value : this.status,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prescription(')
          ..write('id: $id, ')
          ..write('seriesId: $seriesId, ')
          ..write('version: $version, ')
          ..write('kind: $kind, ')
          ..write('hoursPerDay: $hoursPerDay, ')
          ..write('changeEveryHours: $changeEveryHours, ')
          ..write('wearPeriod: $wearPeriod, ')
          ..write('scheduleNote: $scheduleNote, ')
          ..write('startDate: $startDate, ')
          ..write('reviewDate: $reviewDate, ')
          ..write('notes: $notes, ')
          ..write('source: $source, ')
          ..write('authorName: $authorName, ')
          ..write('createdAt: $createdAt, ')
          ..write('supersededAt: $supersededAt, ')
          ..write('elasticType: $elasticType, ')
          ..write('elasticClass: $elasticClass, ')
          ..write('elasticSize: $elasticSize, ')
          ..write('elasticForce: $elasticForce, ')
          ..write('positioning: $positioning, ')
          ..write('changeProtocol: $changeProtocol, ')
          ..write('changeSlots: $changeSlots, ')
          ..write('changesPerDay: $changesPerDay, ')
          ..write('status: $status, ')
          ..write('endDate: $endDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    seriesId,
    version,
    kind,
    hoursPerDay,
    changeEveryHours,
    wearPeriod,
    scheduleNote,
    startDate,
    reviewDate,
    notes,
    source,
    authorName,
    createdAt,
    supersededAt,
    elasticType,
    elasticClass,
    elasticSize,
    elasticForce,
    positioning,
    changeProtocol,
    changeSlots,
    changesPerDay,
    status,
    endDate,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prescription &&
          other.id == this.id &&
          other.seriesId == this.seriesId &&
          other.version == this.version &&
          other.kind == this.kind &&
          other.hoursPerDay == this.hoursPerDay &&
          other.changeEveryHours == this.changeEveryHours &&
          other.wearPeriod == this.wearPeriod &&
          other.scheduleNote == this.scheduleNote &&
          other.startDate == this.startDate &&
          other.reviewDate == this.reviewDate &&
          other.notes == this.notes &&
          other.source == this.source &&
          other.authorName == this.authorName &&
          other.createdAt == this.createdAt &&
          other.supersededAt == this.supersededAt &&
          other.elasticType == this.elasticType &&
          other.elasticClass == this.elasticClass &&
          other.elasticSize == this.elasticSize &&
          other.elasticForce == this.elasticForce &&
          other.positioning == this.positioning &&
          other.changeProtocol == this.changeProtocol &&
          other.changeSlots == this.changeSlots &&
          other.changesPerDay == this.changesPerDay &&
          other.status == this.status &&
          other.endDate == this.endDate);
}

class PrescriptionsCompanion extends UpdateCompanion<Prescription> {
  final Value<String> id;
  final Value<String> seriesId;
  final Value<int> version;
  final Value<String> kind;
  final Value<double?> hoursPerDay;
  final Value<double?> changeEveryHours;
  final Value<String?> wearPeriod;
  final Value<String?> scheduleNote;
  final Value<DateTime?> startDate;
  final Value<DateTime?> reviewDate;
  final Value<String?> notes;
  final Value<String> source;
  final Value<String?> authorName;
  final Value<DateTime> createdAt;
  final Value<DateTime?> supersededAt;
  final Value<String?> elasticType;
  final Value<String?> elasticClass;
  final Value<String?> elasticSize;
  final Value<String?> elasticForce;
  final Value<String?> positioning;
  final Value<String?> changeProtocol;
  final Value<String?> changeSlots;
  final Value<int?> changesPerDay;
  final Value<String> status;
  final Value<DateTime?> endDate;
  final Value<int> rowid;
  const PrescriptionsCompanion({
    this.id = const Value.absent(),
    this.seriesId = const Value.absent(),
    this.version = const Value.absent(),
    this.kind = const Value.absent(),
    this.hoursPerDay = const Value.absent(),
    this.changeEveryHours = const Value.absent(),
    this.wearPeriod = const Value.absent(),
    this.scheduleNote = const Value.absent(),
    this.startDate = const Value.absent(),
    this.reviewDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.source = const Value.absent(),
    this.authorName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.supersededAt = const Value.absent(),
    this.elasticType = const Value.absent(),
    this.elasticClass = const Value.absent(),
    this.elasticSize = const Value.absent(),
    this.elasticForce = const Value.absent(),
    this.positioning = const Value.absent(),
    this.changeProtocol = const Value.absent(),
    this.changeSlots = const Value.absent(),
    this.changesPerDay = const Value.absent(),
    this.status = const Value.absent(),
    this.endDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrescriptionsCompanion.insert({
    required String id,
    required String seriesId,
    this.version = const Value.absent(),
    required String kind,
    this.hoursPerDay = const Value.absent(),
    this.changeEveryHours = const Value.absent(),
    this.wearPeriod = const Value.absent(),
    this.scheduleNote = const Value.absent(),
    this.startDate = const Value.absent(),
    this.reviewDate = const Value.absent(),
    this.notes = const Value.absent(),
    required String source,
    this.authorName = const Value.absent(),
    required DateTime createdAt,
    this.supersededAt = const Value.absent(),
    this.elasticType = const Value.absent(),
    this.elasticClass = const Value.absent(),
    this.elasticSize = const Value.absent(),
    this.elasticForce = const Value.absent(),
    this.positioning = const Value.absent(),
    this.changeProtocol = const Value.absent(),
    this.changeSlots = const Value.absent(),
    this.changesPerDay = const Value.absent(),
    this.status = const Value.absent(),
    this.endDate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       seriesId = Value(seriesId),
       kind = Value(kind),
       source = Value(source),
       createdAt = Value(createdAt);
  static Insertable<Prescription> custom({
    Expression<String>? id,
    Expression<String>? seriesId,
    Expression<int>? version,
    Expression<String>? kind,
    Expression<double>? hoursPerDay,
    Expression<double>? changeEveryHours,
    Expression<String>? wearPeriod,
    Expression<String>? scheduleNote,
    Expression<DateTime>? startDate,
    Expression<DateTime>? reviewDate,
    Expression<String>? notes,
    Expression<String>? source,
    Expression<String>? authorName,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? supersededAt,
    Expression<String>? elasticType,
    Expression<String>? elasticClass,
    Expression<String>? elasticSize,
    Expression<String>? elasticForce,
    Expression<String>? positioning,
    Expression<String>? changeProtocol,
    Expression<String>? changeSlots,
    Expression<int>? changesPerDay,
    Expression<String>? status,
    Expression<DateTime>? endDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (seriesId != null) 'series_id': seriesId,
      if (version != null) 'version': version,
      if (kind != null) 'kind': kind,
      if (hoursPerDay != null) 'hours_per_day': hoursPerDay,
      if (changeEveryHours != null) 'change_every_hours': changeEveryHours,
      if (wearPeriod != null) 'wear_period': wearPeriod,
      if (scheduleNote != null) 'schedule_note': scheduleNote,
      if (startDate != null) 'start_date': startDate,
      if (reviewDate != null) 'review_date': reviewDate,
      if (notes != null) 'notes': notes,
      if (source != null) 'source': source,
      if (authorName != null) 'author_name': authorName,
      if (createdAt != null) 'created_at': createdAt,
      if (supersededAt != null) 'superseded_at': supersededAt,
      if (elasticType != null) 'elastic_type': elasticType,
      if (elasticClass != null) 'elastic_class': elasticClass,
      if (elasticSize != null) 'elastic_size': elasticSize,
      if (elasticForce != null) 'elastic_force': elasticForce,
      if (positioning != null) 'positioning': positioning,
      if (changeProtocol != null) 'change_protocol': changeProtocol,
      if (changeSlots != null) 'change_slots': changeSlots,
      if (changesPerDay != null) 'changes_per_day': changesPerDay,
      if (status != null) 'status': status,
      if (endDate != null) 'end_date': endDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrescriptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? seriesId,
    Value<int>? version,
    Value<String>? kind,
    Value<double?>? hoursPerDay,
    Value<double?>? changeEveryHours,
    Value<String?>? wearPeriod,
    Value<String?>? scheduleNote,
    Value<DateTime?>? startDate,
    Value<DateTime?>? reviewDate,
    Value<String?>? notes,
    Value<String>? source,
    Value<String?>? authorName,
    Value<DateTime>? createdAt,
    Value<DateTime?>? supersededAt,
    Value<String?>? elasticType,
    Value<String?>? elasticClass,
    Value<String?>? elasticSize,
    Value<String?>? elasticForce,
    Value<String?>? positioning,
    Value<String?>? changeProtocol,
    Value<String?>? changeSlots,
    Value<int?>? changesPerDay,
    Value<String>? status,
    Value<DateTime?>? endDate,
    Value<int>? rowid,
  }) {
    return PrescriptionsCompanion(
      id: id ?? this.id,
      seriesId: seriesId ?? this.seriesId,
      version: version ?? this.version,
      kind: kind ?? this.kind,
      hoursPerDay: hoursPerDay ?? this.hoursPerDay,
      changeEveryHours: changeEveryHours ?? this.changeEveryHours,
      wearPeriod: wearPeriod ?? this.wearPeriod,
      scheduleNote: scheduleNote ?? this.scheduleNote,
      startDate: startDate ?? this.startDate,
      reviewDate: reviewDate ?? this.reviewDate,
      notes: notes ?? this.notes,
      source: source ?? this.source,
      authorName: authorName ?? this.authorName,
      createdAt: createdAt ?? this.createdAt,
      supersededAt: supersededAt ?? this.supersededAt,
      elasticType: elasticType ?? this.elasticType,
      elasticClass: elasticClass ?? this.elasticClass,
      elasticSize: elasticSize ?? this.elasticSize,
      elasticForce: elasticForce ?? this.elasticForce,
      positioning: positioning ?? this.positioning,
      changeProtocol: changeProtocol ?? this.changeProtocol,
      changeSlots: changeSlots ?? this.changeSlots,
      changesPerDay: changesPerDay ?? this.changesPerDay,
      status: status ?? this.status,
      endDate: endDate ?? this.endDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (seriesId.present) {
      map['series_id'] = Variable<String>(seriesId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (hoursPerDay.present) {
      map['hours_per_day'] = Variable<double>(hoursPerDay.value);
    }
    if (changeEveryHours.present) {
      map['change_every_hours'] = Variable<double>(changeEveryHours.value);
    }
    if (wearPeriod.present) {
      map['wear_period'] = Variable<String>(wearPeriod.value);
    }
    if (scheduleNote.present) {
      map['schedule_note'] = Variable<String>(scheduleNote.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (reviewDate.present) {
      map['review_date'] = Variable<DateTime>(reviewDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (supersededAt.present) {
      map['superseded_at'] = Variable<DateTime>(supersededAt.value);
    }
    if (elasticType.present) {
      map['elastic_type'] = Variable<String>(elasticType.value);
    }
    if (elasticClass.present) {
      map['elastic_class'] = Variable<String>(elasticClass.value);
    }
    if (elasticSize.present) {
      map['elastic_size'] = Variable<String>(elasticSize.value);
    }
    if (elasticForce.present) {
      map['elastic_force'] = Variable<String>(elasticForce.value);
    }
    if (positioning.present) {
      map['positioning'] = Variable<String>(positioning.value);
    }
    if (changeProtocol.present) {
      map['change_protocol'] = Variable<String>(changeProtocol.value);
    }
    if (changeSlots.present) {
      map['change_slots'] = Variable<String>(changeSlots.value);
    }
    if (changesPerDay.present) {
      map['changes_per_day'] = Variable<int>(changesPerDay.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescriptionsCompanion(')
          ..write('id: $id, ')
          ..write('seriesId: $seriesId, ')
          ..write('version: $version, ')
          ..write('kind: $kind, ')
          ..write('hoursPerDay: $hoursPerDay, ')
          ..write('changeEveryHours: $changeEveryHours, ')
          ..write('wearPeriod: $wearPeriod, ')
          ..write('scheduleNote: $scheduleNote, ')
          ..write('startDate: $startDate, ')
          ..write('reviewDate: $reviewDate, ')
          ..write('notes: $notes, ')
          ..write('source: $source, ')
          ..write('authorName: $authorName, ')
          ..write('createdAt: $createdAt, ')
          ..write('supersededAt: $supersededAt, ')
          ..write('elasticType: $elasticType, ')
          ..write('elasticClass: $elasticClass, ')
          ..write('elasticSize: $elasticSize, ')
          ..write('elasticForce: $elasticForce, ')
          ..write('positioning: $positioning, ')
          ..write('changeProtocol: $changeProtocol, ')
          ..write('changeSlots: $changeSlots, ')
          ..write('changesPerDay: $changesPerDay, ')
          ..write('status: $status, ')
          ..write('endDate: $endDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WearSessionsTable extends WearSessions
    with TableInfo<$WearSessionsTable, WearSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WearSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('timer'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _editedAtMeta = const VerificationMeta(
    'editedAt',
  );
  @override
  late final GeneratedColumn<DateTime> editedAt = GeneratedColumn<DateTime>(
    'edited_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    startAt,
    endAt,
    note,
    origin,
    createdAt,
    editedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wear_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WearSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('edited_at')) {
      context.handle(
        _editedAtMeta,
        editedAt.isAcceptableOrUnknown(data['edited_at']!, _editedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WearSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WearSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      editedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}edited_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $WearSessionsTable createAlias(String alias) {
    return $WearSessionsTable(attachedDatabase, alias);
  }
}

class WearSession extends DataClass implements Insertable<WearSession> {
  final String id;
  final String kind;
  final DateTime startAt;
  final DateTime? endAt;
  final String? note;
  final String origin;
  final DateTime createdAt;
  final DateTime? editedAt;
  final DateTime? deletedAt;
  const WearSession({
    required this.id,
    required this.kind,
    required this.startAt,
    this.endAt,
    this.note,
    required this.origin,
    required this.createdAt,
    this.editedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['start_at'] = Variable<DateTime>(startAt);
    if (!nullToAbsent || endAt != null) {
      map['end_at'] = Variable<DateTime>(endAt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['origin'] = Variable<String>(origin);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || editedAt != null) {
      map['edited_at'] = Variable<DateTime>(editedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  WearSessionsCompanion toCompanion(bool nullToAbsent) {
    return WearSessionsCompanion(
      id: Value(id),
      kind: Value(kind),
      startAt: Value(startAt),
      endAt: endAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      origin: Value(origin),
      createdAt: Value(createdAt),
      editedAt: editedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(editedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WearSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WearSession(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime?>(json['endAt']),
      note: serializer.fromJson<String?>(json['note']),
      origin: serializer.fromJson<String>(json['origin']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      editedAt: serializer.fromJson<DateTime?>(json['editedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime?>(endAt),
      'note': serializer.toJson<String?>(note),
      'origin': serializer.toJson<String>(origin),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'editedAt': serializer.toJson<DateTime?>(editedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  WearSession copyWith({
    String? id,
    String? kind,
    DateTime? startAt,
    Value<DateTime?> endAt = const Value.absent(),
    Value<String?> note = const Value.absent(),
    String? origin,
    DateTime? createdAt,
    Value<DateTime?> editedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => WearSession(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    startAt: startAt ?? this.startAt,
    endAt: endAt.present ? endAt.value : this.endAt,
    note: note.present ? note.value : this.note,
    origin: origin ?? this.origin,
    createdAt: createdAt ?? this.createdAt,
    editedAt: editedAt.present ? editedAt.value : this.editedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WearSession copyWithCompanion(WearSessionsCompanion data) {
    return WearSession(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      note: data.note.present ? data.note.value : this.note,
      origin: data.origin.present ? data.origin.value : this.origin,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      editedAt: data.editedAt.present ? data.editedAt.value : this.editedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WearSession(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('note: $note, ')
          ..write('origin: $origin, ')
          ..write('createdAt: $createdAt, ')
          ..write('editedAt: $editedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    startAt,
    endAt,
    note,
    origin,
    createdAt,
    editedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WearSession &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.note == this.note &&
          other.origin == this.origin &&
          other.createdAt == this.createdAt &&
          other.editedAt == this.editedAt &&
          other.deletedAt == this.deletedAt);
}

class WearSessionsCompanion extends UpdateCompanion<WearSession> {
  final Value<String> id;
  final Value<String> kind;
  final Value<DateTime> startAt;
  final Value<DateTime?> endAt;
  final Value<String?> note;
  final Value<String> origin;
  final Value<DateTime> createdAt;
  final Value<DateTime?> editedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const WearSessionsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.note = const Value.absent(),
    this.origin = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WearSessionsCompanion.insert({
    required String id,
    required String kind,
    required DateTime startAt,
    this.endAt = const Value.absent(),
    this.note = const Value.absent(),
    this.origin = const Value.absent(),
    required DateTime createdAt,
    this.editedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       startAt = Value(startAt),
       createdAt = Value(createdAt);
  static Insertable<WearSession> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<DateTime>? startAt,
    Expression<DateTime>? endAt,
    Expression<String>? note,
    Expression<String>? origin,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? editedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (note != null) 'note': note,
      if (origin != null) 'origin': origin,
      if (createdAt != null) 'created_at': createdAt,
      if (editedAt != null) 'edited_at': editedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WearSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<DateTime>? startAt,
    Value<DateTime?>? endAt,
    Value<String?>? note,
    Value<String>? origin,
    Value<DateTime>? createdAt,
    Value<DateTime?>? editedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WearSessionsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      note: note ?? this.note,
      origin: origin ?? this.origin,
      createdAt: createdAt ?? this.createdAt,
      editedAt: editedAt ?? this.editedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (editedAt.present) {
      map['edited_at'] = Variable<DateTime>(editedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WearSessionsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('note: $note, ')
          ..write('origin: $origin, ')
          ..write('createdAt: $createdAt, ')
          ..write('editedAt: $editedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ElasticReplacementsTable extends ElasticReplacements
    with TableInfo<$ElasticReplacementsTable, ElasticReplacement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ElasticReplacementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('button'),
  );
  static const VerificationMeta _xpKeyMeta = const VerificationMeta('xpKey');
  @override
  late final GeneratedColumn<String> xpKey = GeneratedColumn<String>(
    'xp_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prescriptionIdMeta = const VerificationMeta(
    'prescriptionId',
  );
  @override
  late final GeneratedColumn<String> prescriptionId = GeneratedColumn<String>(
    'prescription_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    note,
    origin,
    xpKey,
    prescriptionId,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'elastic_replacements';
  @override
  VerificationContext validateIntegrity(
    Insertable<ElasticReplacement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    if (data.containsKey('xp_key')) {
      context.handle(
        _xpKeyMeta,
        xpKey.isAcceptableOrUnknown(data['xp_key']!, _xpKeyMeta),
      );
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
        _prescriptionIdMeta,
        prescriptionId.isAcceptableOrUnknown(
          data['prescription_id']!,
          _prescriptionIdMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ElasticReplacement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ElasticReplacement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      xpKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xp_key'],
      ),
      prescriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_id'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ElasticReplacementsTable createAlias(String alias) {
    return $ElasticReplacementsTable(attachedDatabase, alias);
  }
}

class ElasticReplacement extends DataClass
    implements Insertable<ElasticReplacement> {
  final String id;
  final DateTime at;
  final String? note;
  final String origin;
  final String? xpKey;
  final String? prescriptionId;
  final DateTime? deletedAt;
  const ElasticReplacement({
    required this.id,
    required this.at,
    this.note,
    required this.origin,
    this.xpKey,
    this.prescriptionId,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['origin'] = Variable<String>(origin);
    if (!nullToAbsent || xpKey != null) {
      map['xp_key'] = Variable<String>(xpKey);
    }
    if (!nullToAbsent || prescriptionId != null) {
      map['prescription_id'] = Variable<String>(prescriptionId);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ElasticReplacementsCompanion toCompanion(bool nullToAbsent) {
    return ElasticReplacementsCompanion(
      id: Value(id),
      at: Value(at),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      origin: Value(origin),
      xpKey: xpKey == null && nullToAbsent
          ? const Value.absent()
          : Value(xpKey),
      prescriptionId: prescriptionId == null && nullToAbsent
          ? const Value.absent()
          : Value(prescriptionId),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ElasticReplacement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ElasticReplacement(
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      note: serializer.fromJson<String?>(json['note']),
      origin: serializer.fromJson<String>(json['origin']),
      xpKey: serializer.fromJson<String?>(json['xpKey']),
      prescriptionId: serializer.fromJson<String?>(json['prescriptionId']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'note': serializer.toJson<String?>(note),
      'origin': serializer.toJson<String>(origin),
      'xpKey': serializer.toJson<String?>(xpKey),
      'prescriptionId': serializer.toJson<String?>(prescriptionId),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ElasticReplacement copyWith({
    String? id,
    DateTime? at,
    Value<String?> note = const Value.absent(),
    String? origin,
    Value<String?> xpKey = const Value.absent(),
    Value<String?> prescriptionId = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ElasticReplacement(
    id: id ?? this.id,
    at: at ?? this.at,
    note: note.present ? note.value : this.note,
    origin: origin ?? this.origin,
    xpKey: xpKey.present ? xpKey.value : this.xpKey,
    prescriptionId: prescriptionId.present
        ? prescriptionId.value
        : this.prescriptionId,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ElasticReplacement copyWithCompanion(ElasticReplacementsCompanion data) {
    return ElasticReplacement(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      note: data.note.present ? data.note.value : this.note,
      origin: data.origin.present ? data.origin.value : this.origin,
      xpKey: data.xpKey.present ? data.xpKey.value : this.xpKey,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ElasticReplacement(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('note: $note, ')
          ..write('origin: $origin, ')
          ..write('xpKey: $xpKey, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, at, note, origin, xpKey, prescriptionId, deletedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElasticReplacement &&
          other.id == this.id &&
          other.at == this.at &&
          other.note == this.note &&
          other.origin == this.origin &&
          other.xpKey == this.xpKey &&
          other.prescriptionId == this.prescriptionId &&
          other.deletedAt == this.deletedAt);
}

class ElasticReplacementsCompanion extends UpdateCompanion<ElasticReplacement> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String?> note;
  final Value<String> origin;
  final Value<String?> xpKey;
  final Value<String?> prescriptionId;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ElasticReplacementsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.note = const Value.absent(),
    this.origin = const Value.absent(),
    this.xpKey = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ElasticReplacementsCompanion.insert({
    required String id,
    required DateTime at,
    this.note = const Value.absent(),
    this.origin = const Value.absent(),
    this.xpKey = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at);
  static Insertable<ElasticReplacement> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? note,
    Expression<String>? origin,
    Expression<String>? xpKey,
    Expression<String>? prescriptionId,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (note != null) 'note': note,
      if (origin != null) 'origin': origin,
      if (xpKey != null) 'xp_key': xpKey,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ElasticReplacementsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String?>? note,
    Value<String>? origin,
    Value<String?>? xpKey,
    Value<String?>? prescriptionId,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ElasticReplacementsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      note: note ?? this.note,
      origin: origin ?? this.origin,
      xpKey: xpKey ?? this.xpKey,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (xpKey.present) {
      map['xp_key'] = Variable<String>(xpKey.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<String>(prescriptionId.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ElasticReplacementsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('note: $note, ')
          ..write('origin: $origin, ')
          ..write('xpKey: $xpKey, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeviceIncidentsTable extends DeviceIncidents
    with TableInfo<$DeviceIncidentsTable, DeviceIncident> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceIncidentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceKindMeta = const VerificationMeta(
    'deviceKind',
  );
  @override
  late final GeneratedColumn<String> deviceKind = GeneratedColumn<String>(
    'device_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, deviceKind, kind, at, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_incidents';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeviceIncident> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_kind')) {
      context.handle(
        _deviceKindMeta,
        deviceKind.isAcceptableOrUnknown(data['device_kind']!, _deviceKindMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceKindMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeviceIncident map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceIncident(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      deviceKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_kind'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $DeviceIncidentsTable createAlias(String alias) {
    return $DeviceIncidentsTable(attachedDatabase, alias);
  }
}

class DeviceIncident extends DataClass implements Insertable<DeviceIncident> {
  final String id;
  final String deviceKind;
  final String kind;
  final DateTime at;
  final String? note;
  const DeviceIncident({
    required this.id,
    required this.deviceKind,
    required this.kind,
    required this.at,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_kind'] = Variable<String>(deviceKind);
    map['kind'] = Variable<String>(kind);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  DeviceIncidentsCompanion toCompanion(bool nullToAbsent) {
    return DeviceIncidentsCompanion(
      id: Value(id),
      deviceKind: Value(deviceKind),
      kind: Value(kind),
      at: Value(at),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory DeviceIncident.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceIncident(
      id: serializer.fromJson<String>(json['id']),
      deviceKind: serializer.fromJson<String>(json['deviceKind']),
      kind: serializer.fromJson<String>(json['kind']),
      at: serializer.fromJson<DateTime>(json['at']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceKind': serializer.toJson<String>(deviceKind),
      'kind': serializer.toJson<String>(kind),
      'at': serializer.toJson<DateTime>(at),
      'note': serializer.toJson<String?>(note),
    };
  }

  DeviceIncident copyWith({
    String? id,
    String? deviceKind,
    String? kind,
    DateTime? at,
    Value<String?> note = const Value.absent(),
  }) => DeviceIncident(
    id: id ?? this.id,
    deviceKind: deviceKind ?? this.deviceKind,
    kind: kind ?? this.kind,
    at: at ?? this.at,
    note: note.present ? note.value : this.note,
  );
  DeviceIncident copyWithCompanion(DeviceIncidentsCompanion data) {
    return DeviceIncident(
      id: data.id.present ? data.id.value : this.id,
      deviceKind: data.deviceKind.present
          ? data.deviceKind.value
          : this.deviceKind,
      kind: data.kind.present ? data.kind.value : this.kind,
      at: data.at.present ? data.at.value : this.at,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceIncident(')
          ..write('id: $id, ')
          ..write('deviceKind: $deviceKind, ')
          ..write('kind: $kind, ')
          ..write('at: $at, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, deviceKind, kind, at, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceIncident &&
          other.id == this.id &&
          other.deviceKind == this.deviceKind &&
          other.kind == this.kind &&
          other.at == this.at &&
          other.note == this.note);
}

class DeviceIncidentsCompanion extends UpdateCompanion<DeviceIncident> {
  final Value<String> id;
  final Value<String> deviceKind;
  final Value<String> kind;
  final Value<DateTime> at;
  final Value<String?> note;
  final Value<int> rowid;
  const DeviceIncidentsCompanion({
    this.id = const Value.absent(),
    this.deviceKind = const Value.absent(),
    this.kind = const Value.absent(),
    this.at = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeviceIncidentsCompanion.insert({
    required String id,
    required String deviceKind,
    required String kind,
    required DateTime at,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       deviceKind = Value(deviceKind),
       kind = Value(kind),
       at = Value(at);
  static Insertable<DeviceIncident> custom({
    Expression<String>? id,
    Expression<String>? deviceKind,
    Expression<String>? kind,
    Expression<DateTime>? at,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceKind != null) 'device_kind': deviceKind,
      if (kind != null) 'kind': kind,
      if (at != null) 'at': at,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeviceIncidentsCompanion copyWith({
    Value<String>? id,
    Value<String>? deviceKind,
    Value<String>? kind,
    Value<DateTime>? at,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return DeviceIncidentsCompanion(
      id: id ?? this.id,
      deviceKind: deviceKind ?? this.deviceKind,
      kind: kind ?? this.kind,
      at: at ?? this.at,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deviceKind.present) {
      map['device_kind'] = Variable<String>(deviceKind.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceIncidentsCompanion(')
          ..write('id: $id, ')
          ..write('deviceKind: $deviceKind, ')
          ..write('kind: $kind, ')
          ..write('at: $at, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HygieneLogsTable extends HygieneLogs
    with TableInfo<$HygieneLogsTable, HygieneLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HygieneLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routineItemIdMeta = const VerificationMeta(
    'routineItemId',
  );
  @override
  late final GeneratedColumn<String> routineItemId = GeneratedColumn<String>(
    'routine_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    at,
    durationSeconds,
    routineItemId,
    method,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hygiene_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<HygieneLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('routine_item_id')) {
      context.handle(
        _routineItemIdMeta,
        routineItemId.isAcceptableOrUnknown(
          data['routine_item_id']!,
          _routineItemIdMeta,
        ),
      );
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HygieneLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HygieneLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      routineItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine_item_id'],
      ),
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $HygieneLogsTable createAlias(String alias) {
    return $HygieneLogsTable(attachedDatabase, alias);
  }
}

class HygieneLog extends DataClass implements Insertable<HygieneLog> {
  final String id;
  final String type;
  final DateTime at;
  final int? durationSeconds;
  final String? routineItemId;
  final String method;
  final DateTime? deletedAt;
  const HygieneLog({
    required this.id,
    required this.type,
    required this.at,
    this.durationSeconds,
    this.routineItemId,
    required this.method,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    if (!nullToAbsent || routineItemId != null) {
      map['routine_item_id'] = Variable<String>(routineItemId);
    }
    map['method'] = Variable<String>(method);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  HygieneLogsCompanion toCompanion(bool nullToAbsent) {
    return HygieneLogsCompanion(
      id: Value(id),
      type: Value(type),
      at: Value(at),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      routineItemId: routineItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineItemId),
      method: Value(method),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory HygieneLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HygieneLog(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      at: serializer.fromJson<DateTime>(json['at']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      routineItemId: serializer.fromJson<String?>(json['routineItemId']),
      method: serializer.fromJson<String>(json['method']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'at': serializer.toJson<DateTime>(at),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'routineItemId': serializer.toJson<String?>(routineItemId),
      'method': serializer.toJson<String>(method),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  HygieneLog copyWith({
    String? id,
    String? type,
    DateTime? at,
    Value<int?> durationSeconds = const Value.absent(),
    Value<String?> routineItemId = const Value.absent(),
    String? method,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => HygieneLog(
    id: id ?? this.id,
    type: type ?? this.type,
    at: at ?? this.at,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    routineItemId: routineItemId.present
        ? routineItemId.value
        : this.routineItemId,
    method: method ?? this.method,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  HygieneLog copyWithCompanion(HygieneLogsCompanion data) {
    return HygieneLog(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      at: data.at.present ? data.at.value : this.at,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      routineItemId: data.routineItemId.present
          ? data.routineItemId.value
          : this.routineItemId,
      method: data.method.present ? data.method.value : this.method,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HygieneLog(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('at: $at, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('routineItemId: $routineItemId, ')
          ..write('method: $method, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    at,
    durationSeconds,
    routineItemId,
    method,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HygieneLog &&
          other.id == this.id &&
          other.type == this.type &&
          other.at == this.at &&
          other.durationSeconds == this.durationSeconds &&
          other.routineItemId == this.routineItemId &&
          other.method == this.method &&
          other.deletedAt == this.deletedAt);
}

class HygieneLogsCompanion extends UpdateCompanion<HygieneLog> {
  final Value<String> id;
  final Value<String> type;
  final Value<DateTime> at;
  final Value<int?> durationSeconds;
  final Value<String?> routineItemId;
  final Value<String> method;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const HygieneLogsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.at = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.routineItemId = const Value.absent(),
    this.method = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HygieneLogsCompanion.insert({
    required String id,
    required String type,
    required DateTime at,
    this.durationSeconds = const Value.absent(),
    this.routineItemId = const Value.absent(),
    this.method = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       at = Value(at);
  static Insertable<HygieneLog> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<DateTime>? at,
    Expression<int>? durationSeconds,
    Expression<String>? routineItemId,
    Expression<String>? method,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (at != null) 'at': at,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (routineItemId != null) 'routine_item_id': routineItemId,
      if (method != null) 'method': method,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HygieneLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<DateTime>? at,
    Value<int?>? durationSeconds,
    Value<String?>? routineItemId,
    Value<String>? method,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return HygieneLogsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      at: at ?? this.at,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      routineItemId: routineItemId ?? this.routineItemId,
      method: method ?? this.method,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (routineItemId.present) {
      map['routine_item_id'] = Variable<String>(routineItemId.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HygieneLogsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('at: $at, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('routineItemId: $routineItemId, ')
          ..write('method: $method, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoutineItemsTable extends RoutineItems
    with TableInfo<$RoutineItemsTable, RoutineItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesOfDayMeta = const VerificationMeta(
    'minutesOfDay',
  );
  @override
  late final GeneratedColumn<int> minutesOfDay = GeneratedColumn<int>(
    'minutes_of_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daysMaskMeta = const VerificationMeta(
    'daysMask',
  );
  @override
  late final GeneratedColumn<int> daysMask = GeneratedColumn<int>(
    'days_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0x7F),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remindMeta = const VerificationMeta('remind');
  @override
  late final GeneratedColumn<bool> remind = GeneratedColumn<bool>(
    'remind',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('personal'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    title,
    minutesOfDay,
    daysMask,
    enabled,
    remind,
    origin,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('minutes_of_day')) {
      context.handle(
        _minutesOfDayMeta,
        minutesOfDay.isAcceptableOrUnknown(
          data['minutes_of_day']!,
          _minutesOfDayMeta,
        ),
      );
    }
    if (data.containsKey('days_mask')) {
      context.handle(
        _daysMaskMeta,
        daysMask.isAcceptableOrUnknown(data['days_mask']!, _daysMaskMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('remind')) {
      context.handle(
        _remindMeta,
        remind.isAcceptableOrUnknown(data['remind']!, _remindMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      minutesOfDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes_of_day'],
      ),
      daysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_mask'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      remind: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RoutineItemsTable createAlias(String alias) {
    return $RoutineItemsTable(attachedDatabase, alias);
  }
}

class RoutineItem extends DataClass implements Insertable<RoutineItem> {
  final String id;
  final String kind;
  final String title;
  final int? minutesOfDay;
  final int daysMask;
  final bool enabled;
  final bool remind;
  final String origin;
  final int sortOrder;
  final DateTime createdAt;
  const RoutineItem({
    required this.id,
    required this.kind,
    required this.title,
    this.minutesOfDay,
    required this.daysMask,
    required this.enabled,
    required this.remind,
    required this.origin,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || minutesOfDay != null) {
      map['minutes_of_day'] = Variable<int>(minutesOfDay);
    }
    map['days_mask'] = Variable<int>(daysMask);
    map['enabled'] = Variable<bool>(enabled);
    map['remind'] = Variable<bool>(remind);
    map['origin'] = Variable<String>(origin);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RoutineItemsCompanion toCompanion(bool nullToAbsent) {
    return RoutineItemsCompanion(
      id: Value(id),
      kind: Value(kind),
      title: Value(title),
      minutesOfDay: minutesOfDay == null && nullToAbsent
          ? const Value.absent()
          : Value(minutesOfDay),
      daysMask: Value(daysMask),
      enabled: Value(enabled),
      remind: Value(remind),
      origin: Value(origin),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory RoutineItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineItem(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      minutesOfDay: serializer.fromJson<int?>(json['minutesOfDay']),
      daysMask: serializer.fromJson<int>(json['daysMask']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      remind: serializer.fromJson<bool>(json['remind']),
      origin: serializer.fromJson<String>(json['origin']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'minutesOfDay': serializer.toJson<int?>(minutesOfDay),
      'daysMask': serializer.toJson<int>(daysMask),
      'enabled': serializer.toJson<bool>(enabled),
      'remind': serializer.toJson<bool>(remind),
      'origin': serializer.toJson<String>(origin),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RoutineItem copyWith({
    String? id,
    String? kind,
    String? title,
    Value<int?> minutesOfDay = const Value.absent(),
    int? daysMask,
    bool? enabled,
    bool? remind,
    String? origin,
    int? sortOrder,
    DateTime? createdAt,
  }) => RoutineItem(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    minutesOfDay: minutesOfDay.present ? minutesOfDay.value : this.minutesOfDay,
    daysMask: daysMask ?? this.daysMask,
    enabled: enabled ?? this.enabled,
    remind: remind ?? this.remind,
    origin: origin ?? this.origin,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  RoutineItem copyWithCompanion(RoutineItemsCompanion data) {
    return RoutineItem(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      minutesOfDay: data.minutesOfDay.present
          ? data.minutesOfDay.value
          : this.minutesOfDay,
      daysMask: data.daysMask.present ? data.daysMask.value : this.daysMask,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      remind: data.remind.present ? data.remind.value : this.remind,
      origin: data.origin.present ? data.origin.value : this.origin,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineItem(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('minutesOfDay: $minutesOfDay, ')
          ..write('daysMask: $daysMask, ')
          ..write('enabled: $enabled, ')
          ..write('remind: $remind, ')
          ..write('origin: $origin, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    title,
    minutesOfDay,
    daysMask,
    enabled,
    remind,
    origin,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineItem &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.minutesOfDay == this.minutesOfDay &&
          other.daysMask == this.daysMask &&
          other.enabled == this.enabled &&
          other.remind == this.remind &&
          other.origin == this.origin &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class RoutineItemsCompanion extends UpdateCompanion<RoutineItem> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> title;
  final Value<int?> minutesOfDay;
  final Value<int> daysMask;
  final Value<bool> enabled;
  final Value<bool> remind;
  final Value<String> origin;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RoutineItemsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.minutesOfDay = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    this.remind = const Value.absent(),
    this.origin = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutineItemsCompanion.insert({
    required String id,
    required String kind,
    required String title,
    this.minutesOfDay = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.enabled = const Value.absent(),
    this.remind = const Value.absent(),
    this.origin = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<RoutineItem> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<int>? minutesOfDay,
    Expression<int>? daysMask,
    Expression<bool>? enabled,
    Expression<bool>? remind,
    Expression<String>? origin,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (minutesOfDay != null) 'minutes_of_day': minutesOfDay,
      if (daysMask != null) 'days_mask': daysMask,
      if (enabled != null) 'enabled': enabled,
      if (remind != null) 'remind': remind,
      if (origin != null) 'origin': origin,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutineItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? title,
    Value<int?>? minutesOfDay,
    Value<int>? daysMask,
    Value<bool>? enabled,
    Value<bool>? remind,
    Value<String>? origin,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return RoutineItemsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      minutesOfDay: minutesOfDay ?? this.minutesOfDay,
      daysMask: daysMask ?? this.daysMask,
      enabled: enabled ?? this.enabled,
      remind: remind ?? this.remind,
      origin: origin ?? this.origin,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (minutesOfDay.present) {
      map['minutes_of_day'] = Variable<int>(minutesOfDay.value);
    }
    if (daysMask.present) {
      map['days_mask'] = Variable<int>(daysMask.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (remind.present) {
      map['remind'] = Variable<bool>(remind.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineItemsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('minutesOfDay: $minutesOfDay, ')
          ..write('daysMask: $daysMask, ')
          ..write('enabled: $enabled, ')
          ..write('remind: $remind, ')
          ..write('origin: $origin, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaskCompletionsTable extends TaskCompletions
    with TableInfo<$TaskCompletionsTable, TaskCompletion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskKeyMeta = const VerificationMeta(
    'taskKey',
  );
  @override
  late final GeneratedColumn<String> taskKey = GeneratedColumn<String>(
    'task_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<String> dayKey = GeneratedColumn<String>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _justificationMeta = const VerificationMeta(
    'justification',
  );
  @override
  late final GeneratedColumn<String> justification = GeneratedColumn<String>(
    'justification',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskKey,
    dayKey,
    status,
    justification,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskCompletion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_key')) {
      context.handle(
        _taskKeyMeta,
        taskKey.isAcceptableOrUnknown(data['task_key']!, _taskKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_taskKeyMeta);
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('justification')) {
      context.handle(
        _justificationMeta,
        justification.isAcceptableOrUnknown(
          data['justification']!,
          _justificationMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {taskKey, dayKey},
  ];
  @override
  TaskCompletion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskCompletion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_key'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_key'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      justification: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}justification'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $TaskCompletionsTable createAlias(String alias) {
    return $TaskCompletionsTable(attachedDatabase, alias);
  }
}

class TaskCompletion extends DataClass implements Insertable<TaskCompletion> {
  final String id;
  final String taskKey;
  final String dayKey;
  final String status;
  final String? justification;
  final DateTime completedAt;
  const TaskCompletion({
    required this.id,
    required this.taskKey,
    required this.dayKey,
    required this.status,
    this.justification,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_key'] = Variable<String>(taskKey);
    map['day_key'] = Variable<String>(dayKey);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || justification != null) {
      map['justification'] = Variable<String>(justification);
    }
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  TaskCompletionsCompanion toCompanion(bool nullToAbsent) {
    return TaskCompletionsCompanion(
      id: Value(id),
      taskKey: Value(taskKey),
      dayKey: Value(dayKey),
      status: Value(status),
      justification: justification == null && nullToAbsent
          ? const Value.absent()
          : Value(justification),
      completedAt: Value(completedAt),
    );
  }

  factory TaskCompletion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskCompletion(
      id: serializer.fromJson<String>(json['id']),
      taskKey: serializer.fromJson<String>(json['taskKey']),
      dayKey: serializer.fromJson<String>(json['dayKey']),
      status: serializer.fromJson<String>(json['status']),
      justification: serializer.fromJson<String?>(json['justification']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskKey': serializer.toJson<String>(taskKey),
      'dayKey': serializer.toJson<String>(dayKey),
      'status': serializer.toJson<String>(status),
      'justification': serializer.toJson<String?>(justification),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  TaskCompletion copyWith({
    String? id,
    String? taskKey,
    String? dayKey,
    String? status,
    Value<String?> justification = const Value.absent(),
    DateTime? completedAt,
  }) => TaskCompletion(
    id: id ?? this.id,
    taskKey: taskKey ?? this.taskKey,
    dayKey: dayKey ?? this.dayKey,
    status: status ?? this.status,
    justification: justification.present
        ? justification.value
        : this.justification,
    completedAt: completedAt ?? this.completedAt,
  );
  TaskCompletion copyWithCompanion(TaskCompletionsCompanion data) {
    return TaskCompletion(
      id: data.id.present ? data.id.value : this.id,
      taskKey: data.taskKey.present ? data.taskKey.value : this.taskKey,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      status: data.status.present ? data.status.value : this.status,
      justification: data.justification.present
          ? data.justification.value
          : this.justification,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskCompletion(')
          ..write('id: $id, ')
          ..write('taskKey: $taskKey, ')
          ..write('dayKey: $dayKey, ')
          ..write('status: $status, ')
          ..write('justification: $justification, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, taskKey, dayKey, status, justification, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskCompletion &&
          other.id == this.id &&
          other.taskKey == this.taskKey &&
          other.dayKey == this.dayKey &&
          other.status == this.status &&
          other.justification == this.justification &&
          other.completedAt == this.completedAt);
}

class TaskCompletionsCompanion extends UpdateCompanion<TaskCompletion> {
  final Value<String> id;
  final Value<String> taskKey;
  final Value<String> dayKey;
  final Value<String> status;
  final Value<String?> justification;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const TaskCompletionsCompanion({
    this.id = const Value.absent(),
    this.taskKey = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.status = const Value.absent(),
    this.justification = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaskCompletionsCompanion.insert({
    required String id,
    required String taskKey,
    required String dayKey,
    required String status,
    this.justification = const Value.absent(),
    required DateTime completedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       taskKey = Value(taskKey),
       dayKey = Value(dayKey),
       status = Value(status),
       completedAt = Value(completedAt);
  static Insertable<TaskCompletion> custom({
    Expression<String>? id,
    Expression<String>? taskKey,
    Expression<String>? dayKey,
    Expression<String>? status,
    Expression<String>? justification,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskKey != null) 'task_key': taskKey,
      if (dayKey != null) 'day_key': dayKey,
      if (status != null) 'status': status,
      if (justification != null) 'justification': justification,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaskCompletionsCompanion copyWith({
    Value<String>? id,
    Value<String>? taskKey,
    Value<String>? dayKey,
    Value<String>? status,
    Value<String?>? justification,
    Value<DateTime>? completedAt,
    Value<int>? rowid,
  }) {
    return TaskCompletionsCompanion(
      id: id ?? this.id,
      taskKey: taskKey ?? this.taskKey,
      dayKey: dayKey ?? this.dayKey,
      status: status ?? this.status,
      justification: justification ?? this.justification,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskKey.present) {
      map['task_key'] = Variable<String>(taskKey.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<String>(dayKey.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (justification.present) {
      map['justification'] = Variable<String>(justification.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskCompletionsCompanion(')
          ..write('id: $id, ')
          ..write('taskKey: $taskKey, ')
          ..write('dayKey: $dayKey, ')
          ..write('status: $status, ')
          ..write('justification: $justification, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlignerCyclesTable extends AlignerCycles
    with TableInfo<$AlignerCyclesTable, AlignerCycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlignerCyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
    'total',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedChangeDateMeta = const VerificationMeta(
    'plannedChangeDate',
  );
  @override
  late final GeneratedColumn<DateTime> plannedChangeDate =
      GeneratedColumn<DateTime>(
        'planned_change_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _confirmedChangeAtMeta = const VerificationMeta(
    'confirmedChangeAt',
  );
  @override
  late final GeneratedColumn<DateTime> confirmedChangeAt =
      GeneratedColumn<DateTime>(
        'confirmed_change_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    number,
    total,
    startDate,
    plannedChangeDate,
    confirmedChangeAt,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aligner_cycles';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlignerCycle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('planned_change_date')) {
      context.handle(
        _plannedChangeDateMeta,
        plannedChangeDate.isAcceptableOrUnknown(
          data['planned_change_date']!,
          _plannedChangeDateMeta,
        ),
      );
    }
    if (data.containsKey('confirmed_change_at')) {
      context.handle(
        _confirmedChangeAtMeta,
        confirmedChangeAt.isAcceptableOrUnknown(
          data['confirmed_change_at']!,
          _confirmedChangeAtMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlignerCycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlignerCycle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      plannedChangeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}planned_change_date'],
      ),
      confirmedChangeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}confirmed_change_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $AlignerCyclesTable createAlias(String alias) {
    return $AlignerCyclesTable(attachedDatabase, alias);
  }
}

class AlignerCycle extends DataClass implements Insertable<AlignerCycle> {
  final String id;
  final int number;
  final int? total;
  final DateTime startDate;
  final DateTime? plannedChangeDate;
  final DateTime? confirmedChangeAt;
  final String? note;
  const AlignerCycle({
    required this.id,
    required this.number,
    this.total,
    required this.startDate,
    this.plannedChangeDate,
    this.confirmedChangeAt,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['number'] = Variable<int>(number);
    if (!nullToAbsent || total != null) {
      map['total'] = Variable<int>(total);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || plannedChangeDate != null) {
      map['planned_change_date'] = Variable<DateTime>(plannedChangeDate);
    }
    if (!nullToAbsent || confirmedChangeAt != null) {
      map['confirmed_change_at'] = Variable<DateTime>(confirmedChangeAt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  AlignerCyclesCompanion toCompanion(bool nullToAbsent) {
    return AlignerCyclesCompanion(
      id: Value(id),
      number: Value(number),
      total: total == null && nullToAbsent
          ? const Value.absent()
          : Value(total),
      startDate: Value(startDate),
      plannedChangeDate: plannedChangeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedChangeDate),
      confirmedChangeAt: confirmedChangeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedChangeAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory AlignerCycle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlignerCycle(
      id: serializer.fromJson<String>(json['id']),
      number: serializer.fromJson<int>(json['number']),
      total: serializer.fromJson<int?>(json['total']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      plannedChangeDate: serializer.fromJson<DateTime?>(
        json['plannedChangeDate'],
      ),
      confirmedChangeAt: serializer.fromJson<DateTime?>(
        json['confirmedChangeAt'],
      ),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'number': serializer.toJson<int>(number),
      'total': serializer.toJson<int?>(total),
      'startDate': serializer.toJson<DateTime>(startDate),
      'plannedChangeDate': serializer.toJson<DateTime?>(plannedChangeDate),
      'confirmedChangeAt': serializer.toJson<DateTime?>(confirmedChangeAt),
      'note': serializer.toJson<String?>(note),
    };
  }

  AlignerCycle copyWith({
    String? id,
    int? number,
    Value<int?> total = const Value.absent(),
    DateTime? startDate,
    Value<DateTime?> plannedChangeDate = const Value.absent(),
    Value<DateTime?> confirmedChangeAt = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => AlignerCycle(
    id: id ?? this.id,
    number: number ?? this.number,
    total: total.present ? total.value : this.total,
    startDate: startDate ?? this.startDate,
    plannedChangeDate: plannedChangeDate.present
        ? plannedChangeDate.value
        : this.plannedChangeDate,
    confirmedChangeAt: confirmedChangeAt.present
        ? confirmedChangeAt.value
        : this.confirmedChangeAt,
    note: note.present ? note.value : this.note,
  );
  AlignerCycle copyWithCompanion(AlignerCyclesCompanion data) {
    return AlignerCycle(
      id: data.id.present ? data.id.value : this.id,
      number: data.number.present ? data.number.value : this.number,
      total: data.total.present ? data.total.value : this.total,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      plannedChangeDate: data.plannedChangeDate.present
          ? data.plannedChangeDate.value
          : this.plannedChangeDate,
      confirmedChangeAt: data.confirmedChangeAt.present
          ? data.confirmedChangeAt.value
          : this.confirmedChangeAt,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlignerCycle(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('total: $total, ')
          ..write('startDate: $startDate, ')
          ..write('plannedChangeDate: $plannedChangeDate, ')
          ..write('confirmedChangeAt: $confirmedChangeAt, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    number,
    total,
    startDate,
    plannedChangeDate,
    confirmedChangeAt,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlignerCycle &&
          other.id == this.id &&
          other.number == this.number &&
          other.total == this.total &&
          other.startDate == this.startDate &&
          other.plannedChangeDate == this.plannedChangeDate &&
          other.confirmedChangeAt == this.confirmedChangeAt &&
          other.note == this.note);
}

class AlignerCyclesCompanion extends UpdateCompanion<AlignerCycle> {
  final Value<String> id;
  final Value<int> number;
  final Value<int?> total;
  final Value<DateTime> startDate;
  final Value<DateTime?> plannedChangeDate;
  final Value<DateTime?> confirmedChangeAt;
  final Value<String?> note;
  final Value<int> rowid;
  const AlignerCyclesCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.total = const Value.absent(),
    this.startDate = const Value.absent(),
    this.plannedChangeDate = const Value.absent(),
    this.confirmedChangeAt = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlignerCyclesCompanion.insert({
    required String id,
    required int number,
    this.total = const Value.absent(),
    required DateTime startDate,
    this.plannedChangeDate = const Value.absent(),
    this.confirmedChangeAt = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       number = Value(number),
       startDate = Value(startDate);
  static Insertable<AlignerCycle> custom({
    Expression<String>? id,
    Expression<int>? number,
    Expression<int>? total,
    Expression<DateTime>? startDate,
    Expression<DateTime>? plannedChangeDate,
    Expression<DateTime>? confirmedChangeAt,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (total != null) 'total': total,
      if (startDate != null) 'start_date': startDate,
      if (plannedChangeDate != null) 'planned_change_date': plannedChangeDate,
      if (confirmedChangeAt != null) 'confirmed_change_at': confirmedChangeAt,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlignerCyclesCompanion copyWith({
    Value<String>? id,
    Value<int>? number,
    Value<int?>? total,
    Value<DateTime>? startDate,
    Value<DateTime?>? plannedChangeDate,
    Value<DateTime?>? confirmedChangeAt,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return AlignerCyclesCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      total: total ?? this.total,
      startDate: startDate ?? this.startDate,
      plannedChangeDate: plannedChangeDate ?? this.plannedChangeDate,
      confirmedChangeAt: confirmedChangeAt ?? this.confirmedChangeAt,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (plannedChangeDate.present) {
      map['planned_change_date'] = Variable<DateTime>(plannedChangeDate.value);
    }
    if (confirmedChangeAt.present) {
      map['confirmed_change_at'] = Variable<DateTime>(confirmedChangeAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlignerCyclesCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('total: $total, ')
          ..write('startDate: $startDate, ')
          ..write('plannedChangeDate: $plannedChangeDate, ')
          ..write('confirmedChangeAt: $confirmedChangeAt, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstructionsTable extends Instructions
    with TableInfo<$InstructionsTable, Instruction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstructionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesIdMeta = const VerificationMeta(
    'seriesId',
  );
  @override
  late final GeneratedColumn<String> seriesId = GeneratedColumn<String>(
    'series_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('new'),
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appointmentIdMeta = const VerificationMeta(
    'appointmentId',
  );
  @override
  late final GeneratedColumn<String> appointmentId = GeneratedColumn<String>(
    'appointment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supersededAtMeta = const VerificationMeta(
    'supersededAt',
  );
  @override
  late final GeneratedColumn<DateTime> supersededAt = GeneratedColumn<DateTime>(
    'superseded_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    seriesId,
    version,
    title,
    body,
    category,
    priority,
    startDate,
    endDate,
    frequency,
    status,
    authorName,
    source,
    appointmentId,
    createdAt,
    readAt,
    supersededAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instructions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Instruction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('series_id')) {
      context.handle(
        _seriesIdMeta,
        seriesId.isAcceptableOrUnknown(data['series_id']!, _seriesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('appointment_id')) {
      context.handle(
        _appointmentIdMeta,
        appointmentId.isAcceptableOrUnknown(
          data['appointment_id']!,
          _appointmentIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    }
    if (data.containsKey('superseded_at')) {
      context.handle(
        _supersededAtMeta,
        supersededAt.isAcceptableOrUnknown(
          data['superseded_at']!,
          _supersededAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Instruction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Instruction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      seriesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}series_id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      appointmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}appointment_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      ),
      supersededAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}superseded_at'],
      ),
    );
  }

  @override
  $InstructionsTable createAlias(String alias) {
    return $InstructionsTable(attachedDatabase, alias);
  }
}

class Instruction extends DataClass implements Insertable<Instruction> {
  final String id;
  final String seriesId;
  final int version;
  final String title;
  final String body;
  final String category;
  final int priority;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? frequency;
  final String status;
  final String? authorName;
  final String source;
  final String? appointmentId;
  final DateTime createdAt;
  final DateTime? readAt;
  final DateTime? supersededAt;
  const Instruction({
    required this.id,
    required this.seriesId,
    required this.version,
    required this.title,
    required this.body,
    required this.category,
    required this.priority,
    this.startDate,
    this.endDate,
    this.frequency,
    required this.status,
    this.authorName,
    required this.source,
    this.appointmentId,
    required this.createdAt,
    this.readAt,
    this.supersededAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['series_id'] = Variable<String>(seriesId);
    map['version'] = Variable<int>(version);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['category'] = Variable<String>(category);
    map['priority'] = Variable<int>(priority);
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    if (!nullToAbsent || frequency != null) {
      map['frequency'] = Variable<String>(frequency);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || authorName != null) {
      map['author_name'] = Variable<String>(authorName);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || appointmentId != null) {
      map['appointment_id'] = Variable<String>(appointmentId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<DateTime>(readAt);
    }
    if (!nullToAbsent || supersededAt != null) {
      map['superseded_at'] = Variable<DateTime>(supersededAt);
    }
    return map;
  }

  InstructionsCompanion toCompanion(bool nullToAbsent) {
    return InstructionsCompanion(
      id: Value(id),
      seriesId: Value(seriesId),
      version: Value(version),
      title: Value(title),
      body: Value(body),
      category: Value(category),
      priority: Value(priority),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      frequency: frequency == null && nullToAbsent
          ? const Value.absent()
          : Value(frequency),
      status: Value(status),
      authorName: authorName == null && nullToAbsent
          ? const Value.absent()
          : Value(authorName),
      source: Value(source),
      appointmentId: appointmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(appointmentId),
      createdAt: Value(createdAt),
      readAt: readAt == null && nullToAbsent
          ? const Value.absent()
          : Value(readAt),
      supersededAt: supersededAt == null && nullToAbsent
          ? const Value.absent()
          : Value(supersededAt),
    );
  }

  factory Instruction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Instruction(
      id: serializer.fromJson<String>(json['id']),
      seriesId: serializer.fromJson<String>(json['seriesId']),
      version: serializer.fromJson<int>(json['version']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      category: serializer.fromJson<String>(json['category']),
      priority: serializer.fromJson<int>(json['priority']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      frequency: serializer.fromJson<String?>(json['frequency']),
      status: serializer.fromJson<String>(json['status']),
      authorName: serializer.fromJson<String?>(json['authorName']),
      source: serializer.fromJson<String>(json['source']),
      appointmentId: serializer.fromJson<String?>(json['appointmentId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
      supersededAt: serializer.fromJson<DateTime?>(json['supersededAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'seriesId': serializer.toJson<String>(seriesId),
      'version': serializer.toJson<int>(version),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'category': serializer.toJson<String>(category),
      'priority': serializer.toJson<int>(priority),
      'startDate': serializer.toJson<DateTime?>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'frequency': serializer.toJson<String?>(frequency),
      'status': serializer.toJson<String>(status),
      'authorName': serializer.toJson<String?>(authorName),
      'source': serializer.toJson<String>(source),
      'appointmentId': serializer.toJson<String?>(appointmentId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'readAt': serializer.toJson<DateTime?>(readAt),
      'supersededAt': serializer.toJson<DateTime?>(supersededAt),
    };
  }

  Instruction copyWith({
    String? id,
    String? seriesId,
    int? version,
    String? title,
    String? body,
    String? category,
    int? priority,
    Value<DateTime?> startDate = const Value.absent(),
    Value<DateTime?> endDate = const Value.absent(),
    Value<String?> frequency = const Value.absent(),
    String? status,
    Value<String?> authorName = const Value.absent(),
    String? source,
    Value<String?> appointmentId = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> readAt = const Value.absent(),
    Value<DateTime?> supersededAt = const Value.absent(),
  }) => Instruction(
    id: id ?? this.id,
    seriesId: seriesId ?? this.seriesId,
    version: version ?? this.version,
    title: title ?? this.title,
    body: body ?? this.body,
    category: category ?? this.category,
    priority: priority ?? this.priority,
    startDate: startDate.present ? startDate.value : this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    frequency: frequency.present ? frequency.value : this.frequency,
    status: status ?? this.status,
    authorName: authorName.present ? authorName.value : this.authorName,
    source: source ?? this.source,
    appointmentId: appointmentId.present
        ? appointmentId.value
        : this.appointmentId,
    createdAt: createdAt ?? this.createdAt,
    readAt: readAt.present ? readAt.value : this.readAt,
    supersededAt: supersededAt.present ? supersededAt.value : this.supersededAt,
  );
  Instruction copyWithCompanion(InstructionsCompanion data) {
    return Instruction(
      id: data.id.present ? data.id.value : this.id,
      seriesId: data.seriesId.present ? data.seriesId.value : this.seriesId,
      version: data.version.present ? data.version.value : this.version,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      category: data.category.present ? data.category.value : this.category,
      priority: data.priority.present ? data.priority.value : this.priority,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      status: data.status.present ? data.status.value : this.status,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      source: data.source.present ? data.source.value : this.source,
      appointmentId: data.appointmentId.present
          ? data.appointmentId.value
          : this.appointmentId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
      supersededAt: data.supersededAt.present
          ? data.supersededAt.value
          : this.supersededAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Instruction(')
          ..write('id: $id, ')
          ..write('seriesId: $seriesId, ')
          ..write('version: $version, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('frequency: $frequency, ')
          ..write('status: $status, ')
          ..write('authorName: $authorName, ')
          ..write('source: $source, ')
          ..write('appointmentId: $appointmentId, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt, ')
          ..write('supersededAt: $supersededAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    seriesId,
    version,
    title,
    body,
    category,
    priority,
    startDate,
    endDate,
    frequency,
    status,
    authorName,
    source,
    appointmentId,
    createdAt,
    readAt,
    supersededAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Instruction &&
          other.id == this.id &&
          other.seriesId == this.seriesId &&
          other.version == this.version &&
          other.title == this.title &&
          other.body == this.body &&
          other.category == this.category &&
          other.priority == this.priority &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.frequency == this.frequency &&
          other.status == this.status &&
          other.authorName == this.authorName &&
          other.source == this.source &&
          other.appointmentId == this.appointmentId &&
          other.createdAt == this.createdAt &&
          other.readAt == this.readAt &&
          other.supersededAt == this.supersededAt);
}

class InstructionsCompanion extends UpdateCompanion<Instruction> {
  final Value<String> id;
  final Value<String> seriesId;
  final Value<int> version;
  final Value<String> title;
  final Value<String> body;
  final Value<String> category;
  final Value<int> priority;
  final Value<DateTime?> startDate;
  final Value<DateTime?> endDate;
  final Value<String?> frequency;
  final Value<String> status;
  final Value<String?> authorName;
  final Value<String> source;
  final Value<String?> appointmentId;
  final Value<DateTime> createdAt;
  final Value<DateTime?> readAt;
  final Value<DateTime?> supersededAt;
  final Value<int> rowid;
  const InstructionsCompanion({
    this.id = const Value.absent(),
    this.seriesId = const Value.absent(),
    this.version = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.category = const Value.absent(),
    this.priority = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.frequency = const Value.absent(),
    this.status = const Value.absent(),
    this.authorName = const Value.absent(),
    this.source = const Value.absent(),
    this.appointmentId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.readAt = const Value.absent(),
    this.supersededAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstructionsCompanion.insert({
    required String id,
    required String seriesId,
    this.version = const Value.absent(),
    required String title,
    required String body,
    required String category,
    this.priority = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.frequency = const Value.absent(),
    this.status = const Value.absent(),
    this.authorName = const Value.absent(),
    required String source,
    this.appointmentId = const Value.absent(),
    required DateTime createdAt,
    this.readAt = const Value.absent(),
    this.supersededAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       seriesId = Value(seriesId),
       title = Value(title),
       body = Value(body),
       category = Value(category),
       source = Value(source),
       createdAt = Value(createdAt);
  static Insertable<Instruction> custom({
    Expression<String>? id,
    Expression<String>? seriesId,
    Expression<int>? version,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? category,
    Expression<int>? priority,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? frequency,
    Expression<String>? status,
    Expression<String>? authorName,
    Expression<String>? source,
    Expression<String>? appointmentId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? readAt,
    Expression<DateTime>? supersededAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (seriesId != null) 'series_id': seriesId,
      if (version != null) 'version': version,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (category != null) 'category': category,
      if (priority != null) 'priority': priority,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (frequency != null) 'frequency': frequency,
      if (status != null) 'status': status,
      if (authorName != null) 'author_name': authorName,
      if (source != null) 'source': source,
      if (appointmentId != null) 'appointment_id': appointmentId,
      if (createdAt != null) 'created_at': createdAt,
      if (readAt != null) 'read_at': readAt,
      if (supersededAt != null) 'superseded_at': supersededAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstructionsCompanion copyWith({
    Value<String>? id,
    Value<String>? seriesId,
    Value<int>? version,
    Value<String>? title,
    Value<String>? body,
    Value<String>? category,
    Value<int>? priority,
    Value<DateTime?>? startDate,
    Value<DateTime?>? endDate,
    Value<String?>? frequency,
    Value<String>? status,
    Value<String?>? authorName,
    Value<String>? source,
    Value<String?>? appointmentId,
    Value<DateTime>? createdAt,
    Value<DateTime?>? readAt,
    Value<DateTime?>? supersededAt,
    Value<int>? rowid,
  }) {
    return InstructionsCompanion(
      id: id ?? this.id,
      seriesId: seriesId ?? this.seriesId,
      version: version ?? this.version,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      frequency: frequency ?? this.frequency,
      status: status ?? this.status,
      authorName: authorName ?? this.authorName,
      source: source ?? this.source,
      appointmentId: appointmentId ?? this.appointmentId,
      createdAt: createdAt ?? this.createdAt,
      readAt: readAt ?? this.readAt,
      supersededAt: supersededAt ?? this.supersededAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (seriesId.present) {
      map['series_id'] = Variable<String>(seriesId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (appointmentId.present) {
      map['appointment_id'] = Variable<String>(appointmentId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (supersededAt.present) {
      map['superseded_at'] = Variable<DateTime>(supersededAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstructionsCompanion(')
          ..write('id: $id, ')
          ..write('seriesId: $seriesId, ')
          ..write('version: $version, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('frequency: $frequency, ')
          ..write('status: $status, ')
          ..write('authorName: $authorName, ')
          ..write('source: $source, ')
          ..write('appointmentId: $appointmentId, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt, ')
          ..write('supersededAt: $supersededAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstructionAttachmentsTable extends InstructionAttachments
    with TableInfo<$InstructionAttachmentsTable, InstructionAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstructionAttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instructionIdMeta = const VerificationMeta(
    'instructionId',
  );
  @override
  late final GeneratedColumn<String> instructionId = GeneratedColumn<String>(
    'instruction_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES instructions (id)',
    ),
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instructionId,
    filePath,
    mimeType,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instruction_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstructionAttachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('instruction_id')) {
      context.handle(
        _instructionIdMeta,
        instructionId.isAcceptableOrUnknown(
          data['instruction_id']!,
          _instructionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instructionIdMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstructionAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstructionAttachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      instructionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instruction_id'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InstructionAttachmentsTable createAlias(String alias) {
    return $InstructionAttachmentsTable(attachedDatabase, alias);
  }
}

class InstructionAttachment extends DataClass
    implements Insertable<InstructionAttachment> {
  final String id;
  final String instructionId;
  final String filePath;
  final String mimeType;
  final DateTime createdAt;
  const InstructionAttachment({
    required this.id,
    required this.instructionId,
    required this.filePath,
    required this.mimeType,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['instruction_id'] = Variable<String>(instructionId);
    map['file_path'] = Variable<String>(filePath);
    map['mime_type'] = Variable<String>(mimeType);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InstructionAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return InstructionAttachmentsCompanion(
      id: Value(id),
      instructionId: Value(instructionId),
      filePath: Value(filePath),
      mimeType: Value(mimeType),
      createdAt: Value(createdAt),
    );
  }

  factory InstructionAttachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstructionAttachment(
      id: serializer.fromJson<String>(json['id']),
      instructionId: serializer.fromJson<String>(json['instructionId']),
      filePath: serializer.fromJson<String>(json['filePath']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'instructionId': serializer.toJson<String>(instructionId),
      'filePath': serializer.toJson<String>(filePath),
      'mimeType': serializer.toJson<String>(mimeType),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InstructionAttachment copyWith({
    String? id,
    String? instructionId,
    String? filePath,
    String? mimeType,
    DateTime? createdAt,
  }) => InstructionAttachment(
    id: id ?? this.id,
    instructionId: instructionId ?? this.instructionId,
    filePath: filePath ?? this.filePath,
    mimeType: mimeType ?? this.mimeType,
    createdAt: createdAt ?? this.createdAt,
  );
  InstructionAttachment copyWithCompanion(
    InstructionAttachmentsCompanion data,
  ) {
    return InstructionAttachment(
      id: data.id.present ? data.id.value : this.id,
      instructionId: data.instructionId.present
          ? data.instructionId.value
          : this.instructionId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstructionAttachment(')
          ..write('id: $id, ')
          ..write('instructionId: $instructionId, ')
          ..write('filePath: $filePath, ')
          ..write('mimeType: $mimeType, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, instructionId, filePath, mimeType, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstructionAttachment &&
          other.id == this.id &&
          other.instructionId == this.instructionId &&
          other.filePath == this.filePath &&
          other.mimeType == this.mimeType &&
          other.createdAt == this.createdAt);
}

class InstructionAttachmentsCompanion
    extends UpdateCompanion<InstructionAttachment> {
  final Value<String> id;
  final Value<String> instructionId;
  final Value<String> filePath;
  final Value<String> mimeType;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InstructionAttachmentsCompanion({
    this.id = const Value.absent(),
    this.instructionId = const Value.absent(),
    this.filePath = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstructionAttachmentsCompanion.insert({
    required String id,
    required String instructionId,
    required String filePath,
    required String mimeType,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       instructionId = Value(instructionId),
       filePath = Value(filePath),
       mimeType = Value(mimeType),
       createdAt = Value(createdAt);
  static Insertable<InstructionAttachment> custom({
    Expression<String>? id,
    Expression<String>? instructionId,
    Expression<String>? filePath,
    Expression<String>? mimeType,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instructionId != null) 'instruction_id': instructionId,
      if (filePath != null) 'file_path': filePath,
      if (mimeType != null) 'mime_type': mimeType,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstructionAttachmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? instructionId,
    Value<String>? filePath,
    Value<String>? mimeType,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InstructionAttachmentsCompanion(
      id: id ?? this.id,
      instructionId: instructionId ?? this.instructionId,
      filePath: filePath ?? this.filePath,
      mimeType: mimeType ?? this.mimeType,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (instructionId.present) {
      map['instruction_id'] = Variable<String>(instructionId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstructionAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('instructionId: $instructionId, ')
          ..write('filePath: $filePath, ')
          ..write('mimeType: $mimeType, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstructionTemplatesTable extends InstructionTemplates
    with TableInfo<$InstructionTemplatesTable, InstructionTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstructionTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, body, category, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instruction_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstructionTemplate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstructionTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstructionTemplate(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InstructionTemplatesTable createAlias(String alias) {
    return $InstructionTemplatesTable(attachedDatabase, alias);
  }
}

class InstructionTemplate extends DataClass
    implements Insertable<InstructionTemplate> {
  final String id;
  final String title;
  final String body;
  final String category;
  final DateTime createdAt;
  const InstructionTemplate({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['category'] = Variable<String>(category);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InstructionTemplatesCompanion toCompanion(bool nullToAbsent) {
    return InstructionTemplatesCompanion(
      id: Value(id),
      title: Value(title),
      body: Value(body),
      category: Value(category),
      createdAt: Value(createdAt),
    );
  }

  factory InstructionTemplate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstructionTemplate(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      category: serializer.fromJson<String>(json['category']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'category': serializer.toJson<String>(category),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InstructionTemplate copyWith({
    String? id,
    String? title,
    String? body,
    String? category,
    DateTime? createdAt,
  }) => InstructionTemplate(
    id: id ?? this.id,
    title: title ?? this.title,
    body: body ?? this.body,
    category: category ?? this.category,
    createdAt: createdAt ?? this.createdAt,
  );
  InstructionTemplate copyWithCompanion(InstructionTemplatesCompanion data) {
    return InstructionTemplate(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      category: data.category.present ? data.category.value : this.category,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstructionTemplate(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, body, category, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstructionTemplate &&
          other.id == this.id &&
          other.title == this.title &&
          other.body == this.body &&
          other.category == this.category &&
          other.createdAt == this.createdAt);
}

class InstructionTemplatesCompanion
    extends UpdateCompanion<InstructionTemplate> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> body;
  final Value<String> category;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InstructionTemplatesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstructionTemplatesCompanion.insert({
    required String id,
    required String title,
    required String body,
    required String category,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       body = Value(body),
       category = Value(category),
       createdAt = Value(createdAt);
  static Insertable<InstructionTemplate> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? category,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (category != null) 'category': category,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstructionTemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? body,
    Value<String>? category,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InstructionTemplatesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstructionTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppointmentsTable extends Appointments
    with TableInfo<$AppointmentsTable, Appointment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppointmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _professionalMeta = const VerificationMeta(
    'professional',
  );
  @override
  late final GeneratedColumn<String> professional = GeneratedColumn<String>(
    'professional',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clinicMeta = const VerificationMeta('clinic');
  @override
  late final GeneratedColumn<String> clinic = GeneratedColumn<String>(
    'clinic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('scheduled'),
  );
  static const VerificationMeta _confirmedByClinicMeta = const VerificationMeta(
    'confirmedByClinic',
  );
  @override
  late final GeneratedColumn<bool> confirmedByClinic = GeneratedColumn<bool>(
    'confirmed_by_clinic',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("confirmed_by_clinic" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderOffsetsMeta = const VerificationMeta(
    'reminderOffsets',
  );
  @override
  late final GeneratedColumn<String> reminderOffsets = GeneratedColumn<String>(
    'reminder_offsets',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1440,120'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    startAt,
    durationMinutes,
    professional,
    clinic,
    address,
    notes,
    status,
    confirmedByClinic,
    reminderOffsets,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'appointments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Appointment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('professional')) {
      context.handle(
        _professionalMeta,
        professional.isAcceptableOrUnknown(
          data['professional']!,
          _professionalMeta,
        ),
      );
    }
    if (data.containsKey('clinic')) {
      context.handle(
        _clinicMeta,
        clinic.isAcceptableOrUnknown(data['clinic']!, _clinicMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('confirmed_by_clinic')) {
      context.handle(
        _confirmedByClinicMeta,
        confirmedByClinic.isAcceptableOrUnknown(
          data['confirmed_by_clinic']!,
          _confirmedByClinicMeta,
        ),
      );
    }
    if (data.containsKey('reminder_offsets')) {
      context.handle(
        _reminderOffsetsMeta,
        reminderOffsets.isAcceptableOrUnknown(
          data['reminder_offsets']!,
          _reminderOffsetsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Appointment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Appointment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      professional: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}professional'],
      ),
      clinic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      confirmedByClinic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}confirmed_by_clinic'],
      )!,
      reminderOffsets: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_offsets'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppointmentsTable createAlias(String alias) {
    return $AppointmentsTable(attachedDatabase, alias);
  }
}

class Appointment extends DataClass implements Insertable<Appointment> {
  final String id;
  final String type;
  final DateTime startAt;
  final int durationMinutes;
  final String? professional;
  final String? clinic;
  final String? address;
  final String? notes;
  final String status;
  final bool confirmedByClinic;
  final String reminderOffsets;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Appointment({
    required this.id,
    required this.type,
    required this.startAt,
    required this.durationMinutes,
    this.professional,
    this.clinic,
    this.address,
    this.notes,
    required this.status,
    required this.confirmedByClinic,
    required this.reminderOffsets,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['start_at'] = Variable<DateTime>(startAt);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    if (!nullToAbsent || professional != null) {
      map['professional'] = Variable<String>(professional);
    }
    if (!nullToAbsent || clinic != null) {
      map['clinic'] = Variable<String>(clinic);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['status'] = Variable<String>(status);
    map['confirmed_by_clinic'] = Variable<bool>(confirmedByClinic);
    map['reminder_offsets'] = Variable<String>(reminderOffsets);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppointmentsCompanion toCompanion(bool nullToAbsent) {
    return AppointmentsCompanion(
      id: Value(id),
      type: Value(type),
      startAt: Value(startAt),
      durationMinutes: Value(durationMinutes),
      professional: professional == null && nullToAbsent
          ? const Value.absent()
          : Value(professional),
      clinic: clinic == null && nullToAbsent
          ? const Value.absent()
          : Value(clinic),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      status: Value(status),
      confirmedByClinic: Value(confirmedByClinic),
      reminderOffsets: Value(reminderOffsets),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Appointment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Appointment(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      professional: serializer.fromJson<String?>(json['professional']),
      clinic: serializer.fromJson<String?>(json['clinic']),
      address: serializer.fromJson<String?>(json['address']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: serializer.fromJson<String>(json['status']),
      confirmedByClinic: serializer.fromJson<bool>(json['confirmedByClinic']),
      reminderOffsets: serializer.fromJson<String>(json['reminderOffsets']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'startAt': serializer.toJson<DateTime>(startAt),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'professional': serializer.toJson<String?>(professional),
      'clinic': serializer.toJson<String?>(clinic),
      'address': serializer.toJson<String?>(address),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(status),
      'confirmedByClinic': serializer.toJson<bool>(confirmedByClinic),
      'reminderOffsets': serializer.toJson<String>(reminderOffsets),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Appointment copyWith({
    String? id,
    String? type,
    DateTime? startAt,
    int? durationMinutes,
    Value<String?> professional = const Value.absent(),
    Value<String?> clinic = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    String? status,
    bool? confirmedByClinic,
    String? reminderOffsets,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Appointment(
    id: id ?? this.id,
    type: type ?? this.type,
    startAt: startAt ?? this.startAt,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    professional: professional.present ? professional.value : this.professional,
    clinic: clinic.present ? clinic.value : this.clinic,
    address: address.present ? address.value : this.address,
    notes: notes.present ? notes.value : this.notes,
    status: status ?? this.status,
    confirmedByClinic: confirmedByClinic ?? this.confirmedByClinic,
    reminderOffsets: reminderOffsets ?? this.reminderOffsets,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Appointment copyWithCompanion(AppointmentsCompanion data) {
    return Appointment(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      professional: data.professional.present
          ? data.professional.value
          : this.professional,
      clinic: data.clinic.present ? data.clinic.value : this.clinic,
      address: data.address.present ? data.address.value : this.address,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
      confirmedByClinic: data.confirmedByClinic.present
          ? data.confirmedByClinic.value
          : this.confirmedByClinic,
      reminderOffsets: data.reminderOffsets.present
          ? data.reminderOffsets.value
          : this.reminderOffsets,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Appointment(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('startAt: $startAt, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('professional: $professional, ')
          ..write('clinic: $clinic, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('confirmedByClinic: $confirmedByClinic, ')
          ..write('reminderOffsets: $reminderOffsets, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    startAt,
    durationMinutes,
    professional,
    clinic,
    address,
    notes,
    status,
    confirmedByClinic,
    reminderOffsets,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Appointment &&
          other.id == this.id &&
          other.type == this.type &&
          other.startAt == this.startAt &&
          other.durationMinutes == this.durationMinutes &&
          other.professional == this.professional &&
          other.clinic == this.clinic &&
          other.address == this.address &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.confirmedByClinic == this.confirmedByClinic &&
          other.reminderOffsets == this.reminderOffsets &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AppointmentsCompanion extends UpdateCompanion<Appointment> {
  final Value<String> id;
  final Value<String> type;
  final Value<DateTime> startAt;
  final Value<int> durationMinutes;
  final Value<String?> professional;
  final Value<String?> clinic;
  final Value<String?> address;
  final Value<String?> notes;
  final Value<String> status;
  final Value<bool> confirmedByClinic;
  final Value<String> reminderOffsets;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppointmentsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.startAt = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.professional = const Value.absent(),
    this.clinic = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.confirmedByClinic = const Value.absent(),
    this.reminderOffsets = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppointmentsCompanion.insert({
    required String id,
    required String type,
    required DateTime startAt,
    this.durationMinutes = const Value.absent(),
    this.professional = const Value.absent(),
    this.clinic = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.confirmedByClinic = const Value.absent(),
    this.reminderOffsets = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       startAt = Value(startAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Appointment> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<DateTime>? startAt,
    Expression<int>? durationMinutes,
    Expression<String>? professional,
    Expression<String>? clinic,
    Expression<String>? address,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<bool>? confirmedByClinic,
    Expression<String>? reminderOffsets,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (startAt != null) 'start_at': startAt,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (professional != null) 'professional': professional,
      if (clinic != null) 'clinic': clinic,
      if (address != null) 'address': address,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (confirmedByClinic != null) 'confirmed_by_clinic': confirmedByClinic,
      if (reminderOffsets != null) 'reminder_offsets': reminderOffsets,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppointmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<DateTime>? startAt,
    Value<int>? durationMinutes,
    Value<String?>? professional,
    Value<String?>? clinic,
    Value<String?>? address,
    Value<String?>? notes,
    Value<String>? status,
    Value<bool>? confirmedByClinic,
    Value<String>? reminderOffsets,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppointmentsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      startAt: startAt ?? this.startAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      professional: professional ?? this.professional,
      clinic: clinic ?? this.clinic,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      confirmedByClinic: confirmedByClinic ?? this.confirmedByClinic,
      reminderOffsets: reminderOffsets ?? this.reminderOffsets,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (professional.present) {
      map['professional'] = Variable<String>(professional.value);
    }
    if (clinic.present) {
      map['clinic'] = Variable<String>(clinic.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (confirmedByClinic.present) {
      map['confirmed_by_clinic'] = Variable<bool>(confirmedByClinic.value);
    }
    if (reminderOffsets.present) {
      map['reminder_offsets'] = Variable<String>(reminderOffsets.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppointmentsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('startAt: $startAt, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('professional: $professional, ')
          ..write('clinic: $clinic, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('confirmedByClinic: $confirmedByClinic, ')
          ..write('reminderOffsets: $reminderOffsets, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppointmentHistoryTable extends AppointmentHistory
    with TableInfo<$AppointmentHistoryTable, AppointmentHistoryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppointmentHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appointmentIdMeta = const VerificationMeta(
    'appointmentId',
  );
  @override
  late final GeneratedColumn<String> appointmentId = GeneratedColumn<String>(
    'appointment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES appointments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _changeMeta = const VerificationMeta('change');
  @override
  late final GeneratedColumn<String> change = GeneratedColumn<String>(
    'change',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _previousStartAtMeta = const VerificationMeta(
    'previousStartAt',
  );
  @override
  late final GeneratedColumn<DateTime> previousStartAt =
      GeneratedColumn<DateTime>(
        'previous_start_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    appointmentId,
    change,
    previousStartAt,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'appointment_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppointmentHistoryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('appointment_id')) {
      context.handle(
        _appointmentIdMeta,
        appointmentId.isAcceptableOrUnknown(
          data['appointment_id']!,
          _appointmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_appointmentIdMeta);
    }
    if (data.containsKey('change')) {
      context.handle(
        _changeMeta,
        change.isAcceptableOrUnknown(data['change']!, _changeMeta),
      );
    } else if (isInserting) {
      context.missing(_changeMeta);
    }
    if (data.containsKey('previous_start_at')) {
      context.handle(
        _previousStartAtMeta,
        previousStartAt.isAcceptableOrUnknown(
          data['previous_start_at']!,
          _previousStartAtMeta,
        ),
      );
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppointmentHistoryEntry map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppointmentHistoryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      appointmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}appointment_id'],
      )!,
      change: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change'],
      )!,
      previousStartAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}previous_start_at'],
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $AppointmentHistoryTable createAlias(String alias) {
    return $AppointmentHistoryTable(attachedDatabase, alias);
  }
}

class AppointmentHistoryEntry extends DataClass
    implements Insertable<AppointmentHistoryEntry> {
  final String id;
  final String appointmentId;
  final String change;
  final DateTime? previousStartAt;
  final DateTime at;
  const AppointmentHistoryEntry({
    required this.id,
    required this.appointmentId,
    required this.change,
    this.previousStartAt,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['appointment_id'] = Variable<String>(appointmentId);
    map['change'] = Variable<String>(change);
    if (!nullToAbsent || previousStartAt != null) {
      map['previous_start_at'] = Variable<DateTime>(previousStartAt);
    }
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  AppointmentHistoryCompanion toCompanion(bool nullToAbsent) {
    return AppointmentHistoryCompanion(
      id: Value(id),
      appointmentId: Value(appointmentId),
      change: Value(change),
      previousStartAt: previousStartAt == null && nullToAbsent
          ? const Value.absent()
          : Value(previousStartAt),
      at: Value(at),
    );
  }

  factory AppointmentHistoryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppointmentHistoryEntry(
      id: serializer.fromJson<String>(json['id']),
      appointmentId: serializer.fromJson<String>(json['appointmentId']),
      change: serializer.fromJson<String>(json['change']),
      previousStartAt: serializer.fromJson<DateTime?>(json['previousStartAt']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'appointmentId': serializer.toJson<String>(appointmentId),
      'change': serializer.toJson<String>(change),
      'previousStartAt': serializer.toJson<DateTime?>(previousStartAt),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  AppointmentHistoryEntry copyWith({
    String? id,
    String? appointmentId,
    String? change,
    Value<DateTime?> previousStartAt = const Value.absent(),
    DateTime? at,
  }) => AppointmentHistoryEntry(
    id: id ?? this.id,
    appointmentId: appointmentId ?? this.appointmentId,
    change: change ?? this.change,
    previousStartAt: previousStartAt.present
        ? previousStartAt.value
        : this.previousStartAt,
    at: at ?? this.at,
  );
  AppointmentHistoryEntry copyWithCompanion(AppointmentHistoryCompanion data) {
    return AppointmentHistoryEntry(
      id: data.id.present ? data.id.value : this.id,
      appointmentId: data.appointmentId.present
          ? data.appointmentId.value
          : this.appointmentId,
      change: data.change.present ? data.change.value : this.change,
      previousStartAt: data.previousStartAt.present
          ? data.previousStartAt.value
          : this.previousStartAt,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppointmentHistoryEntry(')
          ..write('id: $id, ')
          ..write('appointmentId: $appointmentId, ')
          ..write('change: $change, ')
          ..write('previousStartAt: $previousStartAt, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, appointmentId, change, previousStartAt, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppointmentHistoryEntry &&
          other.id == this.id &&
          other.appointmentId == this.appointmentId &&
          other.change == this.change &&
          other.previousStartAt == this.previousStartAt &&
          other.at == this.at);
}

class AppointmentHistoryCompanion
    extends UpdateCompanion<AppointmentHistoryEntry> {
  final Value<String> id;
  final Value<String> appointmentId;
  final Value<String> change;
  final Value<DateTime?> previousStartAt;
  final Value<DateTime> at;
  final Value<int> rowid;
  const AppointmentHistoryCompanion({
    this.id = const Value.absent(),
    this.appointmentId = const Value.absent(),
    this.change = const Value.absent(),
    this.previousStartAt = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppointmentHistoryCompanion.insert({
    required String id,
    required String appointmentId,
    required String change,
    this.previousStartAt = const Value.absent(),
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       appointmentId = Value(appointmentId),
       change = Value(change),
       at = Value(at);
  static Insertable<AppointmentHistoryEntry> custom({
    Expression<String>? id,
    Expression<String>? appointmentId,
    Expression<String>? change,
    Expression<DateTime>? previousStartAt,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (appointmentId != null) 'appointment_id': appointmentId,
      if (change != null) 'change': change,
      if (previousStartAt != null) 'previous_start_at': previousStartAt,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppointmentHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? appointmentId,
    Value<String>? change,
    Value<DateTime?>? previousStartAt,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return AppointmentHistoryCompanion(
      id: id ?? this.id,
      appointmentId: appointmentId ?? this.appointmentId,
      change: change ?? this.change,
      previousStartAt: previousStartAt ?? this.previousStartAt,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (appointmentId.present) {
      map['appointment_id'] = Variable<String>(appointmentId.value);
    }
    if (change.present) {
      map['change'] = Variable<String>(change.value);
    }
    if (previousStartAt.present) {
      map['previous_start_at'] = Variable<DateTime>(previousStartAt.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppointmentHistoryCompanion(')
          ..write('id: $id, ')
          ..write('appointmentId: $appointmentId, ')
          ..write('change: $change, ')
          ..write('previousStartAt: $previousStartAt, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiscomfortLogsTable extends DiscomfortLogs
    with TableInfo<$DiscomfortLogsTable, DiscomfortLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiscomfortLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    false,
    check: () => ComparableExpr(intensity).isBetweenValues(0, 10),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _regionsMeta = const VerificationMeta(
    'regions',
  );
  @override
  late final GeneratedColumn<String> regions = GeneratedColumn<String>(
    'regions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _symptomsMeta = const VerificationMeta(
    'symptoms',
  );
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
    'symptoms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    intensity,
    regions,
    symptoms,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'discomfort_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiscomfortLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    } else if (isInserting) {
      context.missing(_intensityMeta);
    }
    if (data.containsKey('regions')) {
      context.handle(
        _regionsMeta,
        regions.isAcceptableOrUnknown(data['regions']!, _regionsMeta),
      );
    }
    if (data.containsKey('symptoms')) {
      context.handle(
        _symptomsMeta,
        symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiscomfortLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiscomfortLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      )!,
      regions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}regions'],
      )!,
      symptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DiscomfortLogsTable createAlias(String alias) {
    return $DiscomfortLogsTable(attachedDatabase, alias);
  }
}

class DiscomfortLog extends DataClass implements Insertable<DiscomfortLog> {
  final String id;
  final DateTime at;
  final int intensity;
  final String regions;
  final String symptoms;
  final String? notes;
  final DateTime createdAt;
  const DiscomfortLog({
    required this.id,
    required this.at,
    required this.intensity,
    required this.regions,
    required this.symptoms,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    map['intensity'] = Variable<int>(intensity);
    map['regions'] = Variable<String>(regions);
    map['symptoms'] = Variable<String>(symptoms);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DiscomfortLogsCompanion toCompanion(bool nullToAbsent) {
    return DiscomfortLogsCompanion(
      id: Value(id),
      at: Value(at),
      intensity: Value(intensity),
      regions: Value(regions),
      symptoms: Value(symptoms),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory DiscomfortLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiscomfortLog(
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      intensity: serializer.fromJson<int>(json['intensity']),
      regions: serializer.fromJson<String>(json['regions']),
      symptoms: serializer.fromJson<String>(json['symptoms']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'intensity': serializer.toJson<int>(intensity),
      'regions': serializer.toJson<String>(regions),
      'symptoms': serializer.toJson<String>(symptoms),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DiscomfortLog copyWith({
    String? id,
    DateTime? at,
    int? intensity,
    String? regions,
    String? symptoms,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => DiscomfortLog(
    id: id ?? this.id,
    at: at ?? this.at,
    intensity: intensity ?? this.intensity,
    regions: regions ?? this.regions,
    symptoms: symptoms ?? this.symptoms,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  DiscomfortLog copyWithCompanion(DiscomfortLogsCompanion data) {
    return DiscomfortLog(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      regions: data.regions.present ? data.regions.value : this.regions,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiscomfortLog(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('intensity: $intensity, ')
          ..write('regions: $regions, ')
          ..write('symptoms: $symptoms, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, at, intensity, regions, symptoms, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiscomfortLog &&
          other.id == this.id &&
          other.at == this.at &&
          other.intensity == this.intensity &&
          other.regions == this.regions &&
          other.symptoms == this.symptoms &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class DiscomfortLogsCompanion extends UpdateCompanion<DiscomfortLog> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<int> intensity;
  final Value<String> regions;
  final Value<String> symptoms;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const DiscomfortLogsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.intensity = const Value.absent(),
    this.regions = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiscomfortLogsCompanion.insert({
    required String id,
    required DateTime at,
    required int intensity,
    this.regions = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       intensity = Value(intensity),
       createdAt = Value(createdAt);
  static Insertable<DiscomfortLog> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<int>? intensity,
    Expression<String>? regions,
    Expression<String>? symptoms,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (intensity != null) 'intensity': intensity,
      if (regions != null) 'regions': regions,
      if (symptoms != null) 'symptoms': symptoms,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiscomfortLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<int>? intensity,
    Value<String>? regions,
    Value<String>? symptoms,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return DiscomfortLogsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      intensity: intensity ?? this.intensity,
      regions: regions ?? this.regions,
      symptoms: symptoms ?? this.symptoms,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (regions.present) {
      map['regions'] = Variable<String>(regions.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiscomfortLogsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('intensity: $intensity, ')
          ..write('regions: $regions, ')
          ..write('symptoms: $symptoms, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiscomfortAttachmentsTable extends DiscomfortAttachments
    with TableInfo<$DiscomfortAttachmentsTable, DiscomfortAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiscomfortAttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<String> logId = GeneratedColumn<String>(
    'log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES discomfort_logs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, logId, filePath, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'discomfort_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiscomfortAttachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('log_id')) {
      context.handle(
        _logIdMeta,
        logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta),
      );
    } else if (isInserting) {
      context.missing(_logIdMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiscomfortAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiscomfortAttachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      logId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_id'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DiscomfortAttachmentsTable createAlias(String alias) {
    return $DiscomfortAttachmentsTable(attachedDatabase, alias);
  }
}

class DiscomfortAttachment extends DataClass
    implements Insertable<DiscomfortAttachment> {
  final String id;
  final String logId;
  final String filePath;
  final DateTime createdAt;
  const DiscomfortAttachment({
    required this.id,
    required this.logId,
    required this.filePath,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['log_id'] = Variable<String>(logId);
    map['file_path'] = Variable<String>(filePath);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DiscomfortAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return DiscomfortAttachmentsCompanion(
      id: Value(id),
      logId: Value(logId),
      filePath: Value(filePath),
      createdAt: Value(createdAt),
    );
  }

  factory DiscomfortAttachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiscomfortAttachment(
      id: serializer.fromJson<String>(json['id']),
      logId: serializer.fromJson<String>(json['logId']),
      filePath: serializer.fromJson<String>(json['filePath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'logId': serializer.toJson<String>(logId),
      'filePath': serializer.toJson<String>(filePath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DiscomfortAttachment copyWith({
    String? id,
    String? logId,
    String? filePath,
    DateTime? createdAt,
  }) => DiscomfortAttachment(
    id: id ?? this.id,
    logId: logId ?? this.logId,
    filePath: filePath ?? this.filePath,
    createdAt: createdAt ?? this.createdAt,
  );
  DiscomfortAttachment copyWithCompanion(DiscomfortAttachmentsCompanion data) {
    return DiscomfortAttachment(
      id: data.id.present ? data.id.value : this.id,
      logId: data.logId.present ? data.logId.value : this.logId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiscomfortAttachment(')
          ..write('id: $id, ')
          ..write('logId: $logId, ')
          ..write('filePath: $filePath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, logId, filePath, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiscomfortAttachment &&
          other.id == this.id &&
          other.logId == this.logId &&
          other.filePath == this.filePath &&
          other.createdAt == this.createdAt);
}

class DiscomfortAttachmentsCompanion
    extends UpdateCompanion<DiscomfortAttachment> {
  final Value<String> id;
  final Value<String> logId;
  final Value<String> filePath;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const DiscomfortAttachmentsCompanion({
    this.id = const Value.absent(),
    this.logId = const Value.absent(),
    this.filePath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiscomfortAttachmentsCompanion.insert({
    required String id,
    required String logId,
    required String filePath,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       logId = Value(logId),
       filePath = Value(filePath),
       createdAt = Value(createdAt);
  static Insertable<DiscomfortAttachment> custom({
    Expression<String>? id,
    Expression<String>? logId,
    Expression<String>? filePath,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (logId != null) 'log_id': logId,
      if (filePath != null) 'file_path': filePath,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiscomfortAttachmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? logId,
    Value<String>? filePath,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return DiscomfortAttachmentsCompanion(
      id: id ?? this.id,
      logId: logId ?? this.logId,
      filePath: filePath ?? this.filePath,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (logId.present) {
      map['log_id'] = Variable<String>(logId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiscomfortAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('logId: $logId, ')
          ..write('filePath: $filePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgressPhotosTable extends ProgressPhotos
    with TableInfo<$ProgressPhotosTable, ProgressPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgressPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _angleMeta = const VerificationMeta('angle');
  @override
  late final GeneratedColumn<String> angle = GeneratedColumn<String>(
    'angle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stageIdMeta = const VerificationMeta(
    'stageId',
  );
  @override
  late final GeneratedColumn<String> stageId = GeneratedColumn<String>(
    'stage_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    takenAt,
    angle,
    filePath,
    stageId,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('angle')) {
      context.handle(
        _angleMeta,
        angle.isAcceptableOrUnknown(data['angle']!, _angleMeta),
      );
    } else if (isInserting) {
      context.missing(_angleMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('stage_id')) {
      context.handle(
        _stageIdMeta,
        stageId.isAcceptableOrUnknown(data['stage_id']!, _stageIdMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgressPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      angle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}angle'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      stageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProgressPhotosTable createAlias(String alias) {
    return $ProgressPhotosTable(attachedDatabase, alias);
  }
}

class ProgressPhoto extends DataClass implements Insertable<ProgressPhoto> {
  final String id;
  final DateTime takenAt;
  final String angle;
  final String filePath;
  final String? stageId;
  final String? note;
  final DateTime createdAt;
  const ProgressPhoto({
    required this.id,
    required this.takenAt,
    required this.angle,
    required this.filePath,
    this.stageId,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['angle'] = Variable<String>(angle);
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || stageId != null) {
      map['stage_id'] = Variable<String>(stageId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProgressPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProgressPhotosCompanion(
      id: Value(id),
      takenAt: Value(takenAt),
      angle: Value(angle),
      filePath: Value(filePath),
      stageId: stageId == null && nullToAbsent
          ? const Value.absent()
          : Value(stageId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory ProgressPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressPhoto(
      id: serializer.fromJson<String>(json['id']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      angle: serializer.fromJson<String>(json['angle']),
      filePath: serializer.fromJson<String>(json['filePath']),
      stageId: serializer.fromJson<String?>(json['stageId']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'angle': serializer.toJson<String>(angle),
      'filePath': serializer.toJson<String>(filePath),
      'stageId': serializer.toJson<String?>(stageId),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProgressPhoto copyWith({
    String? id,
    DateTime? takenAt,
    String? angle,
    String? filePath,
    Value<String?> stageId = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => ProgressPhoto(
    id: id ?? this.id,
    takenAt: takenAt ?? this.takenAt,
    angle: angle ?? this.angle,
    filePath: filePath ?? this.filePath,
    stageId: stageId.present ? stageId.value : this.stageId,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  ProgressPhoto copyWithCompanion(ProgressPhotosCompanion data) {
    return ProgressPhoto(
      id: data.id.present ? data.id.value : this.id,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      angle: data.angle.present ? data.angle.value : this.angle,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      stageId: data.stageId.present ? data.stageId.value : this.stageId,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhoto(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('angle: $angle, ')
          ..write('filePath: $filePath, ')
          ..write('stageId: $stageId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, takenAt, angle, filePath, stageId, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressPhoto &&
          other.id == this.id &&
          other.takenAt == this.takenAt &&
          other.angle == this.angle &&
          other.filePath == this.filePath &&
          other.stageId == this.stageId &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class ProgressPhotosCompanion extends UpdateCompanion<ProgressPhoto> {
  final Value<String> id;
  final Value<DateTime> takenAt;
  final Value<String> angle;
  final Value<String> filePath;
  final Value<String?> stageId;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ProgressPhotosCompanion({
    this.id = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.angle = const Value.absent(),
    this.filePath = const Value.absent(),
    this.stageId = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgressPhotosCompanion.insert({
    required String id,
    required DateTime takenAt,
    required String angle,
    required String filePath,
    this.stageId = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       takenAt = Value(takenAt),
       angle = Value(angle),
       filePath = Value(filePath),
       createdAt = Value(createdAt);
  static Insertable<ProgressPhoto> custom({
    Expression<String>? id,
    Expression<DateTime>? takenAt,
    Expression<String>? angle,
    Expression<String>? filePath,
    Expression<String>? stageId,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (takenAt != null) 'taken_at': takenAt,
      if (angle != null) 'angle': angle,
      if (filePath != null) 'file_path': filePath,
      if (stageId != null) 'stage_id': stageId,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgressPhotosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? takenAt,
    Value<String>? angle,
    Value<String>? filePath,
    Value<String?>? stageId,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ProgressPhotosCompanion(
      id: id ?? this.id,
      takenAt: takenAt ?? this.takenAt,
      angle: angle ?? this.angle,
      filePath: filePath ?? this.filePath,
      stageId: stageId ?? this.stageId,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (angle.present) {
      map['angle'] = Variable<String>(angle.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (stageId.present) {
      map['stage_id'] = Variable<String>(stageId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotosCompanion(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('angle: $angle, ')
          ..write('filePath: $filePath, ')
          ..write('stageId: $stageId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreatmentStagesTable extends TreatmentStages
    with TableInfo<$TreatmentStagesTable, TreatmentStage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreatmentStagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isMilestoneMeta = const VerificationMeta(
    'isMilestone',
  );
  @override
  late final GeneratedColumn<bool> isMilestone = GeneratedColumn<bool>(
    'is_milestone',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_milestone" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _estimateMeta = const VerificationMeta(
    'estimate',
  );
  @override
  late final GeneratedColumn<String> estimate = GeneratedColumn<String>(
    'estimate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('template'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    sortOrder,
    startedAt,
    completedAt,
    notes,
    isMilestone,
    estimate,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treatment_stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreatmentStage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_milestone')) {
      context.handle(
        _isMilestoneMeta,
        isMilestone.isAcceptableOrUnknown(
          data['is_milestone']!,
          _isMilestoneMeta,
        ),
      );
    }
    if (data.containsKey('estimate')) {
      context.handle(
        _estimateMeta,
        estimate.isAcceptableOrUnknown(data['estimate']!, _estimateMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreatmentStage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreatmentStage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isMilestone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_milestone'],
      )!,
      estimate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimate'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $TreatmentStagesTable createAlias(String alias) {
    return $TreatmentStagesTable(attachedDatabase, alias);
  }
}

class TreatmentStage extends DataClass implements Insertable<TreatmentStage> {
  final String id;
  final String name;
  final int sortOrder;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final String? notes;
  final bool isMilestone;
  final String? estimate;
  final String source;
  const TreatmentStage({
    required this.id,
    required this.name,
    required this.sortOrder,
    this.startedAt,
    this.completedAt,
    this.notes,
    required this.isMilestone,
    this.estimate,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_milestone'] = Variable<bool>(isMilestone);
    if (!nullToAbsent || estimate != null) {
      map['estimate'] = Variable<String>(estimate);
    }
    map['source'] = Variable<String>(source);
    return map;
  }

  TreatmentStagesCompanion toCompanion(bool nullToAbsent) {
    return TreatmentStagesCompanion(
      id: Value(id),
      name: Value(name),
      sortOrder: Value(sortOrder),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isMilestone: Value(isMilestone),
      estimate: estimate == null && nullToAbsent
          ? const Value.absent()
          : Value(estimate),
      source: Value(source),
    );
  }

  factory TreatmentStage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreatmentStage(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      isMilestone: serializer.fromJson<bool>(json['isMilestone']),
      estimate: serializer.fromJson<String?>(json['estimate']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'notes': serializer.toJson<String?>(notes),
      'isMilestone': serializer.toJson<bool>(isMilestone),
      'estimate': serializer.toJson<String?>(estimate),
      'source': serializer.toJson<String>(source),
    };
  }

  TreatmentStage copyWith({
    String? id,
    String? name,
    int? sortOrder,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isMilestone,
    Value<String?> estimate = const Value.absent(),
    String? source,
  }) => TreatmentStage(
    id: id ?? this.id,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    notes: notes.present ? notes.value : this.notes,
    isMilestone: isMilestone ?? this.isMilestone,
    estimate: estimate.present ? estimate.value : this.estimate,
    source: source ?? this.source,
  );
  TreatmentStage copyWithCompanion(TreatmentStagesCompanion data) {
    return TreatmentStage(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      isMilestone: data.isMilestone.present
          ? data.isMilestone.value
          : this.isMilestone,
      estimate: data.estimate.present ? data.estimate.value : this.estimate,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentStage(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('notes: $notes, ')
          ..write('isMilestone: $isMilestone, ')
          ..write('estimate: $estimate, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    sortOrder,
    startedAt,
    completedAt,
    notes,
    isMilestone,
    estimate,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreatmentStage &&
          other.id == this.id &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.notes == this.notes &&
          other.isMilestone == this.isMilestone &&
          other.estimate == this.estimate &&
          other.source == this.source);
}

class TreatmentStagesCompanion extends UpdateCompanion<TreatmentStage> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> completedAt;
  final Value<String?> notes;
  final Value<bool> isMilestone;
  final Value<String?> estimate;
  final Value<String> source;
  final Value<int> rowid;
  const TreatmentStagesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.isMilestone = const Value.absent(),
    this.estimate = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreatmentStagesCompanion.insert({
    required String id,
    required String name,
    required int sortOrder,
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.isMilestone = const Value.absent(),
    this.estimate = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sortOrder = Value(sortOrder);
  static Insertable<TreatmentStage> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? notes,
    Expression<bool>? isMilestone,
    Expression<String>? estimate,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (notes != null) 'notes': notes,
      if (isMilestone != null) 'is_milestone': isMilestone,
      if (estimate != null) 'estimate': estimate,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreatmentStagesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? completedAt,
    Value<String?>? notes,
    Value<bool>? isMilestone,
    Value<String?>? estimate,
    Value<String>? source,
    Value<int>? rowid,
  }) {
    return TreatmentStagesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
      isMilestone: isMilestone ?? this.isMilestone,
      estimate: estimate ?? this.estimate,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isMilestone.present) {
      map['is_milestone'] = Variable<bool>(isMilestone.value);
    }
    if (estimate.present) {
      map['estimate'] = Variable<String>(estimate.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentStagesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('notes: $notes, ')
          ..write('isMilestone: $isMilestone, ')
          ..write('estimate: $estimate, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $XpTransactionsTable extends XpTransactions
    with TableInfo<$XpTransactionsTable, XpTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $XpTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idempotencyKey,
    amount,
    reason,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'xp_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<XpTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  XpTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return XpTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $XpTransactionsTable createAlias(String alias) {
    return $XpTransactionsTable(attachedDatabase, alias);
  }
}

class XpTransaction extends DataClass implements Insertable<XpTransaction> {
  final String id;
  final String idempotencyKey;
  final int amount;
  final String reason;
  final DateTime at;
  const XpTransaction({
    required this.id,
    required this.idempotencyKey,
    required this.amount,
    required this.reason,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['amount'] = Variable<int>(amount);
    map['reason'] = Variable<String>(reason);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  XpTransactionsCompanion toCompanion(bool nullToAbsent) {
    return XpTransactionsCompanion(
      id: Value(id),
      idempotencyKey: Value(idempotencyKey),
      amount: Value(amount),
      reason: Value(reason),
      at: Value(at),
    );
  }

  factory XpTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return XpTransaction(
      id: serializer.fromJson<String>(json['id']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      amount: serializer.fromJson<int>(json['amount']),
      reason: serializer.fromJson<String>(json['reason']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'amount': serializer.toJson<int>(amount),
      'reason': serializer.toJson<String>(reason),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  XpTransaction copyWith({
    String? id,
    String? idempotencyKey,
    int? amount,
    String? reason,
    DateTime? at,
  }) => XpTransaction(
    id: id ?? this.id,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    amount: amount ?? this.amount,
    reason: reason ?? this.reason,
    at: at ?? this.at,
  );
  XpTransaction copyWithCompanion(XpTransactionsCompanion data) {
    return XpTransaction(
      id: data.id.present ? data.id.value : this.id,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      amount: data.amount.present ? data.amount.value : this.amount,
      reason: data.reason.present ? data.reason.value : this.reason,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('XpTransaction(')
          ..write('id: $id, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('amount: $amount, ')
          ..write('reason: $reason, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, idempotencyKey, amount, reason, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is XpTransaction &&
          other.id == this.id &&
          other.idempotencyKey == this.idempotencyKey &&
          other.amount == this.amount &&
          other.reason == this.reason &&
          other.at == this.at);
}

class XpTransactionsCompanion extends UpdateCompanion<XpTransaction> {
  final Value<String> id;
  final Value<String> idempotencyKey;
  final Value<int> amount;
  final Value<String> reason;
  final Value<DateTime> at;
  final Value<int> rowid;
  const XpTransactionsCompanion({
    this.id = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.amount = const Value.absent(),
    this.reason = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  XpTransactionsCompanion.insert({
    required String id,
    required String idempotencyKey,
    required int amount,
    required String reason,
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idempotencyKey = Value(idempotencyKey),
       amount = Value(amount),
       reason = Value(reason),
       at = Value(at);
  static Insertable<XpTransaction> custom({
    Expression<String>? id,
    Expression<String>? idempotencyKey,
    Expression<int>? amount,
    Expression<String>? reason,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (amount != null) 'amount': amount,
      if (reason != null) 'reason': reason,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  XpTransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? idempotencyKey,
    Value<int>? amount,
    Value<String>? reason,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return XpTransactionsCompanion(
      id: id ?? this.id,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      amount: amount ?? this.amount,
      reason: reason ?? this.reason,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('XpTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('amount: $amount, ')
          ..write('reason: $reason, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserAchievementsTable extends UserAchievements
    with TableInfo<$UserAchievementsTable, UserAchievement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserAchievementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _achievementIdMeta = const VerificationMeta(
    'achievementId',
  );
  @override
  late final GeneratedColumn<String> achievementId = GeneratedColumn<String>(
    'achievement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seenMeta = const VerificationMeta('seen');
  @override
  late final GeneratedColumn<bool> seen = GeneratedColumn<bool>(
    'seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [achievementId, unlockedAt, seen];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserAchievement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('achievement_id')) {
      context.handle(
        _achievementIdMeta,
        achievementId.isAcceptableOrUnknown(
          data['achievement_id']!,
          _achievementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievementIdMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    if (data.containsKey('seen')) {
      context.handle(
        _seenMeta,
        seen.isAcceptableOrUnknown(data['seen']!, _seenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {achievementId};
  @override
  UserAchievement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserAchievement(
      achievementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievement_id'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      )!,
      seen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}seen'],
      )!,
    );
  }

  @override
  $UserAchievementsTable createAlias(String alias) {
    return $UserAchievementsTable(attachedDatabase, alias);
  }
}

class UserAchievement extends DataClass implements Insertable<UserAchievement> {
  final String achievementId;
  final DateTime unlockedAt;
  final bool seen;
  const UserAchievement({
    required this.achievementId,
    required this.unlockedAt,
    required this.seen,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['achievement_id'] = Variable<String>(achievementId);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    map['seen'] = Variable<bool>(seen);
    return map;
  }

  UserAchievementsCompanion toCompanion(bool nullToAbsent) {
    return UserAchievementsCompanion(
      achievementId: Value(achievementId),
      unlockedAt: Value(unlockedAt),
      seen: Value(seen),
    );
  }

  factory UserAchievement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserAchievement(
      achievementId: serializer.fromJson<String>(json['achievementId']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
      seen: serializer.fromJson<bool>(json['seen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'achievementId': serializer.toJson<String>(achievementId),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
      'seen': serializer.toJson<bool>(seen),
    };
  }

  UserAchievement copyWith({
    String? achievementId,
    DateTime? unlockedAt,
    bool? seen,
  }) => UserAchievement(
    achievementId: achievementId ?? this.achievementId,
    unlockedAt: unlockedAt ?? this.unlockedAt,
    seen: seen ?? this.seen,
  );
  UserAchievement copyWithCompanion(UserAchievementsCompanion data) {
    return UserAchievement(
      achievementId: data.achievementId.present
          ? data.achievementId.value
          : this.achievementId,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
      seen: data.seen.present ? data.seen.value : this.seen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserAchievement(')
          ..write('achievementId: $achievementId, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('seen: $seen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(achievementId, unlockedAt, seen);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserAchievement &&
          other.achievementId == this.achievementId &&
          other.unlockedAt == this.unlockedAt &&
          other.seen == this.seen);
}

class UserAchievementsCompanion extends UpdateCompanion<UserAchievement> {
  final Value<String> achievementId;
  final Value<DateTime> unlockedAt;
  final Value<bool> seen;
  final Value<int> rowid;
  const UserAchievementsCompanion({
    this.achievementId = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.seen = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserAchievementsCompanion.insert({
    required String achievementId,
    required DateTime unlockedAt,
    this.seen = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : achievementId = Value(achievementId),
       unlockedAt = Value(unlockedAt);
  static Insertable<UserAchievement> custom({
    Expression<String>? achievementId,
    Expression<DateTime>? unlockedAt,
    Expression<bool>? seen,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (achievementId != null) 'achievement_id': achievementId,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (seen != null) 'seen': seen,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserAchievementsCompanion copyWith({
    Value<String>? achievementId,
    Value<DateTime>? unlockedAt,
    Value<bool>? seen,
    Value<int>? rowid,
  }) {
    return UserAchievementsCompanion(
      achievementId: achievementId ?? this.achievementId,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      seen: seen ?? this.seen,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (achievementId.present) {
      map['achievement_id'] = Variable<String>(achievementId.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (seen.present) {
      map['seen'] = Variable<bool>(seen.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserAchievementsCompanion(')
          ..write('achievementId: $achievementId, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('seen: $seen, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StreakPausesTable extends StreakPauses
    with TableInfo<$StreakPausesTable, StreakPause> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakPausesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDayMeta = const VerificationMeta(
    'startDay',
  );
  @override
  late final GeneratedColumn<String> startDay = GeneratedColumn<String>(
    'start_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDayMeta = const VerificationMeta('endDay');
  @override
  late final GeneratedColumn<String> endDay = GeneratedColumn<String>(
    'end_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startDay,
    endDay,
    reason,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_pauses';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreakPause> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('start_day')) {
      context.handle(
        _startDayMeta,
        startDay.isAcceptableOrUnknown(data['start_day']!, _startDayMeta),
      );
    } else if (isInserting) {
      context.missing(_startDayMeta);
    }
    if (data.containsKey('end_day')) {
      context.handle(
        _endDayMeta,
        endDay.isAcceptableOrUnknown(data['end_day']!, _endDayMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StreakPause map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakPause(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_day'],
      )!,
      endDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_day'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StreakPausesTable createAlias(String alias) {
    return $StreakPausesTable(attachedDatabase, alias);
  }
}

class StreakPause extends DataClass implements Insertable<StreakPause> {
  final String id;
  final String startDay;
  final String? endDay;
  final String reason;
  final DateTime createdAt;
  const StreakPause({
    required this.id,
    required this.startDay,
    this.endDay,
    required this.reason,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['start_day'] = Variable<String>(startDay);
    if (!nullToAbsent || endDay != null) {
      map['end_day'] = Variable<String>(endDay);
    }
    map['reason'] = Variable<String>(reason);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StreakPausesCompanion toCompanion(bool nullToAbsent) {
    return StreakPausesCompanion(
      id: Value(id),
      startDay: Value(startDay),
      endDay: endDay == null && nullToAbsent
          ? const Value.absent()
          : Value(endDay),
      reason: Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory StreakPause.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakPause(
      id: serializer.fromJson<String>(json['id']),
      startDay: serializer.fromJson<String>(json['startDay']),
      endDay: serializer.fromJson<String?>(json['endDay']),
      reason: serializer.fromJson<String>(json['reason']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startDay': serializer.toJson<String>(startDay),
      'endDay': serializer.toJson<String?>(endDay),
      'reason': serializer.toJson<String>(reason),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StreakPause copyWith({
    String? id,
    String? startDay,
    Value<String?> endDay = const Value.absent(),
    String? reason,
    DateTime? createdAt,
  }) => StreakPause(
    id: id ?? this.id,
    startDay: startDay ?? this.startDay,
    endDay: endDay.present ? endDay.value : this.endDay,
    reason: reason ?? this.reason,
    createdAt: createdAt ?? this.createdAt,
  );
  StreakPause copyWithCompanion(StreakPausesCompanion data) {
    return StreakPause(
      id: data.id.present ? data.id.value : this.id,
      startDay: data.startDay.present ? data.startDay.value : this.startDay,
      endDay: data.endDay.present ? data.endDay.value : this.endDay,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakPause(')
          ..write('id: $id, ')
          ..write('startDay: $startDay, ')
          ..write('endDay: $endDay, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startDay, endDay, reason, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakPause &&
          other.id == this.id &&
          other.startDay == this.startDay &&
          other.endDay == this.endDay &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class StreakPausesCompanion extends UpdateCompanion<StreakPause> {
  final Value<String> id;
  final Value<String> startDay;
  final Value<String?> endDay;
  final Value<String> reason;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StreakPausesCompanion({
    this.id = const Value.absent(),
    this.startDay = const Value.absent(),
    this.endDay = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StreakPausesCompanion.insert({
    required String id,
    required String startDay,
    this.endDay = const Value.absent(),
    required String reason,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startDay = Value(startDay),
       reason = Value(reason),
       createdAt = Value(createdAt);
  static Insertable<StreakPause> custom({
    Expression<String>? id,
    Expression<String>? startDay,
    Expression<String>? endDay,
    Expression<String>? reason,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDay != null) 'start_day': startDay,
      if (endDay != null) 'end_day': endDay,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StreakPausesCompanion copyWith({
    Value<String>? id,
    Value<String>? startDay,
    Value<String?>? endDay,
    Value<String>? reason,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return StreakPausesCompanion(
      id: id ?? this.id,
      startDay: startDay ?? this.startDay,
      endDay: endDay ?? this.endDay,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startDay.present) {
      map['start_day'] = Variable<String>(startDay.value);
    }
    if (endDay.present) {
      map['end_day'] = Variable<String>(endDay.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakPausesCompanion(')
          ..write('id: $id, ')
          ..write('startDay: $startDay, ')
          ..write('endDay: $endDay, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserInventoryTable extends UserInventory
    with TableInfo<$UserInventoryTable, InventoryItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserInventoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [itemId, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_inventory';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId};
  @override
  InventoryItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryItem(
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      )!,
    );
  }

  @override
  $UserInventoryTable createAlias(String alias) {
    return $UserInventoryTable(attachedDatabase, alias);
  }
}

class InventoryItem extends DataClass implements Insertable<InventoryItem> {
  final String itemId;
  final DateTime unlockedAt;
  const InventoryItem({required this.itemId, required this.unlockedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    return map;
  }

  UserInventoryCompanion toCompanion(bool nullToAbsent) {
    return UserInventoryCompanion(
      itemId: Value(itemId),
      unlockedAt: Value(unlockedAt),
    );
  }

  factory InventoryItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryItem(
      itemId: serializer.fromJson<String>(json['itemId']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
    };
  }

  InventoryItem copyWith({String? itemId, DateTime? unlockedAt}) =>
      InventoryItem(
        itemId: itemId ?? this.itemId,
        unlockedAt: unlockedAt ?? this.unlockedAt,
      );
  InventoryItem copyWithCompanion(UserInventoryCompanion data) {
    return InventoryItem(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItem(')
          ..write('itemId: $itemId, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(itemId, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryItem &&
          other.itemId == this.itemId &&
          other.unlockedAt == this.unlockedAt);
}

class UserInventoryCompanion extends UpdateCompanion<InventoryItem> {
  final Value<String> itemId;
  final Value<DateTime> unlockedAt;
  final Value<int> rowid;
  const UserInventoryCompanion({
    this.itemId = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserInventoryCompanion.insert({
    required String itemId,
    required DateTime unlockedAt,
    this.rowid = const Value.absent(),
  }) : itemId = Value(itemId),
       unlockedAt = Value(unlockedAt);
  static Insertable<InventoryItem> custom({
    Expression<String>? itemId,
    Expression<DateTime>? unlockedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserInventoryCompanion copyWith({
    Value<String>? itemId,
    Value<DateTime>? unlockedAt,
    Value<int>? rowid,
  }) {
    return UserInventoryCompanion(
      itemId: itemId ?? this.itemId,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserInventoryCompanion(')
          ..write('itemId: $itemId, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSetting copyWith({String? key, String? value}) =>
      AppSetting(key: key ?? this.key, value: value ?? this.value);
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationHistoryTable extends NotificationHistory
    with TableInfo<$NotificationHistoryTable, NotificationRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationIdMeta = const VerificationMeta(
    'notificationId',
  );
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
    'notification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledForMeta = const VerificationMeta(
    'scheduledFor',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledFor = GeneratedColumn<DateTime>(
    'scheduled_for',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eventMeta = const VerificationMeta('event');
  @override
  late final GeneratedColumn<String> event = GeneratedColumn<String>(
    'event',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    notificationId,
    kind,
    title,
    scheduledFor,
    event,
    createdAt,
    body,
    route,
    readAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notification_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('notification_id')) {
      context.handle(
        _notificationIdMeta,
        notificationId.isAcceptableOrUnknown(
          data['notification_id']!,
          _notificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('scheduled_for')) {
      context.handle(
        _scheduledForMeta,
        scheduledFor.isAcceptableOrUnknown(
          data['scheduled_for']!,
          _scheduledForMeta,
        ),
      );
    }
    if (data.containsKey('event')) {
      context.handle(
        _eventMeta,
        event.isAcceptableOrUnknown(data['event']!, _eventMeta),
      );
    } else if (isInserting) {
      context.missing(_eventMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      notificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      scheduledFor: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_for'],
      ),
      event: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      ),
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      ),
    );
  }

  @override
  $NotificationHistoryTable createAlias(String alias) {
    return $NotificationHistoryTable(attachedDatabase, alias);
  }
}

class NotificationRecord extends DataClass
    implements Insertable<NotificationRecord> {
  final String id;
  final int notificationId;
  final String kind;
  final String title;
  final DateTime? scheduledFor;
  final String event;
  final DateTime createdAt;
  final String? body;
  final String? route;
  final DateTime? readAt;
  const NotificationRecord({
    required this.id,
    required this.notificationId,
    required this.kind,
    required this.title,
    this.scheduledFor,
    required this.event,
    required this.createdAt,
    this.body,
    this.route,
    this.readAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['notification_id'] = Variable<int>(notificationId);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || scheduledFor != null) {
      map['scheduled_for'] = Variable<DateTime>(scheduledFor);
    }
    map['event'] = Variable<String>(event);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || body != null) {
      map['body'] = Variable<String>(body);
    }
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<DateTime>(readAt);
    }
    return map;
  }

  NotificationHistoryCompanion toCompanion(bool nullToAbsent) {
    return NotificationHistoryCompanion(
      id: Value(id),
      notificationId: Value(notificationId),
      kind: Value(kind),
      title: Value(title),
      scheduledFor: scheduledFor == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledFor),
      event: Value(event),
      createdAt: Value(createdAt),
      body: body == null && nullToAbsent ? const Value.absent() : Value(body),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      readAt: readAt == null && nullToAbsent
          ? const Value.absent()
          : Value(readAt),
    );
  }

  factory NotificationRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationRecord(
      id: serializer.fromJson<String>(json['id']),
      notificationId: serializer.fromJson<int>(json['notificationId']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      scheduledFor: serializer.fromJson<DateTime?>(json['scheduledFor']),
      event: serializer.fromJson<String>(json['event']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      body: serializer.fromJson<String?>(json['body']),
      route: serializer.fromJson<String?>(json['route']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'notificationId': serializer.toJson<int>(notificationId),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'scheduledFor': serializer.toJson<DateTime?>(scheduledFor),
      'event': serializer.toJson<String>(event),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'body': serializer.toJson<String?>(body),
      'route': serializer.toJson<String?>(route),
      'readAt': serializer.toJson<DateTime?>(readAt),
    };
  }

  NotificationRecord copyWith({
    String? id,
    int? notificationId,
    String? kind,
    String? title,
    Value<DateTime?> scheduledFor = const Value.absent(),
    String? event,
    DateTime? createdAt,
    Value<String?> body = const Value.absent(),
    Value<String?> route = const Value.absent(),
    Value<DateTime?> readAt = const Value.absent(),
  }) => NotificationRecord(
    id: id ?? this.id,
    notificationId: notificationId ?? this.notificationId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    scheduledFor: scheduledFor.present ? scheduledFor.value : this.scheduledFor,
    event: event ?? this.event,
    createdAt: createdAt ?? this.createdAt,
    body: body.present ? body.value : this.body,
    route: route.present ? route.value : this.route,
    readAt: readAt.present ? readAt.value : this.readAt,
  );
  NotificationRecord copyWithCompanion(NotificationHistoryCompanion data) {
    return NotificationRecord(
      id: data.id.present ? data.id.value : this.id,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      scheduledFor: data.scheduledFor.present
          ? data.scheduledFor.value
          : this.scheduledFor,
      event: data.event.present ? data.event.value : this.event,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      body: data.body.present ? data.body.value : this.body,
      route: data.route.present ? data.route.value : this.route,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationRecord(')
          ..write('id: $id, ')
          ..write('notificationId: $notificationId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('scheduledFor: $scheduledFor, ')
          ..write('event: $event, ')
          ..write('createdAt: $createdAt, ')
          ..write('body: $body, ')
          ..write('route: $route, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    notificationId,
    kind,
    title,
    scheduledFor,
    event,
    createdAt,
    body,
    route,
    readAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationRecord &&
          other.id == this.id &&
          other.notificationId == this.notificationId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.scheduledFor == this.scheduledFor &&
          other.event == this.event &&
          other.createdAt == this.createdAt &&
          other.body == this.body &&
          other.route == this.route &&
          other.readAt == this.readAt);
}

class NotificationHistoryCompanion extends UpdateCompanion<NotificationRecord> {
  final Value<String> id;
  final Value<int> notificationId;
  final Value<String> kind;
  final Value<String> title;
  final Value<DateTime?> scheduledFor;
  final Value<String> event;
  final Value<DateTime> createdAt;
  final Value<String?> body;
  final Value<String?> route;
  final Value<DateTime?> readAt;
  final Value<int> rowid;
  const NotificationHistoryCompanion({
    this.id = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.scheduledFor = const Value.absent(),
    this.event = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.body = const Value.absent(),
    this.route = const Value.absent(),
    this.readAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationHistoryCompanion.insert({
    required String id,
    required int notificationId,
    required String kind,
    required String title,
    this.scheduledFor = const Value.absent(),
    required String event,
    required DateTime createdAt,
    this.body = const Value.absent(),
    this.route = const Value.absent(),
    this.readAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       notificationId = Value(notificationId),
       kind = Value(kind),
       title = Value(title),
       event = Value(event),
       createdAt = Value(createdAt);
  static Insertable<NotificationRecord> custom({
    Expression<String>? id,
    Expression<int>? notificationId,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<DateTime>? scheduledFor,
    Expression<String>? event,
    Expression<DateTime>? createdAt,
    Expression<String>? body,
    Expression<String>? route,
    Expression<DateTime>? readAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (notificationId != null) 'notification_id': notificationId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (scheduledFor != null) 'scheduled_for': scheduledFor,
      if (event != null) 'event': event,
      if (createdAt != null) 'created_at': createdAt,
      if (body != null) 'body': body,
      if (route != null) 'route': route,
      if (readAt != null) 'read_at': readAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationHistoryCompanion copyWith({
    Value<String>? id,
    Value<int>? notificationId,
    Value<String>? kind,
    Value<String>? title,
    Value<DateTime?>? scheduledFor,
    Value<String>? event,
    Value<DateTime>? createdAt,
    Value<String?>? body,
    Value<String?>? route,
    Value<DateTime?>? readAt,
    Value<int>? rowid,
  }) {
    return NotificationHistoryCompanion(
      id: id ?? this.id,
      notificationId: notificationId ?? this.notificationId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      scheduledFor: scheduledFor ?? this.scheduledFor,
      event: event ?? this.event,
      createdAt: createdAt ?? this.createdAt,
      body: body ?? this.body,
      route: route ?? this.route,
      readAt: readAt ?? this.readAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (scheduledFor.present) {
      map['scheduled_for'] = Variable<DateTime>(scheduledFor.value);
    }
    if (event.present) {
      map['event'] = Variable<String>(event.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationHistoryCompanion(')
          ..write('id: $id, ')
          ..write('notificationId: $notificationId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('scheduledFor: $scheduledFor, ')
          ..write('event: $event, ')
          ..write('createdAt: $createdAt, ')
          ..write('body: $body, ')
          ..write('route: $route, ')
          ..write('readAt: $readAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConsentRecordsTable extends ConsentRecords
    with TableInfo<$ConsentRecordsTable, ConsentRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsentRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consentTypeMeta = const VerificationMeta(
    'consentType',
  );
  @override
  late final GeneratedColumn<String> consentType = GeneratedColumn<String>(
    'consent_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentVersionMeta = const VerificationMeta(
    'documentVersion',
  );
  @override
  late final GeneratedColumn<String> documentVersion = GeneratedColumn<String>(
    'document_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantedMeta = const VerificationMeta(
    'granted',
  );
  @override
  late final GeneratedColumn<bool> granted = GeneratedColumn<bool>(
    'granted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("granted" IN (0, 1))',
    ),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    consentType,
    documentVersion,
    granted,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consent_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsentRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('consent_type')) {
      context.handle(
        _consentTypeMeta,
        consentType.isAcceptableOrUnknown(
          data['consent_type']!,
          _consentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consentTypeMeta);
    }
    if (data.containsKey('document_version')) {
      context.handle(
        _documentVersionMeta,
        documentVersion.isAcceptableOrUnknown(
          data['document_version']!,
          _documentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentVersionMeta);
    }
    if (data.containsKey('granted')) {
      context.handle(
        _grantedMeta,
        granted.isAcceptableOrUnknown(data['granted']!, _grantedMeta),
      );
    } else if (isInserting) {
      context.missing(_grantedMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsentRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsentRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      consentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_type'],
      )!,
      documentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_version'],
      )!,
      granted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}granted'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $ConsentRecordsTable createAlias(String alias) {
    return $ConsentRecordsTable(attachedDatabase, alias);
  }
}

class ConsentRecord extends DataClass implements Insertable<ConsentRecord> {
  final String id;
  final String consentType;
  final String documentVersion;
  final bool granted;
  final DateTime at;
  const ConsentRecord({
    required this.id,
    required this.consentType,
    required this.documentVersion,
    required this.granted,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['consent_type'] = Variable<String>(consentType);
    map['document_version'] = Variable<String>(documentVersion);
    map['granted'] = Variable<bool>(granted);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  ConsentRecordsCompanion toCompanion(bool nullToAbsent) {
    return ConsentRecordsCompanion(
      id: Value(id),
      consentType: Value(consentType),
      documentVersion: Value(documentVersion),
      granted: Value(granted),
      at: Value(at),
    );
  }

  factory ConsentRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsentRecord(
      id: serializer.fromJson<String>(json['id']),
      consentType: serializer.fromJson<String>(json['consentType']),
      documentVersion: serializer.fromJson<String>(json['documentVersion']),
      granted: serializer.fromJson<bool>(json['granted']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'consentType': serializer.toJson<String>(consentType),
      'documentVersion': serializer.toJson<String>(documentVersion),
      'granted': serializer.toJson<bool>(granted),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  ConsentRecord copyWith({
    String? id,
    String? consentType,
    String? documentVersion,
    bool? granted,
    DateTime? at,
  }) => ConsentRecord(
    id: id ?? this.id,
    consentType: consentType ?? this.consentType,
    documentVersion: documentVersion ?? this.documentVersion,
    granted: granted ?? this.granted,
    at: at ?? this.at,
  );
  ConsentRecord copyWithCompanion(ConsentRecordsCompanion data) {
    return ConsentRecord(
      id: data.id.present ? data.id.value : this.id,
      consentType: data.consentType.present
          ? data.consentType.value
          : this.consentType,
      documentVersion: data.documentVersion.present
          ? data.documentVersion.value
          : this.documentVersion,
      granted: data.granted.present ? data.granted.value : this.granted,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsentRecord(')
          ..write('id: $id, ')
          ..write('consentType: $consentType, ')
          ..write('documentVersion: $documentVersion, ')
          ..write('granted: $granted, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, consentType, documentVersion, granted, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsentRecord &&
          other.id == this.id &&
          other.consentType == this.consentType &&
          other.documentVersion == this.documentVersion &&
          other.granted == this.granted &&
          other.at == this.at);
}

class ConsentRecordsCompanion extends UpdateCompanion<ConsentRecord> {
  final Value<String> id;
  final Value<String> consentType;
  final Value<String> documentVersion;
  final Value<bool> granted;
  final Value<DateTime> at;
  final Value<int> rowid;
  const ConsentRecordsCompanion({
    this.id = const Value.absent(),
    this.consentType = const Value.absent(),
    this.documentVersion = const Value.absent(),
    this.granted = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConsentRecordsCompanion.insert({
    required String id,
    required String consentType,
    required String documentVersion,
    required bool granted,
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       consentType = Value(consentType),
       documentVersion = Value(documentVersion),
       granted = Value(granted),
       at = Value(at);
  static Insertable<ConsentRecord> custom({
    Expression<String>? id,
    Expression<String>? consentType,
    Expression<String>? documentVersion,
    Expression<bool>? granted,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (consentType != null) 'consent_type': consentType,
      if (documentVersion != null) 'document_version': documentVersion,
      if (granted != null) 'granted': granted,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConsentRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? consentType,
    Value<String>? documentVersion,
    Value<bool>? granted,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return ConsentRecordsCompanion(
      id: id ?? this.id,
      consentType: consentType ?? this.consentType,
      documentVersion: documentVersion ?? this.documentVersion,
      granted: granted ?? this.granted,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (consentType.present) {
      map['consent_type'] = Variable<String>(consentType.value);
    }
    if (documentVersion.present) {
      map['document_version'] = Variable<String>(documentVersion.value);
    }
    if (granted.present) {
      map['granted'] = Variable<bool>(granted.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsentRecordsCompanion(')
          ..write('id: $id, ')
          ..write('consentType: $consentType, ')
          ..write('documentVersion: $documentVersion, ')
          ..write('granted: $granted, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    action,
    entity,
    entityId,
    detail,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      ),
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final DateTime at;
  final String action;
  final String entity;
  final String? entityId;
  final String? detail;
  const AuditLog({
    required this.id,
    required this.at,
    required this.action,
    required this.entity,
    this.entityId,
    this.detail,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    map['action'] = Variable<String>(action);
    map['entity'] = Variable<String>(entity);
    if (!nullToAbsent || entityId != null) {
      map['entity_id'] = Variable<String>(entityId);
    }
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      at: Value(at),
      action: Value(action),
      entity: Value(entity),
      entityId: entityId == null && nullToAbsent
          ? const Value.absent()
          : Value(entityId),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      action: serializer.fromJson<String>(json['action']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String?>(json['entityId']),
      detail: serializer.fromJson<String?>(json['detail']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'action': serializer.toJson<String>(action),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String?>(entityId),
      'detail': serializer.toJson<String?>(detail),
    };
  }

  AuditLog copyWith({
    String? id,
    DateTime? at,
    String? action,
    String? entity,
    Value<String?> entityId = const Value.absent(),
    Value<String?> detail = const Value.absent(),
  }) => AuditLog(
    id: id ?? this.id,
    at: at ?? this.at,
    action: action ?? this.action,
    entity: entity ?? this.entity,
    entityId: entityId.present ? entityId.value : this.entityId,
    detail: detail.present ? detail.value : this.detail,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      action: data.action.present ? data.action.value : this.action,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      detail: data.detail.present ? data.detail.value : this.detail,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('action: $action, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('detail: $detail')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at, action, entity, entityId, detail);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.at == this.at &&
          other.action == this.action &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.detail == this.detail);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> action;
  final Value<String> entity;
  final Value<String?> entityId;
  final Value<String?> detail;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.action = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.detail = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required DateTime at,
    required String action,
    required String entity,
    this.entityId = const Value.absent(),
    this.detail = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       action = Value(action),
       entity = Value(entity);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? action,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? detail,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (action != null) 'action': action,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (detail != null) 'detail': detail,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? action,
    Value<String>? entity,
    Value<String?>? entityId,
    Value<String?>? detail,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      action: action ?? this.action,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      detail: detail ?? this.detail,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('action: $action, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('detail: $detail, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entity,
    entityId,
    operation,
    payload,
    attempts,
    nextAttemptAt,
    lastError,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextAttemptAtMeta);
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueEntry extends DataClass implements Insertable<SyncQueueEntry> {
  final String id;
  final String entity;
  final String entityId;
  final String operation;
  final String payload;
  final int attempts;
  final DateTime nextAttemptAt;
  final String? lastError;
  final DateTime createdAt;
  const SyncQueueEntry({
    required this.id,
    required this.entity,
    required this.entityId,
    required this.operation,
    required this.payload,
    required this.attempts,
    required this.nextAttemptAt,
    this.lastError,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity'] = Variable<String>(entity);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['attempts'] = Variable<int>(attempts);
    map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      entity: Value(entity),
      entityId: Value(entityId),
      operation: Value(operation),
      payload: Value(payload),
      attempts: Value(attempts),
      nextAttemptAt: Value(nextAttemptAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueEntry(
      id: serializer.fromJson<String>(json['id']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextAttemptAt: serializer.fromJson<DateTime>(json['nextAttemptAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'attempts': serializer.toJson<int>(attempts),
      'nextAttemptAt': serializer.toJson<DateTime>(nextAttemptAt),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueEntry copyWith({
    String? id,
    String? entity,
    String? entityId,
    String? operation,
    String? payload,
    int? attempts,
    DateTime? nextAttemptAt,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
  }) => SyncQueueEntry(
    id: id ?? this.id,
    entity: entity ?? this.entity,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payload: payload ?? this.payload,
    attempts: attempts ?? this.attempts,
    nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncQueueEntry copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueEntry(
      id: data.id.present ? data.id.value : this.id,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntry(')
          ..write('id: $id, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entity,
    entityId,
    operation,
    payload,
    attempts,
    nextAttemptAt,
    lastError,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueEntry &&
          other.id == this.id &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.attempts == this.attempts &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueEntry> {
  final Value<String> id;
  final Value<String> entity;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payload;
  final Value<int> attempts;
  final Value<DateTime> nextAttemptAt;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    required String id,
    required String entity,
    required String entityId,
    required String operation,
    required String payload,
    this.attempts = const Value.absent(),
    required DateTime nextAttemptAt,
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entity = Value(entity),
       entityId = Value(entityId),
       operation = Value(operation),
       payload = Value(payload),
       nextAttemptAt = Value(nextAttemptAt),
       createdAt = Value(createdAt);
  static Insertable<SyncQueueEntry> custom({
    Expression<String>? id,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<int>? attempts,
    Expression<DateTime>? nextAttemptAt,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (attempts != null) 'attempts': attempts,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncQueueCompanion copyWith({
    Value<String>? id,
    Value<String>? entity,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payload,
    Value<int>? attempts,
    Value<DateTime>? nextAttemptAt,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      attempts: attempts ?? this.attempts,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReportsTable extends Reports
    with TableInfo<$ReportsTable, ReportRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodStartMeta = const VerificationMeta(
    'periodStart',
  );
  @override
  late final GeneratedColumn<DateTime> periodStart = GeneratedColumn<DateTime>(
    'period_start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodEndMeta = const VerificationMeta(
    'periodEnd',
  );
  @override
  late final GeneratedColumn<DateTime> periodEnd = GeneratedColumn<DateTime>(
    'period_end',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionsMeta = const VerificationMeta(
    'sections',
  );
  @override
  late final GeneratedColumn<String> sections = GeneratedColumn<String>(
    'sections',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    periodStart,
    periodEnd,
    sections,
    filePath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('period_start')) {
      context.handle(
        _periodStartMeta,
        periodStart.isAcceptableOrUnknown(
          data['period_start']!,
          _periodStartMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodStartMeta);
    }
    if (data.containsKey('period_end')) {
      context.handle(
        _periodEndMeta,
        periodEnd.isAcceptableOrUnknown(data['period_end']!, _periodEndMeta),
      );
    } else if (isInserting) {
      context.missing(_periodEndMeta);
    }
    if (data.containsKey('sections')) {
      context.handle(
        _sectionsMeta,
        sections.isAcceptableOrUnknown(data['sections']!, _sectionsMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionsMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      periodStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}period_start'],
      )!,
      periodEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}period_end'],
      )!,
      sections: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sections'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
    );
  }

  @override
  $ReportsTable createAlias(String alias) {
    return $ReportsTable(attachedDatabase, alias);
  }
}

class ReportRecord extends DataClass implements Insertable<ReportRecord> {
  final String id;
  final DateTime createdAt;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String sections;
  final String? filePath;
  const ReportRecord({
    required this.id,
    required this.createdAt,
    required this.periodStart,
    required this.periodEnd,
    required this.sections,
    this.filePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['period_start'] = Variable<DateTime>(periodStart);
    map['period_end'] = Variable<DateTime>(periodEnd);
    map['sections'] = Variable<String>(sections);
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    return map;
  }

  ReportsCompanion toCompanion(bool nullToAbsent) {
    return ReportsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      periodStart: Value(periodStart),
      periodEnd: Value(periodEnd),
      sections: Value(sections),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
    );
  }

  factory ReportRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportRecord(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      periodStart: serializer.fromJson<DateTime>(json['periodStart']),
      periodEnd: serializer.fromJson<DateTime>(json['periodEnd']),
      sections: serializer.fromJson<String>(json['sections']),
      filePath: serializer.fromJson<String?>(json['filePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'periodStart': serializer.toJson<DateTime>(periodStart),
      'periodEnd': serializer.toJson<DateTime>(periodEnd),
      'sections': serializer.toJson<String>(sections),
      'filePath': serializer.toJson<String?>(filePath),
    };
  }

  ReportRecord copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? periodStart,
    DateTime? periodEnd,
    String? sections,
    Value<String?> filePath = const Value.absent(),
  }) => ReportRecord(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    periodStart: periodStart ?? this.periodStart,
    periodEnd: periodEnd ?? this.periodEnd,
    sections: sections ?? this.sections,
    filePath: filePath.present ? filePath.value : this.filePath,
  );
  ReportRecord copyWithCompanion(ReportsCompanion data) {
    return ReportRecord(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      periodStart: data.periodStart.present
          ? data.periodStart.value
          : this.periodStart,
      periodEnd: data.periodEnd.present ? data.periodEnd.value : this.periodEnd,
      sections: data.sections.present ? data.sections.value : this.sections,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportRecord(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('periodStart: $periodStart, ')
          ..write('periodEnd: $periodEnd, ')
          ..write('sections: $sections, ')
          ..write('filePath: $filePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, createdAt, periodStart, periodEnd, sections, filePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportRecord &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.periodStart == this.periodStart &&
          other.periodEnd == this.periodEnd &&
          other.sections == this.sections &&
          other.filePath == this.filePath);
}

class ReportsCompanion extends UpdateCompanion<ReportRecord> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> periodStart;
  final Value<DateTime> periodEnd;
  final Value<String> sections;
  final Value<String?> filePath;
  final Value<int> rowid;
  const ReportsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.periodStart = const Value.absent(),
    this.periodEnd = const Value.absent(),
    this.sections = const Value.absent(),
    this.filePath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReportsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime periodStart,
    required DateTime periodEnd,
    required String sections,
    this.filePath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       periodStart = Value(periodStart),
       periodEnd = Value(periodEnd),
       sections = Value(sections);
  static Insertable<ReportRecord> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? periodStart,
    Expression<DateTime>? periodEnd,
    Expression<String>? sections,
    Expression<String>? filePath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (periodStart != null) 'period_start': periodStart,
      if (periodEnd != null) 'period_end': periodEnd,
      if (sections != null) 'sections': sections,
      if (filePath != null) 'file_path': filePath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReportsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? periodStart,
    Value<DateTime>? periodEnd,
    Value<String>? sections,
    Value<String?>? filePath,
    Value<int>? rowid,
  }) {
    return ReportsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      periodStart: periodStart ?? this.periodStart,
      periodEnd: periodEnd ?? this.periodEnd,
      sections: sections ?? this.sections,
      filePath: filePath ?? this.filePath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (periodStart.present) {
      map['period_start'] = Variable<DateTime>(periodStart.value);
    }
    if (periodEnd.present) {
      map['period_end'] = Variable<DateTime>(periodEnd.value);
    }
    if (sections.present) {
      map['sections'] = Variable<String>(sections.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('periodStart: $periodStart, ')
          ..write('periodEnd: $periodEnd, ')
          ..write('sections: $sections, ')
          ..write('filePath: $filePath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReportSharesTable extends ReportShares
    with TableInfo<$ReportSharesTable, ReportShare> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportSharesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reportIdMeta = const VerificationMeta(
    'reportId',
  );
  @override
  late final GeneratedColumn<String> reportId = GeneratedColumn<String>(
    'report_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES reports (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _channelMeta = const VerificationMeta(
    'channel',
  );
  @override
  late final GeneratedColumn<String> channel = GeneratedColumn<String>(
    'channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, reportId, channel, at];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'report_shares';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReportShare> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('report_id')) {
      context.handle(
        _reportIdMeta,
        reportId.isAcceptableOrUnknown(data['report_id']!, _reportIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reportIdMeta);
    }
    if (data.containsKey('channel')) {
      context.handle(
        _channelMeta,
        channel.isAcceptableOrUnknown(data['channel']!, _channelMeta),
      );
    } else if (isInserting) {
      context.missing(_channelMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReportShare map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReportShare(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      reportId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}report_id'],
      )!,
      channel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $ReportSharesTable createAlias(String alias) {
    return $ReportSharesTable(attachedDatabase, alias);
  }
}

class ReportShare extends DataClass implements Insertable<ReportShare> {
  final String id;
  final String reportId;
  final String channel;
  final DateTime at;
  const ReportShare({
    required this.id,
    required this.reportId,
    required this.channel,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['report_id'] = Variable<String>(reportId);
    map['channel'] = Variable<String>(channel);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  ReportSharesCompanion toCompanion(bool nullToAbsent) {
    return ReportSharesCompanion(
      id: Value(id),
      reportId: Value(reportId),
      channel: Value(channel),
      at: Value(at),
    );
  }

  factory ReportShare.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReportShare(
      id: serializer.fromJson<String>(json['id']),
      reportId: serializer.fromJson<String>(json['reportId']),
      channel: serializer.fromJson<String>(json['channel']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'reportId': serializer.toJson<String>(reportId),
      'channel': serializer.toJson<String>(channel),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  ReportShare copyWith({
    String? id,
    String? reportId,
    String? channel,
    DateTime? at,
  }) => ReportShare(
    id: id ?? this.id,
    reportId: reportId ?? this.reportId,
    channel: channel ?? this.channel,
    at: at ?? this.at,
  );
  ReportShare copyWithCompanion(ReportSharesCompanion data) {
    return ReportShare(
      id: data.id.present ? data.id.value : this.id,
      reportId: data.reportId.present ? data.reportId.value : this.reportId,
      channel: data.channel.present ? data.channel.value : this.channel,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReportShare(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('channel: $channel, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reportId, channel, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReportShare &&
          other.id == this.id &&
          other.reportId == this.reportId &&
          other.channel == this.channel &&
          other.at == this.at);
}

class ReportSharesCompanion extends UpdateCompanion<ReportShare> {
  final Value<String> id;
  final Value<String> reportId;
  final Value<String> channel;
  final Value<DateTime> at;
  final Value<int> rowid;
  const ReportSharesCompanion({
    this.id = const Value.absent(),
    this.reportId = const Value.absent(),
    this.channel = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReportSharesCompanion.insert({
    required String id,
    required String reportId,
    required String channel,
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       reportId = Value(reportId),
       channel = Value(channel),
       at = Value(at);
  static Insertable<ReportShare> custom({
    Expression<String>? id,
    Expression<String>? reportId,
    Expression<String>? channel,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reportId != null) 'report_id': reportId,
      if (channel != null) 'channel': channel,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReportSharesCompanion copyWith({
    Value<String>? id,
    Value<String>? reportId,
    Value<String>? channel,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return ReportSharesCompanion(
      id: id ?? this.id,
      reportId: reportId ?? this.reportId,
      channel: channel ?? this.channel,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (reportId.present) {
      map['report_id'] = Variable<String>(reportId.value);
    }
    if (channel.present) {
      map['channel'] = Variable<String>(channel.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportSharesCompanion(')
          ..write('id: $id, ')
          ..write('reportId: $reportId, ')
          ..write('channel: $channel, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SecurityPreferencesTable extends SecurityPreferences
    with TableInfo<$SecurityPreferencesTable, SecurityPreferenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SecurityPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appLockEnabledMeta = const VerificationMeta(
    'appLockEnabled',
  );
  @override
  late final GeneratedColumn<bool> appLockEnabled = GeneratedColumn<bool>(
    'app_lock_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("app_lock_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _authenticationMethodMeta =
      const VerificationMeta('authenticationMethod');
  @override
  late final GeneratedColumn<String> authenticationMethod =
      GeneratedColumn<String>(
        'authentication_method',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('none'),
      );
  static const VerificationMeta _biometricEnabledMeta = const VerificationMeta(
    'biometricEnabled',
  );
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
    'biometric_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _fallbackMethodMeta = const VerificationMeta(
    'fallbackMethod',
  );
  @override
  late final GeneratedColumn<String> fallbackMethod = GeneratedColumn<String>(
    'fallback_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoLockSecondsMeta = const VerificationMeta(
    'autoLockSeconds',
  );
  @override
  late final GeneratedColumn<int> autoLockSeconds = GeneratedColumn<int>(
    'auto_lock_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _protectRecentAppsMeta = const VerificationMeta(
    'protectRecentApps',
  );
  @override
  late final GeneratedColumn<bool> protectRecentApps = GeneratedColumn<bool>(
    'protect_recent_apps',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("protect_recent_apps" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _protectSensitiveScreensMeta =
      const VerificationMeta('protectSensitiveScreens');
  @override
  late final GeneratedColumn<bool> protectSensitiveScreens =
      GeneratedColumn<bool>(
        'protect_sensitive_screens',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("protect_sensitive_screens" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _hideNotificationContentMeta =
      const VerificationMeta('hideNotificationContent');
  @override
  late final GeneratedColumn<bool> hideNotificationContent =
      GeneratedColumn<bool>(
        'hide_notification_content',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("hide_notification_content" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _allowDeviceRecoveryMeta =
      const VerificationMeta('allowDeviceRecovery');
  @override
  late final GeneratedColumn<bool> allowDeviceRecovery = GeneratedColumn<bool>(
    'allow_device_recovery',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_device_recovery" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    appLockEnabled,
    authenticationMethod,
    biometricEnabled,
    fallbackMethod,
    autoLockSeconds,
    protectRecentApps,
    protectSensitiveScreens,
    hideNotificationContent,
    allowDeviceRecovery,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'security_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<SecurityPreferenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('app_lock_enabled')) {
      context.handle(
        _appLockEnabledMeta,
        appLockEnabled.isAcceptableOrUnknown(
          data['app_lock_enabled']!,
          _appLockEnabledMeta,
        ),
      );
    }
    if (data.containsKey('authentication_method')) {
      context.handle(
        _authenticationMethodMeta,
        authenticationMethod.isAcceptableOrUnknown(
          data['authentication_method']!,
          _authenticationMethodMeta,
        ),
      );
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
        _biometricEnabledMeta,
        biometricEnabled.isAcceptableOrUnknown(
          data['biometric_enabled']!,
          _biometricEnabledMeta,
        ),
      );
    }
    if (data.containsKey('fallback_method')) {
      context.handle(
        _fallbackMethodMeta,
        fallbackMethod.isAcceptableOrUnknown(
          data['fallback_method']!,
          _fallbackMethodMeta,
        ),
      );
    }
    if (data.containsKey('auto_lock_seconds')) {
      context.handle(
        _autoLockSecondsMeta,
        autoLockSeconds.isAcceptableOrUnknown(
          data['auto_lock_seconds']!,
          _autoLockSecondsMeta,
        ),
      );
    }
    if (data.containsKey('protect_recent_apps')) {
      context.handle(
        _protectRecentAppsMeta,
        protectRecentApps.isAcceptableOrUnknown(
          data['protect_recent_apps']!,
          _protectRecentAppsMeta,
        ),
      );
    }
    if (data.containsKey('protect_sensitive_screens')) {
      context.handle(
        _protectSensitiveScreensMeta,
        protectSensitiveScreens.isAcceptableOrUnknown(
          data['protect_sensitive_screens']!,
          _protectSensitiveScreensMeta,
        ),
      );
    }
    if (data.containsKey('hide_notification_content')) {
      context.handle(
        _hideNotificationContentMeta,
        hideNotificationContent.isAcceptableOrUnknown(
          data['hide_notification_content']!,
          _hideNotificationContentMeta,
        ),
      );
    }
    if (data.containsKey('allow_device_recovery')) {
      context.handle(
        _allowDeviceRecoveryMeta,
        allowDeviceRecovery.isAcceptableOrUnknown(
          data['allow_device_recovery']!,
          _allowDeviceRecoveryMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  SecurityPreferenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SecurityPreferenceRow(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      appLockEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}app_lock_enabled'],
      )!,
      authenticationMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authentication_method'],
      )!,
      biometricEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_enabled'],
      )!,
      fallbackMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fallback_method'],
      ),
      autoLockSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}auto_lock_seconds'],
      )!,
      protectRecentApps: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}protect_recent_apps'],
      )!,
      protectSensitiveScreens: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}protect_sensitive_screens'],
      )!,
      hideNotificationContent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hide_notification_content'],
      )!,
      allowDeviceRecovery: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_device_recovery'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SecurityPreferencesTable createAlias(String alias) {
    return $SecurityPreferencesTable(attachedDatabase, alias);
  }
}

class SecurityPreferenceRow extends DataClass
    implements Insertable<SecurityPreferenceRow> {
  final String userId;
  final bool appLockEnabled;
  final String authenticationMethod;
  final bool biometricEnabled;
  final String? fallbackMethod;
  final int autoLockSeconds;
  final bool protectRecentApps;
  final bool protectSensitiveScreens;
  final bool hideNotificationContent;
  final bool allowDeviceRecovery;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SecurityPreferenceRow({
    required this.userId,
    required this.appLockEnabled,
    required this.authenticationMethod,
    required this.biometricEnabled,
    this.fallbackMethod,
    required this.autoLockSeconds,
    required this.protectRecentApps,
    required this.protectSensitiveScreens,
    required this.hideNotificationContent,
    required this.allowDeviceRecovery,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['app_lock_enabled'] = Variable<bool>(appLockEnabled);
    map['authentication_method'] = Variable<String>(authenticationMethod);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    if (!nullToAbsent || fallbackMethod != null) {
      map['fallback_method'] = Variable<String>(fallbackMethod);
    }
    map['auto_lock_seconds'] = Variable<int>(autoLockSeconds);
    map['protect_recent_apps'] = Variable<bool>(protectRecentApps);
    map['protect_sensitive_screens'] = Variable<bool>(protectSensitiveScreens);
    map['hide_notification_content'] = Variable<bool>(hideNotificationContent);
    map['allow_device_recovery'] = Variable<bool>(allowDeviceRecovery);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SecurityPreferencesCompanion toCompanion(bool nullToAbsent) {
    return SecurityPreferencesCompanion(
      userId: Value(userId),
      appLockEnabled: Value(appLockEnabled),
      authenticationMethod: Value(authenticationMethod),
      biometricEnabled: Value(biometricEnabled),
      fallbackMethod: fallbackMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(fallbackMethod),
      autoLockSeconds: Value(autoLockSeconds),
      protectRecentApps: Value(protectRecentApps),
      protectSensitiveScreens: Value(protectSensitiveScreens),
      hideNotificationContent: Value(hideNotificationContent),
      allowDeviceRecovery: Value(allowDeviceRecovery),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SecurityPreferenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SecurityPreferenceRow(
      userId: serializer.fromJson<String>(json['userId']),
      appLockEnabled: serializer.fromJson<bool>(json['appLockEnabled']),
      authenticationMethod: serializer.fromJson<String>(
        json['authenticationMethod'],
      ),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      fallbackMethod: serializer.fromJson<String?>(json['fallbackMethod']),
      autoLockSeconds: serializer.fromJson<int>(json['autoLockSeconds']),
      protectRecentApps: serializer.fromJson<bool>(json['protectRecentApps']),
      protectSensitiveScreens: serializer.fromJson<bool>(
        json['protectSensitiveScreens'],
      ),
      hideNotificationContent: serializer.fromJson<bool>(
        json['hideNotificationContent'],
      ),
      allowDeviceRecovery: serializer.fromJson<bool>(
        json['allowDeviceRecovery'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'appLockEnabled': serializer.toJson<bool>(appLockEnabled),
      'authenticationMethod': serializer.toJson<String>(authenticationMethod),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'fallbackMethod': serializer.toJson<String?>(fallbackMethod),
      'autoLockSeconds': serializer.toJson<int>(autoLockSeconds),
      'protectRecentApps': serializer.toJson<bool>(protectRecentApps),
      'protectSensitiveScreens': serializer.toJson<bool>(
        protectSensitiveScreens,
      ),
      'hideNotificationContent': serializer.toJson<bool>(
        hideNotificationContent,
      ),
      'allowDeviceRecovery': serializer.toJson<bool>(allowDeviceRecovery),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SecurityPreferenceRow copyWith({
    String? userId,
    bool? appLockEnabled,
    String? authenticationMethod,
    bool? biometricEnabled,
    Value<String?> fallbackMethod = const Value.absent(),
    int? autoLockSeconds,
    bool? protectRecentApps,
    bool? protectSensitiveScreens,
    bool? hideNotificationContent,
    bool? allowDeviceRecovery,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SecurityPreferenceRow(
    userId: userId ?? this.userId,
    appLockEnabled: appLockEnabled ?? this.appLockEnabled,
    authenticationMethod: authenticationMethod ?? this.authenticationMethod,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    fallbackMethod: fallbackMethod.present
        ? fallbackMethod.value
        : this.fallbackMethod,
    autoLockSeconds: autoLockSeconds ?? this.autoLockSeconds,
    protectRecentApps: protectRecentApps ?? this.protectRecentApps,
    protectSensitiveScreens:
        protectSensitiveScreens ?? this.protectSensitiveScreens,
    hideNotificationContent:
        hideNotificationContent ?? this.hideNotificationContent,
    allowDeviceRecovery: allowDeviceRecovery ?? this.allowDeviceRecovery,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SecurityPreferenceRow copyWithCompanion(SecurityPreferencesCompanion data) {
    return SecurityPreferenceRow(
      userId: data.userId.present ? data.userId.value : this.userId,
      appLockEnabled: data.appLockEnabled.present
          ? data.appLockEnabled.value
          : this.appLockEnabled,
      authenticationMethod: data.authenticationMethod.present
          ? data.authenticationMethod.value
          : this.authenticationMethod,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      fallbackMethod: data.fallbackMethod.present
          ? data.fallbackMethod.value
          : this.fallbackMethod,
      autoLockSeconds: data.autoLockSeconds.present
          ? data.autoLockSeconds.value
          : this.autoLockSeconds,
      protectRecentApps: data.protectRecentApps.present
          ? data.protectRecentApps.value
          : this.protectRecentApps,
      protectSensitiveScreens: data.protectSensitiveScreens.present
          ? data.protectSensitiveScreens.value
          : this.protectSensitiveScreens,
      hideNotificationContent: data.hideNotificationContent.present
          ? data.hideNotificationContent.value
          : this.hideNotificationContent,
      allowDeviceRecovery: data.allowDeviceRecovery.present
          ? data.allowDeviceRecovery.value
          : this.allowDeviceRecovery,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SecurityPreferenceRow(')
          ..write('userId: $userId, ')
          ..write('appLockEnabled: $appLockEnabled, ')
          ..write('authenticationMethod: $authenticationMethod, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('fallbackMethod: $fallbackMethod, ')
          ..write('autoLockSeconds: $autoLockSeconds, ')
          ..write('protectRecentApps: $protectRecentApps, ')
          ..write('protectSensitiveScreens: $protectSensitiveScreens, ')
          ..write('hideNotificationContent: $hideNotificationContent, ')
          ..write('allowDeviceRecovery: $allowDeviceRecovery, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    appLockEnabled,
    authenticationMethod,
    biometricEnabled,
    fallbackMethod,
    autoLockSeconds,
    protectRecentApps,
    protectSensitiveScreens,
    hideNotificationContent,
    allowDeviceRecovery,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SecurityPreferenceRow &&
          other.userId == this.userId &&
          other.appLockEnabled == this.appLockEnabled &&
          other.authenticationMethod == this.authenticationMethod &&
          other.biometricEnabled == this.biometricEnabled &&
          other.fallbackMethod == this.fallbackMethod &&
          other.autoLockSeconds == this.autoLockSeconds &&
          other.protectRecentApps == this.protectRecentApps &&
          other.protectSensitiveScreens == this.protectSensitiveScreens &&
          other.hideNotificationContent == this.hideNotificationContent &&
          other.allowDeviceRecovery == this.allowDeviceRecovery &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SecurityPreferencesCompanion
    extends UpdateCompanion<SecurityPreferenceRow> {
  final Value<String> userId;
  final Value<bool> appLockEnabled;
  final Value<String> authenticationMethod;
  final Value<bool> biometricEnabled;
  final Value<String?> fallbackMethod;
  final Value<int> autoLockSeconds;
  final Value<bool> protectRecentApps;
  final Value<bool> protectSensitiveScreens;
  final Value<bool> hideNotificationContent;
  final Value<bool> allowDeviceRecovery;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SecurityPreferencesCompanion({
    this.userId = const Value.absent(),
    this.appLockEnabled = const Value.absent(),
    this.authenticationMethod = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.fallbackMethod = const Value.absent(),
    this.autoLockSeconds = const Value.absent(),
    this.protectRecentApps = const Value.absent(),
    this.protectSensitiveScreens = const Value.absent(),
    this.hideNotificationContent = const Value.absent(),
    this.allowDeviceRecovery = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SecurityPreferencesCompanion.insert({
    required String userId,
    this.appLockEnabled = const Value.absent(),
    this.authenticationMethod = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.fallbackMethod = const Value.absent(),
    this.autoLockSeconds = const Value.absent(),
    this.protectRecentApps = const Value.absent(),
    this.protectSensitiveScreens = const Value.absent(),
    this.hideNotificationContent = const Value.absent(),
    this.allowDeviceRecovery = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SecurityPreferenceRow> custom({
    Expression<String>? userId,
    Expression<bool>? appLockEnabled,
    Expression<String>? authenticationMethod,
    Expression<bool>? biometricEnabled,
    Expression<String>? fallbackMethod,
    Expression<int>? autoLockSeconds,
    Expression<bool>? protectRecentApps,
    Expression<bool>? protectSensitiveScreens,
    Expression<bool>? hideNotificationContent,
    Expression<bool>? allowDeviceRecovery,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (appLockEnabled != null) 'app_lock_enabled': appLockEnabled,
      if (authenticationMethod != null)
        'authentication_method': authenticationMethod,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (fallbackMethod != null) 'fallback_method': fallbackMethod,
      if (autoLockSeconds != null) 'auto_lock_seconds': autoLockSeconds,
      if (protectRecentApps != null) 'protect_recent_apps': protectRecentApps,
      if (protectSensitiveScreens != null)
        'protect_sensitive_screens': protectSensitiveScreens,
      if (hideNotificationContent != null)
        'hide_notification_content': hideNotificationContent,
      if (allowDeviceRecovery != null)
        'allow_device_recovery': allowDeviceRecovery,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SecurityPreferencesCompanion copyWith({
    Value<String>? userId,
    Value<bool>? appLockEnabled,
    Value<String>? authenticationMethod,
    Value<bool>? biometricEnabled,
    Value<String?>? fallbackMethod,
    Value<int>? autoLockSeconds,
    Value<bool>? protectRecentApps,
    Value<bool>? protectSensitiveScreens,
    Value<bool>? hideNotificationContent,
    Value<bool>? allowDeviceRecovery,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SecurityPreferencesCompanion(
      userId: userId ?? this.userId,
      appLockEnabled: appLockEnabled ?? this.appLockEnabled,
      authenticationMethod: authenticationMethod ?? this.authenticationMethod,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      fallbackMethod: fallbackMethod ?? this.fallbackMethod,
      autoLockSeconds: autoLockSeconds ?? this.autoLockSeconds,
      protectRecentApps: protectRecentApps ?? this.protectRecentApps,
      protectSensitiveScreens:
          protectSensitiveScreens ?? this.protectSensitiveScreens,
      hideNotificationContent:
          hideNotificationContent ?? this.hideNotificationContent,
      allowDeviceRecovery: allowDeviceRecovery ?? this.allowDeviceRecovery,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (appLockEnabled.present) {
      map['app_lock_enabled'] = Variable<bool>(appLockEnabled.value);
    }
    if (authenticationMethod.present) {
      map['authentication_method'] = Variable<String>(
        authenticationMethod.value,
      );
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (fallbackMethod.present) {
      map['fallback_method'] = Variable<String>(fallbackMethod.value);
    }
    if (autoLockSeconds.present) {
      map['auto_lock_seconds'] = Variable<int>(autoLockSeconds.value);
    }
    if (protectRecentApps.present) {
      map['protect_recent_apps'] = Variable<bool>(protectRecentApps.value);
    }
    if (protectSensitiveScreens.present) {
      map['protect_sensitive_screens'] = Variable<bool>(
        protectSensitiveScreens.value,
      );
    }
    if (hideNotificationContent.present) {
      map['hide_notification_content'] = Variable<bool>(
        hideNotificationContent.value,
      );
    }
    if (allowDeviceRecovery.present) {
      map['allow_device_recovery'] = Variable<bool>(allowDeviceRecovery.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SecurityPreferencesCompanion(')
          ..write('userId: $userId, ')
          ..write('appLockEnabled: $appLockEnabled, ')
          ..write('authenticationMethod: $authenticationMethod, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('fallbackMethod: $fallbackMethod, ')
          ..write('autoLockSeconds: $autoLockSeconds, ')
          ..write('protectRecentApps: $protectRecentApps, ')
          ..write('protectSensitiveScreens: $protectSensitiveScreens, ')
          ..write('hideNotificationContent: $hideNotificationContent, ')
          ..write('allowDeviceRecovery: $allowDeviceRecovery, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SecurityEventsTable extends SecurityEvents
    with TableInfo<$SecurityEventsTable, SecurityEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SecurityEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authenticationMethodMeta =
      const VerificationMeta('authenticationMethod');
  @override
  late final GeneratedColumn<String> authenticationMethod =
      GeneratedColumn<String>(
        'authentication_method',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _successMeta = const VerificationMeta(
    'success',
  );
  @override
  late final GeneratedColumn<bool> success = GeneratedColumn<bool>(
    'success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("success" IN (0, 1))',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    eventType,
    authenticationMethod,
    success,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'security_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<SecurityEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('authentication_method')) {
      context.handle(
        _authenticationMethodMeta,
        authenticationMethod.isAcceptableOrUnknown(
          data['authentication_method']!,
          _authenticationMethodMeta,
        ),
      );
    }
    if (data.containsKey('success')) {
      context.handle(
        _successMeta,
        success.isAcceptableOrUnknown(data['success']!, _successMeta),
      );
    } else if (isInserting) {
      context.missing(_successMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SecurityEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SecurityEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      authenticationMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authentication_method'],
      ),
      success: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}success'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SecurityEventsTable createAlias(String alias) {
    return $SecurityEventsTable(attachedDatabase, alias);
  }
}

class SecurityEvent extends DataClass implements Insertable<SecurityEvent> {
  final String id;
  final String userId;
  final String eventType;
  final String? authenticationMethod;
  final bool success;
  final DateTime createdAt;
  const SecurityEvent({
    required this.id,
    required this.userId,
    required this.eventType,
    this.authenticationMethod,
    required this.success,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['event_type'] = Variable<String>(eventType);
    if (!nullToAbsent || authenticationMethod != null) {
      map['authentication_method'] = Variable<String>(authenticationMethod);
    }
    map['success'] = Variable<bool>(success);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SecurityEventsCompanion toCompanion(bool nullToAbsent) {
    return SecurityEventsCompanion(
      id: Value(id),
      userId: Value(userId),
      eventType: Value(eventType),
      authenticationMethod: authenticationMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(authenticationMethod),
      success: Value(success),
      createdAt: Value(createdAt),
    );
  }

  factory SecurityEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SecurityEvent(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      authenticationMethod: serializer.fromJson<String?>(
        json['authenticationMethod'],
      ),
      success: serializer.fromJson<bool>(json['success']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'eventType': serializer.toJson<String>(eventType),
      'authenticationMethod': serializer.toJson<String?>(authenticationMethod),
      'success': serializer.toJson<bool>(success),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SecurityEvent copyWith({
    String? id,
    String? userId,
    String? eventType,
    Value<String?> authenticationMethod = const Value.absent(),
    bool? success,
    DateTime? createdAt,
  }) => SecurityEvent(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    eventType: eventType ?? this.eventType,
    authenticationMethod: authenticationMethod.present
        ? authenticationMethod.value
        : this.authenticationMethod,
    success: success ?? this.success,
    createdAt: createdAt ?? this.createdAt,
  );
  SecurityEvent copyWithCompanion(SecurityEventsCompanion data) {
    return SecurityEvent(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      authenticationMethod: data.authenticationMethod.present
          ? data.authenticationMethod.value
          : this.authenticationMethod,
      success: data.success.present ? data.success.value : this.success,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SecurityEvent(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('eventType: $eventType, ')
          ..write('authenticationMethod: $authenticationMethod, ')
          ..write('success: $success, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    eventType,
    authenticationMethod,
    success,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SecurityEvent &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.eventType == this.eventType &&
          other.authenticationMethod == this.authenticationMethod &&
          other.success == this.success &&
          other.createdAt == this.createdAt);
}

class SecurityEventsCompanion extends UpdateCompanion<SecurityEvent> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> eventType;
  final Value<String?> authenticationMethod;
  final Value<bool> success;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SecurityEventsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.authenticationMethod = const Value.absent(),
    this.success = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SecurityEventsCompanion.insert({
    required String id,
    required String userId,
    required String eventType,
    this.authenticationMethod = const Value.absent(),
    required bool success,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       eventType = Value(eventType),
       success = Value(success),
       createdAt = Value(createdAt);
  static Insertable<SecurityEvent> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? eventType,
    Expression<String>? authenticationMethod,
    Expression<bool>? success,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (eventType != null) 'event_type': eventType,
      if (authenticationMethod != null)
        'authentication_method': authenticationMethod,
      if (success != null) 'success': success,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SecurityEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? eventType,
    Value<String?>? authenticationMethod,
    Value<bool>? success,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SecurityEventsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      eventType: eventType ?? this.eventType,
      authenticationMethod: authenticationMethod ?? this.authenticationMethod,
      success: success ?? this.success,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (authenticationMethod.present) {
      map['authentication_method'] = Variable<String>(
        authenticationMethod.value,
      );
    }
    if (success.present) {
      map['success'] = Variable<bool>(success.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SecurityEventsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('eventType: $eventType, ')
          ..write('authenticationMethod: $authenticationMethod, ')
          ..write('success: $success, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyAdherenceRecordsTable extends DailyAdherenceRecords
    with TableInfo<$DailyAdherenceRecordsTable, DailyAdherenceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyAdherenceRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<String> dayKey = GeneratedColumn<String>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalStateMeta = const VerificationMeta(
    'goalState',
  );
  @override
  late final GeneratedColumn<String> goalState = GeneratedColumn<String>(
    'goal_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalValueMeta = const VerificationMeta(
    'goalValue',
  );
  @override
  late final GeneratedColumn<double> goalValue = GeneratedColumn<double>(
    'goal_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _registeredValueMeta = const VerificationMeta(
    'registeredValue',
  );
  @override
  late final GeneratedColumn<double> registeredValue = GeneratedColumn<double>(
    'registered_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _percentMeta = const VerificationMeta(
    'percent',
  );
  @override
  late final GeneratedColumn<double> percent = GeneratedColumn<double>(
    'percent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _goalVersionIdMeta = const VerificationMeta(
    'goalVersionId',
  );
  @override
  late final GeneratedColumn<String> goalVersionId = GeneratedColumn<String>(
    'goal_version_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasRecordsMeta = const VerificationMeta(
    'hasRecords',
  );
  @override
  late final GeneratedColumn<bool> hasRecords = GeneratedColumn<bool>(
    'has_records',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_records" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _finalizedMeta = const VerificationMeta(
    'finalized',
  );
  @override
  late final GeneratedColumn<bool> finalized = GeneratedColumn<bool>(
    'finalized',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("finalized" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _computedAtMeta = const VerificationMeta(
    'computedAt',
  );
  @override
  late final GeneratedColumn<DateTime> computedAt = GeneratedColumn<DateTime>(
    'computed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayKey,
    category,
    goalState,
    goalValue,
    registeredValue,
    percent,
    goalVersionId,
    hasRecords,
    finalized,
    computedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_adherence_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyAdherenceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('goal_state')) {
      context.handle(
        _goalStateMeta,
        goalState.isAcceptableOrUnknown(data['goal_state']!, _goalStateMeta),
      );
    } else if (isInserting) {
      context.missing(_goalStateMeta);
    }
    if (data.containsKey('goal_value')) {
      context.handle(
        _goalValueMeta,
        goalValue.isAcceptableOrUnknown(data['goal_value']!, _goalValueMeta),
      );
    }
    if (data.containsKey('registered_value')) {
      context.handle(
        _registeredValueMeta,
        registeredValue.isAcceptableOrUnknown(
          data['registered_value']!,
          _registeredValueMeta,
        ),
      );
    }
    if (data.containsKey('percent')) {
      context.handle(
        _percentMeta,
        percent.isAcceptableOrUnknown(data['percent']!, _percentMeta),
      );
    }
    if (data.containsKey('goal_version_id')) {
      context.handle(
        _goalVersionIdMeta,
        goalVersionId.isAcceptableOrUnknown(
          data['goal_version_id']!,
          _goalVersionIdMeta,
        ),
      );
    }
    if (data.containsKey('has_records')) {
      context.handle(
        _hasRecordsMeta,
        hasRecords.isAcceptableOrUnknown(data['has_records']!, _hasRecordsMeta),
      );
    }
    if (data.containsKey('finalized')) {
      context.handle(
        _finalizedMeta,
        finalized.isAcceptableOrUnknown(data['finalized']!, _finalizedMeta),
      );
    }
    if (data.containsKey('computed_at')) {
      context.handle(
        _computedAtMeta,
        computedAt.isAcceptableOrUnknown(data['computed_at']!, _computedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_computedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {dayKey, category},
  ];
  @override
  DailyAdherenceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyAdherenceRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_key'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      goalState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_state'],
      )!,
      goalValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}goal_value'],
      ),
      registeredValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}registered_value'],
      ),
      percent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}percent'],
      ),
      goalVersionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_version_id'],
      ),
      hasRecords: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_records'],
      )!,
      finalized: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}finalized'],
      )!,
      computedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}computed_at'],
      )!,
    );
  }

  @override
  $DailyAdherenceRecordsTable createAlias(String alias) {
    return $DailyAdherenceRecordsTable(attachedDatabase, alias);
  }
}

class DailyAdherenceRecord extends DataClass
    implements Insertable<DailyAdherenceRecord> {
  final String id;
  final String dayKey;
  final String category;
  final String goalState;
  final double? goalValue;
  final double? registeredValue;
  final double? percent;
  final String? goalVersionId;
  final bool hasRecords;
  final bool finalized;
  final DateTime computedAt;
  const DailyAdherenceRecord({
    required this.id,
    required this.dayKey,
    required this.category,
    required this.goalState,
    this.goalValue,
    this.registeredValue,
    this.percent,
    this.goalVersionId,
    required this.hasRecords,
    required this.finalized,
    required this.computedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['day_key'] = Variable<String>(dayKey);
    map['category'] = Variable<String>(category);
    map['goal_state'] = Variable<String>(goalState);
    if (!nullToAbsent || goalValue != null) {
      map['goal_value'] = Variable<double>(goalValue);
    }
    if (!nullToAbsent || registeredValue != null) {
      map['registered_value'] = Variable<double>(registeredValue);
    }
    if (!nullToAbsent || percent != null) {
      map['percent'] = Variable<double>(percent);
    }
    if (!nullToAbsent || goalVersionId != null) {
      map['goal_version_id'] = Variable<String>(goalVersionId);
    }
    map['has_records'] = Variable<bool>(hasRecords);
    map['finalized'] = Variable<bool>(finalized);
    map['computed_at'] = Variable<DateTime>(computedAt);
    return map;
  }

  DailyAdherenceRecordsCompanion toCompanion(bool nullToAbsent) {
    return DailyAdherenceRecordsCompanion(
      id: Value(id),
      dayKey: Value(dayKey),
      category: Value(category),
      goalState: Value(goalState),
      goalValue: goalValue == null && nullToAbsent
          ? const Value.absent()
          : Value(goalValue),
      registeredValue: registeredValue == null && nullToAbsent
          ? const Value.absent()
          : Value(registeredValue),
      percent: percent == null && nullToAbsent
          ? const Value.absent()
          : Value(percent),
      goalVersionId: goalVersionId == null && nullToAbsent
          ? const Value.absent()
          : Value(goalVersionId),
      hasRecords: Value(hasRecords),
      finalized: Value(finalized),
      computedAt: Value(computedAt),
    );
  }

  factory DailyAdherenceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyAdherenceRecord(
      id: serializer.fromJson<String>(json['id']),
      dayKey: serializer.fromJson<String>(json['dayKey']),
      category: serializer.fromJson<String>(json['category']),
      goalState: serializer.fromJson<String>(json['goalState']),
      goalValue: serializer.fromJson<double?>(json['goalValue']),
      registeredValue: serializer.fromJson<double?>(json['registeredValue']),
      percent: serializer.fromJson<double?>(json['percent']),
      goalVersionId: serializer.fromJson<String?>(json['goalVersionId']),
      hasRecords: serializer.fromJson<bool>(json['hasRecords']),
      finalized: serializer.fromJson<bool>(json['finalized']),
      computedAt: serializer.fromJson<DateTime>(json['computedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dayKey': serializer.toJson<String>(dayKey),
      'category': serializer.toJson<String>(category),
      'goalState': serializer.toJson<String>(goalState),
      'goalValue': serializer.toJson<double?>(goalValue),
      'registeredValue': serializer.toJson<double?>(registeredValue),
      'percent': serializer.toJson<double?>(percent),
      'goalVersionId': serializer.toJson<String?>(goalVersionId),
      'hasRecords': serializer.toJson<bool>(hasRecords),
      'finalized': serializer.toJson<bool>(finalized),
      'computedAt': serializer.toJson<DateTime>(computedAt),
    };
  }

  DailyAdherenceRecord copyWith({
    String? id,
    String? dayKey,
    String? category,
    String? goalState,
    Value<double?> goalValue = const Value.absent(),
    Value<double?> registeredValue = const Value.absent(),
    Value<double?> percent = const Value.absent(),
    Value<String?> goalVersionId = const Value.absent(),
    bool? hasRecords,
    bool? finalized,
    DateTime? computedAt,
  }) => DailyAdherenceRecord(
    id: id ?? this.id,
    dayKey: dayKey ?? this.dayKey,
    category: category ?? this.category,
    goalState: goalState ?? this.goalState,
    goalValue: goalValue.present ? goalValue.value : this.goalValue,
    registeredValue: registeredValue.present
        ? registeredValue.value
        : this.registeredValue,
    percent: percent.present ? percent.value : this.percent,
    goalVersionId: goalVersionId.present
        ? goalVersionId.value
        : this.goalVersionId,
    hasRecords: hasRecords ?? this.hasRecords,
    finalized: finalized ?? this.finalized,
    computedAt: computedAt ?? this.computedAt,
  );
  DailyAdherenceRecord copyWithCompanion(DailyAdherenceRecordsCompanion data) {
    return DailyAdherenceRecord(
      id: data.id.present ? data.id.value : this.id,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      category: data.category.present ? data.category.value : this.category,
      goalState: data.goalState.present ? data.goalState.value : this.goalState,
      goalValue: data.goalValue.present ? data.goalValue.value : this.goalValue,
      registeredValue: data.registeredValue.present
          ? data.registeredValue.value
          : this.registeredValue,
      percent: data.percent.present ? data.percent.value : this.percent,
      goalVersionId: data.goalVersionId.present
          ? data.goalVersionId.value
          : this.goalVersionId,
      hasRecords: data.hasRecords.present
          ? data.hasRecords.value
          : this.hasRecords,
      finalized: data.finalized.present ? data.finalized.value : this.finalized,
      computedAt: data.computedAt.present
          ? data.computedAt.value
          : this.computedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyAdherenceRecord(')
          ..write('id: $id, ')
          ..write('dayKey: $dayKey, ')
          ..write('category: $category, ')
          ..write('goalState: $goalState, ')
          ..write('goalValue: $goalValue, ')
          ..write('registeredValue: $registeredValue, ')
          ..write('percent: $percent, ')
          ..write('goalVersionId: $goalVersionId, ')
          ..write('hasRecords: $hasRecords, ')
          ..write('finalized: $finalized, ')
          ..write('computedAt: $computedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dayKey,
    category,
    goalState,
    goalValue,
    registeredValue,
    percent,
    goalVersionId,
    hasRecords,
    finalized,
    computedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyAdherenceRecord &&
          other.id == this.id &&
          other.dayKey == this.dayKey &&
          other.category == this.category &&
          other.goalState == this.goalState &&
          other.goalValue == this.goalValue &&
          other.registeredValue == this.registeredValue &&
          other.percent == this.percent &&
          other.goalVersionId == this.goalVersionId &&
          other.hasRecords == this.hasRecords &&
          other.finalized == this.finalized &&
          other.computedAt == this.computedAt);
}

class DailyAdherenceRecordsCompanion
    extends UpdateCompanion<DailyAdherenceRecord> {
  final Value<String> id;
  final Value<String> dayKey;
  final Value<String> category;
  final Value<String> goalState;
  final Value<double?> goalValue;
  final Value<double?> registeredValue;
  final Value<double?> percent;
  final Value<String?> goalVersionId;
  final Value<bool> hasRecords;
  final Value<bool> finalized;
  final Value<DateTime> computedAt;
  final Value<int> rowid;
  const DailyAdherenceRecordsCompanion({
    this.id = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.category = const Value.absent(),
    this.goalState = const Value.absent(),
    this.goalValue = const Value.absent(),
    this.registeredValue = const Value.absent(),
    this.percent = const Value.absent(),
    this.goalVersionId = const Value.absent(),
    this.hasRecords = const Value.absent(),
    this.finalized = const Value.absent(),
    this.computedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyAdherenceRecordsCompanion.insert({
    required String id,
    required String dayKey,
    required String category,
    required String goalState,
    this.goalValue = const Value.absent(),
    this.registeredValue = const Value.absent(),
    this.percent = const Value.absent(),
    this.goalVersionId = const Value.absent(),
    this.hasRecords = const Value.absent(),
    this.finalized = const Value.absent(),
    required DateTime computedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dayKey = Value(dayKey),
       category = Value(category),
       goalState = Value(goalState),
       computedAt = Value(computedAt);
  static Insertable<DailyAdherenceRecord> custom({
    Expression<String>? id,
    Expression<String>? dayKey,
    Expression<String>? category,
    Expression<String>? goalState,
    Expression<double>? goalValue,
    Expression<double>? registeredValue,
    Expression<double>? percent,
    Expression<String>? goalVersionId,
    Expression<bool>? hasRecords,
    Expression<bool>? finalized,
    Expression<DateTime>? computedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayKey != null) 'day_key': dayKey,
      if (category != null) 'category': category,
      if (goalState != null) 'goal_state': goalState,
      if (goalValue != null) 'goal_value': goalValue,
      if (registeredValue != null) 'registered_value': registeredValue,
      if (percent != null) 'percent': percent,
      if (goalVersionId != null) 'goal_version_id': goalVersionId,
      if (hasRecords != null) 'has_records': hasRecords,
      if (finalized != null) 'finalized': finalized,
      if (computedAt != null) 'computed_at': computedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyAdherenceRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? dayKey,
    Value<String>? category,
    Value<String>? goalState,
    Value<double?>? goalValue,
    Value<double?>? registeredValue,
    Value<double?>? percent,
    Value<String?>? goalVersionId,
    Value<bool>? hasRecords,
    Value<bool>? finalized,
    Value<DateTime>? computedAt,
    Value<int>? rowid,
  }) {
    return DailyAdherenceRecordsCompanion(
      id: id ?? this.id,
      dayKey: dayKey ?? this.dayKey,
      category: category ?? this.category,
      goalState: goalState ?? this.goalState,
      goalValue: goalValue ?? this.goalValue,
      registeredValue: registeredValue ?? this.registeredValue,
      percent: percent ?? this.percent,
      goalVersionId: goalVersionId ?? this.goalVersionId,
      hasRecords: hasRecords ?? this.hasRecords,
      finalized: finalized ?? this.finalized,
      computedAt: computedAt ?? this.computedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<String>(dayKey.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (goalState.present) {
      map['goal_state'] = Variable<String>(goalState.value);
    }
    if (goalValue.present) {
      map['goal_value'] = Variable<double>(goalValue.value);
    }
    if (registeredValue.present) {
      map['registered_value'] = Variable<double>(registeredValue.value);
    }
    if (percent.present) {
      map['percent'] = Variable<double>(percent.value);
    }
    if (goalVersionId.present) {
      map['goal_version_id'] = Variable<String>(goalVersionId.value);
    }
    if (hasRecords.present) {
      map['has_records'] = Variable<bool>(hasRecords.value);
    }
    if (finalized.present) {
      map['finalized'] = Variable<bool>(finalized.value);
    }
    if (computedAt.present) {
      map['computed_at'] = Variable<DateTime>(computedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyAdherenceRecordsCompanion(')
          ..write('id: $id, ')
          ..write('dayKey: $dayKey, ')
          ..write('category: $category, ')
          ..write('goalState: $goalState, ')
          ..write('goalValue: $goalValue, ')
          ..write('registeredValue: $registeredValue, ')
          ..write('percent: $percent, ')
          ..write('goalVersionId: $goalVersionId, ')
          ..write('hasRecords: $hasRecords, ')
          ..write('finalized: $finalized, ')
          ..write('computedAt: $computedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChallengeProgressTable extends ChallengeProgress
    with TableInfo<$ChallengeProgressTable, ChallengeProgressRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChallengeProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  @override
  late final GeneratedColumn<String> challengeId = GeneratedColumn<String>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodKeyMeta = const VerificationMeta(
    'periodKey',
  );
  @override
  late final GeneratedColumn<String> periodKey = GeneratedColumn<String>(
    'period_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDayMeta = const VerificationMeta(
    'startDay',
  );
  @override
  late final GeneratedColumn<String> startDay = GeneratedColumn<String>(
    'start_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDayMeta = const VerificationMeta('endDay');
  @override
  late final GeneratedColumn<String> endDay = GeneratedColumn<String>(
    'end_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysMetMeta = const VerificationMeta(
    'daysMet',
  );
  @override
  late final GeneratedColumn<int> daysMet = GeneratedColumn<int>(
    'days_met',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _daysRequiredMeta = const VerificationMeta(
    'daysRequired',
  );
  @override
  late final GeneratedColumn<int> daysRequired = GeneratedColumn<int>(
    'days_required',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    challengeId,
    periodKey,
    startDay,
    endDay,
    daysMet,
    daysRequired,
    status,
    completedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'challenge_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChallengeProgressRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    if (data.containsKey('period_key')) {
      context.handle(
        _periodKeyMeta,
        periodKey.isAcceptableOrUnknown(data['period_key']!, _periodKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_periodKeyMeta);
    }
    if (data.containsKey('start_day')) {
      context.handle(
        _startDayMeta,
        startDay.isAcceptableOrUnknown(data['start_day']!, _startDayMeta),
      );
    } else if (isInserting) {
      context.missing(_startDayMeta);
    }
    if (data.containsKey('end_day')) {
      context.handle(
        _endDayMeta,
        endDay.isAcceptableOrUnknown(data['end_day']!, _endDayMeta),
      );
    } else if (isInserting) {
      context.missing(_endDayMeta);
    }
    if (data.containsKey('days_met')) {
      context.handle(
        _daysMetMeta,
        daysMet.isAcceptableOrUnknown(data['days_met']!, _daysMetMeta),
      );
    }
    if (data.containsKey('days_required')) {
      context.handle(
        _daysRequiredMeta,
        daysRequired.isAcceptableOrUnknown(
          data['days_required']!,
          _daysRequiredMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_daysRequiredMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {challengeId, periodKey},
  ];
  @override
  ChallengeProgressRecord map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChallengeProgressRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challenge_id'],
      )!,
      periodKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_key'],
      )!,
      startDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_day'],
      )!,
      endDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_day'],
      )!,
      daysMet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_met'],
      )!,
      daysRequired: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_required'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ChallengeProgressTable createAlias(String alias) {
    return $ChallengeProgressTable(attachedDatabase, alias);
  }
}

class ChallengeProgressRecord extends DataClass
    implements Insertable<ChallengeProgressRecord> {
  final String id;
  final String challengeId;
  final String periodKey;
  final String startDay;
  final String endDay;
  final int daysMet;
  final int daysRequired;
  final String status;
  final DateTime? completedAt;
  final DateTime updatedAt;
  const ChallengeProgressRecord({
    required this.id,
    required this.challengeId,
    required this.periodKey,
    required this.startDay,
    required this.endDay,
    required this.daysMet,
    required this.daysRequired,
    required this.status,
    this.completedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['challenge_id'] = Variable<String>(challengeId);
    map['period_key'] = Variable<String>(periodKey);
    map['start_day'] = Variable<String>(startDay);
    map['end_day'] = Variable<String>(endDay);
    map['days_met'] = Variable<int>(daysMet);
    map['days_required'] = Variable<int>(daysRequired);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ChallengeProgressCompanion toCompanion(bool nullToAbsent) {
    return ChallengeProgressCompanion(
      id: Value(id),
      challengeId: Value(challengeId),
      periodKey: Value(periodKey),
      startDay: Value(startDay),
      endDay: Value(endDay),
      daysMet: Value(daysMet),
      daysRequired: Value(daysRequired),
      status: Value(status),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ChallengeProgressRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChallengeProgressRecord(
      id: serializer.fromJson<String>(json['id']),
      challengeId: serializer.fromJson<String>(json['challengeId']),
      periodKey: serializer.fromJson<String>(json['periodKey']),
      startDay: serializer.fromJson<String>(json['startDay']),
      endDay: serializer.fromJson<String>(json['endDay']),
      daysMet: serializer.fromJson<int>(json['daysMet']),
      daysRequired: serializer.fromJson<int>(json['daysRequired']),
      status: serializer.fromJson<String>(json['status']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'challengeId': serializer.toJson<String>(challengeId),
      'periodKey': serializer.toJson<String>(periodKey),
      'startDay': serializer.toJson<String>(startDay),
      'endDay': serializer.toJson<String>(endDay),
      'daysMet': serializer.toJson<int>(daysMet),
      'daysRequired': serializer.toJson<int>(daysRequired),
      'status': serializer.toJson<String>(status),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ChallengeProgressRecord copyWith({
    String? id,
    String? challengeId,
    String? periodKey,
    String? startDay,
    String? endDay,
    int? daysMet,
    int? daysRequired,
    String? status,
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => ChallengeProgressRecord(
    id: id ?? this.id,
    challengeId: challengeId ?? this.challengeId,
    periodKey: periodKey ?? this.periodKey,
    startDay: startDay ?? this.startDay,
    endDay: endDay ?? this.endDay,
    daysMet: daysMet ?? this.daysMet,
    daysRequired: daysRequired ?? this.daysRequired,
    status: status ?? this.status,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ChallengeProgressRecord copyWithCompanion(ChallengeProgressCompanion data) {
    return ChallengeProgressRecord(
      id: data.id.present ? data.id.value : this.id,
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
      periodKey: data.periodKey.present ? data.periodKey.value : this.periodKey,
      startDay: data.startDay.present ? data.startDay.value : this.startDay,
      endDay: data.endDay.present ? data.endDay.value : this.endDay,
      daysMet: data.daysMet.present ? data.daysMet.value : this.daysMet,
      daysRequired: data.daysRequired.present
          ? data.daysRequired.value
          : this.daysRequired,
      status: data.status.present ? data.status.value : this.status,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeProgressRecord(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('periodKey: $periodKey, ')
          ..write('startDay: $startDay, ')
          ..write('endDay: $endDay, ')
          ..write('daysMet: $daysMet, ')
          ..write('daysRequired: $daysRequired, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    challengeId,
    periodKey,
    startDay,
    endDay,
    daysMet,
    daysRequired,
    status,
    completedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChallengeProgressRecord &&
          other.id == this.id &&
          other.challengeId == this.challengeId &&
          other.periodKey == this.periodKey &&
          other.startDay == this.startDay &&
          other.endDay == this.endDay &&
          other.daysMet == this.daysMet &&
          other.daysRequired == this.daysRequired &&
          other.status == this.status &&
          other.completedAt == this.completedAt &&
          other.updatedAt == this.updatedAt);
}

class ChallengeProgressCompanion
    extends UpdateCompanion<ChallengeProgressRecord> {
  final Value<String> id;
  final Value<String> challengeId;
  final Value<String> periodKey;
  final Value<String> startDay;
  final Value<String> endDay;
  final Value<int> daysMet;
  final Value<int> daysRequired;
  final Value<String> status;
  final Value<DateTime?> completedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ChallengeProgressCompanion({
    this.id = const Value.absent(),
    this.challengeId = const Value.absent(),
    this.periodKey = const Value.absent(),
    this.startDay = const Value.absent(),
    this.endDay = const Value.absent(),
    this.daysMet = const Value.absent(),
    this.daysRequired = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChallengeProgressCompanion.insert({
    required String id,
    required String challengeId,
    required String periodKey,
    required String startDay,
    required String endDay,
    this.daysMet = const Value.absent(),
    required int daysRequired,
    required String status,
    this.completedAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       challengeId = Value(challengeId),
       periodKey = Value(periodKey),
       startDay = Value(startDay),
       endDay = Value(endDay),
       daysRequired = Value(daysRequired),
       status = Value(status),
       updatedAt = Value(updatedAt);
  static Insertable<ChallengeProgressRecord> custom({
    Expression<String>? id,
    Expression<String>? challengeId,
    Expression<String>? periodKey,
    Expression<String>? startDay,
    Expression<String>? endDay,
    Expression<int>? daysMet,
    Expression<int>? daysRequired,
    Expression<String>? status,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (challengeId != null) 'challenge_id': challengeId,
      if (periodKey != null) 'period_key': periodKey,
      if (startDay != null) 'start_day': startDay,
      if (endDay != null) 'end_day': endDay,
      if (daysMet != null) 'days_met': daysMet,
      if (daysRequired != null) 'days_required': daysRequired,
      if (status != null) 'status': status,
      if (completedAt != null) 'completed_at': completedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChallengeProgressCompanion copyWith({
    Value<String>? id,
    Value<String>? challengeId,
    Value<String>? periodKey,
    Value<String>? startDay,
    Value<String>? endDay,
    Value<int>? daysMet,
    Value<int>? daysRequired,
    Value<String>? status,
    Value<DateTime?>? completedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ChallengeProgressCompanion(
      id: id ?? this.id,
      challengeId: challengeId ?? this.challengeId,
      periodKey: periodKey ?? this.periodKey,
      startDay: startDay ?? this.startDay,
      endDay: endDay ?? this.endDay,
      daysMet: daysMet ?? this.daysMet,
      daysRequired: daysRequired ?? this.daysRequired,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (challengeId.present) {
      map['challenge_id'] = Variable<String>(challengeId.value);
    }
    if (periodKey.present) {
      map['period_key'] = Variable<String>(periodKey.value);
    }
    if (startDay.present) {
      map['start_day'] = Variable<String>(startDay.value);
    }
    if (endDay.present) {
      map['end_day'] = Variable<String>(endDay.value);
    }
    if (daysMet.present) {
      map['days_met'] = Variable<int>(daysMet.value);
    }
    if (daysRequired.present) {
      map['days_required'] = Variable<int>(daysRequired.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChallengeProgressCompanion(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('periodKey: $periodKey, ')
          ..write('startDay: $startDay, ')
          ..write('endDay: $endDay, ')
          ..write('daysMet: $daysMet, ')
          ..write('daysRequired: $daysRequired, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PatientProfilesTable patientProfiles = $PatientProfilesTable(
    this,
  );
  late final $TreatmentDevicesTable treatmentDevices = $TreatmentDevicesTable(
    this,
  );
  late final $PrescriptionsTable prescriptions = $PrescriptionsTable(this);
  late final $WearSessionsTable wearSessions = $WearSessionsTable(this);
  late final $ElasticReplacementsTable elasticReplacements =
      $ElasticReplacementsTable(this);
  late final $DeviceIncidentsTable deviceIncidents = $DeviceIncidentsTable(
    this,
  );
  late final $HygieneLogsTable hygieneLogs = $HygieneLogsTable(this);
  late final $RoutineItemsTable routineItems = $RoutineItemsTable(this);
  late final $TaskCompletionsTable taskCompletions = $TaskCompletionsTable(
    this,
  );
  late final $AlignerCyclesTable alignerCycles = $AlignerCyclesTable(this);
  late final $InstructionsTable instructions = $InstructionsTable(this);
  late final $InstructionAttachmentsTable instructionAttachments =
      $InstructionAttachmentsTable(this);
  late final $InstructionTemplatesTable instructionTemplates =
      $InstructionTemplatesTable(this);
  late final $AppointmentsTable appointments = $AppointmentsTable(this);
  late final $AppointmentHistoryTable appointmentHistory =
      $AppointmentHistoryTable(this);
  late final $DiscomfortLogsTable discomfortLogs = $DiscomfortLogsTable(this);
  late final $DiscomfortAttachmentsTable discomfortAttachments =
      $DiscomfortAttachmentsTable(this);
  late final $ProgressPhotosTable progressPhotos = $ProgressPhotosTable(this);
  late final $TreatmentStagesTable treatmentStages = $TreatmentStagesTable(
    this,
  );
  late final $XpTransactionsTable xpTransactions = $XpTransactionsTable(this);
  late final $UserAchievementsTable userAchievements = $UserAchievementsTable(
    this,
  );
  late final $StreakPausesTable streakPauses = $StreakPausesTable(this);
  late final $UserInventoryTable userInventory = $UserInventoryTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $NotificationHistoryTable notificationHistory =
      $NotificationHistoryTable(this);
  late final $ConsentRecordsTable consentRecords = $ConsentRecordsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $ReportsTable reports = $ReportsTable(this);
  late final $ReportSharesTable reportShares = $ReportSharesTable(this);
  late final $SecurityPreferencesTable securityPreferences =
      $SecurityPreferencesTable(this);
  late final $SecurityEventsTable securityEvents = $SecurityEventsTable(this);
  late final $DailyAdherenceRecordsTable dailyAdherenceRecords =
      $DailyAdherenceRecordsTable(this);
  late final $ChallengeProgressTable challengeProgress =
      $ChallengeProgressTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    patientProfiles,
    treatmentDevices,
    prescriptions,
    wearSessions,
    elasticReplacements,
    deviceIncidents,
    hygieneLogs,
    routineItems,
    taskCompletions,
    alignerCycles,
    instructions,
    instructionAttachments,
    instructionTemplates,
    appointments,
    appointmentHistory,
    discomfortLogs,
    discomfortAttachments,
    progressPhotos,
    treatmentStages,
    xpTransactions,
    userAchievements,
    streakPauses,
    userInventory,
    appSettings,
    notificationHistory,
    consentRecords,
    auditLogs,
    syncQueue,
    reports,
    reportShares,
    securityPreferences,
    securityEvents,
    dailyAdherenceRecords,
    challengeProgress,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'appointments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('appointment_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'discomfort_logs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('discomfort_attachments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'reports',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('report_shares', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PatientProfilesTableCreateCompanionBuilder =
    PatientProfilesCompanion Function({
      required String id,
      required String displayName,
      required String ageRange,
      Value<DateTime?> treatmentStart,
      Value<String?> orthodontistName,
      Value<String?> clinicName,
      Value<int> wakeMinutes,
      Value<int> sleepMinutes,
      Value<String> avatarIcon,
      Value<int> avatarColor,
      Value<String?> photoPath,
      Value<bool> guardianConsent,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PatientProfilesTableUpdateCompanionBuilder =
    PatientProfilesCompanion Function({
      Value<String> id,
      Value<String> displayName,
      Value<String> ageRange,
      Value<DateTime?> treatmentStart,
      Value<String?> orthodontistName,
      Value<String?> clinicName,
      Value<int> wakeMinutes,
      Value<int> sleepMinutes,
      Value<String> avatarIcon,
      Value<int> avatarColor,
      Value<String?> photoPath,
      Value<bool> guardianConsent,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$PatientProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ageRange => $composableBuilder(
    column: $table.ageRange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get treatmentStart => $composableBuilder(
    column: $table.treatmentStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orthodontistName => $composableBuilder(
    column: $table.orthodontistName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicName => $composableBuilder(
    column: $table.clinicName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wakeMinutes => $composableBuilder(
    column: $table.wakeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepMinutes => $composableBuilder(
    column: $table.sleepMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarIcon => $composableBuilder(
    column: $table.avatarIcon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avatarColor => $composableBuilder(
    column: $table.avatarColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get guardianConsent => $composableBuilder(
    column: $table.guardianConsent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PatientProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ageRange => $composableBuilder(
    column: $table.ageRange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get treatmentStart => $composableBuilder(
    column: $table.treatmentStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orthodontistName => $composableBuilder(
    column: $table.orthodontistName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicName => $composableBuilder(
    column: $table.clinicName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wakeMinutes => $composableBuilder(
    column: $table.wakeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepMinutes => $composableBuilder(
    column: $table.sleepMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarIcon => $composableBuilder(
    column: $table.avatarIcon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avatarColor => $composableBuilder(
    column: $table.avatarColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get guardianConsent => $composableBuilder(
    column: $table.guardianConsent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PatientProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PatientProfilesTable> {
  $$PatientProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ageRange =>
      $composableBuilder(column: $table.ageRange, builder: (column) => column);

  GeneratedColumn<DateTime> get treatmentStart => $composableBuilder(
    column: $table.treatmentStart,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orthodontistName => $composableBuilder(
    column: $table.orthodontistName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinicName => $composableBuilder(
    column: $table.clinicName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wakeMinutes => $composableBuilder(
    column: $table.wakeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepMinutes => $composableBuilder(
    column: $table.sleepMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarIcon => $composableBuilder(
    column: $table.avatarIcon,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avatarColor => $composableBuilder(
    column: $table.avatarColor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<bool> get guardianConsent => $composableBuilder(
    column: $table.guardianConsent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PatientProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PatientProfilesTable,
          PatientProfile,
          $$PatientProfilesTableFilterComposer,
          $$PatientProfilesTableOrderingComposer,
          $$PatientProfilesTableAnnotationComposer,
          $$PatientProfilesTableCreateCompanionBuilder,
          $$PatientProfilesTableUpdateCompanionBuilder,
          (
            PatientProfile,
            BaseReferences<
              _$AppDatabase,
              $PatientProfilesTable,
              PatientProfile
            >,
          ),
          PatientProfile,
          PrefetchHooks Function()
        > {
  $$PatientProfilesTableTableManager(
    _$AppDatabase db,
    $PatientProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> ageRange = const Value.absent(),
                Value<DateTime?> treatmentStart = const Value.absent(),
                Value<String?> orthodontistName = const Value.absent(),
                Value<String?> clinicName = const Value.absent(),
                Value<int> wakeMinutes = const Value.absent(),
                Value<int> sleepMinutes = const Value.absent(),
                Value<String> avatarIcon = const Value.absent(),
                Value<int> avatarColor = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> guardianConsent = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientProfilesCompanion(
                id: id,
                displayName: displayName,
                ageRange: ageRange,
                treatmentStart: treatmentStart,
                orthodontistName: orthodontistName,
                clinicName: clinicName,
                wakeMinutes: wakeMinutes,
                sleepMinutes: sleepMinutes,
                avatarIcon: avatarIcon,
                avatarColor: avatarColor,
                photoPath: photoPath,
                guardianConsent: guardianConsent,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String displayName,
                required String ageRange,
                Value<DateTime?> treatmentStart = const Value.absent(),
                Value<String?> orthodontistName = const Value.absent(),
                Value<String?> clinicName = const Value.absent(),
                Value<int> wakeMinutes = const Value.absent(),
                Value<int> sleepMinutes = const Value.absent(),
                Value<String> avatarIcon = const Value.absent(),
                Value<int> avatarColor = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> guardianConsent = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PatientProfilesCompanion.insert(
                id: id,
                displayName: displayName,
                ageRange: ageRange,
                treatmentStart: treatmentStart,
                orthodontistName: orthodontistName,
                clinicName: clinicName,
                wakeMinutes: wakeMinutes,
                sleepMinutes: sleepMinutes,
                avatarIcon: avatarIcon,
                avatarColor: avatarColor,
                photoPath: photoPath,
                guardianConsent: guardianConsent,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PatientProfilesTable, PatientProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PatientProfilesTable,
                    PatientProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PatientProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PatientProfilesTable,
      PatientProfile,
      $$PatientProfilesTableFilterComposer,
      $$PatientProfilesTableOrderingComposer,
      $$PatientProfilesTableAnnotationComposer,
      $$PatientProfilesTableCreateCompanionBuilder,
      $$PatientProfilesTableUpdateCompanionBuilder,
      (
        PatientProfile,
        BaseReferences<_$AppDatabase, $PatientProfilesTable, PatientProfile>,
      ),
      PatientProfile,
      PrefetchHooks Function()
    >;
typedef $$TreatmentDevicesTableCreateCompanionBuilder =
    TreatmentDevicesCompanion Function({
      required String id,
      required String type,
      Value<String?> label,
      Value<DateTime?> startDate,
      Value<bool> active,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$TreatmentDevicesTableUpdateCompanionBuilder =
    TreatmentDevicesCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String?> label,
      Value<DateTime?> startDate,
      Value<bool> active,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$TreatmentDevicesTableFilterComposer
    extends Composer<_$AppDatabase, $TreatmentDevicesTable> {
  $$TreatmentDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreatmentDevicesTableOrderingComposer
    extends Composer<_$AppDatabase, $TreatmentDevicesTable> {
  $$TreatmentDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreatmentDevicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreatmentDevicesTable> {
  $$TreatmentDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$TreatmentDevicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreatmentDevicesTable,
          TreatmentDevice,
          $$TreatmentDevicesTableFilterComposer,
          $$TreatmentDevicesTableOrderingComposer,
          $$TreatmentDevicesTableAnnotationComposer,
          $$TreatmentDevicesTableCreateCompanionBuilder,
          $$TreatmentDevicesTableUpdateCompanionBuilder,
          (
            TreatmentDevice,
            BaseReferences<
              _$AppDatabase,
              $TreatmentDevicesTable,
              TreatmentDevice
            >,
          ),
          TreatmentDevice,
          PrefetchHooks Function()
        > {
  $$TreatmentDevicesTableTableManager(
    _$AppDatabase db,
    $TreatmentDevicesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreatmentDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreatmentDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreatmentDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatmentDevicesCompanion(
                id: id,
                type: type,
                label: label,
                startDate: startDate,
                active: active,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                Value<String?> label = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<bool> active = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => TreatmentDevicesCompanion.insert(
                id: id,
                type: type,
                label: label,
                startDate: startDate,
                active: active,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TreatmentDevicesTable, TreatmentDevice>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TreatmentDevicesTable,
                    TreatmentDevice
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreatmentDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreatmentDevicesTable,
      TreatmentDevice,
      $$TreatmentDevicesTableFilterComposer,
      $$TreatmentDevicesTableOrderingComposer,
      $$TreatmentDevicesTableAnnotationComposer,
      $$TreatmentDevicesTableCreateCompanionBuilder,
      $$TreatmentDevicesTableUpdateCompanionBuilder,
      (
        TreatmentDevice,
        BaseReferences<_$AppDatabase, $TreatmentDevicesTable, TreatmentDevice>,
      ),
      TreatmentDevice,
      PrefetchHooks Function()
    >;
typedef $$PrescriptionsTableCreateCompanionBuilder =
    PrescriptionsCompanion Function({
      required String id,
      required String seriesId,
      Value<int> version,
      required String kind,
      Value<double?> hoursPerDay,
      Value<double?> changeEveryHours,
      Value<String?> wearPeriod,
      Value<String?> scheduleNote,
      Value<DateTime?> startDate,
      Value<DateTime?> reviewDate,
      Value<String?> notes,
      required String source,
      Value<String?> authorName,
      required DateTime createdAt,
      Value<DateTime?> supersededAt,
      Value<String?> elasticType,
      Value<String?> elasticClass,
      Value<String?> elasticSize,
      Value<String?> elasticForce,
      Value<String?> positioning,
      Value<String?> changeProtocol,
      Value<String?> changeSlots,
      Value<int?> changesPerDay,
      Value<String> status,
      Value<DateTime?> endDate,
      Value<int> rowid,
    });
typedef $$PrescriptionsTableUpdateCompanionBuilder =
    PrescriptionsCompanion Function({
      Value<String> id,
      Value<String> seriesId,
      Value<int> version,
      Value<String> kind,
      Value<double?> hoursPerDay,
      Value<double?> changeEveryHours,
      Value<String?> wearPeriod,
      Value<String?> scheduleNote,
      Value<DateTime?> startDate,
      Value<DateTime?> reviewDate,
      Value<String?> notes,
      Value<String> source,
      Value<String?> authorName,
      Value<DateTime> createdAt,
      Value<DateTime?> supersededAt,
      Value<String?> elasticType,
      Value<String?> elasticClass,
      Value<String?> elasticSize,
      Value<String?> elasticForce,
      Value<String?> positioning,
      Value<String?> changeProtocol,
      Value<String?> changeSlots,
      Value<int?> changesPerDay,
      Value<String> status,
      Value<DateTime?> endDate,
      Value<int> rowid,
    });

class $$PrescriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hoursPerDay => $composableBuilder(
    column: $table.hoursPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get changeEveryHours => $composableBuilder(
    column: $table.changeEveryHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wearPeriod => $composableBuilder(
    column: $table.wearPeriod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleNote => $composableBuilder(
    column: $table.scheduleNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewDate => $composableBuilder(
    column: $table.reviewDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get elasticType => $composableBuilder(
    column: $table.elasticType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get elasticClass => $composableBuilder(
    column: $table.elasticClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get elasticSize => $composableBuilder(
    column: $table.elasticSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get elasticForce => $composableBuilder(
    column: $table.elasticForce,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get positioning => $composableBuilder(
    column: $table.positioning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeProtocol => $composableBuilder(
    column: $table.changeProtocol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeSlots => $composableBuilder(
    column: $table.changeSlots,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changesPerDay => $composableBuilder(
    column: $table.changesPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrescriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hoursPerDay => $composableBuilder(
    column: $table.hoursPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get changeEveryHours => $composableBuilder(
    column: $table.changeEveryHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wearPeriod => $composableBuilder(
    column: $table.wearPeriod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleNote => $composableBuilder(
    column: $table.scheduleNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewDate => $composableBuilder(
    column: $table.reviewDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get elasticType => $composableBuilder(
    column: $table.elasticType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get elasticClass => $composableBuilder(
    column: $table.elasticClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get elasticSize => $composableBuilder(
    column: $table.elasticSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get elasticForce => $composableBuilder(
    column: $table.elasticForce,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get positioning => $composableBuilder(
    column: $table.positioning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeProtocol => $composableBuilder(
    column: $table.changeProtocol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeSlots => $composableBuilder(
    column: $table.changeSlots,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changesPerDay => $composableBuilder(
    column: $table.changesPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrescriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescriptionsTable> {
  $$PrescriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get seriesId =>
      $composableBuilder(column: $table.seriesId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<double> get hoursPerDay => $composableBuilder(
    column: $table.hoursPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<double> get changeEveryHours => $composableBuilder(
    column: $table.changeEveryHours,
    builder: (column) => column,
  );

  GeneratedColumn<String> get wearPeriod => $composableBuilder(
    column: $table.wearPeriod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleNote => $composableBuilder(
    column: $table.scheduleNote,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewDate => $composableBuilder(
    column: $table.reviewDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get elasticType => $composableBuilder(
    column: $table.elasticType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get elasticClass => $composableBuilder(
    column: $table.elasticClass,
    builder: (column) => column,
  );

  GeneratedColumn<String> get elasticSize => $composableBuilder(
    column: $table.elasticSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get elasticForce => $composableBuilder(
    column: $table.elasticForce,
    builder: (column) => column,
  );

  GeneratedColumn<String> get positioning => $composableBuilder(
    column: $table.positioning,
    builder: (column) => column,
  );

  GeneratedColumn<String> get changeProtocol => $composableBuilder(
    column: $table.changeProtocol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get changeSlots => $composableBuilder(
    column: $table.changeSlots,
    builder: (column) => column,
  );

  GeneratedColumn<int> get changesPerDay => $composableBuilder(
    column: $table.changesPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);
}

class $$PrescriptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrescriptionsTable,
          Prescription,
          $$PrescriptionsTableFilterComposer,
          $$PrescriptionsTableOrderingComposer,
          $$PrescriptionsTableAnnotationComposer,
          $$PrescriptionsTableCreateCompanionBuilder,
          $$PrescriptionsTableUpdateCompanionBuilder,
          (
            Prescription,
            BaseReferences<_$AppDatabase, $PrescriptionsTable, Prescription>,
          ),
          Prescription,
          PrefetchHooks Function()
        > {
  $$PrescriptionsTableTableManager(_$AppDatabase db, $PrescriptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> seriesId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<double?> hoursPerDay = const Value.absent(),
                Value<double?> changeEveryHours = const Value.absent(),
                Value<String?> wearPeriod = const Value.absent(),
                Value<String?> scheduleNote = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> reviewDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> authorName = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> supersededAt = const Value.absent(),
                Value<String?> elasticType = const Value.absent(),
                Value<String?> elasticClass = const Value.absent(),
                Value<String?> elasticSize = const Value.absent(),
                Value<String?> elasticForce = const Value.absent(),
                Value<String?> positioning = const Value.absent(),
                Value<String?> changeProtocol = const Value.absent(),
                Value<String?> changeSlots = const Value.absent(),
                Value<int?> changesPerDay = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsCompanion(
                id: id,
                seriesId: seriesId,
                version: version,
                kind: kind,
                hoursPerDay: hoursPerDay,
                changeEveryHours: changeEveryHours,
                wearPeriod: wearPeriod,
                scheduleNote: scheduleNote,
                startDate: startDate,
                reviewDate: reviewDate,
                notes: notes,
                source: source,
                authorName: authorName,
                createdAt: createdAt,
                supersededAt: supersededAt,
                elasticType: elasticType,
                elasticClass: elasticClass,
                elasticSize: elasticSize,
                elasticForce: elasticForce,
                positioning: positioning,
                changeProtocol: changeProtocol,
                changeSlots: changeSlots,
                changesPerDay: changesPerDay,
                status: status,
                endDate: endDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String seriesId,
                Value<int> version = const Value.absent(),
                required String kind,
                Value<double?> hoursPerDay = const Value.absent(),
                Value<double?> changeEveryHours = const Value.absent(),
                Value<String?> wearPeriod = const Value.absent(),
                Value<String?> scheduleNote = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> reviewDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required String source,
                Value<String?> authorName = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> supersededAt = const Value.absent(),
                Value<String?> elasticType = const Value.absent(),
                Value<String?> elasticClass = const Value.absent(),
                Value<String?> elasticSize = const Value.absent(),
                Value<String?> elasticForce = const Value.absent(),
                Value<String?> positioning = const Value.absent(),
                Value<String?> changeProtocol = const Value.absent(),
                Value<String?> changeSlots = const Value.absent(),
                Value<int?> changesPerDay = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrescriptionsCompanion.insert(
                id: id,
                seriesId: seriesId,
                version: version,
                kind: kind,
                hoursPerDay: hoursPerDay,
                changeEveryHours: changeEveryHours,
                wearPeriod: wearPeriod,
                scheduleNote: scheduleNote,
                startDate: startDate,
                reviewDate: reviewDate,
                notes: notes,
                source: source,
                authorName: authorName,
                createdAt: createdAt,
                supersededAt: supersededAt,
                elasticType: elasticType,
                elasticClass: elasticClass,
                elasticSize: elasticSize,
                elasticForce: elasticForce,
                positioning: positioning,
                changeProtocol: changeProtocol,
                changeSlots: changeSlots,
                changesPerDay: changesPerDay,
                status: status,
                endDate: endDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrescriptionsTable, Prescription>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PrescriptionsTable,
                    Prescription
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrescriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrescriptionsTable,
      Prescription,
      $$PrescriptionsTableFilterComposer,
      $$PrescriptionsTableOrderingComposer,
      $$PrescriptionsTableAnnotationComposer,
      $$PrescriptionsTableCreateCompanionBuilder,
      $$PrescriptionsTableUpdateCompanionBuilder,
      (
        Prescription,
        BaseReferences<_$AppDatabase, $PrescriptionsTable, Prescription>,
      ),
      Prescription,
      PrefetchHooks Function()
    >;
typedef $$WearSessionsTableCreateCompanionBuilder =
    WearSessionsCompanion Function({
      required String id,
      required String kind,
      required DateTime startAt,
      Value<DateTime?> endAt,
      Value<String?> note,
      Value<String> origin,
      required DateTime createdAt,
      Value<DateTime?> editedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$WearSessionsTableUpdateCompanionBuilder =
    WearSessionsCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<DateTime> startAt,
      Value<DateTime?> endAt,
      Value<String?> note,
      Value<String> origin,
      Value<DateTime> createdAt,
      Value<DateTime?> editedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$WearSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WearSessionsTable> {
  $$WearSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WearSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WearSessionsTable> {
  $$WearSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get editedAt => $composableBuilder(
    column: $table.editedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WearSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WearSessionsTable> {
  $$WearSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get editedAt =>
      $composableBuilder(column: $table.editedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$WearSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WearSessionsTable,
          WearSession,
          $$WearSessionsTableFilterComposer,
          $$WearSessionsTableOrderingComposer,
          $$WearSessionsTableAnnotationComposer,
          $$WearSessionsTableCreateCompanionBuilder,
          $$WearSessionsTableUpdateCompanionBuilder,
          (
            WearSession,
            BaseReferences<_$AppDatabase, $WearSessionsTable, WearSession>,
          ),
          WearSession,
          PrefetchHooks Function()
        > {
  $$WearSessionsTableTableManager(_$AppDatabase db, $WearSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WearSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WearSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WearSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> editedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearSessionsCompanion(
                id: id,
                kind: kind,
                startAt: startAt,
                endAt: endAt,
                note: note,
                origin: origin,
                createdAt: createdAt,
                editedAt: editedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required DateTime startAt,
                Value<DateTime?> endAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> origin = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> editedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearSessionsCompanion.insert(
                id: id,
                kind: kind,
                startAt: startAt,
                endAt: endAt,
                note: note,
                origin: origin,
                createdAt: createdAt,
                editedAt: editedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WearSessionsTable, WearSession>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WearSessionsTable,
                    WearSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WearSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WearSessionsTable,
      WearSession,
      $$WearSessionsTableFilterComposer,
      $$WearSessionsTableOrderingComposer,
      $$WearSessionsTableAnnotationComposer,
      $$WearSessionsTableCreateCompanionBuilder,
      $$WearSessionsTableUpdateCompanionBuilder,
      (
        WearSession,
        BaseReferences<_$AppDatabase, $WearSessionsTable, WearSession>,
      ),
      WearSession,
      PrefetchHooks Function()
    >;
typedef $$ElasticReplacementsTableCreateCompanionBuilder =
    ElasticReplacementsCompanion Function({
      required String id,
      required DateTime at,
      Value<String?> note,
      Value<String> origin,
      Value<String?> xpKey,
      Value<String?> prescriptionId,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ElasticReplacementsTableUpdateCompanionBuilder =
    ElasticReplacementsCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String?> note,
      Value<String> origin,
      Value<String?> xpKey,
      Value<String?> prescriptionId,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$ElasticReplacementsTableFilterComposer
    extends Composer<_$AppDatabase, $ElasticReplacementsTable> {
  $$ElasticReplacementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get xpKey => $composableBuilder(
    column: $table.xpKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ElasticReplacementsTableOrderingComposer
    extends Composer<_$AppDatabase, $ElasticReplacementsTable> {
  $$ElasticReplacementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xpKey => $composableBuilder(
    column: $table.xpKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ElasticReplacementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ElasticReplacementsTable> {
  $$ElasticReplacementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get xpKey =>
      $composableBuilder(column: $table.xpKey, builder: (column) => column);

  GeneratedColumn<String> get prescriptionId => $composableBuilder(
    column: $table.prescriptionId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$ElasticReplacementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ElasticReplacementsTable,
          ElasticReplacement,
          $$ElasticReplacementsTableFilterComposer,
          $$ElasticReplacementsTableOrderingComposer,
          $$ElasticReplacementsTableAnnotationComposer,
          $$ElasticReplacementsTableCreateCompanionBuilder,
          $$ElasticReplacementsTableUpdateCompanionBuilder,
          (
            ElasticReplacement,
            BaseReferences<
              _$AppDatabase,
              $ElasticReplacementsTable,
              ElasticReplacement
            >,
          ),
          ElasticReplacement,
          PrefetchHooks Function()
        > {
  $$ElasticReplacementsTableTableManager(
    _$AppDatabase db,
    $ElasticReplacementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ElasticReplacementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ElasticReplacementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ElasticReplacementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String?> xpKey = const Value.absent(),
                Value<String?> prescriptionId = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ElasticReplacementsCompanion(
                id: id,
                at: at,
                note: note,
                origin: origin,
                xpKey: xpKey,
                prescriptionId: prescriptionId,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                Value<String?> note = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String?> xpKey = const Value.absent(),
                Value<String?> prescriptionId = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ElasticReplacementsCompanion.insert(
                id: id,
                at: at,
                note: note,
                origin: origin,
                xpKey: xpKey,
                prescriptionId: prescriptionId,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ElasticReplacementsTable, ElasticReplacement>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ElasticReplacementsTable,
                    ElasticReplacement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ElasticReplacementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ElasticReplacementsTable,
      ElasticReplacement,
      $$ElasticReplacementsTableFilterComposer,
      $$ElasticReplacementsTableOrderingComposer,
      $$ElasticReplacementsTableAnnotationComposer,
      $$ElasticReplacementsTableCreateCompanionBuilder,
      $$ElasticReplacementsTableUpdateCompanionBuilder,
      (
        ElasticReplacement,
        BaseReferences<
          _$AppDatabase,
          $ElasticReplacementsTable,
          ElasticReplacement
        >,
      ),
      ElasticReplacement,
      PrefetchHooks Function()
    >;
typedef $$DeviceIncidentsTableCreateCompanionBuilder =
    DeviceIncidentsCompanion Function({
      required String id,
      required String deviceKind,
      required String kind,
      required DateTime at,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$DeviceIncidentsTableUpdateCompanionBuilder =
    DeviceIncidentsCompanion Function({
      Value<String> id,
      Value<String> deviceKind,
      Value<String> kind,
      Value<DateTime> at,
      Value<String?> note,
      Value<int> rowid,
    });

class $$DeviceIncidentsTableFilterComposer
    extends Composer<_$AppDatabase, $DeviceIncidentsTable> {
  $$DeviceIncidentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceKind => $composableBuilder(
    column: $table.deviceKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DeviceIncidentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DeviceIncidentsTable> {
  $$DeviceIncidentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceKind => $composableBuilder(
    column: $table.deviceKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DeviceIncidentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeviceIncidentsTable> {
  $$DeviceIncidentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceKind => $composableBuilder(
    column: $table.deviceKind,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$DeviceIncidentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeviceIncidentsTable,
          DeviceIncident,
          $$DeviceIncidentsTableFilterComposer,
          $$DeviceIncidentsTableOrderingComposer,
          $$DeviceIncidentsTableAnnotationComposer,
          $$DeviceIncidentsTableCreateCompanionBuilder,
          $$DeviceIncidentsTableUpdateCompanionBuilder,
          (
            DeviceIncident,
            BaseReferences<
              _$AppDatabase,
              $DeviceIncidentsTable,
              DeviceIncident
            >,
          ),
          DeviceIncident,
          PrefetchHooks Function()
        > {
  $$DeviceIncidentsTableTableManager(
    _$AppDatabase db,
    $DeviceIncidentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceIncidentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceIncidentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceIncidentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> deviceKind = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceIncidentsCompanion(
                id: id,
                deviceKind: deviceKind,
                kind: kind,
                at: at,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String deviceKind,
                required String kind,
                required DateTime at,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceIncidentsCompanion.insert(
                id: id,
                deviceKind: deviceKind,
                kind: kind,
                at: at,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeviceIncidentsTable, DeviceIncident>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DeviceIncidentsTable,
                    DeviceIncident
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DeviceIncidentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeviceIncidentsTable,
      DeviceIncident,
      $$DeviceIncidentsTableFilterComposer,
      $$DeviceIncidentsTableOrderingComposer,
      $$DeviceIncidentsTableAnnotationComposer,
      $$DeviceIncidentsTableCreateCompanionBuilder,
      $$DeviceIncidentsTableUpdateCompanionBuilder,
      (
        DeviceIncident,
        BaseReferences<_$AppDatabase, $DeviceIncidentsTable, DeviceIncident>,
      ),
      DeviceIncident,
      PrefetchHooks Function()
    >;
typedef $$HygieneLogsTableCreateCompanionBuilder =
    HygieneLogsCompanion Function({
      required String id,
      required String type,
      required DateTime at,
      Value<int?> durationSeconds,
      Value<String?> routineItemId,
      Value<String> method,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$HygieneLogsTableUpdateCompanionBuilder =
    HygieneLogsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<DateTime> at,
      Value<int?> durationSeconds,
      Value<String?> routineItemId,
      Value<String> method,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$HygieneLogsTableFilterComposer
    extends Composer<_$AppDatabase, $HygieneLogsTable> {
  $$HygieneLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routineItemId => $composableBuilder(
    column: $table.routineItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HygieneLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $HygieneLogsTable> {
  $$HygieneLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routineItemId => $composableBuilder(
    column: $table.routineItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HygieneLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HygieneLogsTable> {
  $$HygieneLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get routineItemId => $composableBuilder(
    column: $table.routineItemId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$HygieneLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HygieneLogsTable,
          HygieneLog,
          $$HygieneLogsTableFilterComposer,
          $$HygieneLogsTableOrderingComposer,
          $$HygieneLogsTableAnnotationComposer,
          $$HygieneLogsTableCreateCompanionBuilder,
          $$HygieneLogsTableUpdateCompanionBuilder,
          (
            HygieneLog,
            BaseReferences<_$AppDatabase, $HygieneLogsTable, HygieneLog>,
          ),
          HygieneLog,
          PrefetchHooks Function()
        > {
  $$HygieneLogsTableTableManager(_$AppDatabase db, $HygieneLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HygieneLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HygieneLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HygieneLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> routineItemId = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HygieneLogsCompanion(
                id: id,
                type: type,
                at: at,
                durationSeconds: durationSeconds,
                routineItemId: routineItemId,
                method: method,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required DateTime at,
                Value<int?> durationSeconds = const Value.absent(),
                Value<String?> routineItemId = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HygieneLogsCompanion.insert(
                id: id,
                type: type,
                at: at,
                durationSeconds: durationSeconds,
                routineItemId: routineItemId,
                method: method,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HygieneLogsTable, HygieneLog>(table),
                  BaseReferences<_$AppDatabase, $HygieneLogsTable, HygieneLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HygieneLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HygieneLogsTable,
      HygieneLog,
      $$HygieneLogsTableFilterComposer,
      $$HygieneLogsTableOrderingComposer,
      $$HygieneLogsTableAnnotationComposer,
      $$HygieneLogsTableCreateCompanionBuilder,
      $$HygieneLogsTableUpdateCompanionBuilder,
      (
        HygieneLog,
        BaseReferences<_$AppDatabase, $HygieneLogsTable, HygieneLog>,
      ),
      HygieneLog,
      PrefetchHooks Function()
    >;
typedef $$RoutineItemsTableCreateCompanionBuilder =
    RoutineItemsCompanion Function({
      required String id,
      required String kind,
      required String title,
      Value<int?> minutesOfDay,
      Value<int> daysMask,
      Value<bool> enabled,
      Value<bool> remind,
      Value<String> origin,
      Value<int> sortOrder,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$RoutineItemsTableUpdateCompanionBuilder =
    RoutineItemsCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> title,
      Value<int?> minutesOfDay,
      Value<int> daysMask,
      Value<bool> enabled,
      Value<bool> remind,
      Value<String> origin,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$RoutineItemsTableFilterComposer
    extends Composer<_$AppDatabase, $RoutineItemsTable> {
  $$RoutineItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutesOfDay => $composableBuilder(
    column: $table.minutesOfDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remind => $composableBuilder(
    column: $table.remind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoutineItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutineItemsTable> {
  $$RoutineItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutesOfDay => $composableBuilder(
    column: $table.minutesOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remind => $composableBuilder(
    column: $table.remind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoutineItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutineItemsTable> {
  $$RoutineItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get minutesOfDay => $composableBuilder(
    column: $table.minutesOfDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daysMask =>
      $composableBuilder(column: $table.daysMask, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get remind =>
      $composableBuilder(column: $table.remind, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$RoutineItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutineItemsTable,
          RoutineItem,
          $$RoutineItemsTableFilterComposer,
          $$RoutineItemsTableOrderingComposer,
          $$RoutineItemsTableAnnotationComposer,
          $$RoutineItemsTableCreateCompanionBuilder,
          $$RoutineItemsTableUpdateCompanionBuilder,
          (
            RoutineItem,
            BaseReferences<_$AppDatabase, $RoutineItemsTable, RoutineItem>,
          ),
          RoutineItem,
          PrefetchHooks Function()
        > {
  $$RoutineItemsTableTableManager(_$AppDatabase db, $RoutineItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutineItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutineItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int?> minutesOfDay = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> remind = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutineItemsCompanion(
                id: id,
                kind: kind,
                title: title,
                minutesOfDay: minutesOfDay,
                daysMask: daysMask,
                enabled: enabled,
                remind: remind,
                origin: origin,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String title,
                Value<int?> minutesOfDay = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> remind = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => RoutineItemsCompanion.insert(
                id: id,
                kind: kind,
                title: title,
                minutesOfDay: minutesOfDay,
                daysMask: daysMask,
                enabled: enabled,
                remind: remind,
                origin: origin,
                sortOrder: sortOrder,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoutineItemsTable, RoutineItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RoutineItemsTable,
                    RoutineItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoutineItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutineItemsTable,
      RoutineItem,
      $$RoutineItemsTableFilterComposer,
      $$RoutineItemsTableOrderingComposer,
      $$RoutineItemsTableAnnotationComposer,
      $$RoutineItemsTableCreateCompanionBuilder,
      $$RoutineItemsTableUpdateCompanionBuilder,
      (
        RoutineItem,
        BaseReferences<_$AppDatabase, $RoutineItemsTable, RoutineItem>,
      ),
      RoutineItem,
      PrefetchHooks Function()
    >;
typedef $$TaskCompletionsTableCreateCompanionBuilder =
    TaskCompletionsCompanion Function({
      required String id,
      required String taskKey,
      required String dayKey,
      required String status,
      Value<String?> justification,
      required DateTime completedAt,
      Value<int> rowid,
    });
typedef $$TaskCompletionsTableUpdateCompanionBuilder =
    TaskCompletionsCompanion Function({
      Value<String> id,
      Value<String> taskKey,
      Value<String> dayKey,
      Value<String> status,
      Value<String?> justification,
      Value<DateTime> completedAt,
      Value<int> rowid,
    });

class $$TaskCompletionsTableFilterComposer
    extends Composer<_$AppDatabase, $TaskCompletionsTable> {
  $$TaskCompletionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskKey => $composableBuilder(
    column: $table.taskKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get justification => $composableBuilder(
    column: $table.justification,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TaskCompletionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskCompletionsTable> {
  $$TaskCompletionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskKey => $composableBuilder(
    column: $table.taskKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get justification => $composableBuilder(
    column: $table.justification,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TaskCompletionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskCompletionsTable> {
  $$TaskCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskKey =>
      $composableBuilder(column: $table.taskKey, builder: (column) => column);

  GeneratedColumn<String> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get justification => $composableBuilder(
    column: $table.justification,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$TaskCompletionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskCompletionsTable,
          TaskCompletion,
          $$TaskCompletionsTableFilterComposer,
          $$TaskCompletionsTableOrderingComposer,
          $$TaskCompletionsTableAnnotationComposer,
          $$TaskCompletionsTableCreateCompanionBuilder,
          $$TaskCompletionsTableUpdateCompanionBuilder,
          (
            TaskCompletion,
            BaseReferences<
              _$AppDatabase,
              $TaskCompletionsTable,
              TaskCompletion
            >,
          ),
          TaskCompletion,
          PrefetchHooks Function()
        > {
  $$TaskCompletionsTableTableManager(
    _$AppDatabase db,
    $TaskCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskCompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskCompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskCompletionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskKey = const Value.absent(),
                Value<String> dayKey = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> justification = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TaskCompletionsCompanion(
                id: id,
                taskKey: taskKey,
                dayKey: dayKey,
                status: status,
                justification: justification,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskKey,
                required String dayKey,
                required String status,
                Value<String?> justification = const Value.absent(),
                required DateTime completedAt,
                Value<int> rowid = const Value.absent(),
              }) => TaskCompletionsCompanion.insert(
                id: id,
                taskKey: taskKey,
                dayKey: dayKey,
                status: status,
                justification: justification,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TaskCompletionsTable, TaskCompletion>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TaskCompletionsTable,
                    TaskCompletion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TaskCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskCompletionsTable,
      TaskCompletion,
      $$TaskCompletionsTableFilterComposer,
      $$TaskCompletionsTableOrderingComposer,
      $$TaskCompletionsTableAnnotationComposer,
      $$TaskCompletionsTableCreateCompanionBuilder,
      $$TaskCompletionsTableUpdateCompanionBuilder,
      (
        TaskCompletion,
        BaseReferences<_$AppDatabase, $TaskCompletionsTable, TaskCompletion>,
      ),
      TaskCompletion,
      PrefetchHooks Function()
    >;
typedef $$AlignerCyclesTableCreateCompanionBuilder =
    AlignerCyclesCompanion Function({
      required String id,
      required int number,
      Value<int?> total,
      required DateTime startDate,
      Value<DateTime?> plannedChangeDate,
      Value<DateTime?> confirmedChangeAt,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$AlignerCyclesTableUpdateCompanionBuilder =
    AlignerCyclesCompanion Function({
      Value<String> id,
      Value<int> number,
      Value<int?> total,
      Value<DateTime> startDate,
      Value<DateTime?> plannedChangeDate,
      Value<DateTime?> confirmedChangeAt,
      Value<String?> note,
      Value<int> rowid,
    });

class $$AlignerCyclesTableFilterComposer
    extends Composer<_$AppDatabase, $AlignerCyclesTable> {
  $$AlignerCyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get plannedChangeDate => $composableBuilder(
    column: $table.plannedChangeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get confirmedChangeAt => $composableBuilder(
    column: $table.confirmedChangeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlignerCyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $AlignerCyclesTable> {
  $$AlignerCyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get plannedChangeDate => $composableBuilder(
    column: $table.plannedChangeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get confirmedChangeAt => $composableBuilder(
    column: $table.confirmedChangeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlignerCyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlignerCyclesTable> {
  $$AlignerCyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get plannedChangeDate => $composableBuilder(
    column: $table.plannedChangeDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get confirmedChangeAt => $composableBuilder(
    column: $table.confirmedChangeAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$AlignerCyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlignerCyclesTable,
          AlignerCycle,
          $$AlignerCyclesTableFilterComposer,
          $$AlignerCyclesTableOrderingComposer,
          $$AlignerCyclesTableAnnotationComposer,
          $$AlignerCyclesTableCreateCompanionBuilder,
          $$AlignerCyclesTableUpdateCompanionBuilder,
          (
            AlignerCycle,
            BaseReferences<_$AppDatabase, $AlignerCyclesTable, AlignerCycle>,
          ),
          AlignerCycle,
          PrefetchHooks Function()
        > {
  $$AlignerCyclesTableTableManager(_$AppDatabase db, $AlignerCyclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlignerCyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlignerCyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlignerCyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> number = const Value.absent(),
                Value<int?> total = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> plannedChangeDate = const Value.absent(),
                Value<DateTime?> confirmedChangeAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlignerCyclesCompanion(
                id: id,
                number: number,
                total: total,
                startDate: startDate,
                plannedChangeDate: plannedChangeDate,
                confirmedChangeAt: confirmedChangeAt,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int number,
                Value<int?> total = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> plannedChangeDate = const Value.absent(),
                Value<DateTime?> confirmedChangeAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlignerCyclesCompanion.insert(
                id: id,
                number: number,
                total: total,
                startDate: startDate,
                plannedChangeDate: plannedChangeDate,
                confirmedChangeAt: confirmedChangeAt,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlignerCyclesTable, AlignerCycle>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AlignerCyclesTable,
                    AlignerCycle
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlignerCyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlignerCyclesTable,
      AlignerCycle,
      $$AlignerCyclesTableFilterComposer,
      $$AlignerCyclesTableOrderingComposer,
      $$AlignerCyclesTableAnnotationComposer,
      $$AlignerCyclesTableCreateCompanionBuilder,
      $$AlignerCyclesTableUpdateCompanionBuilder,
      (
        AlignerCycle,
        BaseReferences<_$AppDatabase, $AlignerCyclesTable, AlignerCycle>,
      ),
      AlignerCycle,
      PrefetchHooks Function()
    >;
typedef $$InstructionsTableCreateCompanionBuilder =
    InstructionsCompanion Function({
      required String id,
      required String seriesId,
      Value<int> version,
      required String title,
      required String body,
      required String category,
      Value<int> priority,
      Value<DateTime?> startDate,
      Value<DateTime?> endDate,
      Value<String?> frequency,
      Value<String> status,
      Value<String?> authorName,
      required String source,
      Value<String?> appointmentId,
      required DateTime createdAt,
      Value<DateTime?> readAt,
      Value<DateTime?> supersededAt,
      Value<int> rowid,
    });
typedef $$InstructionsTableUpdateCompanionBuilder =
    InstructionsCompanion Function({
      Value<String> id,
      Value<String> seriesId,
      Value<int> version,
      Value<String> title,
      Value<String> body,
      Value<String> category,
      Value<int> priority,
      Value<DateTime?> startDate,
      Value<DateTime?> endDate,
      Value<String?> frequency,
      Value<String> status,
      Value<String?> authorName,
      Value<String> source,
      Value<String?> appointmentId,
      Value<DateTime> createdAt,
      Value<DateTime?> readAt,
      Value<DateTime?> supersededAt,
      Value<int> rowid,
    });

final class $$InstructionsTableReferences
    extends BaseReferences<_$AppDatabase, $InstructionsTable, Instruction> {
  $$InstructionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $InstructionAttachmentsTable,
    List<InstructionAttachment>
  >
  _instructionAttachmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.instructionAttachments,
        aliasName: 'instructions__id__instruction_attachments__instruction_id',
      );

  $$InstructionAttachmentsTableProcessedTableManager
  get instructionAttachmentsRefs {
    final manager = $$InstructionAttachmentsTableTableManager(
      $_db,
      $_db.instructionAttachments,
    ).filter((f) => f.instructionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _instructionAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InstructionsTableFilterComposer
    extends Composer<_$AppDatabase, $InstructionsTable> {
  $$InstructionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appointmentId => $composableBuilder(
    column: $table.appointmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> instructionAttachmentsRefs(
    Expression<bool> Function($$InstructionAttachmentsTableFilterComposer f) f,
  ) {
    final $$InstructionAttachmentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.instructionAttachments,
          getReferencedColumn: (t) => t.instructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InstructionAttachmentsTableFilterComposer(
                $db: $db,
                $table: $db.instructionAttachments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InstructionsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstructionsTable> {
  $$InstructionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appointmentId => $composableBuilder(
    column: $table.appointmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstructionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstructionsTable> {
  $$InstructionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get seriesId =>
      $composableBuilder(column: $table.seriesId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get appointmentId => $composableBuilder(
    column: $table.appointmentId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  GeneratedColumn<DateTime> get supersededAt => $composableBuilder(
    column: $table.supersededAt,
    builder: (column) => column,
  );

  Expression<T> instructionAttachmentsRefs<T extends Object>(
    Expression<T> Function($$InstructionAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$InstructionAttachmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.instructionAttachments,
          getReferencedColumn: (t) => t.instructionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InstructionAttachmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.instructionAttachments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InstructionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstructionsTable,
          Instruction,
          $$InstructionsTableFilterComposer,
          $$InstructionsTableOrderingComposer,
          $$InstructionsTableAnnotationComposer,
          $$InstructionsTableCreateCompanionBuilder,
          $$InstructionsTableUpdateCompanionBuilder,
          (Instruction, $$InstructionsTableReferences),
          Instruction,
          PrefetchHooks Function({bool instructionAttachmentsRefs})
        > {
  $$InstructionsTableTableManager(_$AppDatabase db, $InstructionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstructionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstructionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstructionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> seriesId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String?> frequency = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> authorName = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> appointmentId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> readAt = const Value.absent(),
                Value<DateTime?> supersededAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstructionsCompanion(
                id: id,
                seriesId: seriesId,
                version: version,
                title: title,
                body: body,
                category: category,
                priority: priority,
                startDate: startDate,
                endDate: endDate,
                frequency: frequency,
                status: status,
                authorName: authorName,
                source: source,
                appointmentId: appointmentId,
                createdAt: createdAt,
                readAt: readAt,
                supersededAt: supersededAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String seriesId,
                Value<int> version = const Value.absent(),
                required String title,
                required String body,
                required String category,
                Value<int> priority = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String?> frequency = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> authorName = const Value.absent(),
                required String source,
                Value<String?> appointmentId = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> readAt = const Value.absent(),
                Value<DateTime?> supersededAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstructionsCompanion.insert(
                id: id,
                seriesId: seriesId,
                version: version,
                title: title,
                body: body,
                category: category,
                priority: priority,
                startDate: startDate,
                endDate: endDate,
                frequency: frequency,
                status: status,
                authorName: authorName,
                source: source,
                appointmentId: appointmentId,
                createdAt: createdAt,
                readAt: readAt,
                supersededAt: supersededAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstructionsTable, Instruction>(table),
                  $$InstructionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instructionAttachmentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (instructionAttachmentsRefs) db.instructionAttachments,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (instructionAttachmentsRefs)
                    await $_getPrefetchedDataByColumns<
                      Instruction,
                      $InstructionsTable,
                      InstructionAttachment,
                      $InstructionAttachmentsTable
                    >(
                      currentTable: table,
                      referencedTable: $$InstructionsTableReferences
                          ._instructionAttachmentsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$InstructionsTableReferences(
                            db,
                            table,
                            p0,
                          ).instructionAttachmentsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'instruction_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$InstructionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstructionsTable,
      Instruction,
      $$InstructionsTableFilterComposer,
      $$InstructionsTableOrderingComposer,
      $$InstructionsTableAnnotationComposer,
      $$InstructionsTableCreateCompanionBuilder,
      $$InstructionsTableUpdateCompanionBuilder,
      (Instruction, $$InstructionsTableReferences),
      Instruction,
      PrefetchHooks Function({bool instructionAttachmentsRefs})
    >;
typedef $$InstructionAttachmentsTableCreateCompanionBuilder =
    InstructionAttachmentsCompanion Function({
      required String id,
      required String instructionId,
      required String filePath,
      required String mimeType,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$InstructionAttachmentsTableUpdateCompanionBuilder =
    InstructionAttachmentsCompanion Function({
      Value<String> id,
      Value<String> instructionId,
      Value<String> filePath,
      Value<String> mimeType,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$InstructionAttachmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InstructionAttachmentsTable,
          InstructionAttachment
        > {
  $$InstructionAttachmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InstructionsTable _instructionIdTable(_$AppDatabase db) => db
      .instructions
      .createAlias('instruction_attachments__instruction_id__instructions__id');

  $$InstructionsTableProcessedTableManager get instructionId {
    final $_column = $_itemColumn<String>('instruction_id')!;

    final manager = $$InstructionsTableTableManager(
      $_db,
      $_db.instructions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instructionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InstructionAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $InstructionAttachmentsTable> {
  $$InstructionAttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InstructionsTableFilterComposer get instructionId {
    final $$InstructionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instructionId,
      referencedTable: $db.instructions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstructionsTableFilterComposer(
            $db: $db,
            $table: $db.instructions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstructionAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstructionAttachmentsTable> {
  $$InstructionAttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstructionsTableOrderingComposer get instructionId {
    final $$InstructionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instructionId,
      referencedTable: $db.instructions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstructionsTableOrderingComposer(
            $db: $db,
            $table: $db.instructions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstructionAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstructionAttachmentsTable> {
  $$InstructionAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$InstructionsTableAnnotationComposer get instructionId {
    final $$InstructionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instructionId,
      referencedTable: $db.instructions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstructionsTableAnnotationComposer(
            $db: $db,
            $table: $db.instructions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstructionAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstructionAttachmentsTable,
          InstructionAttachment,
          $$InstructionAttachmentsTableFilterComposer,
          $$InstructionAttachmentsTableOrderingComposer,
          $$InstructionAttachmentsTableAnnotationComposer,
          $$InstructionAttachmentsTableCreateCompanionBuilder,
          $$InstructionAttachmentsTableUpdateCompanionBuilder,
          (InstructionAttachment, $$InstructionAttachmentsTableReferences),
          InstructionAttachment,
          PrefetchHooks Function({bool instructionId})
        > {
  $$InstructionAttachmentsTableTableManager(
    _$AppDatabase db,
    $InstructionAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstructionAttachmentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InstructionAttachmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InstructionAttachmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> instructionId = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstructionAttachmentsCompanion(
                id: id,
                instructionId: instructionId,
                filePath: filePath,
                mimeType: mimeType,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String instructionId,
                required String filePath,
                required String mimeType,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => InstructionAttachmentsCompanion.insert(
                id: id,
                instructionId: instructionId,
                filePath: filePath,
                mimeType: mimeType,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $InstructionAttachmentsTable,
                    InstructionAttachment
                  >(table),
                  $$InstructionAttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instructionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instructionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instructionId,
                        referencedTable: $$InstructionAttachmentsTableReferences
                            ._instructionIdTable(db),
                        referencedColumn:
                            $$InstructionAttachmentsTableReferences
                                ._instructionIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InstructionAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstructionAttachmentsTable,
      InstructionAttachment,
      $$InstructionAttachmentsTableFilterComposer,
      $$InstructionAttachmentsTableOrderingComposer,
      $$InstructionAttachmentsTableAnnotationComposer,
      $$InstructionAttachmentsTableCreateCompanionBuilder,
      $$InstructionAttachmentsTableUpdateCompanionBuilder,
      (InstructionAttachment, $$InstructionAttachmentsTableReferences),
      InstructionAttachment,
      PrefetchHooks Function({bool instructionId})
    >;
typedef $$InstructionTemplatesTableCreateCompanionBuilder =
    InstructionTemplatesCompanion Function({
      required String id,
      required String title,
      required String body,
      required String category,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$InstructionTemplatesTableUpdateCompanionBuilder =
    InstructionTemplatesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> body,
      Value<String> category,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$InstructionTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $InstructionTemplatesTable> {
  $$InstructionTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstructionTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $InstructionTemplatesTable> {
  $$InstructionTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstructionTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstructionTemplatesTable> {
  $$InstructionTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$InstructionTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstructionTemplatesTable,
          InstructionTemplate,
          $$InstructionTemplatesTableFilterComposer,
          $$InstructionTemplatesTableOrderingComposer,
          $$InstructionTemplatesTableAnnotationComposer,
          $$InstructionTemplatesTableCreateCompanionBuilder,
          $$InstructionTemplatesTableUpdateCompanionBuilder,
          (
            InstructionTemplate,
            BaseReferences<
              _$AppDatabase,
              $InstructionTemplatesTable,
              InstructionTemplate
            >,
          ),
          InstructionTemplate,
          PrefetchHooks Function()
        > {
  $$InstructionTemplatesTableTableManager(
    _$AppDatabase db,
    $InstructionTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstructionTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstructionTemplatesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InstructionTemplatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstructionTemplatesCompanion(
                id: id,
                title: title,
                body: body,
                category: category,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String body,
                required String category,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => InstructionTemplatesCompanion.insert(
                id: id,
                title: title,
                body: body,
                category: category,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstructionTemplatesTable, InstructionTemplate>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $InstructionTemplatesTable,
                    InstructionTemplate
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InstructionTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstructionTemplatesTable,
      InstructionTemplate,
      $$InstructionTemplatesTableFilterComposer,
      $$InstructionTemplatesTableOrderingComposer,
      $$InstructionTemplatesTableAnnotationComposer,
      $$InstructionTemplatesTableCreateCompanionBuilder,
      $$InstructionTemplatesTableUpdateCompanionBuilder,
      (
        InstructionTemplate,
        BaseReferences<
          _$AppDatabase,
          $InstructionTemplatesTable,
          InstructionTemplate
        >,
      ),
      InstructionTemplate,
      PrefetchHooks Function()
    >;
typedef $$AppointmentsTableCreateCompanionBuilder =
    AppointmentsCompanion Function({
      required String id,
      required String type,
      required DateTime startAt,
      Value<int> durationMinutes,
      Value<String?> professional,
      Value<String?> clinic,
      Value<String?> address,
      Value<String?> notes,
      Value<String> status,
      Value<bool> confirmedByClinic,
      Value<String> reminderOffsets,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppointmentsTableUpdateCompanionBuilder =
    AppointmentsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<DateTime> startAt,
      Value<int> durationMinutes,
      Value<String?> professional,
      Value<String?> clinic,
      Value<String?> address,
      Value<String?> notes,
      Value<String> status,
      Value<bool> confirmedByClinic,
      Value<String> reminderOffsets,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$AppointmentsTableReferences
    extends BaseReferences<_$AppDatabase, $AppointmentsTable, Appointment> {
  $$AppointmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $AppointmentHistoryTable,
    List<AppointmentHistoryEntry>
  >
  _appointmentHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.appointmentHistory,
        aliasName: 'appointments__id__appointment_history__appointment_id',
      );

  $$AppointmentHistoryTableProcessedTableManager get appointmentHistoryRefs {
    final manager = $$AppointmentHistoryTableTableManager(
      $_db,
      $_db.appointmentHistory,
    ).filter((f) => f.appointmentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _appointmentHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AppointmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get professional => $composableBuilder(
    column: $table.professional,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get confirmedByClinic => $composableBuilder(
    column: $table.confirmedByClinic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderOffsets => $composableBuilder(
    column: $table.reminderOffsets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> appointmentHistoryRefs(
    Expression<bool> Function($$AppointmentHistoryTableFilterComposer f) f,
  ) {
    final $$AppointmentHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appointmentHistory,
      getReferencedColumn: (t) => t.appointmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppointmentHistoryTableFilterComposer(
            $db: $db,
            $table: $db.appointmentHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AppointmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get professional => $composableBuilder(
    column: $table.professional,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get confirmedByClinic => $composableBuilder(
    column: $table.confirmedByClinic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderOffsets => $composableBuilder(
    column: $table.reminderOffsets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppointmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get professional => $composableBuilder(
    column: $table.professional,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinic =>
      $composableBuilder(column: $table.clinic, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get confirmedByClinic => $composableBuilder(
    column: $table.confirmedByClinic,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderOffsets => $composableBuilder(
    column: $table.reminderOffsets,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> appointmentHistoryRefs<T extends Object>(
    Expression<T> Function($$AppointmentHistoryTableAnnotationComposer a) f,
  ) {
    final $$AppointmentHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.appointmentHistory,
          getReferencedColumn: (t) => t.appointmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AppointmentHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.appointmentHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AppointmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppointmentsTable,
          Appointment,
          $$AppointmentsTableFilterComposer,
          $$AppointmentsTableOrderingComposer,
          $$AppointmentsTableAnnotationComposer,
          $$AppointmentsTableCreateCompanionBuilder,
          $$AppointmentsTableUpdateCompanionBuilder,
          (Appointment, $$AppointmentsTableReferences),
          Appointment,
          PrefetchHooks Function({bool appointmentHistoryRefs})
        > {
  $$AppointmentsTableTableManager(_$AppDatabase db, $AppointmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppointmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppointmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppointmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<String?> professional = const Value.absent(),
                Value<String?> clinic = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> confirmedByClinic = const Value.absent(),
                Value<String> reminderOffsets = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppointmentsCompanion(
                id: id,
                type: type,
                startAt: startAt,
                durationMinutes: durationMinutes,
                professional: professional,
                clinic: clinic,
                address: address,
                notes: notes,
                status: status,
                confirmedByClinic: confirmedByClinic,
                reminderOffsets: reminderOffsets,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required DateTime startAt,
                Value<int> durationMinutes = const Value.absent(),
                Value<String?> professional = const Value.absent(),
                Value<String?> clinic = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> confirmedByClinic = const Value.absent(),
                Value<String> reminderOffsets = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppointmentsCompanion.insert(
                id: id,
                type: type,
                startAt: startAt,
                durationMinutes: durationMinutes,
                professional: professional,
                clinic: clinic,
                address: address,
                notes: notes,
                status: status,
                confirmedByClinic: confirmedByClinic,
                reminderOffsets: reminderOffsets,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppointmentsTable, Appointment>(table),
                  $$AppointmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({appointmentHistoryRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (appointmentHistoryRefs) db.appointmentHistory,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (appointmentHistoryRefs)
                    await $_getPrefetchedDataByColumns<
                      Appointment,
                      $AppointmentsTable,
                      AppointmentHistoryEntry,
                      $AppointmentHistoryTable
                    >(
                      currentTable: table,
                      referencedTable: $$AppointmentsTableReferences
                          ._appointmentHistoryRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AppointmentsTableReferences(
                            db,
                            table,
                            p0,
                          ).appointmentHistoryRefs,
                      currentColumn: 'id',
                      referencedColumn: 'appointment_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AppointmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppointmentsTable,
      Appointment,
      $$AppointmentsTableFilterComposer,
      $$AppointmentsTableOrderingComposer,
      $$AppointmentsTableAnnotationComposer,
      $$AppointmentsTableCreateCompanionBuilder,
      $$AppointmentsTableUpdateCompanionBuilder,
      (Appointment, $$AppointmentsTableReferences),
      Appointment,
      PrefetchHooks Function({bool appointmentHistoryRefs})
    >;
typedef $$AppointmentHistoryTableCreateCompanionBuilder =
    AppointmentHistoryCompanion Function({
      required String id,
      required String appointmentId,
      required String change,
      Value<DateTime?> previousStartAt,
      required DateTime at,
      Value<int> rowid,
    });
typedef $$AppointmentHistoryTableUpdateCompanionBuilder =
    AppointmentHistoryCompanion Function({
      Value<String> id,
      Value<String> appointmentId,
      Value<String> change,
      Value<DateTime?> previousStartAt,
      Value<DateTime> at,
      Value<int> rowid,
    });

final class $$AppointmentHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AppointmentHistoryTable,
          AppointmentHistoryEntry
        > {
  $$AppointmentHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AppointmentsTable _appointmentIdTable(_$AppDatabase db) => db
      .appointments
      .createAlias('appointment_history__appointment_id__appointments__id');

  $$AppointmentsTableProcessedTableManager get appointmentId {
    final $_column = $_itemColumn<String>('appointment_id')!;

    final manager = $$AppointmentsTableTableManager(
      $_db,
      $_db.appointments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_appointmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AppointmentHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $AppointmentHistoryTable> {
  $$AppointmentHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get change => $composableBuilder(
    column: $table.change,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get previousStartAt => $composableBuilder(
    column: $table.previousStartAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  $$AppointmentsTableFilterComposer get appointmentId {
    final $$AppointmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appointmentId,
      referencedTable: $db.appointments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppointmentsTableFilterComposer(
            $db: $db,
            $table: $db.appointments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppointmentHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $AppointmentHistoryTable> {
  $$AppointmentHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get change => $composableBuilder(
    column: $table.change,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get previousStartAt => $composableBuilder(
    column: $table.previousStartAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  $$AppointmentsTableOrderingComposer get appointmentId {
    final $$AppointmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appointmentId,
      referencedTable: $db.appointments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppointmentsTableOrderingComposer(
            $db: $db,
            $table: $db.appointments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppointmentHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppointmentHistoryTable> {
  $$AppointmentHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get change =>
      $composableBuilder(column: $table.change, builder: (column) => column);

  GeneratedColumn<DateTime> get previousStartAt => $composableBuilder(
    column: $table.previousStartAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  $$AppointmentsTableAnnotationComposer get appointmentId {
    final $$AppointmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.appointmentId,
      referencedTable: $db.appointments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppointmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.appointments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppointmentHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppointmentHistoryTable,
          AppointmentHistoryEntry,
          $$AppointmentHistoryTableFilterComposer,
          $$AppointmentHistoryTableOrderingComposer,
          $$AppointmentHistoryTableAnnotationComposer,
          $$AppointmentHistoryTableCreateCompanionBuilder,
          $$AppointmentHistoryTableUpdateCompanionBuilder,
          (AppointmentHistoryEntry, $$AppointmentHistoryTableReferences),
          AppointmentHistoryEntry,
          PrefetchHooks Function({bool appointmentId})
        > {
  $$AppointmentHistoryTableTableManager(
    _$AppDatabase db,
    $AppointmentHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppointmentHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppointmentHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppointmentHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> appointmentId = const Value.absent(),
                Value<String> change = const Value.absent(),
                Value<DateTime?> previousStartAt = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppointmentHistoryCompanion(
                id: id,
                appointmentId: appointmentId,
                change: change,
                previousStartAt: previousStartAt,
                at: at,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String appointmentId,
                required String change,
                Value<DateTime?> previousStartAt = const Value.absent(),
                required DateTime at,
                Value<int> rowid = const Value.absent(),
              }) => AppointmentHistoryCompanion.insert(
                id: id,
                appointmentId: appointmentId,
                change: change,
                previousStartAt: previousStartAt,
                at: at,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AppointmentHistoryTable,
                    AppointmentHistoryEntry
                  >(table),
                  $$AppointmentHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({appointmentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (appointmentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.appointmentId,
                        referencedTable: $$AppointmentHistoryTableReferences
                            ._appointmentIdTable(db),
                        referencedColumn: $$AppointmentHistoryTableReferences
                            ._appointmentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AppointmentHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppointmentHistoryTable,
      AppointmentHistoryEntry,
      $$AppointmentHistoryTableFilterComposer,
      $$AppointmentHistoryTableOrderingComposer,
      $$AppointmentHistoryTableAnnotationComposer,
      $$AppointmentHistoryTableCreateCompanionBuilder,
      $$AppointmentHistoryTableUpdateCompanionBuilder,
      (AppointmentHistoryEntry, $$AppointmentHistoryTableReferences),
      AppointmentHistoryEntry,
      PrefetchHooks Function({bool appointmentId})
    >;
typedef $$DiscomfortLogsTableCreateCompanionBuilder =
    DiscomfortLogsCompanion Function({
      required String id,
      required DateTime at,
      required int intensity,
      Value<String> regions,
      Value<String> symptoms,
      Value<String?> notes,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$DiscomfortLogsTableUpdateCompanionBuilder =
    DiscomfortLogsCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<int> intensity,
      Value<String> regions,
      Value<String> symptoms,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$DiscomfortLogsTableReferences
    extends BaseReferences<_$AppDatabase, $DiscomfortLogsTable, DiscomfortLog> {
  $$DiscomfortLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $DiscomfortAttachmentsTable,
    List<DiscomfortAttachment>
  >
  _discomfortAttachmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.discomfortAttachments,
        aliasName: 'discomfort_logs__id__discomfort_attachments__log_id',
      );

  $$DiscomfortAttachmentsTableProcessedTableManager
  get discomfortAttachmentsRefs {
    final manager = $$DiscomfortAttachmentsTableTableManager(
      $_db,
      $_db.discomfortAttachments,
    ).filter((f) => f.logId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _discomfortAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DiscomfortLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DiscomfortLogsTable> {
  $$DiscomfortLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get regions => $composableBuilder(
    column: $table.regions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> discomfortAttachmentsRefs(
    Expression<bool> Function($$DiscomfortAttachmentsTableFilterComposer f) f,
  ) {
    final $$DiscomfortAttachmentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.discomfortAttachments,
          getReferencedColumn: (t) => t.logId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiscomfortAttachmentsTableFilterComposer(
                $db: $db,
                $table: $db.discomfortAttachments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DiscomfortLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DiscomfortLogsTable> {
  $$DiscomfortLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regions => $composableBuilder(
    column: $table.regions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiscomfortLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiscomfortLogsTable> {
  $$DiscomfortLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get regions =>
      $composableBuilder(column: $table.regions, builder: (column) => column);

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> discomfortAttachmentsRefs<T extends Object>(
    Expression<T> Function($$DiscomfortAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$DiscomfortAttachmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.discomfortAttachments,
          getReferencedColumn: (t) => t.logId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DiscomfortAttachmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.discomfortAttachments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DiscomfortLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiscomfortLogsTable,
          DiscomfortLog,
          $$DiscomfortLogsTableFilterComposer,
          $$DiscomfortLogsTableOrderingComposer,
          $$DiscomfortLogsTableAnnotationComposer,
          $$DiscomfortLogsTableCreateCompanionBuilder,
          $$DiscomfortLogsTableUpdateCompanionBuilder,
          (DiscomfortLog, $$DiscomfortLogsTableReferences),
          DiscomfortLog,
          PrefetchHooks Function({bool discomfortAttachmentsRefs})
        > {
  $$DiscomfortLogsTableTableManager(
    _$AppDatabase db,
    $DiscomfortLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiscomfortLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiscomfortLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiscomfortLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> intensity = const Value.absent(),
                Value<String> regions = const Value.absent(),
                Value<String> symptoms = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiscomfortLogsCompanion(
                id: id,
                at: at,
                intensity: intensity,
                regions: regions,
                symptoms: symptoms,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required int intensity,
                Value<String> regions = const Value.absent(),
                Value<String> symptoms = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => DiscomfortLogsCompanion.insert(
                id: id,
                at: at,
                intensity: intensity,
                regions: regions,
                symptoms: symptoms,
                notes: notes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiscomfortLogsTable, DiscomfortLog>(table),
                  $$DiscomfortLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({discomfortAttachmentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (discomfortAttachmentsRefs) db.discomfortAttachments,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (discomfortAttachmentsRefs)
                    await $_getPrefetchedDataByColumns<
                      DiscomfortLog,
                      $DiscomfortLogsTable,
                      DiscomfortAttachment,
                      $DiscomfortAttachmentsTable
                    >(
                      currentTable: table,
                      referencedTable: $$DiscomfortLogsTableReferences
                          ._discomfortAttachmentsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DiscomfortLogsTableReferences(
                            db,
                            table,
                            p0,
                          ).discomfortAttachmentsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'log_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DiscomfortLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiscomfortLogsTable,
      DiscomfortLog,
      $$DiscomfortLogsTableFilterComposer,
      $$DiscomfortLogsTableOrderingComposer,
      $$DiscomfortLogsTableAnnotationComposer,
      $$DiscomfortLogsTableCreateCompanionBuilder,
      $$DiscomfortLogsTableUpdateCompanionBuilder,
      (DiscomfortLog, $$DiscomfortLogsTableReferences),
      DiscomfortLog,
      PrefetchHooks Function({bool discomfortAttachmentsRefs})
    >;
typedef $$DiscomfortAttachmentsTableCreateCompanionBuilder =
    DiscomfortAttachmentsCompanion Function({
      required String id,
      required String logId,
      required String filePath,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$DiscomfortAttachmentsTableUpdateCompanionBuilder =
    DiscomfortAttachmentsCompanion Function({
      Value<String> id,
      Value<String> logId,
      Value<String> filePath,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$DiscomfortAttachmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DiscomfortAttachmentsTable,
          DiscomfortAttachment
        > {
  $$DiscomfortAttachmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DiscomfortLogsTable _logIdTable(_$AppDatabase db) => db.discomfortLogs
      .createAlias('discomfort_attachments__log_id__discomfort_logs__id');

  $$DiscomfortLogsTableProcessedTableManager get logId {
    final $_column = $_itemColumn<String>('log_id')!;

    final manager = $$DiscomfortLogsTableTableManager(
      $_db,
      $_db.discomfortLogs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_logIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DiscomfortAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $DiscomfortAttachmentsTable> {
  $$DiscomfortAttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DiscomfortLogsTableFilterComposer get logId {
    final $$DiscomfortLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.discomfortLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiscomfortLogsTableFilterComposer(
            $db: $db,
            $table: $db.discomfortLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiscomfortAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DiscomfortAttachmentsTable> {
  $$DiscomfortAttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiscomfortLogsTableOrderingComposer get logId {
    final $$DiscomfortLogsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.discomfortLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiscomfortLogsTableOrderingComposer(
            $db: $db,
            $table: $db.discomfortLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiscomfortAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiscomfortAttachmentsTable> {
  $$DiscomfortAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DiscomfortLogsTableAnnotationComposer get logId {
    final $$DiscomfortLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.logId,
      referencedTable: $db.discomfortLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiscomfortLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.discomfortLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiscomfortAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiscomfortAttachmentsTable,
          DiscomfortAttachment,
          $$DiscomfortAttachmentsTableFilterComposer,
          $$DiscomfortAttachmentsTableOrderingComposer,
          $$DiscomfortAttachmentsTableAnnotationComposer,
          $$DiscomfortAttachmentsTableCreateCompanionBuilder,
          $$DiscomfortAttachmentsTableUpdateCompanionBuilder,
          (DiscomfortAttachment, $$DiscomfortAttachmentsTableReferences),
          DiscomfortAttachment,
          PrefetchHooks Function({bool logId})
        > {
  $$DiscomfortAttachmentsTableTableManager(
    _$AppDatabase db,
    $DiscomfortAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiscomfortAttachmentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DiscomfortAttachmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DiscomfortAttachmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> logId = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiscomfortAttachmentsCompanion(
                id: id,
                logId: logId,
                filePath: filePath,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String logId,
                required String filePath,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => DiscomfortAttachmentsCompanion.insert(
                id: id,
                logId: logId,
                filePath: filePath,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DiscomfortAttachmentsTable,
                    DiscomfortAttachment
                  >(table),
                  $$DiscomfortAttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({logId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (logId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.logId,
                        referencedTable: $$DiscomfortAttachmentsTableReferences
                            ._logIdTable(db),
                        referencedColumn: $$DiscomfortAttachmentsTableReferences
                            ._logIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DiscomfortAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiscomfortAttachmentsTable,
      DiscomfortAttachment,
      $$DiscomfortAttachmentsTableFilterComposer,
      $$DiscomfortAttachmentsTableOrderingComposer,
      $$DiscomfortAttachmentsTableAnnotationComposer,
      $$DiscomfortAttachmentsTableCreateCompanionBuilder,
      $$DiscomfortAttachmentsTableUpdateCompanionBuilder,
      (DiscomfortAttachment, $$DiscomfortAttachmentsTableReferences),
      DiscomfortAttachment,
      PrefetchHooks Function({bool logId})
    >;
typedef $$ProgressPhotosTableCreateCompanionBuilder =
    ProgressPhotosCompanion Function({
      required String id,
      required DateTime takenAt,
      required String angle,
      required String filePath,
      Value<String?> stageId,
      Value<String?> note,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ProgressPhotosTableUpdateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<String> id,
      Value<DateTime> takenAt,
      Value<String> angle,
      Value<String> filePath,
      Value<String?> stageId,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$ProgressPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get angle => $composableBuilder(
    column: $table.angle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stageId => $composableBuilder(
    column: $table.stageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProgressPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get angle => $composableBuilder(
    column: $table.angle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stageId => $composableBuilder(
    column: $table.stageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgressPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get angle =>
      $composableBuilder(column: $table.angle, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get stageId =>
      $composableBuilder(column: $table.stageId, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProgressPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgressPhotosTable,
          ProgressPhoto,
          $$ProgressPhotosTableFilterComposer,
          $$ProgressPhotosTableOrderingComposer,
          $$ProgressPhotosTableAnnotationComposer,
          $$ProgressPhotosTableCreateCompanionBuilder,
          $$ProgressPhotosTableUpdateCompanionBuilder,
          (
            ProgressPhoto,
            BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhoto>,
          ),
          ProgressPhoto,
          PrefetchHooks Function()
        > {
  $$ProgressPhotosTableTableManager(
    _$AppDatabase db,
    $ProgressPhotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgressPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgressPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgressPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String> angle = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<String?> stageId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion(
                id: id,
                takenAt: takenAt,
                angle: angle,
                filePath: filePath,
                stageId: stageId,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime takenAt,
                required String angle,
                required String filePath,
                Value<String?> stageId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion.insert(
                id: id,
                takenAt: takenAt,
                angle: angle,
                filePath: filePath,
                stageId: stageId,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgressPhotosTable, ProgressPhoto>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProgressPhotosTable,
                    ProgressPhoto
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProgressPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgressPhotosTable,
      ProgressPhoto,
      $$ProgressPhotosTableFilterComposer,
      $$ProgressPhotosTableOrderingComposer,
      $$ProgressPhotosTableAnnotationComposer,
      $$ProgressPhotosTableCreateCompanionBuilder,
      $$ProgressPhotosTableUpdateCompanionBuilder,
      (
        ProgressPhoto,
        BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhoto>,
      ),
      ProgressPhoto,
      PrefetchHooks Function()
    >;
typedef $$TreatmentStagesTableCreateCompanionBuilder =
    TreatmentStagesCompanion Function({
      required String id,
      required String name,
      required int sortOrder,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<String?> notes,
      Value<bool> isMilestone,
      Value<String?> estimate,
      Value<String> source,
      Value<int> rowid,
    });
typedef $$TreatmentStagesTableUpdateCompanionBuilder =
    TreatmentStagesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> sortOrder,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<String?> notes,
      Value<bool> isMilestone,
      Value<String?> estimate,
      Value<String> source,
      Value<int> rowid,
    });

class $$TreatmentStagesTableFilterComposer
    extends Composer<_$AppDatabase, $TreatmentStagesTable> {
  $$TreatmentStagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMilestone => $composableBuilder(
    column: $table.isMilestone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimate => $composableBuilder(
    column: $table.estimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreatmentStagesTableOrderingComposer
    extends Composer<_$AppDatabase, $TreatmentStagesTable> {
  $$TreatmentStagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMilestone => $composableBuilder(
    column: $table.isMilestone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimate => $composableBuilder(
    column: $table.estimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreatmentStagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreatmentStagesTable> {
  $$TreatmentStagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isMilestone => $composableBuilder(
    column: $table.isMilestone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estimate =>
      $composableBuilder(column: $table.estimate, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);
}

class $$TreatmentStagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreatmentStagesTable,
          TreatmentStage,
          $$TreatmentStagesTableFilterComposer,
          $$TreatmentStagesTableOrderingComposer,
          $$TreatmentStagesTableAnnotationComposer,
          $$TreatmentStagesTableCreateCompanionBuilder,
          $$TreatmentStagesTableUpdateCompanionBuilder,
          (
            TreatmentStage,
            BaseReferences<
              _$AppDatabase,
              $TreatmentStagesTable,
              TreatmentStage
            >,
          ),
          TreatmentStage,
          PrefetchHooks Function()
        > {
  $$TreatmentStagesTableTableManager(
    _$AppDatabase db,
    $TreatmentStagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreatmentStagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreatmentStagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreatmentStagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isMilestone = const Value.absent(),
                Value<String?> estimate = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatmentStagesCompanion(
                id: id,
                name: name,
                sortOrder: sortOrder,
                startedAt: startedAt,
                completedAt: completedAt,
                notes: notes,
                isMilestone: isMilestone,
                estimate: estimate,
                source: source,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int sortOrder,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isMilestone = const Value.absent(),
                Value<String?> estimate = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatmentStagesCompanion.insert(
                id: id,
                name: name,
                sortOrder: sortOrder,
                startedAt: startedAt,
                completedAt: completedAt,
                notes: notes,
                isMilestone: isMilestone,
                estimate: estimate,
                source: source,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TreatmentStagesTable, TreatmentStage>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TreatmentStagesTable,
                    TreatmentStage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreatmentStagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreatmentStagesTable,
      TreatmentStage,
      $$TreatmentStagesTableFilterComposer,
      $$TreatmentStagesTableOrderingComposer,
      $$TreatmentStagesTableAnnotationComposer,
      $$TreatmentStagesTableCreateCompanionBuilder,
      $$TreatmentStagesTableUpdateCompanionBuilder,
      (
        TreatmentStage,
        BaseReferences<_$AppDatabase, $TreatmentStagesTable, TreatmentStage>,
      ),
      TreatmentStage,
      PrefetchHooks Function()
    >;
typedef $$XpTransactionsTableCreateCompanionBuilder =
    XpTransactionsCompanion Function({
      required String id,
      required String idempotencyKey,
      required int amount,
      required String reason,
      required DateTime at,
      Value<int> rowid,
    });
typedef $$XpTransactionsTableUpdateCompanionBuilder =
    XpTransactionsCompanion Function({
      Value<String> id,
      Value<String> idempotencyKey,
      Value<int> amount,
      Value<String> reason,
      Value<DateTime> at,
      Value<int> rowid,
    });

class $$XpTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $XpTransactionsTable> {
  $$XpTransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );
}

class $$XpTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $XpTransactionsTable> {
  $$XpTransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$XpTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $XpTransactionsTable> {
  $$XpTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$XpTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $XpTransactionsTable,
          XpTransaction,
          $$XpTransactionsTableFilterComposer,
          $$XpTransactionsTableOrderingComposer,
          $$XpTransactionsTableAnnotationComposer,
          $$XpTransactionsTableCreateCompanionBuilder,
          $$XpTransactionsTableUpdateCompanionBuilder,
          (
            XpTransaction,
            BaseReferences<_$AppDatabase, $XpTransactionsTable, XpTransaction>,
          ),
          XpTransaction,
          PrefetchHooks Function()
        > {
  $$XpTransactionsTableTableManager(
    _$AppDatabase db,
    $XpTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$XpTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$XpTransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$XpTransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => XpTransactionsCompanion(
                id: id,
                idempotencyKey: idempotencyKey,
                amount: amount,
                reason: reason,
                at: at,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idempotencyKey,
                required int amount,
                required String reason,
                required DateTime at,
                Value<int> rowid = const Value.absent(),
              }) => XpTransactionsCompanion.insert(
                id: id,
                idempotencyKey: idempotencyKey,
                amount: amount,
                reason: reason,
                at: at,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$XpTransactionsTable, XpTransaction>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $XpTransactionsTable,
                    XpTransaction
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$XpTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $XpTransactionsTable,
      XpTransaction,
      $$XpTransactionsTableFilterComposer,
      $$XpTransactionsTableOrderingComposer,
      $$XpTransactionsTableAnnotationComposer,
      $$XpTransactionsTableCreateCompanionBuilder,
      $$XpTransactionsTableUpdateCompanionBuilder,
      (
        XpTransaction,
        BaseReferences<_$AppDatabase, $XpTransactionsTable, XpTransaction>,
      ),
      XpTransaction,
      PrefetchHooks Function()
    >;
typedef $$UserAchievementsTableCreateCompanionBuilder =
    UserAchievementsCompanion Function({
      required String achievementId,
      required DateTime unlockedAt,
      Value<bool> seen,
      Value<int> rowid,
    });
typedef $$UserAchievementsTableUpdateCompanionBuilder =
    UserAchievementsCompanion Function({
      Value<String> achievementId,
      Value<DateTime> unlockedAt,
      Value<bool> seen,
      Value<int> rowid,
    });

class $$UserAchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $UserAchievementsTable> {
  $$UserAchievementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get seen => $composableBuilder(
    column: $table.seen,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserAchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserAchievementsTable> {
  $$UserAchievementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get seen => $composableBuilder(
    column: $table.seen,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserAchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserAchievementsTable> {
  $$UserAchievementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get achievementId => $composableBuilder(
    column: $table.achievementId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get seen =>
      $composableBuilder(column: $table.seen, builder: (column) => column);
}

class $$UserAchievementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserAchievementsTable,
          UserAchievement,
          $$UserAchievementsTableFilterComposer,
          $$UserAchievementsTableOrderingComposer,
          $$UserAchievementsTableAnnotationComposer,
          $$UserAchievementsTableCreateCompanionBuilder,
          $$UserAchievementsTableUpdateCompanionBuilder,
          (
            UserAchievement,
            BaseReferences<
              _$AppDatabase,
              $UserAchievementsTable,
              UserAchievement
            >,
          ),
          UserAchievement,
          PrefetchHooks Function()
        > {
  $$UserAchievementsTableTableManager(
    _$AppDatabase db,
    $UserAchievementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserAchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserAchievementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserAchievementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> achievementId = const Value.absent(),
                Value<DateTime> unlockedAt = const Value.absent(),
                Value<bool> seen = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserAchievementsCompanion(
                achievementId: achievementId,
                unlockedAt: unlockedAt,
                seen: seen,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String achievementId,
                required DateTime unlockedAt,
                Value<bool> seen = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserAchievementsCompanion.insert(
                achievementId: achievementId,
                unlockedAt: unlockedAt,
                seen: seen,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserAchievementsTable, UserAchievement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserAchievementsTable,
                    UserAchievement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserAchievementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserAchievementsTable,
      UserAchievement,
      $$UserAchievementsTableFilterComposer,
      $$UserAchievementsTableOrderingComposer,
      $$UserAchievementsTableAnnotationComposer,
      $$UserAchievementsTableCreateCompanionBuilder,
      $$UserAchievementsTableUpdateCompanionBuilder,
      (
        UserAchievement,
        BaseReferences<_$AppDatabase, $UserAchievementsTable, UserAchievement>,
      ),
      UserAchievement,
      PrefetchHooks Function()
    >;
typedef $$StreakPausesTableCreateCompanionBuilder =
    StreakPausesCompanion Function({
      required String id,
      required String startDay,
      Value<String?> endDay,
      required String reason,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$StreakPausesTableUpdateCompanionBuilder =
    StreakPausesCompanion Function({
      Value<String> id,
      Value<String> startDay,
      Value<String?> endDay,
      Value<String> reason,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$StreakPausesTableFilterComposer
    extends Composer<_$AppDatabase, $StreakPausesTable> {
  $$StreakPausesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDay => $composableBuilder(
    column: $table.startDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDay => $composableBuilder(
    column: $table.endDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreakPausesTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakPausesTable> {
  $$StreakPausesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDay => $composableBuilder(
    column: $table.startDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDay => $composableBuilder(
    column: $table.endDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreakPausesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakPausesTable> {
  $$StreakPausesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get startDay =>
      $composableBuilder(column: $table.startDay, builder: (column) => column);

  GeneratedColumn<String> get endDay =>
      $composableBuilder(column: $table.endDay, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$StreakPausesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreakPausesTable,
          StreakPause,
          $$StreakPausesTableFilterComposer,
          $$StreakPausesTableOrderingComposer,
          $$StreakPausesTableAnnotationComposer,
          $$StreakPausesTableCreateCompanionBuilder,
          $$StreakPausesTableUpdateCompanionBuilder,
          (
            StreakPause,
            BaseReferences<_$AppDatabase, $StreakPausesTable, StreakPause>,
          ),
          StreakPause,
          PrefetchHooks Function()
        > {
  $$StreakPausesTableTableManager(_$AppDatabase db, $StreakPausesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakPausesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakPausesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakPausesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> startDay = const Value.absent(),
                Value<String?> endDay = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StreakPausesCompanion(
                id: id,
                startDay: startDay,
                endDay: endDay,
                reason: reason,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String startDay,
                Value<String?> endDay = const Value.absent(),
                required String reason,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => StreakPausesCompanion.insert(
                id: id,
                startDay: startDay,
                endDay: endDay,
                reason: reason,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StreakPausesTable, StreakPause>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StreakPausesTable,
                    StreakPause
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreakPausesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreakPausesTable,
      StreakPause,
      $$StreakPausesTableFilterComposer,
      $$StreakPausesTableOrderingComposer,
      $$StreakPausesTableAnnotationComposer,
      $$StreakPausesTableCreateCompanionBuilder,
      $$StreakPausesTableUpdateCompanionBuilder,
      (
        StreakPause,
        BaseReferences<_$AppDatabase, $StreakPausesTable, StreakPause>,
      ),
      StreakPause,
      PrefetchHooks Function()
    >;
typedef $$UserInventoryTableCreateCompanionBuilder =
    UserInventoryCompanion Function({
      required String itemId,
      required DateTime unlockedAt,
      Value<int> rowid,
    });
typedef $$UserInventoryTableUpdateCompanionBuilder =
    UserInventoryCompanion Function({
      Value<String> itemId,
      Value<DateTime> unlockedAt,
      Value<int> rowid,
    });

class $$UserInventoryTableFilterComposer
    extends Composer<_$AppDatabase, $UserInventoryTable> {
  $$UserInventoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserInventoryTableOrderingComposer
    extends Composer<_$AppDatabase, $UserInventoryTable> {
  $$UserInventoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserInventoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserInventoryTable> {
  $$UserInventoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );
}

class $$UserInventoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserInventoryTable,
          InventoryItem,
          $$UserInventoryTableFilterComposer,
          $$UserInventoryTableOrderingComposer,
          $$UserInventoryTableAnnotationComposer,
          $$UserInventoryTableCreateCompanionBuilder,
          $$UserInventoryTableUpdateCompanionBuilder,
          (
            InventoryItem,
            BaseReferences<_$AppDatabase, $UserInventoryTable, InventoryItem>,
          ),
          InventoryItem,
          PrefetchHooks Function()
        > {
  $$UserInventoryTableTableManager(_$AppDatabase db, $UserInventoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserInventoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserInventoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserInventoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> itemId = const Value.absent(),
                Value<DateTime> unlockedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserInventoryCompanion(
                itemId: itemId,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String itemId,
                required DateTime unlockedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserInventoryCompanion.insert(
                itemId: itemId,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserInventoryTable, InventoryItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserInventoryTable,
                    InventoryItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserInventoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserInventoryTable,
      InventoryItem,
      $$UserInventoryTableFilterComposer,
      $$UserInventoryTableOrderingComposer,
      $$UserInventoryTableAnnotationComposer,
      $$UserInventoryTableCreateCompanionBuilder,
      $$UserInventoryTableUpdateCompanionBuilder,
      (
        InventoryItem,
        BaseReferences<_$AppDatabase, $UserInventoryTable, InventoryItem>,
      ),
      InventoryItem,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$NotificationHistoryTableCreateCompanionBuilder =
    NotificationHistoryCompanion Function({
      required String id,
      required int notificationId,
      required String kind,
      required String title,
      Value<DateTime?> scheduledFor,
      required String event,
      required DateTime createdAt,
      Value<String?> body,
      Value<String?> route,
      Value<DateTime?> readAt,
      Value<int> rowid,
    });
typedef $$NotificationHistoryTableUpdateCompanionBuilder =
    NotificationHistoryCompanion Function({
      Value<String> id,
      Value<int> notificationId,
      Value<String> kind,
      Value<String> title,
      Value<DateTime?> scheduledFor,
      Value<String> event,
      Value<DateTime> createdAt,
      Value<String?> body,
      Value<String?> route,
      Value<DateTime?> readAt,
      Value<int> rowid,
    });

class $$NotificationHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationHistoryTable> {
  $$NotificationHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get event => $composableBuilder(
    column: $table.event,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationHistoryTable> {
  $$NotificationHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get event => $composableBuilder(
    column: $table.event,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationHistoryTable> {
  $$NotificationHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get event =>
      $composableBuilder(column: $table.event, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);
}

class $$NotificationHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationHistoryTable,
          NotificationRecord,
          $$NotificationHistoryTableFilterComposer,
          $$NotificationHistoryTableOrderingComposer,
          $$NotificationHistoryTableAnnotationComposer,
          $$NotificationHistoryTableCreateCompanionBuilder,
          $$NotificationHistoryTableUpdateCompanionBuilder,
          (
            NotificationRecord,
            BaseReferences<
              _$AppDatabase,
              $NotificationHistoryTable,
              NotificationRecord
            >,
          ),
          NotificationRecord,
          PrefetchHooks Function()
        > {
  $$NotificationHistoryTableTableManager(
    _$AppDatabase db,
    $NotificationHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NotificationHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> notificationId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime?> scheduledFor = const Value.absent(),
                Value<String> event = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> body = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<DateTime?> readAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationHistoryCompanion(
                id: id,
                notificationId: notificationId,
                kind: kind,
                title: title,
                scheduledFor: scheduledFor,
                event: event,
                createdAt: createdAt,
                body: body,
                route: route,
                readAt: readAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int notificationId,
                required String kind,
                required String title,
                Value<DateTime?> scheduledFor = const Value.absent(),
                required String event,
                required DateTime createdAt,
                Value<String?> body = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<DateTime?> readAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationHistoryCompanion.insert(
                id: id,
                notificationId: notificationId,
                kind: kind,
                title: title,
                scheduledFor: scheduledFor,
                event: event,
                createdAt: createdAt,
                body: body,
                route: route,
                readAt: readAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NotificationHistoryTable, NotificationRecord>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $NotificationHistoryTable,
                    NotificationRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationHistoryTable,
      NotificationRecord,
      $$NotificationHistoryTableFilterComposer,
      $$NotificationHistoryTableOrderingComposer,
      $$NotificationHistoryTableAnnotationComposer,
      $$NotificationHistoryTableCreateCompanionBuilder,
      $$NotificationHistoryTableUpdateCompanionBuilder,
      (
        NotificationRecord,
        BaseReferences<
          _$AppDatabase,
          $NotificationHistoryTable,
          NotificationRecord
        >,
      ),
      NotificationRecord,
      PrefetchHooks Function()
    >;
typedef $$ConsentRecordsTableCreateCompanionBuilder =
    ConsentRecordsCompanion Function({
      required String id,
      required String consentType,
      required String documentVersion,
      required bool granted,
      required DateTime at,
      Value<int> rowid,
    });
typedef $$ConsentRecordsTableUpdateCompanionBuilder =
    ConsentRecordsCompanion Function({
      Value<String> id,
      Value<String> consentType,
      Value<String> documentVersion,
      Value<bool> granted,
      Value<DateTime> at,
      Value<int> rowid,
    });

class $$ConsentRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ConsentRecordsTable> {
  $$ConsentRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentType => $composableBuilder(
    column: $table.consentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentVersion => $composableBuilder(
    column: $table.documentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get granted => $composableBuilder(
    column: $table.granted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConsentRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsentRecordsTable> {
  $$ConsentRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentType => $composableBuilder(
    column: $table.consentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentVersion => $composableBuilder(
    column: $table.documentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get granted => $composableBuilder(
    column: $table.granted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConsentRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsentRecordsTable> {
  $$ConsentRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get consentType => $composableBuilder(
    column: $table.consentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get documentVersion => $composableBuilder(
    column: $table.documentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get granted =>
      $composableBuilder(column: $table.granted, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$ConsentRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsentRecordsTable,
          ConsentRecord,
          $$ConsentRecordsTableFilterComposer,
          $$ConsentRecordsTableOrderingComposer,
          $$ConsentRecordsTableAnnotationComposer,
          $$ConsentRecordsTableCreateCompanionBuilder,
          $$ConsentRecordsTableUpdateCompanionBuilder,
          (
            ConsentRecord,
            BaseReferences<_$AppDatabase, $ConsentRecordsTable, ConsentRecord>,
          ),
          ConsentRecord,
          PrefetchHooks Function()
        > {
  $$ConsentRecordsTableTableManager(
    _$AppDatabase db,
    $ConsentRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsentRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsentRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsentRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> consentType = const Value.absent(),
                Value<String> documentVersion = const Value.absent(),
                Value<bool> granted = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConsentRecordsCompanion(
                id: id,
                consentType: consentType,
                documentVersion: documentVersion,
                granted: granted,
                at: at,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String consentType,
                required String documentVersion,
                required bool granted,
                required DateTime at,
                Value<int> rowid = const Value.absent(),
              }) => ConsentRecordsCompanion.insert(
                id: id,
                consentType: consentType,
                documentVersion: documentVersion,
                granted: granted,
                at: at,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConsentRecordsTable, ConsentRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConsentRecordsTable,
                    ConsentRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConsentRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsentRecordsTable,
      ConsentRecord,
      $$ConsentRecordsTableFilterComposer,
      $$ConsentRecordsTableOrderingComposer,
      $$ConsentRecordsTableAnnotationComposer,
      $$ConsentRecordsTableCreateCompanionBuilder,
      $$ConsentRecordsTableUpdateCompanionBuilder,
      (
        ConsentRecord,
        BaseReferences<_$AppDatabase, $ConsentRecordsTable, ConsentRecord>,
      ),
      ConsentRecord,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required DateTime at,
  required String action,
  required String entity,
  Value<String?> entityId,
  Value<String?> detail,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<DateTime> at,
  Value<String> action,
  Value<String> entity,
  Value<String?> entityId,
  Value<String?> detail,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String?> entityId = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                at: at,
                action: action,
                entity: entity,
                entityId: entityId,
                detail: detail,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String action,
                required String entity,
                Value<String?> entityId = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                at: at,
                action: action,
                entity: entity,
                entityId: entityId,
                detail: detail,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableCreateCompanionBuilder = SyncQueueCompanion Function({
  required String id,
  required String entity,
  required String entityId,
  required String operation,
  required String payload,
  Value<int> attempts,
  required DateTime nextAttemptAt,
  Value<String?> lastError,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$SyncQueueTableUpdateCompanionBuilder = SyncQueueCompanion Function({
  Value<String> id,
  Value<String> entity,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payload,
  Value<int> attempts,
  Value<DateTime> nextAttemptAt,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueEntry,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueEntry,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueEntry>,
          ),
          SyncQueueEntry,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime> nextAttemptAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                entity: entity,
                entityId: entityId,
                operation: operation,
                payload: payload,
                attempts: attempts,
                nextAttemptAt: nextAttemptAt,
                lastError: lastError,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entity,
                required String entityId,
                required String operation,
                required String payload,
                Value<int> attempts = const Value.absent(),
                required DateTime nextAttemptAt,
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncQueueCompanion.insert(
                id: id,
                entity: entity,
                entityId: entityId,
                operation: operation,
                payload: payload,
                attempts: attempts,
                nextAttemptAt: nextAttemptAt,
                lastError: lastError,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncQueueTable,
                    SyncQueueEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueEntry,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueEntry,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueEntry>,
      ),
      SyncQueueEntry,
      PrefetchHooks Function()
    >;
typedef $$ReportsTableCreateCompanionBuilder = ReportsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime periodStart,
  required DateTime periodEnd,
  required String sections,
  Value<String?> filePath,
  Value<int> rowid,
});
typedef $$ReportsTableUpdateCompanionBuilder = ReportsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> periodStart,
  Value<DateTime> periodEnd,
  Value<String> sections,
  Value<String?> filePath,
  Value<int> rowid,
});

final class $$ReportsTableReferences
    extends BaseReferences<_$AppDatabase, $ReportsTable, ReportRecord> {
  $$ReportsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ReportSharesTable, List<ReportShare>>
  _reportSharesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reportShares,
    aliasName: 'reports__id__report_shares__report_id',
  );

  $$ReportSharesTableProcessedTableManager get reportSharesRefs {
    final manager = $$ReportSharesTableTableManager(
      $_db,
      $_db.reportShares,
    ).filter((f) => f.reportId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reportSharesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReportsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get periodEnd => $composableBuilder(
    column: $table.periodEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sections => $composableBuilder(
    column: $table.sections,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> reportSharesRefs(
    Expression<bool> Function($$ReportSharesTableFilterComposer f) f,
  ) {
    final $$ReportSharesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportShares,
      getReferencedColumn: (t) => t.reportId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportSharesTableFilterComposer(
            $db: $db,
            $table: $db.reportShares,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get periodEnd => $composableBuilder(
    column: $table.periodEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sections => $composableBuilder(
    column: $table.sections,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get periodEnd =>
      $composableBuilder(column: $table.periodEnd, builder: (column) => column);

  GeneratedColumn<String> get sections =>
      $composableBuilder(column: $table.sections, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  Expression<T> reportSharesRefs<T extends Object>(
    Expression<T> Function($$ReportSharesTableAnnotationComposer a) f,
  ) {
    final $$ReportSharesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reportShares,
      getReferencedColumn: (t) => t.reportId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportSharesTableAnnotationComposer(
            $db: $db,
            $table: $db.reportShares,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportsTable,
          ReportRecord,
          $$ReportsTableFilterComposer,
          $$ReportsTableOrderingComposer,
          $$ReportsTableAnnotationComposer,
          $$ReportsTableCreateCompanionBuilder,
          $$ReportsTableUpdateCompanionBuilder,
          (ReportRecord, $$ReportsTableReferences),
          ReportRecord,
          PrefetchHooks Function({bool reportSharesRefs})
        > {
  $$ReportsTableTableManager(_$AppDatabase db, $ReportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> periodStart = const Value.absent(),
                Value<DateTime> periodEnd = const Value.absent(),
                Value<String> sections = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReportsCompanion(
                id: id,
                createdAt: createdAt,
                periodStart: periodStart,
                periodEnd: periodEnd,
                sections: sections,
                filePath: filePath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime periodStart,
                required DateTime periodEnd,
                required String sections,
                Value<String?> filePath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReportsCompanion.insert(
                id: id,
                createdAt: createdAt,
                periodStart: periodStart,
                periodEnd: periodEnd,
                sections: sections,
                filePath: filePath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReportsTable, ReportRecord>(table),
                  $$ReportsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reportSharesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (reportSharesRefs) db.reportShares],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reportSharesRefs)
                    await $_getPrefetchedDataByColumns<
                      ReportRecord,
                      $ReportsTable,
                      ReportShare,
                      $ReportSharesTable
                    >(
                      currentTable: table,
                      referencedTable: $$ReportsTableReferences
                          ._reportSharesRefsTable(db),
                      managerFromTypedResult: (p0) => $$ReportsTableReferences(
                        db,
                        table,
                        p0,
                      ).reportSharesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'report_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportsTable,
      ReportRecord,
      $$ReportsTableFilterComposer,
      $$ReportsTableOrderingComposer,
      $$ReportsTableAnnotationComposer,
      $$ReportsTableCreateCompanionBuilder,
      $$ReportsTableUpdateCompanionBuilder,
      (ReportRecord, $$ReportsTableReferences),
      ReportRecord,
      PrefetchHooks Function({bool reportSharesRefs})
    >;
typedef $$ReportSharesTableCreateCompanionBuilder =
    ReportSharesCompanion Function({
      required String id,
      required String reportId,
      required String channel,
      required DateTime at,
      Value<int> rowid,
    });
typedef $$ReportSharesTableUpdateCompanionBuilder =
    ReportSharesCompanion Function({
      Value<String> id,
      Value<String> reportId,
      Value<String> channel,
      Value<DateTime> at,
      Value<int> rowid,
    });

final class $$ReportSharesTableReferences
    extends BaseReferences<_$AppDatabase, $ReportSharesTable, ReportShare> {
  $$ReportSharesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ReportsTable _reportIdTable(_$AppDatabase db) =>
      db.reports.createAlias('report_shares__report_id__reports__id');

  $$ReportsTableProcessedTableManager get reportId {
    final $_column = $_itemColumn<String>('report_id')!;

    final manager = $$ReportsTableTableManager(
      $_db,
      $_db.reports,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reportIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReportSharesTableFilterComposer
    extends Composer<_$AppDatabase, $ReportSharesTable> {
  $$ReportSharesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  $$ReportsTableFilterComposer get reportId {
    final $$ReportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reportId,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableFilterComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportSharesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportSharesTable> {
  $$ReportSharesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  $$ReportsTableOrderingComposer get reportId {
    final $$ReportsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reportId,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableOrderingComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportSharesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportSharesTable> {
  $$ReportSharesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get channel =>
      $composableBuilder(column: $table.channel, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  $$ReportsTableAnnotationComposer get reportId {
    final $$ReportsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reportId,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableAnnotationComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportSharesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportSharesTable,
          ReportShare,
          $$ReportSharesTableFilterComposer,
          $$ReportSharesTableOrderingComposer,
          $$ReportSharesTableAnnotationComposer,
          $$ReportSharesTableCreateCompanionBuilder,
          $$ReportSharesTableUpdateCompanionBuilder,
          (ReportShare, $$ReportSharesTableReferences),
          ReportShare,
          PrefetchHooks Function({bool reportId})
        > {
  $$ReportSharesTableTableManager(_$AppDatabase db, $ReportSharesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportSharesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportSharesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportSharesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> reportId = const Value.absent(),
                Value<String> channel = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReportSharesCompanion(
                id: id,
                reportId: reportId,
                channel: channel,
                at: at,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String reportId,
                required String channel,
                required DateTime at,
                Value<int> rowid = const Value.absent(),
              }) => ReportSharesCompanion.insert(
                id: id,
                reportId: reportId,
                channel: channel,
                at: at,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReportSharesTable, ReportShare>(table),
                  $$ReportSharesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reportId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (reportId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.reportId,
                        referencedTable: $$ReportSharesTableReferences
                            ._reportIdTable(db),
                        referencedColumn: $$ReportSharesTableReferences
                            ._reportIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReportSharesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportSharesTable,
      ReportShare,
      $$ReportSharesTableFilterComposer,
      $$ReportSharesTableOrderingComposer,
      $$ReportSharesTableAnnotationComposer,
      $$ReportSharesTableCreateCompanionBuilder,
      $$ReportSharesTableUpdateCompanionBuilder,
      (ReportShare, $$ReportSharesTableReferences),
      ReportShare,
      PrefetchHooks Function({bool reportId})
    >;
typedef $$SecurityPreferencesTableCreateCompanionBuilder =
    SecurityPreferencesCompanion Function({
      required String userId,
      Value<bool> appLockEnabled,
      Value<String> authenticationMethod,
      Value<bool> biometricEnabled,
      Value<String?> fallbackMethod,
      Value<int> autoLockSeconds,
      Value<bool> protectRecentApps,
      Value<bool> protectSensitiveScreens,
      Value<bool> hideNotificationContent,
      Value<bool> allowDeviceRecovery,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SecurityPreferencesTableUpdateCompanionBuilder =
    SecurityPreferencesCompanion Function({
      Value<String> userId,
      Value<bool> appLockEnabled,
      Value<String> authenticationMethod,
      Value<bool> biometricEnabled,
      Value<String?> fallbackMethod,
      Value<int> autoLockSeconds,
      Value<bool> protectRecentApps,
      Value<bool> protectSensitiveScreens,
      Value<bool> hideNotificationContent,
      Value<bool> allowDeviceRecovery,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SecurityPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $SecurityPreferencesTable> {
  $$SecurityPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get appLockEnabled => $composableBuilder(
    column: $table.appLockEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authenticationMethod => $composableBuilder(
    column: $table.authenticationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fallbackMethod => $composableBuilder(
    column: $table.fallbackMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get autoLockSeconds => $composableBuilder(
    column: $table.autoLockSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get protectRecentApps => $composableBuilder(
    column: $table.protectRecentApps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get protectSensitiveScreens => $composableBuilder(
    column: $table.protectSensitiveScreens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hideNotificationContent => $composableBuilder(
    column: $table.hideNotificationContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowDeviceRecovery => $composableBuilder(
    column: $table.allowDeviceRecovery,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SecurityPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $SecurityPreferencesTable> {
  $$SecurityPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get appLockEnabled => $composableBuilder(
    column: $table.appLockEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authenticationMethod => $composableBuilder(
    column: $table.authenticationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fallbackMethod => $composableBuilder(
    column: $table.fallbackMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get autoLockSeconds => $composableBuilder(
    column: $table.autoLockSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get protectRecentApps => $composableBuilder(
    column: $table.protectRecentApps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get protectSensitiveScreens => $composableBuilder(
    column: $table.protectSensitiveScreens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hideNotificationContent => $composableBuilder(
    column: $table.hideNotificationContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowDeviceRecovery => $composableBuilder(
    column: $table.allowDeviceRecovery,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SecurityPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SecurityPreferencesTable> {
  $$SecurityPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<bool> get appLockEnabled => $composableBuilder(
    column: $table.appLockEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authenticationMethod => $composableBuilder(
    column: $table.authenticationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fallbackMethod => $composableBuilder(
    column: $table.fallbackMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get autoLockSeconds => $composableBuilder(
    column: $table.autoLockSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get protectRecentApps => $composableBuilder(
    column: $table.protectRecentApps,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get protectSensitiveScreens => $composableBuilder(
    column: $table.protectSensitiveScreens,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hideNotificationContent => $composableBuilder(
    column: $table.hideNotificationContent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowDeviceRecovery => $composableBuilder(
    column: $table.allowDeviceRecovery,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SecurityPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SecurityPreferencesTable,
          SecurityPreferenceRow,
          $$SecurityPreferencesTableFilterComposer,
          $$SecurityPreferencesTableOrderingComposer,
          $$SecurityPreferencesTableAnnotationComposer,
          $$SecurityPreferencesTableCreateCompanionBuilder,
          $$SecurityPreferencesTableUpdateCompanionBuilder,
          (
            SecurityPreferenceRow,
            BaseReferences<
              _$AppDatabase,
              $SecurityPreferencesTable,
              SecurityPreferenceRow
            >,
          ),
          SecurityPreferenceRow,
          PrefetchHooks Function()
        > {
  $$SecurityPreferencesTableTableManager(
    _$AppDatabase db,
    $SecurityPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SecurityPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SecurityPreferencesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SecurityPreferencesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<bool> appLockEnabled = const Value.absent(),
                Value<String> authenticationMethod = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String?> fallbackMethod = const Value.absent(),
                Value<int> autoLockSeconds = const Value.absent(),
                Value<bool> protectRecentApps = const Value.absent(),
                Value<bool> protectSensitiveScreens = const Value.absent(),
                Value<bool> hideNotificationContent = const Value.absent(),
                Value<bool> allowDeviceRecovery = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SecurityPreferencesCompanion(
                userId: userId,
                appLockEnabled: appLockEnabled,
                authenticationMethod: authenticationMethod,
                biometricEnabled: biometricEnabled,
                fallbackMethod: fallbackMethod,
                autoLockSeconds: autoLockSeconds,
                protectRecentApps: protectRecentApps,
                protectSensitiveScreens: protectSensitiveScreens,
                hideNotificationContent: hideNotificationContent,
                allowDeviceRecovery: allowDeviceRecovery,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                Value<bool> appLockEnabled = const Value.absent(),
                Value<String> authenticationMethod = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String?> fallbackMethod = const Value.absent(),
                Value<int> autoLockSeconds = const Value.absent(),
                Value<bool> protectRecentApps = const Value.absent(),
                Value<bool> protectSensitiveScreens = const Value.absent(),
                Value<bool> hideNotificationContent = const Value.absent(),
                Value<bool> allowDeviceRecovery = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SecurityPreferencesCompanion.insert(
                userId: userId,
                appLockEnabled: appLockEnabled,
                authenticationMethod: authenticationMethod,
                biometricEnabled: biometricEnabled,
                fallbackMethod: fallbackMethod,
                autoLockSeconds: autoLockSeconds,
                protectRecentApps: protectRecentApps,
                protectSensitiveScreens: protectSensitiveScreens,
                hideNotificationContent: hideNotificationContent,
                allowDeviceRecovery: allowDeviceRecovery,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SecurityPreferencesTable, SecurityPreferenceRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SecurityPreferencesTable,
                    SecurityPreferenceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SecurityPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SecurityPreferencesTable,
      SecurityPreferenceRow,
      $$SecurityPreferencesTableFilterComposer,
      $$SecurityPreferencesTableOrderingComposer,
      $$SecurityPreferencesTableAnnotationComposer,
      $$SecurityPreferencesTableCreateCompanionBuilder,
      $$SecurityPreferencesTableUpdateCompanionBuilder,
      (
        SecurityPreferenceRow,
        BaseReferences<
          _$AppDatabase,
          $SecurityPreferencesTable,
          SecurityPreferenceRow
        >,
      ),
      SecurityPreferenceRow,
      PrefetchHooks Function()
    >;
typedef $$SecurityEventsTableCreateCompanionBuilder =
    SecurityEventsCompanion Function({
      required String id,
      required String userId,
      required String eventType,
      Value<String?> authenticationMethod,
      required bool success,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$SecurityEventsTableUpdateCompanionBuilder =
    SecurityEventsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> eventType,
      Value<String?> authenticationMethod,
      Value<bool> success,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$SecurityEventsTableFilterComposer
    extends Composer<_$AppDatabase, $SecurityEventsTable> {
  $$SecurityEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authenticationMethod => $composableBuilder(
    column: $table.authenticationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get success => $composableBuilder(
    column: $table.success,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SecurityEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $SecurityEventsTable> {
  $$SecurityEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authenticationMethod => $composableBuilder(
    column: $table.authenticationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get success => $composableBuilder(
    column: $table.success,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SecurityEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SecurityEventsTable> {
  $$SecurityEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get authenticationMethod => $composableBuilder(
    column: $table.authenticationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get success =>
      $composableBuilder(column: $table.success, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SecurityEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SecurityEventsTable,
          SecurityEvent,
          $$SecurityEventsTableFilterComposer,
          $$SecurityEventsTableOrderingComposer,
          $$SecurityEventsTableAnnotationComposer,
          $$SecurityEventsTableCreateCompanionBuilder,
          $$SecurityEventsTableUpdateCompanionBuilder,
          (
            SecurityEvent,
            BaseReferences<_$AppDatabase, $SecurityEventsTable, SecurityEvent>,
          ),
          SecurityEvent,
          PrefetchHooks Function()
        > {
  $$SecurityEventsTableTableManager(
    _$AppDatabase db,
    $SecurityEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SecurityEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SecurityEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SecurityEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String?> authenticationMethod = const Value.absent(),
                Value<bool> success = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SecurityEventsCompanion(
                id: id,
                userId: userId,
                eventType: eventType,
                authenticationMethod: authenticationMethod,
                success: success,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String eventType,
                Value<String?> authenticationMethod = const Value.absent(),
                required bool success,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SecurityEventsCompanion.insert(
                id: id,
                userId: userId,
                eventType: eventType,
                authenticationMethod: authenticationMethod,
                success: success,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SecurityEventsTable, SecurityEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SecurityEventsTable,
                    SecurityEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SecurityEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SecurityEventsTable,
      SecurityEvent,
      $$SecurityEventsTableFilterComposer,
      $$SecurityEventsTableOrderingComposer,
      $$SecurityEventsTableAnnotationComposer,
      $$SecurityEventsTableCreateCompanionBuilder,
      $$SecurityEventsTableUpdateCompanionBuilder,
      (
        SecurityEvent,
        BaseReferences<_$AppDatabase, $SecurityEventsTable, SecurityEvent>,
      ),
      SecurityEvent,
      PrefetchHooks Function()
    >;
typedef $$DailyAdherenceRecordsTableCreateCompanionBuilder =
    DailyAdherenceRecordsCompanion Function({
      required String id,
      required String dayKey,
      required String category,
      required String goalState,
      Value<double?> goalValue,
      Value<double?> registeredValue,
      Value<double?> percent,
      Value<String?> goalVersionId,
      Value<bool> hasRecords,
      Value<bool> finalized,
      required DateTime computedAt,
      Value<int> rowid,
    });
typedef $$DailyAdherenceRecordsTableUpdateCompanionBuilder =
    DailyAdherenceRecordsCompanion Function({
      Value<String> id,
      Value<String> dayKey,
      Value<String> category,
      Value<String> goalState,
      Value<double?> goalValue,
      Value<double?> registeredValue,
      Value<double?> percent,
      Value<String?> goalVersionId,
      Value<bool> hasRecords,
      Value<bool> finalized,
      Value<DateTime> computedAt,
      Value<int> rowid,
    });

class $$DailyAdherenceRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyAdherenceRecordsTable> {
  $$DailyAdherenceRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalState => $composableBuilder(
    column: $table.goalState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get goalValue => $composableBuilder(
    column: $table.goalValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get registeredValue => $composableBuilder(
    column: $table.registeredValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get percent => $composableBuilder(
    column: $table.percent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalVersionId => $composableBuilder(
    column: $table.goalVersionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasRecords => $composableBuilder(
    column: $table.hasRecords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get finalized => $composableBuilder(
    column: $table.finalized,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyAdherenceRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyAdherenceRecordsTable> {
  $$DailyAdherenceRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalState => $composableBuilder(
    column: $table.goalState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get goalValue => $composableBuilder(
    column: $table.goalValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get registeredValue => $composableBuilder(
    column: $table.registeredValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get percent => $composableBuilder(
    column: $table.percent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalVersionId => $composableBuilder(
    column: $table.goalVersionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasRecords => $composableBuilder(
    column: $table.hasRecords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get finalized => $composableBuilder(
    column: $table.finalized,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyAdherenceRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyAdherenceRecordsTable> {
  $$DailyAdherenceRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get goalState =>
      $composableBuilder(column: $table.goalState, builder: (column) => column);

  GeneratedColumn<double> get goalValue =>
      $composableBuilder(column: $table.goalValue, builder: (column) => column);

  GeneratedColumn<double> get registeredValue => $composableBuilder(
    column: $table.registeredValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get percent =>
      $composableBuilder(column: $table.percent, builder: (column) => column);

  GeneratedColumn<String> get goalVersionId => $composableBuilder(
    column: $table.goalVersionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasRecords => $composableBuilder(
    column: $table.hasRecords,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get finalized =>
      $composableBuilder(column: $table.finalized, builder: (column) => column);

  GeneratedColumn<DateTime> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => column,
  );
}

class $$DailyAdherenceRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyAdherenceRecordsTable,
          DailyAdherenceRecord,
          $$DailyAdherenceRecordsTableFilterComposer,
          $$DailyAdherenceRecordsTableOrderingComposer,
          $$DailyAdherenceRecordsTableAnnotationComposer,
          $$DailyAdherenceRecordsTableCreateCompanionBuilder,
          $$DailyAdherenceRecordsTableUpdateCompanionBuilder,
          (
            DailyAdherenceRecord,
            BaseReferences<
              _$AppDatabase,
              $DailyAdherenceRecordsTable,
              DailyAdherenceRecord
            >,
          ),
          DailyAdherenceRecord,
          PrefetchHooks Function()
        > {
  $$DailyAdherenceRecordsTableTableManager(
    _$AppDatabase db,
    $DailyAdherenceRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyAdherenceRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DailyAdherenceRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DailyAdherenceRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dayKey = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> goalState = const Value.absent(),
                Value<double?> goalValue = const Value.absent(),
                Value<double?> registeredValue = const Value.absent(),
                Value<double?> percent = const Value.absent(),
                Value<String?> goalVersionId = const Value.absent(),
                Value<bool> hasRecords = const Value.absent(),
                Value<bool> finalized = const Value.absent(),
                Value<DateTime> computedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyAdherenceRecordsCompanion(
                id: id,
                dayKey: dayKey,
                category: category,
                goalState: goalState,
                goalValue: goalValue,
                registeredValue: registeredValue,
                percent: percent,
                goalVersionId: goalVersionId,
                hasRecords: hasRecords,
                finalized: finalized,
                computedAt: computedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dayKey,
                required String category,
                required String goalState,
                Value<double?> goalValue = const Value.absent(),
                Value<double?> registeredValue = const Value.absent(),
                Value<double?> percent = const Value.absent(),
                Value<String?> goalVersionId = const Value.absent(),
                Value<bool> hasRecords = const Value.absent(),
                Value<bool> finalized = const Value.absent(),
                required DateTime computedAt,
                Value<int> rowid = const Value.absent(),
              }) => DailyAdherenceRecordsCompanion.insert(
                id: id,
                dayKey: dayKey,
                category: category,
                goalState: goalState,
                goalValue: goalValue,
                registeredValue: registeredValue,
                percent: percent,
                goalVersionId: goalVersionId,
                hasRecords: hasRecords,
                finalized: finalized,
                computedAt: computedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DailyAdherenceRecordsTable,
                    DailyAdherenceRecord
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DailyAdherenceRecordsTable,
                    DailyAdherenceRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyAdherenceRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyAdherenceRecordsTable,
      DailyAdherenceRecord,
      $$DailyAdherenceRecordsTableFilterComposer,
      $$DailyAdherenceRecordsTableOrderingComposer,
      $$DailyAdherenceRecordsTableAnnotationComposer,
      $$DailyAdherenceRecordsTableCreateCompanionBuilder,
      $$DailyAdherenceRecordsTableUpdateCompanionBuilder,
      (
        DailyAdherenceRecord,
        BaseReferences<
          _$AppDatabase,
          $DailyAdherenceRecordsTable,
          DailyAdherenceRecord
        >,
      ),
      DailyAdherenceRecord,
      PrefetchHooks Function()
    >;
typedef $$ChallengeProgressTableCreateCompanionBuilder =
    ChallengeProgressCompanion Function({
      required String id,
      required String challengeId,
      required String periodKey,
      required String startDay,
      required String endDay,
      Value<int> daysMet,
      required int daysRequired,
      required String status,
      Value<DateTime?> completedAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ChallengeProgressTableUpdateCompanionBuilder =
    ChallengeProgressCompanion Function({
      Value<String> id,
      Value<String> challengeId,
      Value<String> periodKey,
      Value<String> startDay,
      Value<String> endDay,
      Value<int> daysMet,
      Value<int> daysRequired,
      Value<String> status,
      Value<DateTime?> completedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ChallengeProgressTableFilterComposer
    extends Composer<_$AppDatabase, $ChallengeProgressTable> {
  $$ChallengeProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodKey => $composableBuilder(
    column: $table.periodKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDay => $composableBuilder(
    column: $table.startDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDay => $composableBuilder(
    column: $table.endDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysMet => $composableBuilder(
    column: $table.daysMet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysRequired => $composableBuilder(
    column: $table.daysRequired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChallengeProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $ChallengeProgressTable> {
  $$ChallengeProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodKey => $composableBuilder(
    column: $table.periodKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDay => $composableBuilder(
    column: $table.startDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDay => $composableBuilder(
    column: $table.endDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysMet => $composableBuilder(
    column: $table.daysMet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysRequired => $composableBuilder(
    column: $table.daysRequired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChallengeProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChallengeProgressTable> {
  $$ChallengeProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get periodKey =>
      $composableBuilder(column: $table.periodKey, builder: (column) => column);

  GeneratedColumn<String> get startDay =>
      $composableBuilder(column: $table.startDay, builder: (column) => column);

  GeneratedColumn<String> get endDay =>
      $composableBuilder(column: $table.endDay, builder: (column) => column);

  GeneratedColumn<int> get daysMet =>
      $composableBuilder(column: $table.daysMet, builder: (column) => column);

  GeneratedColumn<int> get daysRequired => $composableBuilder(
    column: $table.daysRequired,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ChallengeProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChallengeProgressTable,
          ChallengeProgressRecord,
          $$ChallengeProgressTableFilterComposer,
          $$ChallengeProgressTableOrderingComposer,
          $$ChallengeProgressTableAnnotationComposer,
          $$ChallengeProgressTableCreateCompanionBuilder,
          $$ChallengeProgressTableUpdateCompanionBuilder,
          (
            ChallengeProgressRecord,
            BaseReferences<
              _$AppDatabase,
              $ChallengeProgressTable,
              ChallengeProgressRecord
            >,
          ),
          ChallengeProgressRecord,
          PrefetchHooks Function()
        > {
  $$ChallengeProgressTableTableManager(
    _$AppDatabase db,
    $ChallengeProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChallengeProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChallengeProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChallengeProgressTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> challengeId = const Value.absent(),
                Value<String> periodKey = const Value.absent(),
                Value<String> startDay = const Value.absent(),
                Value<String> endDay = const Value.absent(),
                Value<int> daysMet = const Value.absent(),
                Value<int> daysRequired = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChallengeProgressCompanion(
                id: id,
                challengeId: challengeId,
                periodKey: periodKey,
                startDay: startDay,
                endDay: endDay,
                daysMet: daysMet,
                daysRequired: daysRequired,
                status: status,
                completedAt: completedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String challengeId,
                required String periodKey,
                required String startDay,
                required String endDay,
                Value<int> daysMet = const Value.absent(),
                required int daysRequired,
                required String status,
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ChallengeProgressCompanion.insert(
                id: id,
                challengeId: challengeId,
                periodKey: periodKey,
                startDay: startDay,
                endDay: endDay,
                daysMet: daysMet,
                daysRequired: daysRequired,
                status: status,
                completedAt: completedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChallengeProgressTable, ChallengeProgressRecord>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ChallengeProgressTable,
                    ChallengeProgressRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChallengeProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChallengeProgressTable,
      ChallengeProgressRecord,
      $$ChallengeProgressTableFilterComposer,
      $$ChallengeProgressTableOrderingComposer,
      $$ChallengeProgressTableAnnotationComposer,
      $$ChallengeProgressTableCreateCompanionBuilder,
      $$ChallengeProgressTableUpdateCompanionBuilder,
      (
        ChallengeProgressRecord,
        BaseReferences<
          _$AppDatabase,
          $ChallengeProgressTable,
          ChallengeProgressRecord
        >,
      ),
      ChallengeProgressRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PatientProfilesTableTableManager get patientProfiles =>
      $$PatientProfilesTableTableManager(_db, _db.patientProfiles);
  $$TreatmentDevicesTableTableManager get treatmentDevices =>
      $$TreatmentDevicesTableTableManager(_db, _db.treatmentDevices);
  $$PrescriptionsTableTableManager get prescriptions =>
      $$PrescriptionsTableTableManager(_db, _db.prescriptions);
  $$WearSessionsTableTableManager get wearSessions =>
      $$WearSessionsTableTableManager(_db, _db.wearSessions);
  $$ElasticReplacementsTableTableManager get elasticReplacements =>
      $$ElasticReplacementsTableTableManager(_db, _db.elasticReplacements);
  $$DeviceIncidentsTableTableManager get deviceIncidents =>
      $$DeviceIncidentsTableTableManager(_db, _db.deviceIncidents);
  $$HygieneLogsTableTableManager get hygieneLogs =>
      $$HygieneLogsTableTableManager(_db, _db.hygieneLogs);
  $$RoutineItemsTableTableManager get routineItems =>
      $$RoutineItemsTableTableManager(_db, _db.routineItems);
  $$TaskCompletionsTableTableManager get taskCompletions =>
      $$TaskCompletionsTableTableManager(_db, _db.taskCompletions);
  $$AlignerCyclesTableTableManager get alignerCycles =>
      $$AlignerCyclesTableTableManager(_db, _db.alignerCycles);
  $$InstructionsTableTableManager get instructions =>
      $$InstructionsTableTableManager(_db, _db.instructions);
  $$InstructionAttachmentsTableTableManager get instructionAttachments =>
      $$InstructionAttachmentsTableTableManager(
        _db,
        _db.instructionAttachments,
      );
  $$InstructionTemplatesTableTableManager get instructionTemplates =>
      $$InstructionTemplatesTableTableManager(_db, _db.instructionTemplates);
  $$AppointmentsTableTableManager get appointments =>
      $$AppointmentsTableTableManager(_db, _db.appointments);
  $$AppointmentHistoryTableTableManager get appointmentHistory =>
      $$AppointmentHistoryTableTableManager(_db, _db.appointmentHistory);
  $$DiscomfortLogsTableTableManager get discomfortLogs =>
      $$DiscomfortLogsTableTableManager(_db, _db.discomfortLogs);
  $$DiscomfortAttachmentsTableTableManager get discomfortAttachments =>
      $$DiscomfortAttachmentsTableTableManager(_db, _db.discomfortAttachments);
  $$ProgressPhotosTableTableManager get progressPhotos =>
      $$ProgressPhotosTableTableManager(_db, _db.progressPhotos);
  $$TreatmentStagesTableTableManager get treatmentStages =>
      $$TreatmentStagesTableTableManager(_db, _db.treatmentStages);
  $$XpTransactionsTableTableManager get xpTransactions =>
      $$XpTransactionsTableTableManager(_db, _db.xpTransactions);
  $$UserAchievementsTableTableManager get userAchievements =>
      $$UserAchievementsTableTableManager(_db, _db.userAchievements);
  $$StreakPausesTableTableManager get streakPauses =>
      $$StreakPausesTableTableManager(_db, _db.streakPauses);
  $$UserInventoryTableTableManager get userInventory =>
      $$UserInventoryTableTableManager(_db, _db.userInventory);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$NotificationHistoryTableTableManager get notificationHistory =>
      $$NotificationHistoryTableTableManager(_db, _db.notificationHistory);
  $$ConsentRecordsTableTableManager get consentRecords =>
      $$ConsentRecordsTableTableManager(_db, _db.consentRecords);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$ReportsTableTableManager get reports =>
      $$ReportsTableTableManager(_db, _db.reports);
  $$ReportSharesTableTableManager get reportShares =>
      $$ReportSharesTableTableManager(_db, _db.reportShares);
  $$SecurityPreferencesTableTableManager get securityPreferences =>
      $$SecurityPreferencesTableTableManager(_db, _db.securityPreferences);
  $$SecurityEventsTableTableManager get securityEvents =>
      $$SecurityEventsTableTableManager(_db, _db.securityEvents);
  $$DailyAdherenceRecordsTableTableManager get dailyAdherenceRecords =>
      $$DailyAdherenceRecordsTableTableManager(_db, _db.dailyAdherenceRecords);
  $$ChallengeProgressTableTableManager get challengeProgress =>
      $$ChallengeProgressTableTableManager(_db, _db.challengeProgress);
}
