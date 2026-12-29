part of 'generated.dart';

class ListBlockedUsersVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListBlockedUsersVariablesBuilder(this._dataConnect, );
  Deserializer<ListBlockedUsersData> dataDeserializer = (dynamic json)  => ListBlockedUsersData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListBlockedUsersData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListBlockedUsersData, void> ref() {
    
    return _dataConnect.query("ListBlockedUsers", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListBlockedUsersFriendships {
  final String id;
  final ListBlockedUsersFriendshipsRequester requester;
  final ListBlockedUsersFriendshipsAddressee addressee;
  ListBlockedUsersFriendships.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  requester = ListBlockedUsersFriendshipsRequester.fromJson(json['requester']),
  addressee = ListBlockedUsersFriendshipsAddressee.fromJson(json['addressee']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListBlockedUsersFriendships otherTyped = other as ListBlockedUsersFriendships;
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

  ListBlockedUsersFriendships({
    required this.id,
    required this.requester,
    required this.addressee,
  });
}

@immutable
class ListBlockedUsersFriendshipsRequester {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListBlockedUsersFriendshipsRequester.fromJson(dynamic json):
  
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

    final ListBlockedUsersFriendshipsRequester otherTyped = other as ListBlockedUsersFriendshipsRequester;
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

  ListBlockedUsersFriendshipsRequester({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListBlockedUsersFriendshipsAddressee {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListBlockedUsersFriendshipsAddressee.fromJson(dynamic json):
  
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

    final ListBlockedUsersFriendshipsAddressee otherTyped = other as ListBlockedUsersFriendshipsAddressee;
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

  ListBlockedUsersFriendshipsAddressee({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListBlockedUsersData {
  final List<ListBlockedUsersFriendships> friendships;
  ListBlockedUsersData.fromJson(dynamic json):
  
  friendships = (json['friendships'] as List<dynamic>)
        .map((e) => ListBlockedUsersFriendships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListBlockedUsersData otherTyped = other as ListBlockedUsersData;
    return friendships == otherTyped.friendships;
    
  }
  @override
  int get hashCode => friendships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendships'] = friendships.map((e) => e.toJson()).toList();
    return json;
  }

  ListBlockedUsersData({
    required this.friendships,
  });
}

