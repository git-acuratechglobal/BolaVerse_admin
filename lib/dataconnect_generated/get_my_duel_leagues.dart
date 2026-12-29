part of 'generated.dart';

class GetMyDuelLeaguesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyDuelLeaguesVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyDuelLeaguesData> dataDeserializer = (dynamic json)  => GetMyDuelLeaguesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyDuelLeaguesData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMyDuelLeaguesData, void> ref() {
    
    return _dataConnect.query("GetMyDuelLeagues", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyDuelLeaguesLeagues {
  final String id;
  final String name;
  final String? avatarKey;
  final GetMyDuelLeaguesLeaguesLeagueRules? leagueRules;
  final GetMyDuelLeaguesLeaguesCreator? creator;
  final List<GetMyDuelLeaguesLeaguesLeagueResultsOnLeague> leagueResults_on_league;
  GetMyDuelLeaguesLeagues.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  leagueRules = json['leagueRules'] == null ? null : GetMyDuelLeaguesLeaguesLeagueRules.fromJson(json['leagueRules']),
  creator = json['creator'] == null ? null : GetMyDuelLeaguesLeaguesCreator.fromJson(json['creator']),
  leagueResults_on_league = (json['leagueResults_on_league'] as List<dynamic>)
        .map((e) => GetMyDuelLeaguesLeaguesLeagueResultsOnLeague.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesLeagues otherTyped = other as GetMyDuelLeaguesLeagues;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    avatarKey == otherTyped.avatarKey && 
    leagueRules == otherTyped.leagueRules && 
    creator == otherTyped.creator && 
    leagueResults_on_league == otherTyped.leagueResults_on_league;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, avatarKey.hashCode, leagueRules.hashCode, creator.hashCode, leagueResults_on_league.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (avatarKey != null) {
      json['avatarKey'] = nativeToJson<String?>(avatarKey);
    }
    if (leagueRules != null) {
      json['leagueRules'] = leagueRules!.toJson();
    }
    if (creator != null) {
      json['creator'] = creator!.toJson();
    }
    json['leagueResults_on_league'] = leagueResults_on_league.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyDuelLeaguesLeagues({
    required this.id,
    required this.name,
    this.avatarKey,
    this.leagueRules,
    this.creator,
    required this.leagueResults_on_league,
  });
}

@immutable
class GetMyDuelLeaguesLeaguesLeagueRules {
  final String id;
  final String? matchday;
  final String? status;
  final GetMyDuelLeaguesLeaguesLeagueRulesCompetition? competition;
  final GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent? duelOpponent;
  GetMyDuelLeaguesLeaguesLeagueRules.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  status = json['status'] == null ? null : nativeFromJson<String>(json['status']),
  competition = json['competition'] == null ? null : GetMyDuelLeaguesLeaguesLeagueRulesCompetition.fromJson(json['competition']),
  duelOpponent = json['duelOpponent'] == null ? null : GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent.fromJson(json['duelOpponent']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesLeaguesLeagueRules otherTyped = other as GetMyDuelLeaguesLeaguesLeagueRules;
    return id == otherTyped.id && 
    matchday == otherTyped.matchday && 
    status == otherTyped.status && 
    competition == otherTyped.competition && 
    duelOpponent == otherTyped.duelOpponent;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, matchday.hashCode, status.hashCode, competition.hashCode, duelOpponent.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (matchday != null) {
      json['matchday'] = nativeToJson<String?>(matchday);
    }
    if (status != null) {
      json['status'] = nativeToJson<String?>(status);
    }
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    if (duelOpponent != null) {
      json['duelOpponent'] = duelOpponent!.toJson();
    }
    return json;
  }

  GetMyDuelLeaguesLeaguesLeagueRules({
    required this.id,
    this.matchday,
    this.status,
    this.competition,
    this.duelOpponent,
  });
}

@immutable
class GetMyDuelLeaguesLeaguesLeagueRulesCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  GetMyDuelLeaguesLeaguesLeagueRulesCompetition.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  country = nativeFromJson<String>(json['country']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesLeaguesLeagueRulesCompetition otherTyped = other as GetMyDuelLeaguesLeaguesLeagueRulesCompetition;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    country == otherTyped.country && 
    logoUrl == otherTyped.logoUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, country.hashCode, logoUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['country'] = nativeToJson<String>(country);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    return json;
  }

  GetMyDuelLeaguesLeaguesLeagueRulesCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent otherTyped = other as GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (profilePictureUrl != null) {
      json['profilePictureUrl'] = nativeToJson<String?>(profilePictureUrl);
    }
    return json;
  }

  GetMyDuelLeaguesLeaguesLeagueRulesDuelOpponent({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetMyDuelLeaguesLeaguesCreator {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetMyDuelLeaguesLeaguesCreator.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesLeaguesCreator otherTyped = other as GetMyDuelLeaguesLeaguesCreator;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (profilePictureUrl != null) {
      json['profilePictureUrl'] = nativeToJson<String?>(profilePictureUrl);
    }
    return json;
  }

  GetMyDuelLeaguesLeaguesCreator({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetMyDuelLeaguesLeaguesLeagueResultsOnLeague {
  final int points;
  final bool? isWinner;
  final String userUid;
  GetMyDuelLeaguesLeaguesLeagueResultsOnLeague.fromJson(dynamic json):
  
  points = nativeFromJson<int>(json['points']),
  isWinner = json['isWinner'] == null ? null : nativeFromJson<bool>(json['isWinner']),
  userUid = nativeFromJson<String>(json['userUid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesLeaguesLeagueResultsOnLeague otherTyped = other as GetMyDuelLeaguesLeaguesLeagueResultsOnLeague;
    return points == otherTyped.points && 
    isWinner == otherTyped.isWinner && 
    userUid == otherTyped.userUid;
    
  }
  @override
  int get hashCode => Object.hashAll([points.hashCode, isWinner.hashCode, userUid.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['points'] = nativeToJson<int>(points);
    if (isWinner != null) {
      json['isWinner'] = nativeToJson<bool?>(isWinner);
    }
    json['userUid'] = nativeToJson<String>(userUid);
    return json;
  }

  GetMyDuelLeaguesLeaguesLeagueResultsOnLeague({
    required this.points,
    this.isWinner,
    required this.userUid,
  });
}

@immutable
class GetMyDuelLeaguesData {
  final List<GetMyDuelLeaguesLeagues> leagues;
  GetMyDuelLeaguesData.fromJson(dynamic json):
  
  leagues = (json['leagues'] as List<dynamic>)
        .map((e) => GetMyDuelLeaguesLeagues.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyDuelLeaguesData otherTyped = other as GetMyDuelLeaguesData;
    return leagues == otherTyped.leagues;
    
  }
  @override
  int get hashCode => leagues.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagues'] = leagues.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyDuelLeaguesData({
    required this.leagues,
  });
}

