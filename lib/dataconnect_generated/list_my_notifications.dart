part of 'generated.dart';

class ListMyNotificationsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListMyNotificationsVariablesBuilder(this._dataConnect, );
  Deserializer<ListMyNotificationsData> dataDeserializer = (dynamic json)  => ListMyNotificationsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListMyNotificationsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListMyNotificationsData, void> ref() {
    
    return _dataConnect.query("ListMyNotifications", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListMyNotificationsNotifications {
  final String id;
  final String type;
  final String? friendshipId;
  final String? refName;
  final bool isRead;
  final Timestamp createdAt;
  final ListMyNotificationsNotificationsActor actor;
  ListMyNotificationsNotifications.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  type = nativeFromJson<String>(json['type']),
  friendshipId = json['friendshipId'] == null ? null : nativeFromJson<String>(json['friendshipId']),
  refName = json['refName'] == null ? null : nativeFromJson<String>(json['refName']),
  isRead = nativeFromJson<bool>(json['isRead']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  actor = ListMyNotificationsNotificationsActor.fromJson(json['actor']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyNotificationsNotifications otherTyped = other as ListMyNotificationsNotifications;
    return id == otherTyped.id && 
    type == otherTyped.type && 
    friendshipId == otherTyped.friendshipId && 
    refName == otherTyped.refName && 
    isRead == otherTyped.isRead && 
    createdAt == otherTyped.createdAt && 
    actor == otherTyped.actor;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, type.hashCode, friendshipId.hashCode, refName.hashCode, isRead.hashCode, createdAt.hashCode, actor.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['type'] = nativeToJson<String>(type);
    if (friendshipId != null) {
      json['friendshipId'] = nativeToJson<String?>(friendshipId);
    }
    if (refName != null) {
      json['refName'] = nativeToJson<String?>(refName);
    }
    json['isRead'] = nativeToJson<bool>(isRead);
    json['createdAt'] = createdAt.toJson();
    json['actor'] = actor.toJson();
    return json;
  }

  ListMyNotificationsNotifications({
    required this.id,
    required this.type,
    this.friendshipId,
    this.refName,
    required this.isRead,
    required this.createdAt,
    required this.actor,
  });
}

@immutable
class ListMyNotificationsNotificationsActor {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  ListMyNotificationsNotificationsActor.fromJson(dynamic json):
  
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

    final ListMyNotificationsNotificationsActor otherTyped = other as ListMyNotificationsNotificationsActor;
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

  ListMyNotificationsNotificationsActor({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class ListMyNotificationsData {
  final List<ListMyNotificationsNotifications> notifications;
  ListMyNotificationsData.fromJson(dynamic json):
  
  notifications = (json['notifications'] as List<dynamic>)
        .map((e) => ListMyNotificationsNotifications.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyNotificationsData otherTyped = other as ListMyNotificationsData;
    return notifications == otherTyped.notifications;
    
  }
  @override
  int get hashCode => notifications.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['notifications'] = notifications.map((e) => e.toJson()).toList();
    return json;
  }

  ListMyNotificationsData({
    required this.notifications,
  });
}

