// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'localdb.dart';

// ignore_for_file: type=lint
class $CachedEventsTable extends CachedEvents
    with TableInfo<$CachedEventsTable, CachedEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerUserIdMeta =
      const VerificationMeta('ownerUserId');
  @override
  late final GeneratedColumn<int> ownerUserId = GeneratedColumn<int>(
      'owner_user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<int> eventId = GeneratedColumn<int>(
      'event_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hostIdMeta = const VerificationMeta('hostId');
  @override
  late final GeneratedColumn<int> hostId = GeneratedColumn<int>(
      'host_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateCodeMeta =
      const VerificationMeta('stateCode');
  @override
  late final GeneratedColumn<String> stateCode = GeneratedColumn<String>(
      'state_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _capacityMeta =
      const VerificationMeta('capacity');
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
      'capacity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hostReputationMeta =
      const VerificationMeta('hostReputation');
  @override
  late final GeneratedColumn<double> hostReputation = GeneratedColumn<double>(
      'host_reputation', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        ownerUserId,
        eventId,
        hostId,
        title,
        description,
        stateCode,
        capacity,
        hostReputation,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_events';
  @override
  VerificationContext validateIntegrity(Insertable<CachedEvent> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_user_id')) {
      context.handle(
          _ownerUserIdMeta,
          ownerUserId.isAcceptableOrUnknown(
              data['owner_user_id']!, _ownerUserIdMeta));
    } else if (isInserting) {
      context.missing(_ownerUserIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('host_id')) {
      context.handle(_hostIdMeta,
          hostId.isAcceptableOrUnknown(data['host_id']!, _hostIdMeta));
    } else if (isInserting) {
      context.missing(_hostIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('state_code')) {
      context.handle(_stateCodeMeta,
          stateCode.isAcceptableOrUnknown(data['state_code']!, _stateCodeMeta));
    } else if (isInserting) {
      context.missing(_stateCodeMeta);
    }
    if (data.containsKey('capacity')) {
      context.handle(_capacityMeta,
          capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta));
    } else if (isInserting) {
      context.missing(_capacityMeta);
    }
    if (data.containsKey('host_reputation')) {
      context.handle(
          _hostReputationMeta,
          hostReputation.isAcceptableOrUnknown(
              data['host_reputation']!, _hostReputationMeta));
    } else if (isInserting) {
      context.missing(_hostReputationMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerUserId, eventId};
  @override
  CachedEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedEvent(
      ownerUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}owner_user_id'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}event_id'])!,
      hostId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}host_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      stateCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state_code'])!,
      capacity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}capacity'])!,
      hostReputation: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}host_reputation'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedEventsTable createAlias(String alias) {
    return $CachedEventsTable(attachedDatabase, alias);
  }
}

