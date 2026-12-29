part of 'generated.dart';

class UpdateLeagueVariablesBuilder {
  String leagueId;
  Optional<String> _name = Optional.optional(nativeFromJson, nativeToJson);
  Optional<int> _maxMembers = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _avatarKey = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  UpdateLeagueVariablesBuilder name(String? t) {
   _name.value = t;
   return this;
  }
  UpdateLeagueVariablesBuilder maxMembers(int? t) {
   _maxMembers.value = t;
   return this;
  }
  UpdateLeagueVariablesBuilder avatarKey(String? t) {
   _avatarKey.value = t;
   return this;
  }

  UpdateLeagueVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<UpdateLeagueData> dataDeserializer = (dynamic json)  => UpdateLeagueData.fromJson(jsonDecode(json));
  Serializer<UpdateLeagueVariables> varsSerializer = (UpdateLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateLeagueData, UpdateLeagueVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateLeagueData, UpdateLeagueVariables> ref() {
    UpdateLeagueVariables vars= UpdateLeagueVariables(leagueId: leagueId,name: _name,maxMembers: _maxMembers,avatarKey: _avatarKey,);
    return _dataConnect.mutation("UpdateLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateLeagueLeagueUpdate {
  final String id;
  UpdateLeagueLeagueUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateLeagueLeagueUpdate otherTyped = other as UpdateLeagueLeagueUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateLeagueLeagueUpdate({
    required this.id,
  });
}

@immutable
class UpdateLeagueData {
  final UpdateLeagueLeagueUpdate? league_update;
  UpdateLeagueData.fromJson(dynamic json):
  
  league_update = json['league_update'] == null ? null : UpdateLeagueLeagueUpdate.fromJson(json['league_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateLeagueData otherTyped = other as UpdateLeagueData;
    return league_update == otherTyped.league_update;
    
  }
  @override
  int get hashCode => league_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (league_update != null) {
      json['league_update'] = league_update!.toJson();
    }
    return json;
  }

  UpdateLeagueData({
    this.league_update,
  });
}

@immutable
class UpdateLeagueVariables {
  final String leagueId;
  late final Optional<String>name;
  late final Optional<int>maxMembers;
  late final Optional<String>avatarKey;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateLeagueVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']) {
  
  
  
    name = Optional.optional(nativeFromJson, nativeToJson);
    name.value = json['name'] == null ? null : nativeFromJson<String>(json['name']);
  
  
    maxMembers = Optional.optional(nativeFromJson, nativeToJson);
    maxMembers.value = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']);
  
  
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

    final UpdateLeagueVariables otherTyped = other as UpdateLeagueVariables;
    return leagueId == otherTyped.leagueId && 
    name == otherTyped.name && 
    maxMembers == otherTyped.maxMembers && 
    avatarKey == otherTyped.avatarKey;
    
  }
  @override
  int get hashCode => Object.hashAll([leagueId.hashCode, name.hashCode, maxMembers.hashCode, avatarKey.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    if(name.state == OptionalState.set) {
      json['name'] = name.toJson();
    }
    if(maxMembers.state == OptionalState.set) {
      json['maxMembers'] = maxMembers.toJson();
    }
    if(avatarKey.state == OptionalState.set) {
      json['avatarKey'] = avatarKey.toJson();
    }
    return json;
  }

  UpdateLeagueVariables({
    required this.leagueId,
    required this.name,
    required this.maxMembers,
    required this.avatarKey,
  });
}

