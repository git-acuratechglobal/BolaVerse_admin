part of 'generated.dart';

class ListPublicLeaguesVariablesBuilder {
  Optional<int> _limit = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;
  ListPublicLeaguesVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  ListPublicLeaguesVariablesBuilder(this._dataConnect, );
  Deserializer<ListPublicLeaguesData> dataDeserializer = (dynamic json)  => ListPublicLeaguesData.fromJson(jsonDecode(json));
  Serializer<ListPublicLeaguesVariables> varsSerializer = (ListPublicLeaguesVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListPublicLeaguesData, ListPublicLeaguesVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListPublicLeaguesData, ListPublicLeaguesVariables> ref() {
    ListPublicLeaguesVariables vars= ListPublicLeaguesVariables(limit: _limit,);
    return _dataConnect.query("ListPublicLeagues", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListPublicLeaguesLeagues {
  final String id;
  final String name;
  final bool isPublic;
  final bool isGlobal;
  final String? joinCode;
  final int? maxMembers;
  final String? avatarKey;
  final String? description;
  final List<ListPublicLeaguesLeaguesLeagueMembershipsOnLeague> leagueMemberships_on_league;
  final ListPublicLeaguesLeaguesCompetition? competition;
  final ListPublicLeaguesLeaguesCreator? creator;
  ListPublicLeaguesLeagues.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  isGlobal = nativeFromJson<bool>(json['isGlobal']),
  joinCode = json['joinCode'] == null ? null : nativeFromJson<String>(json['joinCode']),
  maxMembers = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  leagueMemberships_on_league = (json['leagueMemberships_on_league'] as List<dynamic>)
        .map((e) => ListPublicLeaguesLeaguesLeagueMembershipsOnLeague.fromJson(e))
        .toList(),
  competition = json['competition'] == null ? null : ListPublicLeaguesLeaguesCompetition.fromJson(json['competition']),
  creator = json['creator'] == null ? null : ListPublicLeaguesLeaguesCreator.fromJson(json['creator']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicLeaguesLeagues otherTyped = other as ListPublicLeaguesLeagues;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    isPublic == otherTyped.isPublic && 
    isGlobal == otherTyped.isGlobal && 
    joinCode == otherTyped.joinCode && 
    maxMembers == otherTyped.maxMembers && 
    avatarKey == otherTyped.avatarKey && 
    description == otherTyped.description && 
    leagueMemberships_on_league == otherTyped.leagueMemberships_on_league && 
    competition == otherTyped.competition && 
    creator == otherTyped.creator;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, isPublic.hashCode, isGlobal.hashCode, joinCode.hashCode, maxMembers.hashCode, avatarKey.hashCode, description.hashCode, leagueMemberships_on_league.hashCode, competition.hashCode, creator.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['isPublic'] = nativeToJson<bool>(isPublic);
    json['isGlobal'] = nativeToJson<bool>(isGlobal);
    if (joinCode != null) {
      json['joinCode'] = nativeToJson<String?>(joinCode);
    }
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

  ListPublicLeaguesLeagues({
    required this.id,
    required this.name,
    required this.isPublic,
    required this.isGlobal,
    this.joinCode,
    this.maxMembers,
    this.avatarKey,
    this.description,
    required this.leagueMemberships_on_league,
    this.competition,
    this.creator,
  });
}

@immutable
class ListPublicLeaguesLeaguesLeagueMembershipsOnLeague {
  final int count_;
  ListPublicLeaguesLeaguesLeagueMembershipsOnLeague.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicLeaguesLeaguesLeagueMembershipsOnLeague otherTyped = other as ListPublicLeaguesLeaguesLeagueMembershipsOnLeague;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  ListPublicLeaguesLeaguesLeagueMembershipsOnLeague({
    required this.count_,
  });
}

@immutable
class ListPublicLeaguesLeaguesCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  ListPublicLeaguesLeaguesCompetition.fromJson(dynamic json):
  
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

    final ListPublicLeaguesLeaguesCompetition otherTyped = other as ListPublicLeaguesLeaguesCompetition;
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

  ListPublicLeaguesLeaguesCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class ListPublicLeaguesLeaguesCreator {
  final String uid;
  final String username;
  final String? displayName;
  ListPublicLeaguesLeaguesCreator.fromJson(dynamic json):
  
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

    final ListPublicLeaguesLeaguesCreator otherTyped = other as ListPublicLeaguesLeaguesCreator;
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

  ListPublicLeaguesLeaguesCreator({
    required this.uid,
    required this.username,
    this.displayName,
  });
}

@immutable
class ListPublicLeaguesData {
  final List<ListPublicLeaguesLeagues> leagues;
  ListPublicLeaguesData.fromJson(dynamic json):
  
  leagues = (json['leagues'] as List<dynamic>)
        .map((e) => ListPublicLeaguesLeagues.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicLeaguesData otherTyped = other as ListPublicLeaguesData;
    return leagues == otherTyped.leagues;
    
  }
  @override
  int get hashCode => leagues.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagues'] = leagues.map((e) => e.toJson()).toList();
    return json;
  }

  ListPublicLeaguesData({
    required this.leagues,
  });
}

@immutable
class ListPublicLeaguesVariables {
  late final Optional<int>limit;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListPublicLeaguesVariables.fromJson(Map<String, dynamic> json) {
  
  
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

    final ListPublicLeaguesVariables otherTyped = other as ListPublicLeaguesVariables;
    return limit == otherTyped.limit;
    
  }
  @override
  int get hashCode => limit.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(limit.state == OptionalState.set) {
      json['limit'] = limit.toJson();
    }
    return json;
  }

  ListPublicLeaguesVariables({
    required this.limit,
  });
}

