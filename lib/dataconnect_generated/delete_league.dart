part of 'generated.dart';

class DeleteLeagueVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  DeleteLeagueVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<DeleteLeagueData> dataDeserializer = (dynamic json)  => DeleteLeagueData.fromJson(jsonDecode(json));
  Serializer<DeleteLeagueVariables> varsSerializer = (DeleteLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<DeleteLeagueData, DeleteLeagueVariables>> execute() {
    return ref().execute();
  }

  MutationRef<DeleteLeagueData, DeleteLeagueVariables> ref() {
    DeleteLeagueVariables vars= DeleteLeagueVariables(leagueId: leagueId,);
    return _dataConnect.mutation("DeleteLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class DeleteLeagueLeagueDelete {
  final String id;
  DeleteLeagueLeagueDelete.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteLeagueLeagueDelete otherTyped = other as DeleteLeagueLeagueDelete;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  DeleteLeagueLeagueDelete({
    required this.id,
  });
}

@immutable
class DeleteLeagueData {
  final DeleteLeagueLeagueDelete? league_delete;
  DeleteLeagueData.fromJson(dynamic json):
  
  league_delete = json['league_delete'] == null ? null : DeleteLeagueLeagueDelete.fromJson(json['league_delete']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteLeagueData otherTyped = other as DeleteLeagueData;
    return league_delete == otherTyped.league_delete;
    
  }
  @override
  int get hashCode => league_delete.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (league_delete != null) {
      json['league_delete'] = league_delete!.toJson();
    }
    return json;
  }

  DeleteLeagueData({
    this.league_delete,
  });
}

@immutable
class DeleteLeagueVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  DeleteLeagueVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteLeagueVariables otherTyped = other as DeleteLeagueVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  DeleteLeagueVariables({
    required this.leagueId,
  });
}

