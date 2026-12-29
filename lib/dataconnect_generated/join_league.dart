part of 'generated.dart';

class JoinLeagueVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  JoinLeagueVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<JoinLeagueData> dataDeserializer = (dynamic json)  => JoinLeagueData.fromJson(jsonDecode(json));
  Serializer<JoinLeagueVariables> varsSerializer = (JoinLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<JoinLeagueData, JoinLeagueVariables>> execute() {
    return ref().execute();
  }

  MutationRef<JoinLeagueData, JoinLeagueVariables> ref() {
    JoinLeagueVariables vars= JoinLeagueVariables(leagueId: leagueId,);
    return _dataConnect.mutation("JoinLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class JoinLeagueLeagueMembershipUpsert {
  final String userUid;
  final String leagueId;
  JoinLeagueLeagueMembershipUpsert.fromJson(dynamic json):
  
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

    final JoinLeagueLeagueMembershipUpsert otherTyped = other as JoinLeagueLeagueMembershipUpsert;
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

  JoinLeagueLeagueMembershipUpsert({
    required this.userUid,
    required this.leagueId,
  });
}

@immutable
class JoinLeagueData {
  final JoinLeagueLeagueMembershipUpsert leagueMembership_upsert;
  JoinLeagueData.fromJson(dynamic json):
  
  leagueMembership_upsert = JoinLeagueLeagueMembershipUpsert.fromJson(json['leagueMembership_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinLeagueData otherTyped = other as JoinLeagueData;
    return leagueMembership_upsert == otherTyped.leagueMembership_upsert;
    
  }
  @override
  int get hashCode => leagueMembership_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMembership_upsert'] = leagueMembership_upsert.toJson();
    return json;
  }

  JoinLeagueData({
    required this.leagueMembership_upsert,
  });
}

@immutable
class JoinLeagueVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  JoinLeagueVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinLeagueVariables otherTyped = other as JoinLeagueVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  JoinLeagueVariables({
    required this.leagueId,
  });
}

