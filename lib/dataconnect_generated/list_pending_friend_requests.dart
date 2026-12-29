part of 'generated.dart';

class ListPendingFriendRequestsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListPendingFriendRequestsVariablesBuilder(this._dataConnect, );
  Deserializer<ListPendingFriendRequestsData> dataDeserializer = (dynamic json)  => ListPendingFriendRequestsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListPendingFriendRequestsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListPendingFriendRequestsData, void> ref() {
    
    return _dataConnect.query("ListPendingFriendRequests", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListPendingFriendRequestsIncoming {
  final String id;
  final Timestamp createdAt;
  final ListPendingFriendRequestsIncomingRequester requester;
  ListPendingFriendRequestsIncoming.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  requester = ListPendingFriendRequestsIncomingRequester.fromJson(json['requester']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPendingFriendRequestsIncoming otherTyped = other as ListPendingFriendRequestsIncoming;
    return id == otherTyped.id && 
    createdAt == otherTyped.createdAt && 
    requester == otherTyped.requester;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, createdAt.hashCode, requester.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['createdAt'] = createdAt.toJson();
    json['requester'] = requester.toJson();
    return json;
  }

  ListPendingFriendRequestsIncoming({
    required this.id,
    required this.createdAt,
    required this.requester,
  });
}

@immutable
class ListPendingFriendRequestsIncomingRequester {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListPendingFriendRequestsIncomingRequester.fromJson(dynamic json):
  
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

    final ListPendingFriendRequestsIncomingRequester otherTyped = other as ListPendingFriendRequestsIncomingRequester;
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

  ListPendingFriendRequestsIncomingRequester({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListPendingFriendRequestsOutgoing {
  final String id;
  final Timestamp createdAt;
  final ListPendingFriendRequestsOutgoingAddressee addressee;
  ListPendingFriendRequestsOutgoing.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  addressee = ListPendingFriendRequestsOutgoingAddressee.fromJson(json['addressee']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPendingFriendRequestsOutgoing otherTyped = other as ListPendingFriendRequestsOutgoing;
    return id == otherTyped.id && 
    createdAt == otherTyped.createdAt && 
    addressee == otherTyped.addressee;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, createdAt.hashCode, addressee.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['createdAt'] = createdAt.toJson();
    json['addressee'] = addressee.toJson();
    return json;
  }

  ListPendingFriendRequestsOutgoing({
    required this.id,
    required this.createdAt,
    required this.addressee,
  });
}

@immutable
class ListPendingFriendRequestsOutgoingAddressee {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListPendingFriendRequestsOutgoingAddressee.fromJson(dynamic json):
  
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

    final ListPendingFriendRequestsOutgoingAddressee otherTyped = other as ListPendingFriendRequestsOutgoingAddressee;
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

  ListPendingFriendRequestsOutgoingAddressee({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListPendingFriendRequestsData {
  final List<ListPendingFriendRequestsIncoming> incoming;
  final List<ListPendingFriendRequestsOutgoing> outgoing;
  ListPendingFriendRequestsData.fromJson(dynamic json):
  
  incoming = (json['incoming'] as List<dynamic>)
        .map((e) => ListPendingFriendRequestsIncoming.fromJson(e))
        .toList(),
  outgoing = (json['outgoing'] as List<dynamic>)
        .map((e) => ListPendingFriendRequestsOutgoing.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPendingFriendRequestsData otherTyped = other as ListPendingFriendRequestsData;
    return incoming == otherTyped.incoming && 
    outgoing == otherTyped.outgoing;
    
  }
  @override
  int get hashCode => Object.hashAll([incoming.hashCode, outgoing.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['incoming'] = incoming.map((e) => e.toJson()).toList();
    json['outgoing'] = outgoing.map((e) => e.toJson()).toList();
    return json;
  }

  ListPendingFriendRequestsData({
    required this.incoming,
    required this.outgoing,
  });
}

