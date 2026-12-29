part of 'generated.dart';

class SendFriendRequestVariablesBuilder {
  String addresseeUid;

  final FirebaseDataConnect _dataConnect;
  SendFriendRequestVariablesBuilder(this._dataConnect, {required  this.addresseeUid,});
  Deserializer<SendFriendRequestData> dataDeserializer = (dynamic json)  => SendFriendRequestData.fromJson(jsonDecode(json));
  Serializer<SendFriendRequestVariables> varsSerializer = (SendFriendRequestVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SendFriendRequestData, SendFriendRequestVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SendFriendRequestData, SendFriendRequestVariables> ref() {
    SendFriendRequestVariables vars= SendFriendRequestVariables(addresseeUid: addresseeUid,);
    return _dataConnect.mutation("SendFriendRequest", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SendFriendRequestFriendshipInsert {
  final String id;
  SendFriendRequestFriendshipInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendFriendRequestFriendshipInsert otherTyped = other as SendFriendRequestFriendshipInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SendFriendRequestFriendshipInsert({
    required this.id,
  });
}

@immutable
class SendFriendRequestData {
  final SendFriendRequestFriendshipInsert friendship_insert;
  SendFriendRequestData.fromJson(dynamic json):
  
  friendship_insert = SendFriendRequestFriendshipInsert.fromJson(json['friendship_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendFriendRequestData otherTyped = other as SendFriendRequestData;
    return friendship_insert == otherTyped.friendship_insert;
    
  }
  @override
  int get hashCode => friendship_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendship_insert'] = friendship_insert.toJson();
    return json;
  }

  SendFriendRequestData({
    required this.friendship_insert,
  });
}

@immutable
class SendFriendRequestVariables {
  final String addresseeUid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SendFriendRequestVariables.fromJson(Map<String, dynamic> json):
  
  addresseeUid = nativeFromJson<String>(json['addresseeUid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendFriendRequestVariables otherTyped = other as SendFriendRequestVariables;
    return addresseeUid == otherTyped.addresseeUid;
    
  }
  @override
  int get hashCode => addresseeUid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['addresseeUid'] = nativeToJson<String>(addresseeUid);
    return json;
  }

  SendFriendRequestVariables({
    required this.addresseeUid,
  });
}

