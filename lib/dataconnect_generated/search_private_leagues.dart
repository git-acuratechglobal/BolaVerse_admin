part of 'generated.dart';

class SearchPrivateLeaguesVariablesBuilder {
  String term;
  Optional<int> _limit = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  SearchPrivateLeaguesVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  SearchPrivateLeaguesVariablesBuilder(this._dataConnect, {required  this.term,});
  Deserializer<SearchPrivateLeaguesData> dataDeserializer = (dynamic json)  => SearchPrivateLeaguesData.fromJson(jsonDecode(json));
  Serializer<SearchPrivateLeaguesVariables> varsSerializer = (SearchPrivateLeaguesVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<SearchPrivateLeaguesData, SearchPrivateLeaguesVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<SearchPrivateLeaguesData, SearchPrivateLeaguesVariables> ref() {
    SearchPrivateLeaguesVariables vars= SearchPrivateLeaguesVariables(term: term,limit: _limit,);
    return _dataConnect.query("SearchPrivateLeagues", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SearchPrivateLeaguesLeagues {
  final String id;
  final String name;
  final bool isPublic;
  final bool isGlobal;
  final int? maxMembers;
  final String? avatarKey;
  final String? description;
  final List<SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague> leagueMemberships_on_league;
  final SearchPrivateLeaguesLeaguesCompetition? competition;
  final SearchPrivateLeaguesLeaguesCreator? creator;
  SearchPrivateLeaguesLeagues.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  isGlobal = nativeFromJson<bool>(json['isGlobal']),
  maxMembers = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  leagueMemberships_on_league = (json['leagueMemberships_on_league'] as List<dynamic>)
        .map((e) => SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague.fromJson(e))
        .toList(),
  competition = json['competition'] == null ? null : SearchPrivateLeaguesLeaguesCompetition.fromJson(json['competition']),
  creator = json['creator'] == null ? null : SearchPrivateLeaguesLeaguesCreator.fromJson(json['creator']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchPrivateLeaguesLeagues otherTyped = other as SearchPrivateLeaguesLeagues;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    isPublic == otherTyped.isPublic && 
    isGlobal == otherTyped.isGlobal && 
    maxMembers == otherTyped.maxMembers && 
    avatarKey == otherTyped.avatarKey && 
    description == otherTyped.description && 
    leagueMemberships_on_league == otherTyped.leagueMemberships_on_league && 
    competition == otherTyped.competition && 
    creator == otherTyped.creator;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, isPublic.hashCode, isGlobal.hashCode, maxMembers.hashCode, avatarKey.hashCode, description.hashCode, leagueMemberships_on_league.hashCode, competition.hashCode, creator.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['isPublic'] = nativeToJson<bool>(isPublic);
    json['isGlobal'] = nativeToJson<bool>(isGlobal);
    if (maxMembers != null) {
      json['maxMembers'] = nativeToJson<int?>(maxMembers);
    }
    if (avatarKey != null) {
      json['avatarKey'] = nativeToJson<String?>(avatarKey);
    }
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    json['leagueMemberships_on_league'] = leagueMemberships_on_league.map((e) => e.toJson()).toList();
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    if (creator != null) {
      json['creator'] = creator!.toJson();
    }
    return json;
  }

  SearchPrivateLeaguesLeagues({
    required this.id,
    required this.name,
    required this.isPublic,
    required this.isGlobal,
    this.maxMembers,
    this.avatarKey,
    this.description,
    required this.leagueMemberships_on_league,
    this.competition,
    this.creator,
  });
}

@immutable
class SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague {
  final int count_;
  SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague otherTyped = other as SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  SearchPrivateLeaguesLeaguesLeagueMembershipsOnLeague({
    required this.count_,
  });
}

@immutable
class SearchPrivateLeaguesLeaguesCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  SearchPrivateLeaguesLeaguesCompetition.fromJson(dynamic json):
  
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

    final SearchPrivateLeaguesLeaguesCompetition otherTyped = other as SearchPrivateLeaguesLeaguesCompetition;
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

  SearchPrivateLeaguesLeaguesCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class SearchPrivateLeaguesLeaguesCreator {
  final String uid;
  final String username;
  final String? displayName;
  SearchPrivateLeaguesLeaguesCreator.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchPrivateLeaguesLeaguesCreator otherTyped = other as SearchPrivateLeaguesLeaguesCreator;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    return json;
  }

  SearchPrivateLeaguesLeaguesCreator({
    required this.uid,
    required this.username,
    this.displayName,
  });
}

@immutable
class SearchPrivateLeaguesData {
  final List<SearchPrivateLeaguesLeagues> leagues;
  SearchPrivateLeaguesData.fromJson(dynamic json):
  
  leagues = (json['leagues'] as List<dynamic>)
        .map((e) => SearchPrivateLeaguesLeagues.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchPrivateLeaguesData otherTyped = other as SearchPrivateLeaguesData;
    return leagues == otherTyped.leagues;
    
  }
  @override
  int get hashCode => leagues.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagues'] = leagues.map((e) => e.toJson()).toList();
    return json;
  }

  SearchPrivateLeaguesData({
    required this.leagues,
  });
}

@immutable
class SearchPrivateLeaguesVariables {
  final String term;
  late final Optional<int>limit;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SearchPrivateLeaguesVariables.fromJson(Map<String, dynamic> json):
  
  term = nativeFromJson<String>(json['term']) {
  
  
  
    limit = Optional.optional(nativeFromJson, nativeToJson);
    limit.value = json['limit'] == null ? null : nativeFromJson<int>(json['limit']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchPrivateLeaguesVariables otherTyped = other as SearchPrivateLeaguesVariables;
    return term == otherTyped.term && 
    limit == otherTyped.limit;
    
  }
  @override
  int get hashCode => Object.hashAll([term.hashCode, limit.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['term'] = nativeToJson<String>(term);
    if(limit.state == OptionalState.set) {
      json['limit'] = limit.toJson();
    }
    return json;
  }

  SearchPrivateLeaguesVariables({
    required this.term,
    required this.limit,
  });
}

