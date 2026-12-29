part of 'generated.dart';

class GetSentDuelInvitesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetSentDuelInvitesVariablesBuilder(this._dataConnect, );
  Deserializer<GetSentDuelInvitesData> dataDeserializer = (dynamic json)  => GetSentDuelInvitesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetSentDuelInvitesData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetSentDuelInvitesData, void> ref() {
    
    return _dataConnect.query("GetSentDuelInvites", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetSentDuelInvitesLeagues {
  final String id;
  final String name;
  final String? avatarKey;
  final GetSentDuelInvitesLeaguesLeagueRules? leagueRules;
  GetSentDuelInvitesLeagues.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  leagueRules = json['leagueRules'] == null ? null : GetSentDuelInvitesLeaguesLeagueRules.fromJson(json['leagueRules']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetSentDuelInvitesLeagues otherTyped = other as GetSentDuelInvitesLeagues;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    avatarKey == otherTyped.avatarKey && 
    leagueRules == otherTyped.leagueRules;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, avatarKey.hashCode, leagueRules.hashCode]);
  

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
    return json;
  }

  GetSentDuelInvitesLeagues({
    required this.id,
    required this.name,
    this.avatarKey,
    this.leagueRules,
  });
}

@immutable
class GetSentDuelInvitesLeaguesLeagueRules {
  final String id;
  final String? matchday;
  final String? status;
  final GetSentDuelInvitesLeaguesLeagueRulesCompetition? competition;
  final GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent? duelOpponent;
  GetSentDuelInvitesLeaguesLeagueRules.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  status = json['status'] == null ? null : nativeFromJson<String>(json['status']),
  competition = json['competition'] == null ? null : GetSentDuelInvitesLeaguesLeagueRulesCompetition.fromJson(json['competition']),
  duelOpponent = json['duelOpponent'] == null ? null : GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent.fromJson(json['duelOpponent']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetSentDuelInvitesLeaguesLeagueRules otherTyped = other as GetSentDuelInvitesLeaguesLeagueRules;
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

  GetSentDuelInvitesLeaguesLeagueRules({
    required this.id,
    this.matchday,
    this.status,
    this.competition,
    this.duelOpponent,
  });
}

@immutable
class GetSentDuelInvitesLeaguesLeagueRulesCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  GetSentDuelInvitesLeaguesLeagueRulesCompetition.fromJson(dynamic json):
  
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

    final GetSentDuelInvitesLeaguesLeagueRulesCompetition otherTyped = other as GetSentDuelInvitesLeaguesLeagueRulesCompetition;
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

  GetSentDuelInvitesLeaguesLeagueRulesCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent.fromJson(dynamic json):
  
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

    final GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent otherTyped = other as GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent;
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

  GetSentDuelInvitesLeaguesLeagueRulesDuelOpponent({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetSentDuelInvitesData {
  final List<GetSentDuelInvitesLeagues> leagues;
  GetSentDuelInvitesData.fromJson(dynamic json):
  
  leagues = (json['leagues'] as List<dynamic>)
        .map((e) => GetSentDuelInvitesLeagues.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetSentDuelInvitesData otherTyped = other as GetSentDuelInvitesData;
    return leagues == otherTyped.leagues;
    
  }
  @override
  int get hashCode => leagues.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagues'] = leagues.map((e) => e.toJson()).toList();
    return json;
  }

  GetSentDuelInvitesData({
    required this.leagues,
  });
}

