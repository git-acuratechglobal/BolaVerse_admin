part of 'generated.dart';

class DeclineFriendRequestVariablesBuilder {
  String requestId;

  final FirebaseDataConnect _dataConnect;
  DeclineFriendRequestVariablesBuilder(this._dataConnect, {required  this.requestId,});
  Deserializer<DeclineFriendRequestData> dataDeserializer = (dynamic json)  => DeclineFriendRequestData.fromJson(jsonDecode(json));
  Serializer<DeclineFriendRequestVariables> varsSerializer = (DeclineFriendRequestVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<DeclineFriendRequestData, DeclineFriendRequestVariables>> execute() {
    return ref().execute();
  }

  MutationRef<DeclineFriendRequestData, DeclineFriendRequestVariables> ref() {
    DeclineFriendRequestVariables vars= DeclineFriendRequestVariables(requestId: requestId,);
    return _dataConnect.mutation("DeclineFriendRequest", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class DeclineFriendRequestData {
  final int friendship_updateMany;
  DeclineFriendRequestData.fromJson(dynamic json):
  
  friendship_updateMany = nativeFromJson<int>(json['friendship_updateMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeclineFriendRequestData otherTyped = other as DeclineFriendRequestData;
    return friendship_updateMany == otherTyped.friendship_updateMany;
    
  }
  @override
  int get hashCode => friendship_updateMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendship_updateMany'] = nativeToJson<int>(friendship_updateMany);
    return json;
  }

  DeclineFriendRequestData({
    required this.friendship_updateMany,
  });
}

@immutable
class DeclineFriendRequestVariables {
  final String requestId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  DeclineFriendRequestVariables.fromJson(Map<String, dynamic> json):
  
  requestId = nativeFromJson<String>(json['requestId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeclineFriendRequestVariables otherTyped = other as DeclineFriendRequestVariables;
    return requestId == otherTyped.requestId;
    
  }
  @override
  int get hashCode => requestId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['requestId'] = nativeToJson<String>(requestId);
    return json;
  }

  DeclineFriendRequestVariables({
    required this.requestId,
  });
}

