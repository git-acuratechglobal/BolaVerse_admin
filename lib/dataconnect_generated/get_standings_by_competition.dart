part of 'generated.dart';

class GetStandingsByCompetitionVariablesBuilder {
  String competitionId;

  final FirebaseDataConnect _dataConnect;
  GetStandingsByCompetitionVariablesBuilder(this._dataConnect, {required  this.competitionId,});
  Deserializer<GetStandingsByCompetitionData> dataDeserializer = (dynamic json)  => GetStandingsByCompetitionData.fromJson(jsonDecode(json));
  Serializer<GetStandingsByCompetitionVariables> varsSerializer = (GetStandingsByCompetitionVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetStandingsByCompetitionData, GetStandingsByCompetitionVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetStandingsByCompetitionData, GetStandingsByCompetitionVariables> ref() {
    GetStandingsByCompetitionVariables vars= GetStandingsByCompetitionVariables(competitionId: competitionId,);
    return _dataConnect.query("GetStandingsByCompetition", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetStandingsByCompetitionStandings {
  final int rank;
  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int goalsFor;
  final int goalsAgainst;
  final int goalDiff;
  final int points;
  final String? group;
  final GetStandingsByCompetitionStandingsTeam team;
  GetStandingsByCompetitionStandings.fromJson(dynamic json):
  
  rank = nativeFromJson<int>(json['rank']),
  played = nativeFromJson<int>(json['played']),
  won = nativeFromJson<int>(json['won']),
  drawn = nativeFromJson<int>(json['drawn']),
  lost = nativeFromJson<int>(json['lost']),
  goalsFor = nativeFromJson<int>(json['goalsFor']),
  goalsAgainst = nativeFromJson<int>(json['goalsAgainst']),
  goalDiff = nativeFromJson<int>(json['goalDiff']),
  points = nativeFromJson<int>(json['points']),
  group = json['group'] == null ? null : nativeFromJson<String>(json['group']),
  team = GetStandingsByCompetitionStandingsTeam.fromJson(json['team']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetStandingsByCompetitionStandings otherTyped = other as GetStandingsByCompetitionStandings;
    return rank == otherTyped.rank && 
    played == otherTyped.played && 
    won == otherTyped.won && 
    drawn == otherTyped.drawn && 
    lost == otherTyped.lost && 
    goalsFor == otherTyped.goalsFor && 
    goalsAgainst == otherTyped.goalsAgainst && 
    goalDiff == otherTyped.goalDiff && 
    points == otherTyped.points && 
    group == otherTyped.group && 
    team == otherTyped.team;
    
  }
  @override
  int get hashCode => Object.hashAll([rank.hashCode, played.hashCode, won.hashCode, drawn.hashCode, lost.hashCode, goalsFor.hashCode, goalsAgainst.hashCode, goalDiff.hashCode, points.hashCode, group.hashCode, team.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['rank'] = nativeToJson<int>(rank);
    json['played'] = nativeToJson<int>(played);
    json['won'] = nativeToJson<int>(won);
    json['drawn'] = nativeToJson<int>(drawn);
    json['lost'] = nativeToJson<int>(lost);
    json['goalsFor'] = nativeToJson<int>(goalsFor);
    json['goalsAgainst'] = nativeToJson<int>(goalsAgainst);
    json['goalDiff'] = nativeToJson<int>(goalDiff);
    json['points'] = nativeToJson<int>(points);
    if (group != null) {
      json['group'] = nativeToJson<String?>(group);
    }
    json['team'] = team.toJson();
    return json;
  }

  GetStandingsByCompetitionStandings({
    required this.rank,
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.goalDiff,
    required this.points,
    this.group,
    required this.team,
  });
}

@immutable
class GetStandingsByCompetitionStandingsTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  final String? nationality;
  GetStandingsByCompetitionStandingsTeam.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  shortName = json['shortName'] == null ? null : nativeFromJson<String>(json['shortName']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  flagUrl = json['flagUrl'] == null ? null : nativeFromJson<String>(json['flagUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetStandingsByCompetitionStandingsTeam otherTyped = other as GetStandingsByCompetitionStandingsTeam;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    shortName == otherTyped.shortName && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl && 
    nationality == otherTyped.nationality;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, shortName.hashCode, logoUrl.hashCode, flagUrl.hashCode, nationality.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (shortName != null) {
      json['shortName'] = nativeToJson<String?>(shortName);
    }
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    if (nationality != null) {
      json['nationality'] = nativeToJson<String?>(nationality);
    }
    return json;
  }

  GetStandingsByCompetitionStandingsTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
    this.nationality,
  });
}

@immutable
class GetStandingsByCompetitionData {
  final List<GetStandingsByCompetitionStandings> standings;
  GetStandingsByCompetitionData.fromJson(dynamic json):
  
  standings = (json['standings'] as List<dynamic>)
        .map((e) => GetStandingsByCompetitionStandings.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetStandingsByCompetitionData otherTyped = other as GetStandingsByCompetitionData;
    return standings == otherTyped.standings;
    
  }
  @override
  int get hashCode => standings.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['standings'] = standings.map((e) => e.toJson()).toList();
    return json;
  }

  GetStandingsByCompetitionData({
    required this.standings,
  });
}

@immutable
class GetStandingsByCompetitionVariables {
  final String competitionId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetStandingsByCompetitionVariables.fromJson(Map<String, dynamic> json):
  
  competitionId = nativeFromJson<String>(json['competitionId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetStandingsByCompetitionVariables otherTyped = other as GetStandingsByCompetitionVariables;
    return competitionId == otherTyped.competitionId;
    
  }
  @override
  int get hashCode => competitionId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitionId'] = nativeToJson<String>(competitionId);
    return json;
  }

  GetStandingsByCompetitionVariables({
    required this.competitionId,
  });
}

