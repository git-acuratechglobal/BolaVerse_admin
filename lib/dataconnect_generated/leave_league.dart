part of 'generated.dart';

class LeaveLeagueVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  LeaveLeagueVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<LeaveLeagueData> dataDeserializer = (dynamic json)  => LeaveLeagueData.fromJson(jsonDecode(json));
  Serializer<LeaveLeagueVariables> varsSerializer = (LeaveLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<LeaveLeagueData, LeaveLeagueVariables>> execute() {
    return ref().execute();
  }

  MutationRef<LeaveLeagueData, LeaveLeagueVariables> ref() {
    LeaveLeagueVariables vars= LeaveLeagueVariables(leagueId: leagueId,);
    return _dataConnect.mutation("LeaveLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class LeaveLeagueLeagueMembershipDelete {
  final String userUid;
  final String leagueId;
  LeaveLeagueLeagueMembershipDelete.fromJson(dynamic json):
  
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

    final LeaveLeagueLeagueMembershipDelete otherTyped = other as LeaveLeagueLeagueMembershipDelete;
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

  LeaveLeagueLeagueMembershipDelete({
    required this.userUid,
    required this.leagueId,
  });
}

@immutable
class LeaveLeagueData {
  final LeaveLeagueLeagueMembershipDelete? leagueMembership_delete;
  LeaveLeagueData.fromJson(dynamic json):
  
  leagueMembership_delete = json['leagueMembership_delete'] == null ? null : LeaveLeagueLeagueMembershipDelete.fromJson(json['leagueMembership_delete']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final LeaveLeagueData otherTyped = other as LeaveLeagueData;
    return leagueMembership_delete == otherTyped.leagueMembership_delete;
    
  }
  @override
  int get hashCode => leagueMembership_delete.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (leagueMembership_delete != null) {
      json['leagueMembership_delete'] = leagueMembership_delete!.toJson();
    }
    return json;
  }

  LeaveLeagueData({
    this.leagueMembership_delete,
  });
}

@immutable
class LeaveLeagueVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  LeaveLeagueVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final LeaveLeagueVariables otherTyped = other as LeaveLeagueVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  LeaveLeagueVariables({
    required this.leagueId,
  });
}

