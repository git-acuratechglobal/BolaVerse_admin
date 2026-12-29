part of 'generated.dart';

class GetUserProfileVariablesBuilder {
  String uid;

  final FirebaseDataConnect _dataConnect;
  GetUserProfileVariablesBuilder(this._dataConnect, {required  this.uid,});
  Deserializer<GetUserProfileData> dataDeserializer = (dynamic json)  => GetUserProfileData.fromJson(jsonDecode(json));
  Serializer<GetUserProfileVariables> varsSerializer = (GetUserProfileVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetUserProfileData, GetUserProfileVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetUserProfileData, GetUserProfileVariables> ref() {
    GetUserProfileVariables vars= GetUserProfileVariables(uid: uid,);
    return _dataConnect.query("GetUserProfile", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetUserProfileUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final String? nationality;
  final String? bio;
  final int? totalXp;
  final int? globalRank;
  final GetUserProfileUserFavouriteTeam? favouriteTeam;
  GetUserProfileUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']),
  bio = json['bio'] == null ? null : nativeFromJson<String>(json['bio']),
  totalXp = json['totalXp'] == null ? null : nativeFromJson<int>(json['totalXp']),
  globalRank = json['globalRank'] == null ? null : nativeFromJson<int>(json['globalRank']),
  favouriteTeam = json['favouriteTeam'] == null ? null : GetUserProfileUserFavouriteTeam.fromJson(json['favouriteTeam']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserProfileUser otherTyped = other as GetUserProfileUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    nationality == otherTyped.nationality && 
    bio == otherTyped.bio && 
    totalXp == otherTyped.totalXp && 
    globalRank == otherTyped.globalRank && 
    favouriteTeam == otherTyped.favouriteTeam;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, nationality.hashCode, bio.hashCode, totalXp.hashCode, globalRank.hashCode, favouriteTeam.hashCode]);
  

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
    if (nationality != null) {
      json['nationality'] = nativeToJson<String?>(nationality);
    }
    if (bio != null) {
      json['bio'] = nativeToJson<String?>(bio);
    }
    if (totalXp != null) {
      json['totalXp'] = nativeToJson<int?>(totalXp);
    }
    if (globalRank != null) {
      json['globalRank'] = nativeToJson<int?>(globalRank);
    }
    if (favouriteTeam != null) {
      json['favouriteTeam'] = favouriteTeam!.toJson();
    }
    return json;
  }

  GetUserProfileUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    this.nationality,
    this.bio,
    this.totalXp,
    this.globalRank,
    this.favouriteTeam,
  });
}

@immutable
class GetUserProfileUserFavouriteTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  GetUserProfileUserFavouriteTeam.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  shortName = json['shortName'] == null ? null : nativeFromJson<String>(json['shortName']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  flagUrl = json['flagUrl'] == null ? null : nativeFromJson<String>(json['flagUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserProfileUserFavouriteTeam otherTyped = other as GetUserProfileUserFavouriteTeam;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    shortName == otherTyped.shortName && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, shortName.hashCode, logoUrl.hashCode, flagUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (shortName != null) {
      json['shortName'] = nativeToJson<String?>(shortName);
    }
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    return json;
  }

  GetUserProfileUserFavouriteTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class GetUserProfileData {
  final GetUserProfileUser? user;
  GetUserProfileData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : GetUserProfileUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserProfileData otherTyped = other as GetUserProfileData;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  GetUserProfileData({
    this.user,
  });
}

@immutable
class GetUserProfileVariables {
  final String uid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetUserProfileVariables.fromJson(Map<String, dynamic> json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserProfileVariables otherTyped = other as GetUserProfileVariables;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  GetUserProfileVariables({
    required this.uid,
  });
}

