part of 'generated.dart';

class GetCurrentUserVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetCurrentUserVariablesBuilder(this._dataConnect, );
  Deserializer<GetCurrentUserData> dataDeserializer = (dynamic json)  => GetCurrentUserData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetCurrentUserData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetCurrentUserData, void> ref() {
    
    return _dataConnect.query("GetCurrentUser", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetCurrentUserUser {
  final String uid;
  final String email;
  final String username;
  final String? displayName;
  final DateTime? dob;
  final String? nationality;
  final String? profilePictureUrl;
  final String? bio;
  final int? totalXp;
  final int? globalRank;
  final bool? isOnboardingComplete;
  final String? preferredLocale;
  final GetCurrentUserUserFavouriteTeam? favouriteTeam;
  GetCurrentUserUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  email = nativeFromJson<String>(json['email']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  dob = json['dob'] == null ? null : nativeFromJson<DateTime>(json['dob']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  bio = json['bio'] == null ? null : nativeFromJson<String>(json['bio']),
  totalXp = json['totalXp'] == null ? null : nativeFromJson<int>(json['totalXp']),
  globalRank = json['globalRank'] == null ? null : nativeFromJson<int>(json['globalRank']),
  isOnboardingComplete = json['isOnboardingComplete'] == null ? null : nativeFromJson<bool>(json['isOnboardingComplete']),
  preferredLocale = json['preferredLocale'] == null ? null : nativeFromJson<String>(json['preferredLocale']),
  favouriteTeam = json['favouriteTeam'] == null ? null : GetCurrentUserUserFavouriteTeam.fromJson(json['favouriteTeam']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetCurrentUserUser otherTyped = other as GetCurrentUserUser;
    return uid == otherTyped.uid && 
    email == otherTyped.email && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    dob == otherTyped.dob && 
    nationality == otherTyped.nationality && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    bio == otherTyped.bio && 
    totalXp == otherTyped.totalXp && 
    globalRank == otherTyped.globalRank && 
    isOnboardingComplete == otherTyped.isOnboardingComplete && 
    preferredLocale == otherTyped.preferredLocale && 
    favouriteTeam == otherTyped.favouriteTeam;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, email.hashCode, username.hashCode, displayName.hashCode, dob.hashCode, nationality.hashCode, profilePictureUrl.hashCode, bio.hashCode, totalXp.hashCode, globalRank.hashCode, isOnboardingComplete.hashCode, preferredLocale.hashCode, favouriteTeam.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['email'] = nativeToJson<String>(email);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (dob != null) {
      json['dob'] = nativeToJson<DateTime?>(dob);
    }
    if (nationality != null) {
      json['nationality'] = nativeToJson<String?>(nationality);
    }
    if (profilePictureUrl != null) {
      json['profilePictureUrl'] = nativeToJson<String?>(profilePictureUrl);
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
    if (isOnboardingComplete != null) {
      json['isOnboardingComplete'] = nativeToJson<bool?>(isOnboardingComplete);
    }
    if (preferredLocale != null) {
      json['preferredLocale'] = nativeToJson<String?>(preferredLocale);
    }
    if (favouriteTeam != null) {
      json['favouriteTeam'] = favouriteTeam!.toJson();
    }
    return json;
  }

  GetCurrentUserUser({
    required this.uid,
    required this.email,
    required this.username,
    this.displayName,
    this.dob,
    this.nationality,
    this.profilePictureUrl,
    this.bio,
    this.totalXp,
    this.globalRank,
    this.isOnboardingComplete,
    this.preferredLocale,
    this.favouriteTeam,
  });
}

@immutable
class GetCurrentUserUserFavouriteTeam {
  final String id;
  final String name;
  final String? logoUrl;
  final String? flagUrl;
  GetCurrentUserUserFavouriteTeam.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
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

    final GetCurrentUserUserFavouriteTeam otherTyped = other as GetCurrentUserUserFavouriteTeam;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, logoUrl.hashCode, flagUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    return json;
  }

  GetCurrentUserUserFavouriteTeam({
    required this.id,
    required this.name,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class GetCurrentUserData {
  final GetCurrentUserUser? user;
  GetCurrentUserData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : GetCurrentUserUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetCurrentUserData otherTyped = other as GetCurrentUserData;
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

  GetCurrentUserData({
    this.user,
  });
}

