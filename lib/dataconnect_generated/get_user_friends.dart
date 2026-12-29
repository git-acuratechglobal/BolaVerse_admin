part of 'generated.dart';

class GetUserFriendsVariablesBuilder {
  String uid;

  final FirebaseDataConnect _dataConnect;
  GetUserFriendsVariablesBuilder(this._dataConnect, {required  this.uid,});
  Deserializer<GetUserFriendsData> dataDeserializer = (dynamic json)  => GetUserFriendsData.fromJson(jsonDecode(json));
  Serializer<GetUserFriendsVariables> varsSerializer = (GetUserFriendsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetUserFriendsData, GetUserFriendsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetUserFriendsData, GetUserFriendsVariables> ref() {
    GetUserFriendsVariables vars= GetUserFriendsVariables(uid: uid,);
    return _dataConnect.query("GetUserFriends", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetUserFriendsFriendships {
  final String id;
  final GetUserFriendsFriendshipsRequester requester;
  final GetUserFriendsFriendshipsAddressee addressee;
  GetUserFriendsFriendships.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  requester = GetUserFriendsFriendshipsRequester.fromJson(json['requester']),
  addressee = GetUserFriendsFriendshipsAddressee.fromJson(json['addressee']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserFriendsFriendships otherTyped = other as GetUserFriendsFriendships;
    return id == otherTyped.id && 
    requester == otherTyped.requester && 
    addressee == otherTyped.addressee;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, requester.hashCode, addressee.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['requester'] = requester.toJson();
    json['addressee'] = addressee.toJson();
    return json;
  }

  GetUserFriendsFriendships({
    required this.id,
    required this.requester,
    required this.addressee,
  });
}

@immutable
class GetUserFriendsFriendshipsRequester {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetUserFriendsFriendshipsRequester.fromJson(dynamic json):
  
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

    final GetUserFriendsFriendshipsRequester otherTyped = other as GetUserFriendsFriendshipsRequester;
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

  GetUserFriendsFriendshipsRequester({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetUserFriendsFriendshipsAddressee {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetUserFriendsFriendshipsAddressee.fromJson(dynamic json):
  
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

    final GetUserFriendsFriendshipsAddressee otherTyped = other as GetUserFriendsFriendshipsAddressee;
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

  GetUserFriendsFriendshipsAddressee({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetUserFriendsData {
  final List<GetUserFriendsFriendships> friendships;
  GetUserFriendsData.fromJson(dynamic json):
  
  friendships = (json['friendships'] as List<dynamic>)
        .map((e) => GetUserFriendsFriendships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserFriendsData otherTyped = other as GetUserFriendsData;
    return friendships == otherTyped.friendships;
    
  }
  @override
  int get hashCode => friendships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendships'] = friendships.map((e) => e.toJson()).toList();
    return json;
  }

  GetUserFriendsData({
    required this.friendships,
  });
}

@immutable
class GetUserFriendsVariables {
  final String uid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetUserFriendsVariables.fromJson(Map<String, dynamic> json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserFriendsVariables otherTyped = other as GetUserFriendsVariables;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  GetUserFriendsVariables({
    required this.uid,
  });
}

