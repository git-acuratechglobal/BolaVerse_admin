part of 'generated.dart';

class GetFriendshipWithUserVariablesBuilder {
  String otherUid;

  final FirebaseDataConnect _dataConnect;
  GetFriendshipWithUserVariablesBuilder(this._dataConnect, {required  this.otherUid,});
  Deserializer<GetFriendshipWithUserData> dataDeserializer = (dynamic json)  => GetFriendshipWithUserData.fromJson(jsonDecode(json));
  Serializer<GetFriendshipWithUserVariables> varsSerializer = (GetFriendshipWithUserVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetFriendshipWithUserData, GetFriendshipWithUserVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetFriendshipWithUserData, GetFriendshipWithUserVariables> ref() {
    GetFriendshipWithUserVariables vars= GetFriendshipWithUserVariables(otherUid: otherUid,);
    return _dataConnect.query("GetFriendshipWithUser", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetFriendshipWithUserFriendships {
  final String id;
  final String status;
  final String requesterUid;
  final String? blockedByUid;
  GetFriendshipWithUserFriendships.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  status = nativeFromJson<String>(json['status']),
  requesterUid = nativeFromJson<String>(json['requesterUid']),
  blockedByUid = json['blockedByUid'] == null ? null : nativeFromJson<String>(json['blockedByUid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetFriendshipWithUserFriendships otherTyped = other as GetFriendshipWithUserFriendships;
    return id == otherTyped.id && 
    status == otherTyped.status && 
    requesterUid == otherTyped.requesterUid && 
    blockedByUid == otherTyped.blockedByUid;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, status.hashCode, requesterUid.hashCode, blockedByUid.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['status'] = nativeToJson<String>(status);
    json['requesterUid'] = nativeToJson<String>(requesterUid);
    if (blockedByUid != null) {
      json['blockedByUid'] = nativeToJson<String?>(blockedByUid);
    }
    return json;
  }

  GetFriendshipWithUserFriendships({
    required this.id,
    required this.status,
    required this.requesterUid,
    this.blockedByUid,
  });
}

@immutable
class GetFriendshipWithUserData {
  final List<GetFriendshipWithUserFriendships> friendships;
  GetFriendshipWithUserData.fromJson(dynamic json):
  
  friendships = (json['friendships'] as List<dynamic>)
        .map((e) => GetFriendshipWithUserFriendships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetFriendshipWithUserData otherTyped = other as GetFriendshipWithUserData;
    return friendships == otherTyped.friendships;
    
  }
  @override
  int get hashCode => friendships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendships'] = friendships.map((e) => e.toJson()).toList();
    return json;
  }

  GetFriendshipWithUserData({
    required this.friendships,
  });
}

@immutable
class GetFriendshipWithUserVariables {
  final String otherUid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetFriendshipWithUserVariables.fromJson(Map<String, dynamic> json):
  
  otherUid = nativeFromJson<String>(json['otherUid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetFriendshipWithUserVariables otherTyped = other as GetFriendshipWithUserVariables;
    return otherUid == otherTyped.otherUid;
    
  }
  @override
  int get hashCode => otherUid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['otherUid'] = nativeToJson<String>(otherUid);
    return json;
  }

  GetFriendshipWithUserVariables({
    required this.otherUid,
  });
}

