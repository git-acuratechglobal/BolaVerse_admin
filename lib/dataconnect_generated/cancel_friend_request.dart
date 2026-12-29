part of 'generated.dart';

class CancelFriendRequestVariablesBuilder {
  String requestId;

  final FirebaseDataConnect _dataConnect;
  CancelFriendRequestVariablesBuilder(this._dataConnect, {required  this.requestId,});
  Deserializer<CancelFriendRequestData> dataDeserializer = (dynamic json)  => CancelFriendRequestData.fromJson(jsonDecode(json));
  Serializer<CancelFriendRequestVariables> varsSerializer = (CancelFriendRequestVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CancelFriendRequestData, CancelFriendRequestVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CancelFriendRequestData, CancelFriendRequestVariables> ref() {
    CancelFriendRequestVariables vars= CancelFriendRequestVariables(requestId: requestId,);
    return _dataConnect.mutation("CancelFriendRequest", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CancelFriendRequestData {
  final int friendship_deleteMany;
  CancelFriendRequestData.fromJson(dynamic json):
  
  friendship_deleteMany = nativeFromJson<int>(json['friendship_deleteMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelFriendRequestData otherTyped = other as CancelFriendRequestData;
    return friendship_deleteMany == otherTyped.friendship_deleteMany;
    
  }
  @override
  int get hashCode => friendship_deleteMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendship_deleteMany'] = nativeToJson<int>(friendship_deleteMany);
    return json;
  }

  CancelFriendRequestData({
    required this.friendship_deleteMany,
  });
}

@immutable
class CancelFriendRequestVariables {
  final String requestId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CancelFriendRequestVariables.fromJson(Map<String, dynamic> json):
  
  requestId = nativeFromJson<String>(json['requestId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelFriendRequestVariables otherTyped = other as CancelFriendRequestVariables;
    return requestId == otherTyped.requestId;
    
  }
  @override
  int get hashCode => requestId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['requestId'] = nativeToJson<String>(requestId);
    return json;
  }

  CancelFriendRequestVariables({
    required this.requestId,
  });
}

