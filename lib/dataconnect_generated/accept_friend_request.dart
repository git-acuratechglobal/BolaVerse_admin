part of 'generated.dart';

class AcceptFriendRequestVariablesBuilder {
  String requestId;

  final FirebaseDataConnect _dataConnect;
  AcceptFriendRequestVariablesBuilder(this._dataConnect, {required  this.requestId,});
  Deserializer<AcceptFriendRequestData> dataDeserializer = (dynamic json)  => AcceptFriendRequestData.fromJson(jsonDecode(json));
  Serializer<AcceptFriendRequestVariables> varsSerializer = (AcceptFriendRequestVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AcceptFriendRequestData, AcceptFriendRequestVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AcceptFriendRequestData, AcceptFriendRequestVariables> ref() {
    AcceptFriendRequestVariables vars= AcceptFriendRequestVariables(requestId: requestId,);
    return _dataConnect.mutation("AcceptFriendRequest", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AcceptFriendRequestFriendshipUpdate {
  final String id;
  AcceptFriendRequestFriendshipUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AcceptFriendRequestFriendshipUpdate otherTyped = other as AcceptFriendRequestFriendshipUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AcceptFriendRequestFriendshipUpdate({
    required this.id,
  });
}

@immutable
class AcceptFriendRequestData {
  final AcceptFriendRequestFriendshipUpdate? friendship_update;
  AcceptFriendRequestData.fromJson(dynamic json):
  
  friendship_update = json['friendship_update'] == null ? null : AcceptFriendRequestFriendshipUpdate.fromJson(json['friendship_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AcceptFriendRequestData otherTyped = other as AcceptFriendRequestData;
    return friendship_update == otherTyped.friendship_update;
    
  }
  @override
  int get hashCode => friendship_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (friendship_update != null) {
      json['friendship_update'] = friendship_update!.toJson();
    }
    return json;
  }

  AcceptFriendRequestData({
    this.friendship_update,
  });
}

@immutable
class AcceptFriendRequestVariables {
  final String requestId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AcceptFriendRequestVariables.fromJson(Map<String, dynamic> json):
  
  requestId = nativeFromJson<String>(json['requestId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AcceptFriendRequestVariables otherTyped = other as AcceptFriendRequestVariables;
    return requestId == otherTyped.requestId;
    
  }
  @override
  int get hashCode => requestId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['requestId'] = nativeToJson<String>(requestId);
    return json;
  }

  AcceptFriendRequestVariables({
    required this.requestId,
  });
}

