part of 'generated.dart';

class GetPendingDuelInvitesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetPendingDuelInvitesVariablesBuilder(this._dataConnect, );
  Deserializer<GetPendingDuelInvitesData> dataDeserializer = (dynamic json)  => GetPendingDuelInvitesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetPendingDuelInvitesData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetPendingDuelInvitesData, void> ref() {
    
    return _dataConnect.query("GetPendingDuelInvites", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetPendingDuelInvitesLeagues {
  final String id;
  final String name;
  final String? avatarKey;
  final GetPendingDuelInvitesLeaguesLeagueRules? leagueRules;
  final GetPendingDuelInvitesLeaguesCreator? creator;
  GetPendingDuelInvitesLeagues.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  leagueRules = json['leagueRules'] == null ? null : GetPendingDuelInvitesLeaguesLeagueRules.fromJson(json['leagueRules']),
  creator = json['creator'] == null ? null : GetPendingDuelInvitesLeaguesCreator.fromJson(json['creator']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetPendingDuelInvitesLeagues otherTyped = other as GetPendingDuelInvitesLeagues;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    avatarKey == otherTyped.avatarKey && 
    leagueRules == otherTyped.leagueRules && 
    creator == otherTyped.creator;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, avatarKey.hashCode, leagueRules.hashCode, creator.hashCode]);
  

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
    return json;
  }

  GetPendingDuelInvitesLeagues({
    required this.id,
    required this.name,
    this.avatarKey,
    this.leagueRules,
    this.creator,
  });
}

@immutable
class GetPendingDuelInvitesLeaguesLeagueRules {
  final String id;
  final String? matchday;
  final GetPendingDuelInvitesLeaguesLeagueRulesCompetition? competition;
  GetPendingDuelInvitesLeaguesLeagueRules.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  competition = json['competition'] == null ? null : GetPendingDuelInvitesLeaguesLeagueRulesCompetition.fromJson(json['competition']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetPendingDuelInvitesLeaguesLeagueRules otherTyped = other as GetPendingDuelInvitesLeaguesLeagueRules;
    return id == otherTyped.id && 
    matchday == otherTyped.matchday && 
    competition == otherTyped.competition;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, matchday.hashCode, competition.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (matchday != null) {
      json['matchday'] = nativeToJson<String?>(matchday);
    }
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    return json;
  }

  GetPendingDuelInvitesLeaguesLeagueRules({
    required this.id,
    this.matchday,
    this.competition,
  });
}

@immutable
class GetPendingDuelInvitesLeaguesLeagueRulesCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  GetPendingDuelInvitesLeaguesLeagueRulesCompetition.fromJson(dynamic json):
  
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

    final GetPendingDuelInvitesLeaguesLeagueRulesCompetition otherTyped = other as GetPendingDuelInvitesLeaguesLeagueRulesCompetition;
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

  GetPendingDuelInvitesLeaguesLeagueRulesCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class GetPendingDuelInvitesLeaguesCreator {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetPendingDuelInvitesLeaguesCreator.fromJson(dynamic json):
  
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

    final GetPendingDuelInvitesLeaguesCreator otherTyped = other as GetPendingDuelInvitesLeaguesCreator;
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

  GetPendingDuelInvitesLeaguesCreator({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetPendingDuelInvitesData {
  final List<GetPendingDuelInvitesLeagues> leagues;
  GetPendingDuelInvitesData.fromJson(dynamic json):
  
  leagues = (json['leagues'] as List<dynamic>)
        .map((e) => GetPendingDuelInvitesLeagues.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetPendingDuelInvitesData otherTyped = other as GetPendingDuelInvitesData;
    return leagues == otherTyped.leagues;
    
  }
  @override
  int get hashCode => leagues.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagues'] = leagues.map((e) => e.toJson()).toList();
    return json;
  }

  GetPendingDuelInvitesData({
    required this.leagues,
  });
}

