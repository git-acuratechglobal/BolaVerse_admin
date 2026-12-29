part of 'generated.dart';

class MarkAllNotificationsReadVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MarkAllNotificationsReadVariablesBuilder(this._dataConnect, );
  Deserializer<MarkAllNotificationsReadData> dataDeserializer = (dynamic json)  => MarkAllNotificationsReadData.fromJson(jsonDecode(json));
  
  Future<OperationResult<MarkAllNotificationsReadData, void>> execute() {
    return ref().execute();
  }

  MutationRef<MarkAllNotificationsReadData, void> ref() {
    
    return _dataConnect.mutation("MarkAllNotificationsRead", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MarkAllNotificationsReadData {
  final int notification_updateMany;
  MarkAllNotificationsReadData.fromJson(dynamic json):
  
  notification_updateMany = nativeFromJson<int>(json['notification_updateMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MarkAllNotificationsReadData otherTyped = other as MarkAllNotificationsReadData;
    return notification_updateMany == otherTyped.notification_updateMany;
    
  }
  @override
  int get hashCode => notification_updateMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['notification_updateMany'] = nativeToJson<int>(notification_updateMany);
    return json;
  }

  MarkAllNotificationsReadData({
    required this.notification_updateMany,
  });
}

