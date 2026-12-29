part of 'generated.dart';

class JoinChallengeLeagueVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  JoinChallengeLeagueVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<JoinChallengeLeagueData> dataDeserializer = (dynamic json)  => JoinChallengeLeagueData.fromJson(jsonDecode(json));
  Serializer<JoinChallengeLeagueVariables> varsSerializer = (JoinChallengeLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<JoinChallengeLeagueData, JoinChallengeLeagueVariables>> execute() {
    return ref().execute();
  }

  MutationRef<JoinChallengeLeagueData, JoinChallengeLeagueVariables> ref() {
    JoinChallengeLeagueVariables vars= JoinChallengeLeagueVariables(leagueId: leagueId,);
    return _dataConnect.mutation("JoinChallengeLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class JoinChallengeLeagueLeagueMembershipUpsert {
  final String userUid;
  final String leagueId;
  JoinChallengeLeagueLeagueMembershipUpsert.fromJson(dynamic json):
  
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

    final JoinChallengeLeagueLeagueMembershipUpsert otherTyped = other as JoinChallengeLeagueLeagueMembershipUpsert;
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

  JoinChallengeLeagueLeagueMembershipUpsert({
    required this.userUid,
    required this.leagueId,
  });
}

@immutable
class JoinChallengeLeagueLeagueResultUpsert {
  final String userUid;
  final String leagueId;
  JoinChallengeLeagueLeagueResultUpsert.fromJson(dynamic json):
  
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

    final JoinChallengeLeagueLeagueResultUpsert otherTyped = other as JoinChallengeLeagueLeagueResultUpsert;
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

  JoinChallengeLeagueLeagueResultUpsert({
    required this.userUid,
    required this.leagueId,
  });
}

@immutable
class JoinChallengeLeagueData {
  final JoinChallengeLeagueLeagueMembershipUpsert leagueMembership_upsert;
  final JoinChallengeLeagueLeagueResultUpsert leagueResult_upsert;
  JoinChallengeLeagueData.fromJson(dynamic json):
  
  leagueMembership_upsert = JoinChallengeLeagueLeagueMembershipUpsert.fromJson(json['leagueMembership_upsert']),
  leagueResult_upsert = JoinChallengeLeagueLeagueResultUpsert.fromJson(json['leagueResult_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinChallengeLeagueData otherTyped = other as JoinChallengeLeagueData;
    return leagueMembership_upsert == otherTyped.leagueMembership_upsert && 
    leagueResult_upsert == otherTyped.leagueResult_upsert;
    
  }
  @override
  int get hashCode => Object.hashAll([leagueMembership_upsert.hashCode, leagueResult_upsert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMembership_upsert'] = leagueMembership_upsert.toJson();
    json['leagueResult_upsert'] = leagueResult_upsert.toJson();
    return json;
  }

  JoinChallengeLeagueData({
    required this.leagueMembership_upsert,
    required this.leagueResult_upsert,
  });
}

@immutable
class JoinChallengeLeagueVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  JoinChallengeLeagueVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinChallengeLeagueVariables otherTyped = other as JoinChallengeLeagueVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  JoinChallengeLeagueVariables({
    required this.leagueId,
  });
}

