part of 'generated.dart';

class GetChallengeLeagueForCompetitionVariablesBuilder {
  String competitionId;
  String type;

  final FirebaseDataConnect _dataConnect;
  GetChallengeLeagueForCompetitionVariablesBuilder(this._dataConnect, {required  this.competitionId,required  this.type,});
  Deserializer<GetChallengeLeagueForCompetitionData> dataDeserializer = (dynamic json)  => GetChallengeLeagueForCompetitionData.fromJson(jsonDecode(json));
  Serializer<GetChallengeLeagueForCompetitionVariables> varsSerializer = (GetChallengeLeagueForCompetitionVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetChallengeLeagueForCompetitionData, GetChallengeLeagueForCompetitionVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetChallengeLeagueForCompetitionData, GetChallengeLeagueForCompetitionVariables> ref() {
    GetChallengeLeagueForCompetitionVariables vars= GetChallengeLeagueForCompetitionVariables(competitionId: competitionId,type: type,);
    return _dataConnect.query("GetChallengeLeagueForCompetition", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetChallengeLeagueForCompetitionLeagues {
  final String id;
  final String name;
  final List<GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership> myChallengeMembership;
  GetChallengeLeagueForCompetitionLeagues.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  myChallengeMembership = (json['myChallengeMembership'] as List<dynamic>)
        .map((e) => GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueForCompetitionLeagues otherTyped = other as GetChallengeLeagueForCompetitionLeagues;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    myChallengeMembership == otherTyped.myChallengeMembership;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, myChallengeMembership.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['myChallengeMembership'] = myChallengeMembership.map((e) => e.toJson()).toList();
    return json;
  }

  GetChallengeLeagueForCompetitionLeagues({
    required this.id,
    required this.name,
    required this.myChallengeMembership,
  });
}

@immutable
class GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership {
  final int count_;
  GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership otherTyped = other as GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetChallengeLeagueForCompetitionLeaguesMyChallengeMembership({
    required this.count_,
  });
}

@immutable
class GetChallengeLeagueForCompetitionData {
  final List<GetChallengeLeagueForCompetitionLeagues> leagues;
  GetChallengeLeagueForCompetitionData.fromJson(dynamic json):
  
  leagues = (json['leagues'] as List<dynamic>)
        .map((e) => GetChallengeLeagueForCompetitionLeagues.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueForCompetitionData otherTyped = other as GetChallengeLeagueForCompetitionData;
    return leagues == otherTyped.leagues;
    
  }
  @override
  int get hashCode => leagues.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagues'] = leagues.map((e) => e.toJson()).toList();
    return json;
  }

  GetChallengeLeagueForCompetitionData({
    required this.leagues,
  });
}

@immutable
class GetChallengeLeagueForCompetitionVariables {
  final String competitionId;
  final String type;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetChallengeLeagueForCompetitionVariables.fromJson(Map<String, dynamic> json):
  
  competitionId = nativeFromJson<String>(json['competitionId']),
  type = nativeFromJson<String>(json['type']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueForCompetitionVariables otherTyped = other as GetChallengeLeagueForCompetitionVariables;
    return competitionId == otherTyped.competitionId && 
    type == otherTyped.type;
    
  }
  @override
  int get hashCode => Object.hashAll([competitionId.hashCode, type.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitionId'] = nativeToJson<String>(competitionId);
    json['type'] = nativeToJson<String>(type);
    return json;
  }

  GetChallengeLeagueForCompetitionVariables({
    required this.competitionId,
    required this.type,
  });
}

