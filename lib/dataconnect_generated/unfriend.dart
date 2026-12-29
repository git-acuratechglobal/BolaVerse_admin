part of 'generated.dart';

class UnfriendVariablesBuilder {
  String friendshipId;

  final FirebaseDataConnect _dataConnect;
  UnfriendVariablesBuilder(this._dataConnect, {required  this.friendshipId,});
  Deserializer<UnfriendData> dataDeserializer = (dynamic json)  => UnfriendData.fromJson(jsonDecode(json));
  Serializer<UnfriendVariables> varsSerializer = (UnfriendVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UnfriendData, UnfriendVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UnfriendData, UnfriendVariables> ref() {
    UnfriendVariables vars= UnfriendVariables(friendshipId: friendshipId,);
    return _dataConnect.mutation("Unfriend", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UnfriendData {
  final int friendship_deleteMany;
  UnfriendData.fromJson(dynamic json):
  
  friendship_deleteMany = nativeFromJson<int>(json['friendship_deleteMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UnfriendData otherTyped = other as UnfriendData;
    return friendship_deleteMany == otherTyped.friendship_deleteMany;
    
  }
  @override
  int get hashCode => friendship_deleteMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendship_deleteMany'] = nativeToJson<int>(friendship_deleteMany);
    return json;
  }

  UnfriendData({
    required this.friendship_deleteMany,
  });
}

@immutable
class UnfriendVariables {
  final String friendshipId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UnfriendVariables.fromJson(Map<String, dynamic> json):
  
  friendshipId = nativeFromJson<String>(json['friendshipId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UnfriendVariables otherTyped = other as UnfriendVariables;
    return friendshipId == otherTyped.friendshipId;
    
  }
  @override
  int get hashCode => friendshipId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['friendshipId'] = nativeToJson<String>(friendshipId);
    return json;
  }

  UnfriendVariables({
    required this.friendshipId,
  });
}

