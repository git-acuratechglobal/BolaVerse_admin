part of 'generated.dart';

class DeleteDeviceTokenVariablesBuilder {
  String token;

  final FirebaseDataConnect _dataConnect;
  DeleteDeviceTokenVariablesBuilder(this._dataConnect, {required  this.token,});
  Deserializer<DeleteDeviceTokenData> dataDeserializer = (dynamic json)  => DeleteDeviceTokenData.fromJson(jsonDecode(json));
  Serializer<DeleteDeviceTokenVariables> varsSerializer = (DeleteDeviceTokenVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<DeleteDeviceTokenData, DeleteDeviceTokenVariables>> execute() {
    return ref().execute();
  }

  MutationRef<DeleteDeviceTokenData, DeleteDeviceTokenVariables> ref() {
    DeleteDeviceTokenVariables vars= DeleteDeviceTokenVariables(token: token,);
    return _dataConnect.mutation("DeleteDeviceToken", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class DeleteDeviceTokenDeviceTokenDelete {
  final String userUid;
  final String token;
  DeleteDeviceTokenDeviceTokenDelete.fromJson(dynamic json):
  
  userUid = nativeFromJson<String>(json['userUid']),
  token = nativeFromJson<String>(json['token']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteDeviceTokenDeviceTokenDelete otherTyped = other as DeleteDeviceTokenDeviceTokenDelete;
    return userUid == otherTyped.userUid && 
    token == otherTyped.token;
    
  }
  @override
  int get hashCode => Object.hashAll([userUid.hashCode, token.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userUid'] = nativeToJson<String>(userUid);
    json['token'] = nativeToJson<String>(token);
    return json;
  }

  DeleteDeviceTokenDeviceTokenDelete({
    required this.userUid,
    required this.token,
  });
}

@immutable
class DeleteDeviceTokenData {
  final DeleteDeviceTokenDeviceTokenDelete? deviceToken_delete;
  DeleteDeviceTokenData.fromJson(dynamic json):
  
  deviceToken_delete = json['deviceToken_delete'] == null ? null : DeleteDeviceTokenDeviceTokenDelete.fromJson(json['deviceToken_delete']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteDeviceTokenData otherTyped = other as DeleteDeviceTokenData;
    return deviceToken_delete == otherTyped.deviceToken_delete;
    
  }
  @override
  int get hashCode => deviceToken_delete.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (deviceToken_delete != null) {
      json['deviceToken_delete'] = deviceToken_delete!.toJson();
    }
    return json;
  }

  DeleteDeviceTokenData({
    this.deviceToken_delete,
  });
}

@immutable
class DeleteDeviceTokenVariables {
  final String token;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  DeleteDeviceTokenVariables.fromJson(Map<String, dynamic> json):
  
  token = nativeFromJson<String>(json['token']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteDeviceTokenVariables otherTyped = other as DeleteDeviceTokenVariables;
    return token == otherTyped.token;
    
  }
  @override
  int get hashCode => token.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['token'] = nativeToJson<String>(token);
    return json;
  }

  DeleteDeviceTokenVariables({
    required this.token,
  });
}