class CachedEvent extends DataClass implements Insertable<CachedEvent> {
  final int ownerUserId;
  final int eventId;
  final int hostId;
  final String title;
  final String description;
  final String stateCode;
  final int capacity;
  final double hostReputation;
  final DateTime updatedAt;
  const CachedEvent(
      {required this.ownerUserId,
      required this.eventId,
      required this.hostId,
      required this.title,
      required this.description,
      required this.stateCode,
      required this.capacity,
      required this.hostReputation,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_user_id'] = Variable<int>(ownerUserId);
    map['event_id'] = Variable<int>(eventId);
    map['host_id'] = Variable<int>(hostId);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['state_code'] = Variable<String>(stateCode);
    map['capacity'] = Variable<int>(capacity);
    map['host_reputation'] = Variable<double>(hostReputation);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedEventsCompanion toCompanion(bool nullToAbsent) {
    return CachedEventsCompanion(
      ownerUserId: Value(ownerUserId),
      eventId: Value(eventId),
      hostId: Value(hostId),
      title: Value(title),
      description: Value(description),
      stateCode: Value(stateCode),
      capacity: Value(capacity),
      hostReputation: Value(hostReputation),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedEvent.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedEvent(
      ownerUserId: serializer.fromJson<int>(json['ownerUserId']),
      eventId: serializer.fromJson<int>(json['eventId']),
      hostId: serializer.fromJson<int>(json['hostId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      stateCode: serializer.fromJson<String>(json['stateCode']),
      capacity: serializer.fromJson<int>(json['capacity']),
      hostReputation: serializer.fromJson<double>(json['hostReputation']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerUserId': serializer.toJson<int>(ownerUserId),
      'eventId': serializer.toJson<int>(eventId),
      'hostId': serializer.toJson<int>(hostId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'stateCode': serializer.toJson<String>(stateCode),
      'capacity': serializer.toJson<int>(capacity),
      'hostReputation': serializer.toJson<double>(hostReputation),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedEvent copyWith(
          {int? ownerUserId,
          int? eventId,
          int? hostId,
          String? title,
          String? description,
          String? stateCode,
          int? capacity,
          double? hostReputation,
          DateTime? updatedAt}) =>
      CachedEvent(
        ownerUserId: ownerUserId ?? this.ownerUserId,
        eventId: eventId ?? this.eventId,
        hostId: hostId ?? this.hostId,
        title: title ?? this.title,
        description: description ?? this.description,
        stateCode: stateCode ?? this.stateCode,
        capacity: capacity ?? this.capacity,
        hostReputation: hostReputation ?? this.hostReputation,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedEvent copyWithCompanion(CachedEventsCompanion data) {
    return CachedEvent(
      ownerUserId:
          data.ownerUserId.present ? data.ownerUserId.value : this.ownerUserId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      hostId: data.hostId.present ? data.hostId.value : this.hostId,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      stateCode: data.stateCode.present ? data.stateCode.value : this.stateCode,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      hostReputation: data.hostReputation.present
          ? data.hostReputation.value
          : this.hostReputation,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedEvent(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('eventId: $eventId, ')
          ..write('hostId: $hostId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('stateCode: $stateCode, ')
          ..write('capacity: $capacity, ')
          ..write('hostReputation: $hostReputation, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ownerUserId, eventId, hostId, title,
      description, stateCode, capacity, hostReputation, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedEvent &&
          other.ownerUserId == this.ownerUserId &&
          other.eventId == this.eventId &&
          other.hostId == this.hostId &&
          other.title == this.title &&
          other.description == this.description &&
          other.stateCode == this.stateCode &&
          other.capacity == this.capacity &&
          other.hostReputation == this.hostReputation &&
          other.updatedAt == this.updatedAt);
}

class CachedEventsCompanion extends UpdateCompanion<CachedEvent> {
  final Value<int> ownerUserId;
  final Value<int> eventId;
  final Value<int> hostId;
  final Value<String> title;
  final Value<String> description;
  final Value<String> stateCode;
  final Value<int> capacity;
  final Value<double> hostReputation;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedEventsCompanion({
    this.ownerUserId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.hostId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.stateCode = const Value.absent(),
    this.capacity = const Value.absent(),
    this.hostReputation = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedEventsCompanion.insert({
    required int ownerUserId,
    required int eventId,
    required int hostId,
    required String title,
    required String description,
    required String stateCode,
    required int capacity,
    required double hostReputation,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : ownerUserId = Value(ownerUserId),
        eventId = Value(eventId),
        hostId = Value(hostId),
        title = Value(title),
        description = Value(description),
        stateCode = Value(stateCode),
        capacity = Value(capacity),
        hostReputation = Value(hostReputation),
        updatedAt = Value(updatedAt);
  static Insertable<CachedEvent> custom({
    Expression<int>? ownerUserId,
    Expression<int>? eventId,
    Expression<int>? hostId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? stateCode,
    Expression<int>? capacity,
    Expression<double>? hostReputation,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerUserId != null) 'owner_user_id': ownerUserId,
      if (eventId != null) 'event_id': eventId,
      if (hostId != null) 'host_id': hostId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (stateCode != null) 'state_code': stateCode,
      if (capacity != null) 'capacity': capacity,
      if (hostReputation != null) 'host_reputation': hostReputation,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedEventsCompanion copyWith(
      {Value<int>? ownerUserId,
      Value<int>? eventId,
      Value<int>? hostId,
      Value<String>? title,
      Value<String>? description,
      Value<String>? stateCode,
      Value<int>? capacity,
      Value<double>? hostReputation,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedEventsCompanion(
      ownerUserId: ownerUserId ?? this.ownerUserId,
      eventId: eventId ?? this.eventId,
      hostId: hostId ?? this.hostId,
      title: title ?? this.title,
      description: description ?? this.description,
      stateCode: stateCode ?? this.stateCode,
      capacity: capacity ?? this.capacity,
      hostReputation: hostReputation ?? this.hostReputation,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerUserId.present) {
      map['owner_user_id'] = Variable<int>(ownerUserId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<int>(eventId.value);
    }
    if (hostId.present) {
      map['host_id'] = Variable<int>(hostId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (stateCode.present) {
      map['state_code'] = Variable<String>(stateCode.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (hostReputation.present) {
      map['host_reputation'] = Variable<double>(hostReputation.value);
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
    return (StringBuffer('CachedEventsCompanion(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('eventId: $eventId, ')
          ..write('hostId: $hostId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('stateCode: $stateCode, ')
          ..write('capacity: $capacity, ')
          ..write('hostReputation: $hostReputation, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedRegistrationsTable extends CachedRegistrations
    with TableInfo<$CachedRegistrationsTable, CachedRegistration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedRegistrationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerUserIdMeta =
      const VerificationMeta('ownerUserId');
  @override
  late final GeneratedColumn<int> ownerUserId = GeneratedColumn<int>(
      'owner_user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _registrationIdMeta =
      const VerificationMeta('registrationId');
  @override
  late final GeneratedColumn<int> registrationId = GeneratedColumn<int>(
      'registration_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<int> eventId = GeneratedColumn<int>(
      'event_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
      'user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _statusCodeMeta =
      const VerificationMeta('statusCode');
  @override
  late final GeneratedColumn<String> statusCode = GeneratedColumn<String>(
      'status_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [ownerUserId, registrationId, eventId, userId, statusCode];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_registrations';
  @override
  VerificationContext validateIntegrity(Insertable<CachedRegistration> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_user_id')) {
      context.handle(
          _ownerUserIdMeta,
          ownerUserId.isAcceptableOrUnknown(
              data['owner_user_id']!, _ownerUserIdMeta));
    } else if (isInserting) {
      context.missing(_ownerUserIdMeta);
    }
    if (data.containsKey('registration_id')) {
      context.handle(
          _registrationIdMeta,
          registrationId.isAcceptableOrUnknown(
              data['registration_id']!, _registrationIdMeta));
    } else if (isInserting) {
      context.missing(_registrationIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('status_code')) {
      context.handle(
          _statusCodeMeta,
          statusCode.isAcceptableOrUnknown(
              data['status_code']!, _statusCodeMeta));
    } else if (isInserting) {
      context.missing(_statusCodeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerUserId, registrationId};
  @override
  CachedRegistration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedRegistration(
      ownerUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}owner_user_id'])!,
      registrationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}registration_id'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}event_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}user_id'])!,
      statusCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status_code'])!,
    );
  }

  @override
  $CachedRegistrationsTable createAlias(String alias) {
    return $CachedRegistrationsTable(attachedDatabase, alias);
  }
}

class CachedRegistration extends DataClass
    implements Insertable<CachedRegistration> {
  final int ownerUserId;
  final int registrationId;
  final int eventId;
  final int userId;
  final String statusCode;
  const CachedRegistration(
      {required this.ownerUserId,
      required this.registrationId,
      required this.eventId,
      required this.userId,
      required this.statusCode});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_user_id'] = Variable<int>(ownerUserId);
    map['registration_id'] = Variable<int>(registrationId);
    map['event_id'] = Variable<int>(eventId);
    map['user_id'] = Variable<int>(userId);
    map['status_code'] = Variable<String>(statusCode);
    return map;
  }

  CachedRegistrationsCompanion toCompanion(bool nullToAbsent) {
    return CachedRegistrationsCompanion(
      ownerUserId: Value(ownerUserId),
      registrationId: Value(registrationId),
      eventId: Value(eventId),
      userId: Value(userId),
      statusCode: Value(statusCode),
    );
  }

  factory CachedRegistration.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedRegistration(
      ownerUserId: serializer.fromJson<int>(json['ownerUserId']),
      registrationId: serializer.fromJson<int>(json['registrationId']),
      eventId: serializer.fromJson<int>(json['eventId']),
      userId: serializer.fromJson<int>(json['userId']),
      statusCode: serializer.fromJson<String>(json['statusCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerUserId': serializer.toJson<int>(ownerUserId),
      'registrationId': serializer.toJson<int>(registrationId),
      'eventId': serializer.toJson<int>(eventId),
      'userId': serializer.toJson<int>(userId),
      'statusCode': serializer.toJson<String>(statusCode),
    };
  }

  CachedRegistration copyWith(
          {int? ownerUserId,
          int? registrationId,
          int? eventId,
          int? userId,
          String? statusCode}) =>
      CachedRegistration(
        ownerUserId: ownerUserId ?? this.ownerUserId,
        registrationId: registrationId ?? this.registrationId,
        eventId: eventId ?? this.eventId,
        userId: userId ?? this.userId,
        statusCode: statusCode ?? this.statusCode,
      );
  CachedRegistration copyWithCompanion(CachedRegistrationsCompanion data) {
    return CachedRegistration(
      ownerUserId:
          data.ownerUserId.present ? data.ownerUserId.value : this.ownerUserId,
      registrationId: data.registrationId.present
          ? data.registrationId.value
          : this.registrationId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      userId: data.userId.present ? data.userId.value : this.userId,
      statusCode:
          data.statusCode.present ? data.statusCode.value : this.statusCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedRegistration(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('registrationId: $registrationId, ')
          ..write('eventId: $eventId, ')
          ..write('userId: $userId, ')
          ..write('statusCode: $statusCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(ownerUserId, registrationId, eventId, userId, statusCode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedRegistration &&
          other.ownerUserId == this.ownerUserId &&
          other.registrationId == this.registrationId &&
          other.eventId == this.eventId &&
          other.userId == this.userId &&
          other.statusCode == this.statusCode);
}

class CachedRegistrationsCompanion extends UpdateCompanion<CachedRegistration> {
  final Value<int> ownerUserId;
  final Value<int> registrationId;
  final Value<int> eventId;
  final Value<int> userId;
  final Value<String> statusCode;
  final Value<int> rowid;
  const CachedRegistrationsCompanion({
    this.ownerUserId = const Value.absent(),
    this.registrationId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.userId = const Value.absent(),
    this.statusCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedRegistrationsCompanion.insert({
    required int ownerUserId,
    required int registrationId,
    required int eventId,
    required int userId,
    required String statusCode,
    this.rowid = const Value.absent(),
  })  : ownerUserId = Value(ownerUserId),
        registrationId = Value(registrationId),
        eventId = Value(eventId),
        userId = Value(userId),
        statusCode = Value(statusCode);
  static Insertable<CachedRegistration> custom({
    Expression<int>? ownerUserId,
    Expression<int>? registrationId,
    Expression<int>? eventId,
    Expression<int>? userId,
    Expression<String>? statusCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerUserId != null) 'owner_user_id': ownerUserId,
      if (registrationId != null) 'registration_id': registrationId,
      if (eventId != null) 'event_id': eventId,
      if (userId != null) 'user_id': userId,
      if (statusCode != null) 'status_code': statusCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedRegistrationsCompanion copyWith(
      {Value<int>? ownerUserId,
      Value<int>? registrationId,
      Value<int>? eventId,
      Value<int>? userId,
      Value<String>? statusCode,
      Value<int>? rowid}) {
    return CachedRegistrationsCompanion(
      ownerUserId: ownerUserId ?? this.ownerUserId,
      registrationId: registrationId ?? this.registrationId,
      eventId: eventId ?? this.eventId,
      userId: userId ?? this.userId,
      statusCode: statusCode ?? this.statusCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerUserId.present) {
      map['owner_user_id'] = Variable<int>(ownerUserId.value);
    }
    if (registrationId.present) {
      map['registration_id'] = Variable<int>(registrationId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<int>(eventId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (statusCode.present) {
      map['status_code'] = Variable<String>(statusCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedRegistrationsCompanion(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('registrationId: $registrationId, ')
          ..write('eventId: $eventId, ')
          ..write('userId: $userId, ')
          ..write('statusCode: $statusCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedReviewsTable extends CachedReviews
    with TableInfo<$CachedReviewsTable, CachedReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerUserIdMeta =
      const VerificationMeta('ownerUserId');
  @override
  late final GeneratedColumn<int> ownerUserId = GeneratedColumn<int>(
      'owner_user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _reviewIdMeta =
      const VerificationMeta('reviewId');
  @override
  late final GeneratedColumn<int> reviewId = GeneratedColumn<int>(
      'review_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<int> eventId = GeneratedColumn<int>(
      'event_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _authorIdMeta =
      const VerificationMeta('authorId');
  @override
  late final GeneratedColumn<int> authorId = GeneratedColumn<int>(
      'author_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
      'rating', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _commentMeta =
      const VerificationMeta('comment');
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
      'comment', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [ownerUserId, reviewId, eventId, authorId, rating, comment];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_reviews';
  @override
  VerificationContext validateIntegrity(Insertable<CachedReview> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_user_id')) {
      context.handle(
          _ownerUserIdMeta,
          ownerUserId.isAcceptableOrUnknown(
              data['owner_user_id']!, _ownerUserIdMeta));
    } else if (isInserting) {
      context.missing(_ownerUserIdMeta);
    }
    if (data.containsKey('review_id')) {
      context.handle(_reviewIdMeta,
          reviewId.isAcceptableOrUnknown(data['review_id']!, _reviewIdMeta));
    } else if (isInserting) {
      context.missing(_reviewIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(_authorIdMeta,
          authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta));
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('comment')) {
      context.handle(_commentMeta,
          comment.isAcceptableOrUnknown(data['comment']!, _commentMeta));
    } else if (isInserting) {
      context.missing(_commentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerUserId, reviewId};
  @override
  CachedReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedReview(
      ownerUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}owner_user_id'])!,
      reviewId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}review_id'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}event_id'])!,
      authorId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}author_id'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating'])!,
      comment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}comment'])!,
    );
  }

  @override
  $CachedReviewsTable createAlias(String alias) {
    return $CachedReviewsTable(attachedDatabase, alias);
  }
}

class CachedReview extends DataClass implements Insertable<CachedReview> {
  final int ownerUserId;
  final int reviewId;
  final int eventId;
  final int authorId;
  final int rating;
  final String comment;
  const CachedReview(
      {required this.ownerUserId,
      required this.reviewId,
      required this.eventId,
      required this.authorId,
      required this.rating,
      required this.comment});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_user_id'] = Variable<int>(ownerUserId);
    map['review_id'] = Variable<int>(reviewId);
    map['event_id'] = Variable<int>(eventId);
    map['author_id'] = Variable<int>(authorId);
    map['rating'] = Variable<int>(rating);
    map['comment'] = Variable<String>(comment);
    return map;
  }

  CachedReviewsCompanion toCompanion(bool nullToAbsent) {
    return CachedReviewsCompanion(
      ownerUserId: Value(ownerUserId),
      reviewId: Value(reviewId),
      eventId: Value(eventId),
      authorId: Value(authorId),
      rating: Value(rating),
      comment: Value(comment),
    );
  }

  factory CachedReview.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedReview(
      ownerUserId: serializer.fromJson<int>(json['ownerUserId']),
      reviewId: serializer.fromJson<int>(json['reviewId']),
      eventId: serializer.fromJson<int>(json['eventId']),
      authorId: serializer.fromJson<int>(json['authorId']),
      rating: serializer.fromJson<int>(json['rating']),
      comment: serializer.fromJson<String>(json['comment']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerUserId': serializer.toJson<int>(ownerUserId),
      'reviewId': serializer.toJson<int>(reviewId),
      'eventId': serializer.toJson<int>(eventId),
      'authorId': serializer.toJson<int>(authorId),
      'rating': serializer.toJson<int>(rating),
      'comment': serializer.toJson<String>(comment),
    };
  }

  CachedReview copyWith(
          {int? ownerUserId,
          int? reviewId,
          int? eventId,
          int? authorId,
          int? rating,
          String? comment}) =>
      CachedReview(
        ownerUserId: ownerUserId ?? this.ownerUserId,
        reviewId: reviewId ?? this.reviewId,
        eventId: eventId ?? this.eventId,
        authorId: authorId ?? this.authorId,
        rating: rating ?? this.rating,
        comment: comment ?? this.comment,
      );
  CachedReview copyWithCompanion(CachedReviewsCompanion data) {
    return CachedReview(
      ownerUserId:
          data.ownerUserId.present ? data.ownerUserId.value : this.ownerUserId,
      reviewId: data.reviewId.present ? data.reviewId.value : this.reviewId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      rating: data.rating.present ? data.rating.value : this.rating,
      comment: data.comment.present ? data.comment.value : this.comment,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedReview(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('reviewId: $reviewId, ')
          ..write('eventId: $eventId, ')
          ..write('authorId: $authorId, ')
          ..write('rating: $rating, ')
          ..write('comment: $comment')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(ownerUserId, reviewId, eventId, authorId, rating, comment);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedReview &&
          other.ownerUserId == this.ownerUserId &&
          other.reviewId == this.reviewId &&
          other.eventId == this.eventId &&
          other.authorId == this.authorId &&
          other.rating == this.rating &&
          other.comment == this.comment);
}

class CachedReviewsCompanion extends UpdateCompanion<CachedReview> {
  final Value<int> ownerUserId;
  final Value<int> reviewId;
  final Value<int> eventId;
  final Value<int> authorId;
  final Value<int> rating;
  final Value<String> comment;
  final Value<int> rowid;
  const CachedReviewsCompanion({
    this.ownerUserId = const Value.absent(),
    this.reviewId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.authorId = const Value.absent(),
    this.rating = const Value.absent(),
    this.comment = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedReviewsCompanion.insert({
    required int ownerUserId,
    required int reviewId,
    required int eventId,
    required int authorId,
    required int rating,
    required String comment,
    this.rowid = const Value.absent(),
  })  : ownerUserId = Value(ownerUserId),
        reviewId = Value(reviewId),
        eventId = Value(eventId),
        authorId = Value(authorId),
        rating = Value(rating),
        comment = Value(comment);
  static Insertable<CachedReview> custom({
    Expression<int>? ownerUserId,
    Expression<int>? reviewId,
    Expression<int>? eventId,
    Expression<int>? authorId,
    Expression<int>? rating,
    Expression<String>? comment,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerUserId != null) 'owner_user_id': ownerUserId,
      if (reviewId != null) 'review_id': reviewId,
      if (eventId != null) 'event_id': eventId,
      if (authorId != null) 'author_id': authorId,
      if (rating != null) 'rating': rating,
      if (comment != null) 'comment': comment,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedReviewsCompanion copyWith(
      {Value<int>? ownerUserId,
      Value<int>? reviewId,
      Value<int>? eventId,
      Value<int>? authorId,
      Value<int>? rating,
      Value<String>? comment,
      Value<int>? rowid}) {
    return CachedReviewsCompanion(
      ownerUserId: ownerUserId ?? this.ownerUserId,
      reviewId: reviewId ?? this.reviewId,
      eventId: eventId ?? this.eventId,
      authorId: authorId ?? this.authorId,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerUserId.present) {
      map['owner_user_id'] = Variable<int>(ownerUserId.value);
    }
    if (reviewId.present) {
      map['review_id'] = Variable<int>(reviewId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<int>(eventId.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<int>(authorId.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedReviewsCompanion(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('reviewId: $reviewId, ')
          ..write('eventId: $eventId, ')
          ..write('authorId: $authorId, ')
          ..write('rating: $rating, ')
          ..write('comment: $comment, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTable extends SyncState
    with TableInfo<$SyncStateTable, SyncStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerUserIdMeta =
      const VerificationMeta('ownerUserId');
  @override
  late final GeneratedColumn<int> ownerUserId = GeneratedColumn<int>(
      'owner_user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _connectionStatusMeta =
      const VerificationMeta('connectionStatus');
  @override
  late final GeneratedColumn<String> connectionStatus = GeneratedColumn<String>(
      'connection_status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastSuccessAtMeta =
      const VerificationMeta('lastSuccessAt');
  @override
  late final GeneratedColumn<DateTime> lastSuccessAt =
      GeneratedColumn<DateTime>('last_success_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorReasonMeta =
      const VerificationMeta('lastErrorReason');
  @override
  late final GeneratedColumn<String> lastErrorReason = GeneratedColumn<String>(
      'last_error_reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [ownerUserId, connectionStatus, lastSuccessAt, lastErrorReason];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state';
  @override
  VerificationContext validateIntegrity(Insertable<SyncStateData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_user_id')) {
      context.handle(
          _ownerUserIdMeta,
          ownerUserId.isAcceptableOrUnknown(
              data['owner_user_id']!, _ownerUserIdMeta));
    }
    if (data.containsKey('connection_status')) {
      context.handle(
          _connectionStatusMeta,
          connectionStatus.isAcceptableOrUnknown(
              data['connection_status']!, _connectionStatusMeta));
    } else if (isInserting) {
      context.missing(_connectionStatusMeta);
    }
    if (data.containsKey('last_success_at')) {
      context.handle(
          _lastSuccessAtMeta,
          lastSuccessAt.isAcceptableOrUnknown(
              data['last_success_at']!, _lastSuccessAtMeta));
    }
    if (data.containsKey('last_error_reason')) {
      context.handle(
          _lastErrorReasonMeta,
          lastErrorReason.isAcceptableOrUnknown(
              data['last_error_reason']!, _lastErrorReasonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerUserId};
  @override
  SyncStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateData(
      ownerUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}owner_user_id'])!,
      connectionStatus: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}connection_status'])!,
      lastSuccessAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_success_at']),
      lastErrorReason: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_error_reason']),
    );
  }

  @override
  $SyncStateTable createAlias(String alias) {
    return $SyncStateTable(attachedDatabase, alias);
  }
}

class SyncStateData extends DataClass implements Insertable<SyncStateData> {
  final int ownerUserId;
  final String connectionStatus;
  final DateTime? lastSuccessAt;
  final String? lastErrorReason;
  const SyncStateData(
      {required this.ownerUserId,
      required this.connectionStatus,
      this.lastSuccessAt,
      this.lastErrorReason});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_user_id'] = Variable<int>(ownerUserId);
    map['connection_status'] = Variable<String>(connectionStatus);
    if (!nullToAbsent || lastSuccessAt != null) {
      map['last_success_at'] = Variable<DateTime>(lastSuccessAt);
    }
    if (!nullToAbsent || lastErrorReason != null) {
      map['last_error_reason'] = Variable<String>(lastErrorReason);
    }
    return map;
  }

  SyncStateCompanion toCompanion(bool nullToAbsent) {
    return SyncStateCompanion(
      ownerUserId: Value(ownerUserId),
      connectionStatus: Value(connectionStatus),
      lastSuccessAt: lastSuccessAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSuccessAt),
      lastErrorReason: lastErrorReason == null && nullToAbsent
          ? const Value.absent()
          : Value(lastErrorReason),
    );
  }

  factory SyncStateData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateData(
      ownerUserId: serializer.fromJson<int>(json['ownerUserId']),
      connectionStatus: serializer.fromJson<String>(json['connectionStatus']),
      lastSuccessAt: serializer.fromJson<DateTime?>(json['lastSuccessAt']),
      lastErrorReason: serializer.fromJson<String?>(json['lastErrorReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerUserId': serializer.toJson<int>(ownerUserId),
      'connectionStatus': serializer.toJson<String>(connectionStatus),
      'lastSuccessAt': serializer.toJson<DateTime?>(lastSuccessAt),
      'lastErrorReason': serializer.toJson<String?>(lastErrorReason),
    };
  }

  SyncStateData copyWith(
          {int? ownerUserId,
          String? connectionStatus,
          Value<DateTime?> lastSuccessAt = const Value.absent(),
          Value<String?> lastErrorReason = const Value.absent()}) =>
      SyncStateData(
        ownerUserId: ownerUserId ?? this.ownerUserId,
        connectionStatus: connectionStatus ?? this.connectionStatus,
        lastSuccessAt:
            lastSuccessAt.present ? lastSuccessAt.value : this.lastSuccessAt,
        lastErrorReason: lastErrorReason.present
            ? lastErrorReason.value
            : this.lastErrorReason,
      );
  SyncStateData copyWithCompanion(SyncStateCompanion data) {
    return SyncStateData(
      ownerUserId:
          data.ownerUserId.present ? data.ownerUserId.value : this.ownerUserId,
      connectionStatus: data.connectionStatus.present
          ? data.connectionStatus.value
          : this.connectionStatus,
      lastSuccessAt: data.lastSuccessAt.present
          ? data.lastSuccessAt.value
          : this.lastSuccessAt,
      lastErrorReason: data.lastErrorReason.present
          ? data.lastErrorReason.value
          : this.lastErrorReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateData(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('connectionStatus: $connectionStatus, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('lastErrorReason: $lastErrorReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      ownerUserId, connectionStatus, lastSuccessAt, lastErrorReason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateData &&
          other.ownerUserId == this.ownerUserId &&
          other.connectionStatus == this.connectionStatus &&
          other.lastSuccessAt == this.lastSuccessAt &&
          other.lastErrorReason == this.lastErrorReason);
}

class SyncStateCompanion extends UpdateCompanion<SyncStateData> {
  final Value<int> ownerUserId;
  final Value<String> connectionStatus;
  final Value<DateTime?> lastSuccessAt;
  final Value<String?> lastErrorReason;
  const SyncStateCompanion({
    this.ownerUserId = const Value.absent(),
    this.connectionStatus = const Value.absent(),
    this.lastSuccessAt = const Value.absent(),
    this.lastErrorReason = const Value.absent(),
  });
  SyncStateCompanion.insert({
    this.ownerUserId = const Value.absent(),
    required String connectionStatus,
    this.lastSuccessAt = const Value.absent(),
    this.lastErrorReason = const Value.absent(),
  }) : connectionStatus = Value(connectionStatus);
  static Insertable<SyncStateData> custom({
    Expression<int>? ownerUserId,
    Expression<String>? connectionStatus,
    Expression<DateTime>? lastSuccessAt,
    Expression<String>? lastErrorReason,
  }) {
    return RawValuesInsertable({
      if (ownerUserId != null) 'owner_user_id': ownerUserId,
      if (connectionStatus != null) 'connection_status': connectionStatus,
      if (lastSuccessAt != null) 'last_success_at': lastSuccessAt,
      if (lastErrorReason != null) 'last_error_reason': lastErrorReason,
    });
  }

  SyncStateCompanion copyWith(
      {Value<int>? ownerUserId,
      Value<String>? connectionStatus,
      Value<DateTime?>? lastSuccessAt,
      Value<String?>? lastErrorReason}) {
    return SyncStateCompanion(
      ownerUserId: ownerUserId ?? this.ownerUserId,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
      lastErrorReason: lastErrorReason ?? this.lastErrorReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerUserId.present) {
      map['owner_user_id'] = Variable<int>(ownerUserId.value);
    }
    if (connectionStatus.present) {
      map['connection_status'] = Variable<String>(connectionStatus.value);
    }
    if (lastSuccessAt.present) {
      map['last_success_at'] = Variable<DateTime>(lastSuccessAt.value);
    }
    if (lastErrorReason.present) {
      map['last_error_reason'] = Variable<String>(lastErrorReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateCompanion(')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('connectionStatus: $connectionStatus, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('lastErrorReason: $lastErrorReason')
          ..write(')'))
        .toString();
  }
}

class $OutboxQueueTable extends OutboxQueue
    with TableInfo<$OutboxQueueTable, OutboxQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _ownerUserIdMeta =
      const VerificationMeta('ownerUserId');
  @override
  late final GeneratedColumn<int> ownerUserId = GeneratedColumn<int>(
      'owner_user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _operationTypeMeta =
      const VerificationMeta('operationType');
  @override
  late final GeneratedColumn<String> operationType = GeneratedColumn<String>(
      'operation_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
      'method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
      'path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadHashMeta =
      const VerificationMeta('payloadHash');
  @override
  late final GeneratedColumn<String> payloadHash = GeneratedColumn<String>(
      'payload_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PENDING'));
  static const VerificationMeta _attemptCountMeta =
      const VerificationMeta('attemptCount');
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
      'attempt_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _nextAttemptAtMeta =
      const VerificationMeta('nextAttemptAt');
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>('next_attempt_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorCodeMeta =
      const VerificationMeta('lastErrorCode');
  @override
  late final GeneratedColumn<String> lastErrorCode = GeneratedColumn<String>(
      'last_error_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rejectedReasonMeta =
      const VerificationMeta('rejectedReason');
  @override
  late final GeneratedColumn<String> rejectedReason = GeneratedColumn<String>(
      'rejected_reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        ownerUserId,
        idempotencyKey,
        operationType,
        method,
        path,
        payloadJson,
        payloadHash,
        status,
        attemptCount,
        nextAttemptAt,
        lastErrorCode,
        rejectedReason,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_queue';
  @override
  VerificationContext validateIntegrity(Insertable<OutboxQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_user_id')) {
      context.handle(
          _ownerUserIdMeta,
          ownerUserId.isAcceptableOrUnknown(
              data['owner_user_id']!, _ownerUserIdMeta));
    } else if (isInserting) {
      context.missing(_ownerUserIdMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('operation_type')) {
      context.handle(
          _operationTypeMeta,
          operationType.isAcceptableOrUnknown(
              data['operation_type']!, _operationTypeMeta));
    } else if (isInserting) {
      context.missing(_operationTypeMeta);
    }
    if (data.containsKey('method')) {
      context.handle(_methodMeta,
          method.isAcceptableOrUnknown(data['method']!, _methodMeta));
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
          _pathMeta, path.isAcceptableOrUnknown(data['path']!, _pathMeta));
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('payload_hash')) {
      context.handle(
          _payloadHashMeta,
          payloadHash.isAcceptableOrUnknown(
              data['payload_hash']!, _payloadHashMeta));
    } else if (isInserting) {
      context.missing(_payloadHashMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
          _attemptCountMeta,
          attemptCount.isAcceptableOrUnknown(
              data['attempt_count']!, _attemptCountMeta));
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
          _nextAttemptAtMeta,
          nextAttemptAt.isAcceptableOrUnknown(
              data['next_attempt_at']!, _nextAttemptAtMeta));
    }
    if (data.containsKey('last_error_code')) {
      context.handle(
          _lastErrorCodeMeta,
          lastErrorCode.isAcceptableOrUnknown(
              data['last_error_code']!, _lastErrorCodeMeta));
    }
    if (data.containsKey('rejected_reason')) {
      context.handle(
          _rejectedReasonMeta,
          rejectedReason.isAcceptableOrUnknown(
              data['rejected_reason']!, _rejectedReasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutboxQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxQueueData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      ownerUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}owner_user_id'])!,
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      operationType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation_type'])!,
      method: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}method'])!,
      path: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}path'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      payloadHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_hash'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      attemptCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempt_count'])!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}next_attempt_at']),
      lastErrorCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error_code']),
      rejectedReason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rejected_reason']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $OutboxQueueTable createAlias(String alias) {
    return $OutboxQueueTable(attachedDatabase, alias);
  }
}

class OutboxQueueData extends DataClass implements Insertable<OutboxQueueData> {
  final int id;
  final int ownerUserId;
  final String idempotencyKey;
  final String operationType;
  final String method;
  final String path;
  final String payloadJson;
  final String payloadHash;
  final String status;
  final int attemptCount;
  final DateTime? nextAttemptAt;
  final String? lastErrorCode;
  final String? rejectedReason;
  final DateTime createdAt;
  const OutboxQueueData(
      {required this.id,
      required this.ownerUserId,
      required this.idempotencyKey,
      required this.operationType,
      required this.method,
      required this.path,
      required this.payloadJson,
      required this.payloadHash,
      required this.status,
      required this.attemptCount,
      this.nextAttemptAt,
      this.lastErrorCode,
      this.rejectedReason,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_user_id'] = Variable<int>(ownerUserId);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['operation_type'] = Variable<String>(operationType);
    map['method'] = Variable<String>(method);
    map['path'] = Variable<String>(path);
    map['payload_json'] = Variable<String>(payloadJson);
    map['payload_hash'] = Variable<String>(payloadHash);
    map['status'] = Variable<String>(status);
    map['attempt_count'] = Variable<int>(attemptCount);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    if (!nullToAbsent || lastErrorCode != null) {
      map['last_error_code'] = Variable<String>(lastErrorCode);
    }
    if (!nullToAbsent || rejectedReason != null) {
      map['rejected_reason'] = Variable<String>(rejectedReason);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  OutboxQueueCompanion toCompanion(bool nullToAbsent) {
    return OutboxQueueCompanion(
      id: Value(id),
      ownerUserId: Value(ownerUserId),
      idempotencyKey: Value(idempotencyKey),
      operationType: Value(operationType),
      method: Value(method),
      path: Value(path),
      payloadJson: Value(payloadJson),
      payloadHash: Value(payloadHash),
      status: Value(status),
      attemptCount: Value(attemptCount),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      lastErrorCode: lastErrorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(lastErrorCode),
      rejectedReason: rejectedReason == null && nullToAbsent
          ? const Value.absent()
          : Value(rejectedReason),
      createdAt: Value(createdAt),
    );
  }

  factory OutboxQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxQueueData(
      id: serializer.fromJson<int>(json['id']),
      ownerUserId: serializer.fromJson<int>(json['ownerUserId']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      operationType: serializer.fromJson<String>(json['operationType']),
      method: serializer.fromJson<String>(json['method']),
      path: serializer.fromJson<String>(json['path']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      payloadHash: serializer.fromJson<String>(json['payloadHash']),
      status: serializer.fromJson<String>(json['status']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
      lastErrorCode: serializer.fromJson<String?>(json['lastErrorCode']),
      rejectedReason: serializer.fromJson<String?>(json['rejectedReason']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerUserId': serializer.toJson<int>(ownerUserId),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'operationType': serializer.toJson<String>(operationType),
      'method': serializer.toJson<String>(method),
      'path': serializer.toJson<String>(path),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'payloadHash': serializer.toJson<String>(payloadHash),
      'status': serializer.toJson<String>(status),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
      'lastErrorCode': serializer.toJson<String?>(lastErrorCode),
      'rejectedReason': serializer.toJson<String?>(rejectedReason),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  OutboxQueueData copyWith(
          {int? id,
          int? ownerUserId,
          String? idempotencyKey,
          String? operationType,
          String? method,
          String? path,
          String? payloadJson,
          String? payloadHash,
          String? status,
          int? attemptCount,
          Value<DateTime?> nextAttemptAt = const Value.absent(),
          Value<String?> lastErrorCode = const Value.absent(),
          Value<String?> rejectedReason = const Value.absent(),
          DateTime? createdAt}) =>
      OutboxQueueData(
        id: id ?? this.id,
        ownerUserId: ownerUserId ?? this.ownerUserId,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        operationType: operationType ?? this.operationType,
        method: method ?? this.method,
        path: path ?? this.path,
        payloadJson: payloadJson ?? this.payloadJson,
        payloadHash: payloadHash ?? this.payloadHash,
        status: status ?? this.status,
        attemptCount: attemptCount ?? this.attemptCount,
        nextAttemptAt:
            nextAttemptAt.present ? nextAttemptAt.value : this.nextAttemptAt,
        lastErrorCode:
            lastErrorCode.present ? lastErrorCode.value : this.lastErrorCode,
        rejectedReason:
            rejectedReason.present ? rejectedReason.value : this.rejectedReason,
        createdAt: createdAt ?? this.createdAt,
      );
  OutboxQueueData copyWithCompanion(OutboxQueueCompanion data) {
    return OutboxQueueData(
      id: data.id.present ? data.id.value : this.id,
      ownerUserId:
          data.ownerUserId.present ? data.ownerUserId.value : this.ownerUserId,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      operationType: data.operationType.present
          ? data.operationType.value
          : this.operationType,
      method: data.method.present ? data.method.value : this.method,
      path: data.path.present ? data.path.value : this.path,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      payloadHash:
          data.payloadHash.present ? data.payloadHash.value : this.payloadHash,
      status: data.status.present ? data.status.value : this.status,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      lastErrorCode: data.lastErrorCode.present
          ? data.lastErrorCode.value
          : this.lastErrorCode,
      rejectedReason: data.rejectedReason.present
          ? data.rejectedReason.value
          : this.rejectedReason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxQueueData(')
          ..write('id: $id, ')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('operationType: $operationType, ')
          ..write('method: $method, ')
          ..write('path: $path, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('payloadHash: $payloadHash, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastErrorCode: $lastErrorCode, ')
          ..write('rejectedReason: $rejectedReason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      ownerUserId,
      idempotencyKey,
      operationType,
      method,
      path,
      payloadJson,
      payloadHash,
      status,
      attemptCount,
      nextAttemptAt,
      lastErrorCode,
      rejectedReason,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxQueueData &&
          other.id == this.id &&
          other.ownerUserId == this.ownerUserId &&
          other.idempotencyKey == this.idempotencyKey &&
          other.operationType == this.operationType &&
          other.method == this.method &&
          other.path == this.path &&
          other.payloadJson == this.payloadJson &&
          other.payloadHash == this.payloadHash &&
          other.status == this.status &&
          other.attemptCount == this.attemptCount &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.lastErrorCode == this.lastErrorCode &&
          other.rejectedReason == this.rejectedReason &&
          other.createdAt == this.createdAt);
}

class OutboxQueueCompanion extends UpdateCompanion<OutboxQueueData> {
  final Value<int> id;
  final Value<int> ownerUserId;
  final Value<String> idempotencyKey;
  final Value<String> operationType;
  final Value<String> method;
  final Value<String> path;
  final Value<String> payloadJson;
  final Value<String> payloadHash;
  final Value<String> status;
  final Value<int> attemptCount;
  final Value<DateTime?> nextAttemptAt;
  final Value<String?> lastErrorCode;
  final Value<String?> rejectedReason;
  final Value<DateTime> createdAt;
  const OutboxQueueCompanion({
    this.id = const Value.absent(),
    this.ownerUserId = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.operationType = const Value.absent(),
    this.method = const Value.absent(),
    this.path = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.payloadHash = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastErrorCode = const Value.absent(),
    this.rejectedReason = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  OutboxQueueCompanion.insert({
    this.id = const Value.absent(),
    required int ownerUserId,
    required String idempotencyKey,
    required String operationType,
    required String method,
    required String path,
    required String payloadJson,
    required String payloadHash,
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastErrorCode = const Value.absent(),
    this.rejectedReason = const Value.absent(),
    required DateTime createdAt,
  })  : ownerUserId = Value(ownerUserId),
        idempotencyKey = Value(idempotencyKey),
        operationType = Value(operationType),
        method = Value(method),
        path = Value(path),
        payloadJson = Value(payloadJson),
        payloadHash = Value(payloadHash),
        createdAt = Value(createdAt);
  static Insertable<OutboxQueueData> custom({
    Expression<int>? id,
    Expression<int>? ownerUserId,
    Expression<String>? idempotencyKey,
    Expression<String>? operationType,
    Expression<String>? method,
    Expression<String>? path,
    Expression<String>? payloadJson,
    Expression<String>? payloadHash,
    Expression<String>? status,
    Expression<int>? attemptCount,
    Expression<DateTime>? nextAttemptAt,
    Expression<String>? lastErrorCode,
    Expression<String>? rejectedReason,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerUserId != null) 'owner_user_id': ownerUserId,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (operationType != null) 'operation_type': operationType,
      if (method != null) 'method': method,
      if (path != null) 'path': path,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (payloadHash != null) 'payload_hash': payloadHash,
      if (status != null) 'status': status,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (lastErrorCode != null) 'last_error_code': lastErrorCode,
      if (rejectedReason != null) 'rejected_reason': rejectedReason,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  OutboxQueueCompanion copyWith(
      {Value<int>? id,
      Value<int>? ownerUserId,
      Value<String>? idempotencyKey,
      Value<String>? operationType,
      Value<String>? method,
      Value<String>? path,
      Value<String>? payloadJson,
      Value<String>? payloadHash,
      Value<String>? status,
      Value<int>? attemptCount,
      Value<DateTime?>? nextAttemptAt,
      Value<String?>? lastErrorCode,
      Value<String?>? rejectedReason,
      Value<DateTime>? createdAt}) {
    return OutboxQueueCompanion(
      id: id ?? this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      operationType: operationType ?? this.operationType,
      method: method ?? this.method,
      path: path ?? this.path,
      payloadJson: payloadJson ?? this.payloadJson,
      payloadHash: payloadHash ?? this.payloadHash,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      lastErrorCode: lastErrorCode ?? this.lastErrorCode,
      rejectedReason: rejectedReason ?? this.rejectedReason,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerUserId.present) {
      map['owner_user_id'] = Variable<int>(ownerUserId.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (operationType.present) {
      map['operation_type'] = Variable<String>(operationType.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (payloadHash.present) {
      map['payload_hash'] = Variable<String>(payloadHash.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (lastErrorCode.present) {
      map['last_error_code'] = Variable<String>(lastErrorCode.value);
    }
    if (rejectedReason.present) {
      map['rejected_reason'] = Variable<String>(rejectedReason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxQueueCompanion(')
          ..write('id: $id, ')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('operationType: $operationType, ')
          ..write('method: $method, ')
          ..write('path: $path, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('payloadHash: $payloadHash, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastErrorCode: $lastErrorCode, ')
          ..write('rejectedReason: $rejectedReason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $RejectedOperationsTable extends RejectedOperations
    with TableInfo<$RejectedOperationsTable, RejectedOperation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RejectedOperationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _ownerUserIdMeta =
      const VerificationMeta('ownerUserId');
  @override
  late final GeneratedColumn<int> ownerUserId = GeneratedColumn<int>(
      'owner_user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _operationTypeMeta =
      const VerificationMeta('operationType');
  @override
  late final GeneratedColumn<String> operationType = GeneratedColumn<String>(
      'operation_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _errorCodeMeta =
      const VerificationMeta('errorCode');
  @override
  late final GeneratedColumn<String> errorCode = GeneratedColumn<String>(
      'error_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rejectedAtMeta =
      const VerificationMeta('rejectedAt');
  @override
  late final GeneratedColumn<DateTime> rejectedAt = GeneratedColumn<DateTime>(
      'rejected_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _acknowledgedMeta =
      const VerificationMeta('acknowledged');
  @override
  late final GeneratedColumn<bool> acknowledged = GeneratedColumn<bool>(
      'acknowledged', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("acknowledged" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        ownerUserId,
        idempotencyKey,
        operationType,
        errorCode,
        reason,
        rejectedAt,
        acknowledged
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rejected_operations';
  @override
  VerificationContext validateIntegrity(Insertable<RejectedOperation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_user_id')) {
      context.handle(
          _ownerUserIdMeta,
          ownerUserId.isAcceptableOrUnknown(
              data['owner_user_id']!, _ownerUserIdMeta));
    } else if (isInserting) {
      context.missing(_ownerUserIdMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('operation_type')) {
      context.handle(
          _operationTypeMeta,
          operationType.isAcceptableOrUnknown(
              data['operation_type']!, _operationTypeMeta));
    } else if (isInserting) {
      context.missing(_operationTypeMeta);
    }
    if (data.containsKey('error_code')) {
      context.handle(_errorCodeMeta,
          errorCode.isAcceptableOrUnknown(data['error_code']!, _errorCodeMeta));
    } else if (isInserting) {
      context.missing(_errorCodeMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('rejected_at')) {
      context.handle(
          _rejectedAtMeta,
          rejectedAt.isAcceptableOrUnknown(
              data['rejected_at']!, _rejectedAtMeta));
    } else if (isInserting) {
      context.missing(_rejectedAtMeta);
    }
    if (data.containsKey('acknowledged')) {
      context.handle(
          _acknowledgedMeta,
          acknowledged.isAcceptableOrUnknown(
              data['acknowledged']!, _acknowledgedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RejectedOperation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RejectedOperation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      ownerUserId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}owner_user_id'])!,
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      operationType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation_type'])!,
      errorCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error_code'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason'])!,
      rejectedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}rejected_at'])!,
      acknowledged: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}acknowledged'])!,
    );
  }

  @override
  $RejectedOperationsTable createAlias(String alias) {
    return $RejectedOperationsTable(attachedDatabase, alias);
  }
}

class RejectedOperation extends DataClass
    implements Insertable<RejectedOperation> {
  final int id;
  final int ownerUserId;
  final String idempotencyKey;
  final String operationType;
  final String errorCode;
  final String reason;
  final DateTime rejectedAt;
  final bool acknowledged;
  const RejectedOperation(
      {required this.id,
      required this.ownerUserId,
      required this.idempotencyKey,
      required this.operationType,
      required this.errorCode,
      required this.reason,
      required this.rejectedAt,
      required this.acknowledged});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_user_id'] = Variable<int>(ownerUserId);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['operation_type'] = Variable<String>(operationType);
    map['error_code'] = Variable<String>(errorCode);
    map['reason'] = Variable<String>(reason);
    map['rejected_at'] = Variable<DateTime>(rejectedAt);
    map['acknowledged'] = Variable<bool>(acknowledged);
    return map;
  }

  RejectedOperationsCompanion toCompanion(bool nullToAbsent) {
    return RejectedOperationsCompanion(
      id: Value(id),
      ownerUserId: Value(ownerUserId),
      idempotencyKey: Value(idempotencyKey),
      operationType: Value(operationType),
      errorCode: Value(errorCode),
      reason: Value(reason),
      rejectedAt: Value(rejectedAt),
      acknowledged: Value(acknowledged),
    );
  }

  factory RejectedOperation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RejectedOperation(
      id: serializer.fromJson<int>(json['id']),
      ownerUserId: serializer.fromJson<int>(json['ownerUserId']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      operationType: serializer.fromJson<String>(json['operationType']),
      errorCode: serializer.fromJson<String>(json['errorCode']),
      reason: serializer.fromJson<String>(json['reason']),
      rejectedAt: serializer.fromJson<DateTime>(json['rejectedAt']),
      acknowledged: serializer.fromJson<bool>(json['acknowledged']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerUserId': serializer.toJson<int>(ownerUserId),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'operationType': serializer.toJson<String>(operationType),
      'errorCode': serializer.toJson<String>(errorCode),
      'reason': serializer.toJson<String>(reason),
      'rejectedAt': serializer.toJson<DateTime>(rejectedAt),
      'acknowledged': serializer.toJson<bool>(acknowledged),
    };
  }

  RejectedOperation copyWith(
          {int? id,
          int? ownerUserId,
          String? idempotencyKey,
          String? operationType,
          String? errorCode,
          String? reason,
          DateTime? rejectedAt,
          bool? acknowledged}) =>
      RejectedOperation(
        id: id ?? this.id,
        ownerUserId: ownerUserId ?? this.ownerUserId,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        operationType: operationType ?? this.operationType,
        errorCode: errorCode ?? this.errorCode,
        reason: reason ?? this.reason,
        rejectedAt: rejectedAt ?? this.rejectedAt,
        acknowledged: acknowledged ?? this.acknowledged,
      );
  RejectedOperation copyWithCompanion(RejectedOperationsCompanion data) {
    return RejectedOperation(
      id: data.id.present ? data.id.value : this.id,
      ownerUserId:
          data.ownerUserId.present ? data.ownerUserId.value : this.ownerUserId,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      operationType: data.operationType.present
          ? data.operationType.value
          : this.operationType,
      errorCode: data.errorCode.present ? data.errorCode.value : this.errorCode,
      reason: data.reason.present ? data.reason.value : this.reason,
      rejectedAt:
          data.rejectedAt.present ? data.rejectedAt.value : this.rejectedAt,
      acknowledged: data.acknowledged.present
          ? data.acknowledged.value
          : this.acknowledged,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RejectedOperation(')
          ..write('id: $id, ')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('operationType: $operationType, ')
          ..write('errorCode: $errorCode, ')
          ..write('reason: $reason, ')
          ..write('rejectedAt: $rejectedAt, ')
          ..write('acknowledged: $acknowledged')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ownerUserId, idempotencyKey,
      operationType, errorCode, reason, rejectedAt, acknowledged);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RejectedOperation &&
          other.id == this.id &&
          other.ownerUserId == this.ownerUserId &&
          other.idempotencyKey == this.idempotencyKey &&
          other.operationType == this.operationType &&
          other.errorCode == this.errorCode &&
          other.reason == this.reason &&
          other.rejectedAt == this.rejectedAt &&
          other.acknowledged == this.acknowledged);
}

class RejectedOperationsCompanion extends UpdateCompanion<RejectedOperation> {
  final Value<int> id;
  final Value<int> ownerUserId;
  final Value<String> idempotencyKey;
  final Value<String> operationType;
  final Value<String> errorCode;
  final Value<String> reason;
  final Value<DateTime> rejectedAt;
  final Value<bool> acknowledged;
  const RejectedOperationsCompanion({
    this.id = const Value.absent(),
    this.ownerUserId = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.operationType = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.reason = const Value.absent(),
    this.rejectedAt = const Value.absent(),
    this.acknowledged = const Value.absent(),
  });
  RejectedOperationsCompanion.insert({
    this.id = const Value.absent(),
    required int ownerUserId,
    required String idempotencyKey,
    required String operationType,
    required String errorCode,
    required String reason,
    required DateTime rejectedAt,
    this.acknowledged = const Value.absent(),
  })  : ownerUserId = Value(ownerUserId),
        idempotencyKey = Value(idempotencyKey),
        operationType = Value(operationType),
        errorCode = Value(errorCode),
        reason = Value(reason),
        rejectedAt = Value(rejectedAt);
  static Insertable<RejectedOperation> custom({
    Expression<int>? id,
    Expression<int>? ownerUserId,
    Expression<String>? idempotencyKey,
    Expression<String>? operationType,
    Expression<String>? errorCode,
    Expression<String>? reason,
    Expression<DateTime>? rejectedAt,
    Expression<bool>? acknowledged,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerUserId != null) 'owner_user_id': ownerUserId,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (operationType != null) 'operation_type': operationType,
      if (errorCode != null) 'error_code': errorCode,
      if (reason != null) 'reason': reason,
      if (rejectedAt != null) 'rejected_at': rejectedAt,
      if (acknowledged != null) 'acknowledged': acknowledged,
    });
  }

  RejectedOperationsCompanion copyWith(
      {Value<int>? id,
      Value<int>? ownerUserId,
      Value<String>? idempotencyKey,
      Value<String>? operationType,
      Value<String>? errorCode,
      Value<String>? reason,
      Value<DateTime>? rejectedAt,
      Value<bool>? acknowledged}) {
    return RejectedOperationsCompanion(
      id: id ?? this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      operationType: operationType ?? this.operationType,
      errorCode: errorCode ?? this.errorCode,
      reason: reason ?? this.reason,
      rejectedAt: rejectedAt ?? this.rejectedAt,
      acknowledged: acknowledged ?? this.acknowledged,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerUserId.present) {
      map['owner_user_id'] = Variable<int>(ownerUserId.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (operationType.present) {
      map['operation_type'] = Variable<String>(operationType.value);
    }
    if (errorCode.present) {
      map['error_code'] = Variable<String>(errorCode.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rejectedAt.present) {
      map['rejected_at'] = Variable<DateTime>(rejectedAt.value);
    }
    if (acknowledged.present) {
      map['acknowledged'] = Variable<bool>(acknowledged.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RejectedOperationsCompanion(')
          ..write('id: $id, ')
          ..write('ownerUserId: $ownerUserId, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('operationType: $operationType, ')
          ..write('errorCode: $errorCode, ')
          ..write('reason: $reason, ')
          ..write('rejectedAt: $rejectedAt, ')
          ..write('acknowledged: $acknowledged')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppLocalDb extends GeneratedDatabase {
  _$AppLocalDb(QueryExecutor e) : super(e);
  $AppLocalDbManager get managers => $AppLocalDbManager(this);
  late final $CachedEventsTable cachedEvents = $CachedEventsTable(this);
  late final $CachedRegistrationsTable cachedRegistrations =
      $CachedRegistrationsTable(this);
  late final $CachedReviewsTable cachedReviews = $CachedReviewsTable(this);
  late final $SyncStateTable syncState = $SyncStateTable(this);
  late final $OutboxQueueTable outboxQueue = $OutboxQueueTable(this);
  late final $RejectedOperationsTable rejectedOperations =
      $RejectedOperationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        cachedEvents,
        cachedRegistrations,
        cachedReviews,
        syncState,
        outboxQueue,
        rejectedOperations
      ];
}

typedef $$CachedEventsTableCreateCompanionBuilder = CachedEventsCompanion
    Function({
  required int ownerUserId,
  required int eventId,
  required int hostId,
  required String title,
  required String description,
  required String stateCode,
  required int capacity,
  required double hostReputation,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$CachedEventsTableUpdateCompanionBuilder = CachedEventsCompanion
    Function({
  Value<int> ownerUserId,
  Value<int> eventId,
  Value<int> hostId,
  Value<String> title,
  Value<String> description,
  Value<String> stateCode,
  Value<int> capacity,
  Value<double> hostReputation,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedEventsTableFilterComposer
    extends Composer<_$AppLocalDb, $CachedEventsTable> {
  $$CachedEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hostId => $composableBuilder(
      column: $table.hostId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stateCode => $composableBuilder(
      column: $table.stateCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get capacity => $composableBuilder(
      column: $table.capacity, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get hostReputation => $composableBuilder(
      column: $table.hostReputation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedEventsTableOrderingComposer
    extends Composer<_$AppLocalDb, $CachedEventsTable> {
  $$CachedEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hostId => $composableBuilder(
      column: $table.hostId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stateCode => $composableBuilder(
      column: $table.stateCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get capacity => $composableBuilder(
      column: $table.capacity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get hostReputation => $composableBuilder(
      column: $table.hostReputation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedEventsTableAnnotationComposer
    extends Composer<_$AppLocalDb, $CachedEventsTable> {
  $$CachedEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => column);

  GeneratedColumn<int> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<int> get hostId =>
      $composableBuilder(column: $table.hostId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get stateCode =>
      $composableBuilder(column: $table.stateCode, builder: (column) => column);

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<double> get hostReputation => $composableBuilder(
      column: $table.hostReputation, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedEventsTableTableManager extends RootTableManager<
    _$AppLocalDb,
    $CachedEventsTable,
    CachedEvent,
    $$CachedEventsTableFilterComposer,
    $$CachedEventsTableOrderingComposer,
    $$CachedEventsTableAnnotationComposer,
    $$CachedEventsTableCreateCompanionBuilder,
    $$CachedEventsTableUpdateCompanionBuilder,
    (
      CachedEvent,
      BaseReferences<_$AppLocalDb, $CachedEventsTable, CachedEvent>
    ),
    CachedEvent,
    PrefetchHooks Function()> {
  $$CachedEventsTableTableManager(_$AppLocalDb db, $CachedEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> ownerUserId = const Value.absent(),
            Value<int> eventId = const Value.absent(),
            Value<int> hostId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> stateCode = const Value.absent(),
            Value<int> capacity = const Value.absent(),
            Value<double> hostReputation = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedEventsCompanion(
            ownerUserId: ownerUserId,
            eventId: eventId,
            hostId: hostId,
            title: title,
            description: description,
            stateCode: stateCode,
            capacity: capacity,
            hostReputation: hostReputation,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int ownerUserId,
            required int eventId,
            required int hostId,
            required String title,
            required String description,
            required String stateCode,
            required int capacity,
            required double hostReputation,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedEventsCompanion.insert(
            ownerUserId: ownerUserId,
            eventId: eventId,
            hostId: hostId,
            title: title,
            description: description,
            stateCode: stateCode,
            capacity: capacity,
            hostReputation: hostReputation,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CachedEventsTable, CachedEvent>(table),
                    BaseReferences<_$AppLocalDb, $CachedEventsTable,
                        CachedEvent>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppLocalDb,
    $CachedEventsTable,
    CachedEvent,
    $$CachedEventsTableFilterComposer,
    $$CachedEventsTableOrderingComposer,
    $$CachedEventsTableAnnotationComposer,
    $$CachedEventsTableCreateCompanionBuilder,
    $$CachedEventsTableUpdateCompanionBuilder,
    (
      CachedEvent,
      BaseReferences<_$AppLocalDb, $CachedEventsTable, CachedEvent>
    ),
    CachedEvent,
    PrefetchHooks Function()>;
typedef $$CachedRegistrationsTableCreateCompanionBuilder
    = CachedRegistrationsCompanion Function({
  required int ownerUserId,
  required int registrationId,
  required int eventId,
  required int userId,
  required String statusCode,
  Value<int> rowid,
});
typedef $$CachedRegistrationsTableUpdateCompanionBuilder
    = CachedRegistrationsCompanion Function({
  Value<int> ownerUserId,
  Value<int> registrationId,
  Value<int> eventId,
  Value<int> userId,
  Value<String> statusCode,
  Value<int> rowid,
});

class $$CachedRegistrationsTableFilterComposer
    extends Composer<_$AppLocalDb, $CachedRegistrationsTable> {
  $$CachedRegistrationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get registrationId => $composableBuilder(
      column: $table.registrationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statusCode => $composableBuilder(
      column: $table.statusCode, builder: (column) => ColumnFilters(column));
}

class $$CachedRegistrationsTableOrderingComposer
    extends Composer<_$AppLocalDb, $CachedRegistrationsTable> {
  $$CachedRegistrationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get registrationId => $composableBuilder(
      column: $table.registrationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statusCode => $composableBuilder(
      column: $table.statusCode, builder: (column) => ColumnOrderings(column));
}

class $$CachedRegistrationsTableAnnotationComposer
    extends Composer<_$AppLocalDb, $CachedRegistrationsTable> {
  $$CachedRegistrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => column);

  GeneratedColumn<int> get registrationId => $composableBuilder(
      column: $table.registrationId, builder: (column) => column);

  GeneratedColumn<int> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get statusCode => $composableBuilder(
      column: $table.statusCode, builder: (column) => column);
}

class $$CachedRegistrationsTableTableManager extends RootTableManager<
    _$AppLocalDb,
    $CachedRegistrationsTable,
    CachedRegistration,
    $$CachedRegistrationsTableFilterComposer,
    $$CachedRegistrationsTableOrderingComposer,
    $$CachedRegistrationsTableAnnotationComposer,
    $$CachedRegistrationsTableCreateCompanionBuilder,
    $$CachedRegistrationsTableUpdateCompanionBuilder,
    (
      CachedRegistration,
      BaseReferences<_$AppLocalDb, $CachedRegistrationsTable,
          CachedRegistration>
    ),
    CachedRegistration,
    PrefetchHooks Function()> {
  $$CachedRegistrationsTableTableManager(
      _$AppLocalDb db, $CachedRegistrationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedRegistrationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedRegistrationsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedRegistrationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> ownerUserId = const Value.absent(),
            Value<int> registrationId = const Value.absent(),
            Value<int> eventId = const Value.absent(),
            Value<int> userId = const Value.absent(),
            Value<String> statusCode = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedRegistrationsCompanion(
            ownerUserId: ownerUserId,
            registrationId: registrationId,
            eventId: eventId,
            userId: userId,
            statusCode: statusCode,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int ownerUserId,
            required int registrationId,
            required int eventId,
            required int userId,
            required String statusCode,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedRegistrationsCompanion.insert(
            ownerUserId: ownerUserId,
            registrationId: registrationId,
            eventId: eventId,
            userId: userId,
            statusCode: statusCode,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CachedRegistrationsTable, CachedRegistration>(
                        table),
                    BaseReferences<_$AppLocalDb, $CachedRegistrationsTable,
                        CachedRegistration>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedRegistrationsTableProcessedTableManager = ProcessedTableManager<
    _$AppLocalDb,
    $CachedRegistrationsTable,
    CachedRegistration,
    $$CachedRegistrationsTableFilterComposer,
    $$CachedRegistrationsTableOrderingComposer,
    $$CachedRegistrationsTableAnnotationComposer,
    $$CachedRegistrationsTableCreateCompanionBuilder,
    $$CachedRegistrationsTableUpdateCompanionBuilder,
    (
      CachedRegistration,
      BaseReferences<_$AppLocalDb, $CachedRegistrationsTable,
          CachedRegistration>
    ),
    CachedRegistration,
    PrefetchHooks Function()>;
typedef $$CachedReviewsTableCreateCompanionBuilder = CachedReviewsCompanion
    Function({
  required int ownerUserId,
  required int reviewId,
  required int eventId,
  required int authorId,
  required int rating,
  required String comment,
  Value<int> rowid,
});
typedef $$CachedReviewsTableUpdateCompanionBuilder = CachedReviewsCompanion
    Function({
  Value<int> ownerUserId,
  Value<int> reviewId,
  Value<int> eventId,
  Value<int> authorId,
  Value<int> rating,
  Value<String> comment,
  Value<int> rowid,
});

class $$CachedReviewsTableFilterComposer
    extends Composer<_$AppLocalDb, $CachedReviewsTable> {
  $$CachedReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviewId => $composableBuilder(
      column: $table.reviewId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get authorId => $composableBuilder(
      column: $table.authorId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnFilters(column));
}

class $$CachedReviewsTableOrderingComposer
    extends Composer<_$AppLocalDb, $CachedReviewsTable> {
  $$CachedReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviewId => $composableBuilder(
      column: $table.reviewId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get authorId => $composableBuilder(
      column: $table.authorId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnOrderings(column));
}

class $$CachedReviewsTableAnnotationComposer
    extends Composer<_$AppLocalDb, $CachedReviewsTable> {
  $$CachedReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => column);

  GeneratedColumn<int> get reviewId =>
      $composableBuilder(column: $table.reviewId, builder: (column) => column);

  GeneratedColumn<int> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<int> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);
}

class $$CachedReviewsTableTableManager extends RootTableManager<
    _$AppLocalDb,
    $CachedReviewsTable,
    CachedReview,
    $$CachedReviewsTableFilterComposer,
    $$CachedReviewsTableOrderingComposer,
    $$CachedReviewsTableAnnotationComposer,
    $$CachedReviewsTableCreateCompanionBuilder,
    $$CachedReviewsTableUpdateCompanionBuilder,
    (
      CachedReview,
      BaseReferences<_$AppLocalDb, $CachedReviewsTable, CachedReview>
    ),
    CachedReview,
    PrefetchHooks Function()> {
  $$CachedReviewsTableTableManager(_$AppLocalDb db, $CachedReviewsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> ownerUserId = const Value.absent(),
            Value<int> reviewId = const Value.absent(),
            Value<int> eventId = const Value.absent(),
            Value<int> authorId = const Value.absent(),
            Value<int> rating = const Value.absent(),
            Value<String> comment = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedReviewsCompanion(
            ownerUserId: ownerUserId,
            reviewId: reviewId,
            eventId: eventId,
            authorId: authorId,
            rating: rating,
            comment: comment,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int ownerUserId,
            required int reviewId,
            required int eventId,
            required int authorId,
            required int rating,
            required String comment,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedReviewsCompanion.insert(
            ownerUserId: ownerUserId,
            reviewId: reviewId,
            eventId: eventId,
            authorId: authorId,
            rating: rating,
            comment: comment,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CachedReviewsTable, CachedReview>(table),
                    BaseReferences<_$AppLocalDb, $CachedReviewsTable,
                        CachedReview>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedReviewsTableProcessedTableManager = ProcessedTableManager<
    _$AppLocalDb,
    $CachedReviewsTable,
    CachedReview,
    $$CachedReviewsTableFilterComposer,
    $$CachedReviewsTableOrderingComposer,
    $$CachedReviewsTableAnnotationComposer,
    $$CachedReviewsTableCreateCompanionBuilder,
    $$CachedReviewsTableUpdateCompanionBuilder,
    (
      CachedReview,
      BaseReferences<_$AppLocalDb, $CachedReviewsTable, CachedReview>
    ),
    CachedReview,
    PrefetchHooks Function()>;
typedef $$SyncStateTableCreateCompanionBuilder = SyncStateCompanion Function({
  Value<int> ownerUserId,
  required String connectionStatus,
  Value<DateTime?> lastSuccessAt,
  Value<String?> lastErrorReason,
});
typedef $$SyncStateTableUpdateCompanionBuilder = SyncStateCompanion Function({
  Value<int> ownerUserId,
  Value<String> connectionStatus,
  Value<DateTime?> lastSuccessAt,
  Value<String?> lastErrorReason,
});

class $$SyncStateTableFilterComposer
    extends Composer<_$AppLocalDb, $SyncStateTable> {
  $$SyncStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get connectionStatus => $composableBuilder(
      column: $table.connectionStatus,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSuccessAt => $composableBuilder(
      column: $table.lastSuccessAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastErrorReason => $composableBuilder(
      column: $table.lastErrorReason,
      builder: (column) => ColumnFilters(column));
}

class $$SyncStateTableOrderingComposer
    extends Composer<_$AppLocalDb, $SyncStateTable> {
  $$SyncStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get connectionStatus => $composableBuilder(
      column: $table.connectionStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSuccessAt => $composableBuilder(
      column: $table.lastSuccessAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastErrorReason => $composableBuilder(
      column: $table.lastErrorReason,
      builder: (column) => ColumnOrderings(column));
}

class $$SyncStateTableAnnotationComposer
    extends Composer<_$AppLocalDb, $SyncStateTable> {
  $$SyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => column);

  GeneratedColumn<String> get connectionStatus => $composableBuilder(
      column: $table.connectionStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSuccessAt => $composableBuilder(
      column: $table.lastSuccessAt, builder: (column) => column);

  GeneratedColumn<String> get lastErrorReason => $composableBuilder(
      column: $table.lastErrorReason, builder: (column) => column);
}

class $$SyncStateTableTableManager extends RootTableManager<
    _$AppLocalDb,
    $SyncStateTable,
    SyncStateData,
    $$SyncStateTableFilterComposer,
    $$SyncStateTableOrderingComposer,
    $$SyncStateTableAnnotationComposer,
    $$SyncStateTableCreateCompanionBuilder,
    $$SyncStateTableUpdateCompanionBuilder,
    (
      SyncStateData,
      BaseReferences<_$AppLocalDb, $SyncStateTable, SyncStateData>
    ),
    SyncStateData,
    PrefetchHooks Function()> {
  $$SyncStateTableTableManager(_$AppLocalDb db, $SyncStateTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> ownerUserId = const Value.absent(),
            Value<String> connectionStatus = const Value.absent(),
            Value<DateTime?> lastSuccessAt = const Value.absent(),
            Value<String?> lastErrorReason = const Value.absent(),
          }) =>
              SyncStateCompanion(
            ownerUserId: ownerUserId,
            connectionStatus: connectionStatus,
            lastSuccessAt: lastSuccessAt,
            lastErrorReason: lastErrorReason,
          ),
          createCompanionCallback: ({
            Value<int> ownerUserId = const Value.absent(),
            required String connectionStatus,
            Value<DateTime?> lastSuccessAt = const Value.absent(),
            Value<String?> lastErrorReason = const Value.absent(),
          }) =>
              SyncStateCompanion.insert(
            ownerUserId: ownerUserId,
            connectionStatus: connectionStatus,
            lastSuccessAt: lastSuccessAt,
            lastErrorReason: lastErrorReason,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SyncStateTable, SyncStateData>(table),
                    BaseReferences<_$AppLocalDb, $SyncStateTable,
                        SyncStateData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncStateTableProcessedTableManager = ProcessedTableManager<
    _$AppLocalDb,
    $SyncStateTable,
    SyncStateData,
    $$SyncStateTableFilterComposer,
    $$SyncStateTableOrderingComposer,
    $$SyncStateTableAnnotationComposer,
    $$SyncStateTableCreateCompanionBuilder,
    $$SyncStateTableUpdateCompanionBuilder,
    (
      SyncStateData,
      BaseReferences<_$AppLocalDb, $SyncStateTable, SyncStateData>
    ),
    SyncStateData,
    PrefetchHooks Function()>;
typedef $$OutboxQueueTableCreateCompanionBuilder = OutboxQueueCompanion
    Function({
  Value<int> id,
  required int ownerUserId,
  required String idempotencyKey,
  required String operationType,
  required String method,
  required String path,
  required String payloadJson,
  required String payloadHash,
  Value<String> status,
  Value<int> attemptCount,
  Value<DateTime?> nextAttemptAt,
  Value<String?> lastErrorCode,
  Value<String?> rejectedReason,
  required DateTime createdAt,
});
typedef $$OutboxQueueTableUpdateCompanionBuilder = OutboxQueueCompanion
    Function({
  Value<int> id,
  Value<int> ownerUserId,
  Value<String> idempotencyKey,
  Value<String> operationType,
  Value<String> method,
  Value<String> path,
  Value<String> payloadJson,
  Value<String> payloadHash,
  Value<String> status,
  Value<int> attemptCount,
  Value<DateTime?> nextAttemptAt,
  Value<String?> lastErrorCode,
  Value<String?> rejectedReason,
  Value<DateTime> createdAt,
});

class $$OutboxQueueTableFilterComposer
    extends Composer<_$AppLocalDb, $OutboxQueueTable> {
  $$OutboxQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operationType => $composableBuilder(
      column: $table.operationType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get method => $composableBuilder(
      column: $table.method, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadHash => $composableBuilder(
      column: $table.payloadHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastErrorCode => $composableBuilder(
      column: $table.lastErrorCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rejectedReason => $composableBuilder(
      column: $table.rejectedReason,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$OutboxQueueTableOrderingComposer
    extends Composer<_$AppLocalDb, $OutboxQueueTable> {
  $$OutboxQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operationType => $composableBuilder(
      column: $table.operationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get method => $composableBuilder(
      column: $table.method, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadHash => $composableBuilder(
      column: $table.payloadHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastErrorCode => $composableBuilder(
      column: $table.lastErrorCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rejectedReason => $composableBuilder(
      column: $table.rejectedReason,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$OutboxQueueTableAnnotationComposer
    extends Composer<_$AppLocalDb, $OutboxQueueTable> {
  $$OutboxQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<String> get operationType => $composableBuilder(
      column: $table.operationType, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<String> get payloadHash => $composableBuilder(
      column: $table.payloadHash, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt, builder: (column) => column);

  GeneratedColumn<String> get lastErrorCode => $composableBuilder(
      column: $table.lastErrorCode, builder: (column) => column);

  GeneratedColumn<String> get rejectedReason => $composableBuilder(
      column: $table.rejectedReason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$OutboxQueueTableTableManager extends RootTableManager<
    _$AppLocalDb,
    $OutboxQueueTable,
    OutboxQueueData,
    $$OutboxQueueTableFilterComposer,
    $$OutboxQueueTableOrderingComposer,
    $$OutboxQueueTableAnnotationComposer,
    $$OutboxQueueTableCreateCompanionBuilder,
    $$OutboxQueueTableUpdateCompanionBuilder,
    (
      OutboxQueueData,
      BaseReferences<_$AppLocalDb, $OutboxQueueTable, OutboxQueueData>
    ),
    OutboxQueueData,
    PrefetchHooks Function()> {
  $$OutboxQueueTableTableManager(_$AppLocalDb db, $OutboxQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> ownerUserId = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<String> operationType = const Value.absent(),
            Value<String> method = const Value.absent(),
            Value<String> path = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<String> payloadHash = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attemptCount = const Value.absent(),
            Value<DateTime?> nextAttemptAt = const Value.absent(),
            Value<String?> lastErrorCode = const Value.absent(),
            Value<String?> rejectedReason = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              OutboxQueueCompanion(
            id: id,
            ownerUserId: ownerUserId,
            idempotencyKey: idempotencyKey,
            operationType: operationType,
            method: method,
            path: path,
            payloadJson: payloadJson,
            payloadHash: payloadHash,
            status: status,
            attemptCount: attemptCount,
            nextAttemptAt: nextAttemptAt,
            lastErrorCode: lastErrorCode,
            rejectedReason: rejectedReason,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int ownerUserId,
            required String idempotencyKey,
            required String operationType,
            required String method,
            required String path,
            required String payloadJson,
            required String payloadHash,
            Value<String> status = const Value.absent(),
            Value<int> attemptCount = const Value.absent(),
            Value<DateTime?> nextAttemptAt = const Value.absent(),
            Value<String?> lastErrorCode = const Value.absent(),
            Value<String?> rejectedReason = const Value.absent(),
            required DateTime createdAt,
          }) =>
              OutboxQueueCompanion.insert(
            id: id,
            ownerUserId: ownerUserId,
            idempotencyKey: idempotencyKey,
            operationType: operationType,
            method: method,
            path: path,
            payloadJson: payloadJson,
            payloadHash: payloadHash,
            status: status,
            attemptCount: attemptCount,
            nextAttemptAt: nextAttemptAt,
            lastErrorCode: lastErrorCode,
            rejectedReason: rejectedReason,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$OutboxQueueTable, OutboxQueueData>(table),
                    BaseReferences<_$AppLocalDb, $OutboxQueueTable,
                        OutboxQueueData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OutboxQueueTableProcessedTableManager = ProcessedTableManager<
    _$AppLocalDb,
    $OutboxQueueTable,
    OutboxQueueData,
    $$OutboxQueueTableFilterComposer,
    $$OutboxQueueTableOrderingComposer,
    $$OutboxQueueTableAnnotationComposer,
    $$OutboxQueueTableCreateCompanionBuilder,
    $$OutboxQueueTableUpdateCompanionBuilder,
    (
      OutboxQueueData,
      BaseReferences<_$AppLocalDb, $OutboxQueueTable, OutboxQueueData>
    ),
    OutboxQueueData,
    PrefetchHooks Function()>;
typedef $$RejectedOperationsTableCreateCompanionBuilder
    = RejectedOperationsCompanion Function({
  Value<int> id,
  required int ownerUserId,
  required String idempotencyKey,
  required String operationType,
  required String errorCode,
  required String reason,
  required DateTime rejectedAt,
  Value<bool> acknowledged,
});
typedef $$RejectedOperationsTableUpdateCompanionBuilder
    = RejectedOperationsCompanion Function({
  Value<int> id,
  Value<int> ownerUserId,
  Value<String> idempotencyKey,
  Value<String> operationType,
  Value<String> errorCode,
  Value<String> reason,
  Value<DateTime> rejectedAt,
  Value<bool> acknowledged,
});

class $$RejectedOperationsTableFilterComposer
    extends Composer<_$AppLocalDb, $RejectedOperationsTable> {
  $$RejectedOperationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operationType => $composableBuilder(
      column: $table.operationType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get errorCode => $composableBuilder(
      column: $table.errorCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get rejectedAt => $composableBuilder(
      column: $table.rejectedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get acknowledged => $composableBuilder(
      column: $table.acknowledged, builder: (column) => ColumnFilters(column));
}

class $$RejectedOperationsTableOrderingComposer
    extends Composer<_$AppLocalDb, $RejectedOperationsTable> {
  $$RejectedOperationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operationType => $composableBuilder(
      column: $table.operationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get errorCode => $composableBuilder(
      column: $table.errorCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get rejectedAt => $composableBuilder(
      column: $table.rejectedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get acknowledged => $composableBuilder(
      column: $table.acknowledged,
      builder: (column) => ColumnOrderings(column));
}

class $$RejectedOperationsTableAnnotationComposer
    extends Composer<_$AppLocalDb, $RejectedOperationsTable> {
  $$RejectedOperationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ownerUserId => $composableBuilder(
      column: $table.ownerUserId, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<String> get operationType => $composableBuilder(
      column: $table.operationType, builder: (column) => column);

  GeneratedColumn<String> get errorCode =>
      $composableBuilder(column: $table.errorCode, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get rejectedAt => $composableBuilder(
      column: $table.rejectedAt, builder: (column) => column);

  GeneratedColumn<bool> get acknowledged => $composableBuilder(
      column: $table.acknowledged, builder: (column) => column);
}

class $$RejectedOperationsTableTableManager extends RootTableManager<
    _$AppLocalDb,
    $RejectedOperationsTable,
    RejectedOperation,
    $$RejectedOperationsTableFilterComposer,
    $$RejectedOperationsTableOrderingComposer,
    $$RejectedOperationsTableAnnotationComposer,
    $$RejectedOperationsTableCreateCompanionBuilder,
    $$RejectedOperationsTableUpdateCompanionBuilder,
    (
      RejectedOperation,
      BaseReferences<_$AppLocalDb, $RejectedOperationsTable, RejectedOperation>
    ),
    RejectedOperation,
    PrefetchHooks Function()> {
  $$RejectedOperationsTableTableManager(
      _$AppLocalDb db, $RejectedOperationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RejectedOperationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RejectedOperationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RejectedOperationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> ownerUserId = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<String> operationType = const Value.absent(),
            Value<String> errorCode = const Value.absent(),
            Value<String> reason = const Value.absent(),
            Value<DateTime> rejectedAt = const Value.absent(),
            Value<bool> acknowledged = const Value.absent(),
          }) =>
              RejectedOperationsCompanion(
            id: id,
            ownerUserId: ownerUserId,
            idempotencyKey: idempotencyKey,
            operationType: operationType,
            errorCode: errorCode,
            reason: reason,
            rejectedAt: rejectedAt,
            acknowledged: acknowledged,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int ownerUserId,
            required String idempotencyKey,
            required String operationType,
            required String errorCode,
            required String reason,
            required DateTime rejectedAt,
            Value<bool> acknowledged = const Value.absent(),
          }) =>
              RejectedOperationsCompanion.insert(
            id: id,
            ownerUserId: ownerUserId,
            idempotencyKey: idempotencyKey,
            operationType: operationType,
            errorCode: errorCode,
            reason: reason,
            rejectedAt: rejectedAt,
            acknowledged: acknowledged,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$RejectedOperationsTable, RejectedOperation>(
                        table),
                    BaseReferences<_$AppLocalDb, $RejectedOperationsTable,
                        RejectedOperation>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RejectedOperationsTableProcessedTableManager = ProcessedTableManager<
    _$AppLocalDb,
    $RejectedOperationsTable,
    RejectedOperation,
    $$RejectedOperationsTableFilterComposer,
    $$RejectedOperationsTableOrderingComposer,
    $$RejectedOperationsTableAnnotationComposer,
    $$RejectedOperationsTableCreateCompanionBuilder,
    $$RejectedOperationsTableUpdateCompanionBuilder,
    (
      RejectedOperation,
      BaseReferences<_$AppLocalDb, $RejectedOperationsTable, RejectedOperation>
    ),
    RejectedOperation,
    PrefetchHooks Function()>;

class $AppLocalDbManager {
  final _$AppLocalDb _db;
  $AppLocalDbManager(this._db);
  $$CachedEventsTableTableManager get cachedEvents =>
      $$CachedEventsTableTableManager(_db, _db.cachedEvents);
  $$CachedRegistrationsTableTableManager get cachedRegistrations =>
      $$CachedRegistrationsTableTableManager(_db, _db.cachedRegistrations);
  $$CachedReviewsTableTableManager get cachedReviews =>
      $$CachedReviewsTableTableManager(_db, _db.cachedReviews);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db, _db.syncState);
  $$OutboxQueueTableTableManager get outboxQueue =>
      $$OutboxQueueTableTableManager(_db, _db.outboxQueue);
  $$RejectedOperationsTableTableManager get rejectedOperations =>
      $$RejectedOperationsTableTableManager(_db, _db.rejectedOperations);
}
