part of 'generated.dart';

class CreateLeagueVariablesBuilder {
  String name;
  bool isPublic;
  String joinCode;
  Optional<int> _maxMembers = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _description = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _competitionId = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _avatarKey = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  CreateLeagueVariablesBuilder maxMembers(int? t) {
   _maxMembers.value = t;
   return this;
  }
  CreateLeagueVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }
  CreateLeagueVariablesBuilder competitionId(String? t) {
   _competitionId.value = t;
   return this;
  }
  CreateLeagueVariablesBuilder avatarKey(String? t) {
   _avatarKey.value = t;
   return this;
  }

  CreateLeagueVariablesBuilder(this._dataConnect, {required  this.name,required  this.isPublic,required  this.joinCode,});
  Deserializer<CreateLeagueData> dataDeserializer = (dynamic json)  => CreateLeagueData.fromJson(jsonDecode(json));
  Serializer<CreateLeagueVariables> varsSerializer = (CreateLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateLeagueData, CreateLeagueVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateLeagueData, CreateLeagueVariables> ref() {
    CreateLeagueVariables vars= CreateLeagueVariables(name: name,isPublic: isPublic,joinCode: joinCode,maxMembers: _maxMembers,description: _description,competitionId: _competitionId,avatarKey: _avatarKey,);
    return _dataConnect.mutation("CreateLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateLeagueLeagueInsert {
  final String id;
  CreateLeagueLeagueInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateLeagueLeagueInsert otherTyped = other as CreateLeagueLeagueInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateLeagueLeagueInsert({
    required this.id,
  });
}

@immutable
class CreateLeagueLeagueMembershipInsert {
  final String userUid;
  final String leagueId;
  CreateLeagueLeagueMembershipInsert.fromJson(dynamic json):
  
  userUid = nativeFromJson<String>(json['userUid']),
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateLeagueLeagueMembershipInsert otherTyped = other as CreateLeagueLeagueMembershipInsert;
    return userUid == otherTyped.userUid && 
    leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => Object.hashAll([userUid.hashCode, leagueId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userUid'] = nativeToJson<String>(userUid);
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  CreateLeagueLeagueMembershipInsert({
    required this.userUid,
    required this.leagueId,
  });
}

@immutable
class CreateLeagueData {
  final CreateLeagueLeagueInsert league_insert;
  final CreateLeagueLeagueMembershipInsert leagueMembership_insert;
  CreateLeagueData.fromJson(dynamic json):
  
  league_insert = CreateLeagueLeagueInsert.fromJson(json['league_insert']),
  leagueMembership_insert = CreateLeagueLeagueMembershipInsert.fromJson(json['leagueMembership_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateLeagueData otherTyped = other as CreateLeagueData;
    return league_insert == otherTyped.league_insert && 
    leagueMembership_insert == otherTyped.leagueMembership_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([league_insert.hashCode, leagueMembership_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['league_insert'] = league_insert.toJson();
    json['leagueMembership_insert'] = leagueMembership_insert.toJson();
    return json;
  }

  CreateLeagueData({
    required this.league_insert,
    required this.leagueMembership_insert,
  });
}

@immutable
class CreateLeagueVariables {
  final String name;
  final bool isPublic;
  final String joinCode;
  late final Optional<int>maxMembers;
  late final Optional<String>description;
  late final Optional<String>competitionId;
  late final Optional<String>avatarKey;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateLeagueVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  joinCode = nativeFromJson<String>(json['joinCode']) {
  
  
  
  
  
    maxMembers = Optional.optional(nativeFromJson, nativeToJson);
    maxMembers.value = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']);
  
  
    description = Optional.optional(nativeFromJson, nativeToJson);
    description.value = json['description'] == null ? null : nativeFromJson<String>(json['description']);
  
  
    competitionId = Optional.optional(nativeFromJson, nativeToJson);
    competitionId.value = json['competitionId'] == null ? null : nativeFromJson<String>(json['competitionId']);
  
  
    avatarKey = Optional.optional(nativeFromJson, nativeToJson);
    avatarKey.value = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateLeagueVariables otherTyped = other as CreateLeagueVariables;
    return name == otherTyped.name && 
    isPublic == otherTyped.isPublic && 
    joinCode == otherTyped.joinCode && 
    maxMembers == otherTyped.maxMembers && 
    description == otherTyped.description && 
    competitionId == otherTyped.competitionId && 
    avatarKey == otherTyped.avatarKey;
    
  }
  @override
  int get hashCode => Object.hashAll([name.hashCode, isPublic.hashCode, joinCode.hashCode, maxMembers.hashCode, description.hashCode, competitionId.hashCode, avatarKey.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    json['isPublic'] = nativeToJson<bool>(isPublic);
    json['joinCode'] = nativeToJson<String>(joinCode);
    if(maxMembers.state == OptionalState.set) {
      json['maxMembers'] = maxMembers.toJson();
    }
    if(description.state == OptionalState.set) {
      json['description'] = description.toJson();
    }
    if(competitionId.state == OptionalState.set) {
      json['competitionId'] = competitionId.toJson();
    }
    if(avatarKey.state == OptionalState.set) {
      json['avatarKey'] = avatarKey.toJson();
    }
    return json;
  }

  CreateLeagueVariables({
    required this.name,
    required this.isPublic,
    required this.joinCode,
    required this.maxMembers,
    required this.description,
    required this.competitionId,
    required this.avatarKey,
  });
}

