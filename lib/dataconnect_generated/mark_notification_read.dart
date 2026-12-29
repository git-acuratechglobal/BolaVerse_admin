part of 'generated.dart';

class MarkNotificationReadVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  MarkNotificationReadVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<MarkNotificationReadData> dataDeserializer = (dynamic json)  => MarkNotificationReadData.fromJson(jsonDecode(json));
  Serializer<MarkNotificationReadVariables> varsSerializer = (MarkNotificationReadVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<MarkNotificationReadData, MarkNotificationReadVariables>> execute() {
    return ref().execute();
  }

  MutationRef<MarkNotificationReadData, MarkNotificationReadVariables> ref() {
    MarkNotificationReadVariables vars= MarkNotificationReadVariables(id: id,);
    return _dataConnect.mutation("MarkNotificationRead", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class MarkNotificationReadData {
  final int notification_updateMany;
  MarkNotificationReadData.fromJson(dynamic json):
  
  notification_updateMany = nativeFromJson<int>(json['notification_updateMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MarkNotificationReadData otherTyped = other as MarkNotificationReadData;
    return notification_updateMany == otherTyped.notification_updateMany;
    
  }
  @override
  int get hashCode => notification_updateMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['notification_updateMany'] = nativeToJson<int>(notification_updateMany);
    return json;
  }

  MarkNotificationReadData({
    required this.notification_updateMany,
  });
}

@immutable
class MarkNotificationReadVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  MarkNotificationReadVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MarkNotificationReadVariables otherTyped = other as MarkNotificationReadVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  MarkNotificationReadVariables({
    required this.id,
  });
}

