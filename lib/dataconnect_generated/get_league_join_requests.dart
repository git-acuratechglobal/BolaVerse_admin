part of 'generated.dart';

class GetLeagueJoinRequestsVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  GetLeagueJoinRequestsVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<GetLeagueJoinRequestsData> dataDeserializer = (dynamic json)  => GetLeagueJoinRequestsData.fromJson(jsonDecode(json));
  Serializer<GetLeagueJoinRequestsVariables> varsSerializer = (GetLeagueJoinRequestsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueJoinRequestsData, GetLeagueJoinRequestsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueJoinRequestsData, GetLeagueJoinRequestsVariables> ref() {
    GetLeagueJoinRequestsVariables vars= GetLeagueJoinRequestsVariables(leagueId: leagueId,);
    return _dataConnect.query("GetLeagueJoinRequests", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueJoinRequestsLeagueJoinRequests {
  final String id;
  final Timestamp createdAt;
  final GetLeagueJoinRequestsLeagueJoinRequestsUser user;
  GetLeagueJoinRequestsLeagueJoinRequests.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  user = GetLeagueJoinRequestsLeagueJoinRequestsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueJoinRequestsLeagueJoinRequests otherTyped = other as GetLeagueJoinRequestsLeagueJoinRequests;
    return id == otherTyped.id && 
    createdAt == otherTyped.createdAt && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, createdAt.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['createdAt'] = createdAt.toJson();
    json['user'] = user.toJson();
    return json;
  }

  GetLeagueJoinRequestsLeagueJoinRequests({
    required this.id,
    required this.createdAt,
    required this.user,
  });
}

@immutable
class GetLeagueJoinRequestsLeagueJoinRequestsUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final String? nationality;
  GetLeagueJoinRequestsLeagueJoinRequestsUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueJoinRequestsLeagueJoinRequestsUser otherTyped = other as GetLeagueJoinRequestsLeagueJoinRequestsUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    nationality == otherTyped.nationality;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, nationality.hashCode]);
  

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
    if (nationality != null) {
      json['nationality'] = nativeToJson<String?>(nationality);
    }
    return json;
  }

  GetLeagueJoinRequestsLeagueJoinRequestsUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    this.nationality,
  });
}

@immutable
class GetLeagueJoinRequestsData {
  final List<GetLeagueJoinRequestsLeagueJoinRequests> leagueJoinRequests;
  GetLeagueJoinRequestsData.fromJson(dynamic json):
  
  leagueJoinRequests = (json['leagueJoinRequests'] as List<dynamic>)
        .map((e) => GetLeagueJoinRequestsLeagueJoinRequests.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueJoinRequestsData otherTyped = other as GetLeagueJoinRequestsData;
    return leagueJoinRequests == otherTyped.leagueJoinRequests;
    
  }
  @override
  int get hashCode => leagueJoinRequests.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueJoinRequests'] = leagueJoinRequests.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueJoinRequestsData({
    required this.leagueJoinRequests,
  });
}

@immutable
class GetLeagueJoinRequestsVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueJoinRequestsVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueJoinRequestsVariables otherTyped = other as GetLeagueJoinRequestsVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  GetLeagueJoinRequestsVariables({
    required this.leagueId,
  });
}

