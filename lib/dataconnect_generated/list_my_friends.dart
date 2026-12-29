part of 'generated.dart';

class ListMyFriendsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListMyFriendsVariablesBuilder(this._dataConnect, );
  Deserializer<ListMyFriendsData> dataDeserializer = (dynamic json)  => ListMyFriendsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListMyFriendsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListMyFriendsData, void> ref() {
    
    return _dataConnect.query("ListMyFriends", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListMyFriendsFriendships {
  final String id;
  final String status;
  final ListMyFriendsFriendshipsRequester requester;
  final ListMyFriendsFriendshipsAddressee addressee;
  ListMyFriendsFriendships.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  status = nativeFromJson<String>(json['status']),
  requester = ListMyFriendsFriendshipsRequester.fromJson(json['requester']),
  addressee = ListMyFriendsFriendshipsAddressee.fromJson(json['addressee']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyFriendsFriendships otherTyped = other as ListMyFriendsFriendships;
    return id == otherTyped.id && 
    status == otherTyped.status && 
    requester == otherTyped.requester && 
    addressee == otherTyped.addressee;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, status.hashCode, requester.hashCode, addressee.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['status'] = nativeToJson<String>(status);
    json['requester'] = requester.toJson();
    json['addressee'] = addressee.toJson();
    return json;
  }

  ListMyFriendsFriendships({
    required this.id,
    required this.status,
    required this.requester,
    required this.addressee,
  });
}

@immutable
class ListMyFriendsFriendshipsRequester {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListMyFriendsFriendshipsRequester.fromJson(dynamic json):
  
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

    final ListMyFriendsFriendshipsRequester otherTyped = other as ListMyFriendsFriendshipsRequester;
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

  ListMyFriendsFriendshipsRequester({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListMyFriendsFriendshipsAddressee {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListMyFriendsFriendshipsAddressee.fromJson(dynamic json):
  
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

    final ListMyFriendsFriendshipsAddressee otherTyped = other as ListMyFriendsFriendshipsAddressee;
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

  ListMyFriendsFriendshipsAddressee({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListMyFriendsData {
  final List<ListMyFriendsFriendships> friendships;
  ListMyFriendsData.fromJson(dynamic json):
  
  friendships = (json['friendships'] as List<dynamic>)
        .map((e) => ListMyFriendsFriendships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyFriendsData otherTyped = other as ListMyFriendsData;
    return friendships == otherTyped.friendships;
    
  }
  @override
  int get hashCode => friendships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendships'] = friendships.map((e) => e.toJson()).toList();
    return json;
  }

  ListMyFriendsData({
    required this.friendships,
  });
}

