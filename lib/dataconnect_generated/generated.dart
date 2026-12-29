library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'upsert_user.dart';

part 'update_user_profile.dart';

part 'complete_onboarding.dart';

part 'upsert_prediction.dart';

part 'create_league.dart';

part 'join_league.dart';

part 'join_challenge_league.dart';

part 'leave_league.dart';

part 'update_league.dart';

part 'delete_league.dart';

part 'send_friend_request.dart';

part 'accept_friend_request.dart';

part 'decline_friend_request.dart';

part 'cancel_friend_request.dart';

part 'unfriend.dart';

part 'upsert_device_token.dart';

part 'update_my_locale.dart';

part 'set_my_preferred_locale.dart';

part 'delete_device_token.dart';

part 'mark_notification_read.dart';

part 'mark_all_notifications_read.dart';

part 'get_current_user.dart';

part 'get_user_count.dart';

part 'get_my_global_rank.dart';

part 'check_username_available.dart';

part 'check_email_available.dart';

part 'list_all_competitions.dart';

part 'get_competition.dart';

part 'list_active_competitions.dart';

part 'get_my_competition_ranks.dart';

part 'list_matchdays_by_competition.dart';

part 'list_matches_by_competition_and_matchday.dart';

part 'list_matches_by_competition.dart';

part 'get_match.dart';

part 'get_all_my_predictions.dart';

part 'get_standings_by_competition.dart';

part 'list_public_leagues.dart';

part 'search_private_leagues.dart';

part 'get_league.dart';

part 'get_league_by_join_code.dart';

part 'get_user_league_count.dart';

part 'get_my_leagues.dart';

part 'get_league_leaderboard.dart';

part 'get_challenge_league_leaderboard.dart';

part 'get_league_matchday_predictions.dart';

part 'get_league_matchday_match_predictions.dart';

part 'get_league_match_predictions.dart';

part 'list_teams.dart';

part 'get_challenge_league_for_competition.dart';

part 'get_pending_duel_invites.dart';

part 'get_sent_duel_invites.dart';

part 'get_my_duel_leagues.dart';

part 'get_user_friends.dart';

part 'list_my_friends.dart';

part 'list_pending_friend_requests.dart';

part 'list_blocked_users.dart';

part 'get_friendship_with_user.dart';

part 'search_users_by_username.dart';

part 'get_user_profile.dart';

part 'list_my_notifications.dart';

part 'get_my_league_join_requests.dart';

part 'get_league_join_requests.dart';







class BolaverseConnector {
  
  
  UpsertUserVariablesBuilder upsertUser ({required String username, required String email, }) {
    return UpsertUserVariablesBuilder(dataConnect, username: username,email: email,);
  }
  
  
  UpdateUserProfileVariablesBuilder updateUserProfile () {
    return UpdateUserProfileVariablesBuilder(dataConnect, );
  }
  
  
  CompleteOnboardingVariablesBuilder completeOnboarding () {
    return CompleteOnboardingVariablesBuilder(dataConnect, );
  }
  
  
  UpsertPredictionVariablesBuilder upsertPrediction ({required String matchId, required int predictedHomeScore, required int predictedAwayScore, }) {
    return UpsertPredictionVariablesBuilder(dataConnect, matchId: matchId,predictedHomeScore: predictedHomeScore,predictedAwayScore: predictedAwayScore,);
  }
  
  
  CreateLeagueVariablesBuilder createLeague ({required String name, required bool isPublic, required String joinCode, }) {
    return CreateLeagueVariablesBuilder(dataConnect, name: name,isPublic: isPublic,joinCode: joinCode,);
  }
  
  
  JoinLeagueVariablesBuilder joinLeague ({required String leagueId, }) {
    return JoinLeagueVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  JoinChallengeLeagueVariablesBuilder joinChallengeLeague ({required String leagueId, }) {
    return JoinChallengeLeagueVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  LeaveLeagueVariablesBuilder leaveLeague ({required String leagueId, }) {
    return LeaveLeagueVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  UpdateLeagueVariablesBuilder updateLeague ({required String leagueId, }) {
    return UpdateLeagueVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  DeleteLeagueVariablesBuilder deleteLeague ({required String leagueId, }) {
    return DeleteLeagueVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  SendFriendRequestVariablesBuilder sendFriendRequest ({required String addresseeUid, }) {
    return SendFriendRequestVariablesBuilder(dataConnect, addresseeUid: addresseeUid,);
  }
  
  
  AcceptFriendRequestVariablesBuilder acceptFriendRequest ({required String requestId, }) {
    return AcceptFriendRequestVariablesBuilder(dataConnect, requestId: requestId,);
  }
  
  
  DeclineFriendRequestVariablesBuilder declineFriendRequest ({required String requestId, }) {
    return DeclineFriendRequestVariablesBuilder(dataConnect, requestId: requestId,);
  }
  
  
  CancelFriendRequestVariablesBuilder cancelFriendRequest ({required String requestId, }) {
    return CancelFriendRequestVariablesBuilder(dataConnect, requestId: requestId,);
  }
  
  
  UnfriendVariablesBuilder unfriend ({required String friendshipId, }) {
    return UnfriendVariablesBuilder(dataConnect, friendshipId: friendshipId,);
  }
  
  
  UpsertDeviceTokenVariablesBuilder upsertDeviceToken ({required String token, required String platform, }) {
    return UpsertDeviceTokenVariablesBuilder(dataConnect, token: token,platform: platform,);
  }
  
  
  UpdateMyLocaleVariablesBuilder updateMyLocale ({required String locale, }) {
    return UpdateMyLocaleVariablesBuilder(dataConnect, locale: locale,);
  }
  
  
  SetMyPreferredLocaleVariablesBuilder setMyPreferredLocale ({required String preferredLocale, }) {
    return SetMyPreferredLocaleVariablesBuilder(dataConnect, preferredLocale: preferredLocale,);
  }
  
  
  DeleteDeviceTokenVariablesBuilder deleteDeviceToken ({required String token, }) {
    return DeleteDeviceTokenVariablesBuilder(dataConnect, token: token,);
  }
  
  
  MarkNotificationReadVariablesBuilder markNotificationRead ({required String id, }) {
    return MarkNotificationReadVariablesBuilder(dataConnect, id: id,);
  }
  
  
  MarkAllNotificationsReadVariablesBuilder markAllNotificationsRead () {
    return MarkAllNotificationsReadVariablesBuilder(dataConnect, );
  }
  
  
  GetCurrentUserVariablesBuilder getCurrentUser () {
    return GetCurrentUserVariablesBuilder(dataConnect, );
  }
  
  
  GetUserCountVariablesBuilder getUserCount () {
    return GetUserCountVariablesBuilder(dataConnect, );
  }
  
  
  GetMyGlobalRankVariablesBuilder getMyGlobalRank () {
    return GetMyGlobalRankVariablesBuilder(dataConnect, );
  }
  
  
  CheckUsernameAvailableVariablesBuilder checkUsernameAvailable ({required String username, }) {
    return CheckUsernameAvailableVariablesBuilder(dataConnect, username: username,);
  }
  
  
  CheckEmailAvailableVariablesBuilder checkEmailAvailable ({required String email, }) {
    return CheckEmailAvailableVariablesBuilder(dataConnect, email: email,);
  }
  
  
  ListAllCompetitionsVariablesBuilder listAllCompetitions () {
    return ListAllCompetitionsVariablesBuilder(dataConnect, );
  }
  
  
  GetCompetitionVariablesBuilder getCompetition ({required String competitionId, }) {
    return GetCompetitionVariablesBuilder(dataConnect, competitionId: competitionId,);
  }
  
  
  ListActiveCompetitionsVariablesBuilder listActiveCompetitions () {
    return ListActiveCompetitionsVariablesBuilder(dataConnect, );
  }
  
  
  GetMyCompetitionRanksVariablesBuilder getMyCompetitionRanks () {
    return GetMyCompetitionRanksVariablesBuilder(dataConnect, );
  }
  
  
  ListMatchdaysByCompetitionVariablesBuilder listMatchdaysByCompetition ({required String competitionId, }) {
    return ListMatchdaysByCompetitionVariablesBuilder(dataConnect, competitionId: competitionId,);
  }
  
  
  ListMatchesByCompetitionAndMatchdayVariablesBuilder listMatchesByCompetitionAndMatchday ({required String competitionId, required String matchday, }) {
    return ListMatchesByCompetitionAndMatchdayVariablesBuilder(dataConnect, competitionId: competitionId,matchday: matchday,);
  }
  
  
  ListMatchesByCompetitionVariablesBuilder listMatchesByCompetition ({required String competitionId, }) {
    return ListMatchesByCompetitionVariablesBuilder(dataConnect, competitionId: competitionId,);
  }
  
  
  GetMatchVariablesBuilder getMatch ({required String matchId, }) {
    return GetMatchVariablesBuilder(dataConnect, matchId: matchId,);
  }
  
  
  GetAllMyPredictionsVariablesBuilder getAllMyPredictions ({required String userUid, }) {
    return GetAllMyPredictionsVariablesBuilder(dataConnect, userUid: userUid,);
  }
  
  
  GetStandingsByCompetitionVariablesBuilder getStandingsByCompetition ({required String competitionId, }) {
    return GetStandingsByCompetitionVariablesBuilder(dataConnect, competitionId: competitionId,);
  }
  
  
  ListPublicLeaguesVariablesBuilder listPublicLeagues () {
    return ListPublicLeaguesVariablesBuilder(dataConnect, );
  }
  
  
  SearchPrivateLeaguesVariablesBuilder searchPrivateLeagues ({required String term, }) {
    return SearchPrivateLeaguesVariablesBuilder(dataConnect, term: term,);
  }
  
  
  GetLeagueVariablesBuilder getLeague ({required String leagueId, }) {
    return GetLeagueVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  GetLeagueByJoinCodeVariablesBuilder getLeagueByJoinCode ({required String joinCode, }) {
    return GetLeagueByJoinCodeVariablesBuilder(dataConnect, joinCode: joinCode,);
  }
  
  
  GetUserLeagueCountVariablesBuilder getUserLeagueCount ({required String uid, }) {
    return GetUserLeagueCountVariablesBuilder(dataConnect, uid: uid,);
  }
  
  
  GetMyLeaguesVariablesBuilder getMyLeagues () {
    return GetMyLeaguesVariablesBuilder(dataConnect, );
  }
  
  
  GetLeagueLeaderboardVariablesBuilder getLeagueLeaderboard ({required String leagueId, }) {
    return GetLeagueLeaderboardVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  GetChallengeLeagueLeaderboardVariablesBuilder getChallengeLeagueLeaderboard ({required String leagueId, }) {
    return GetChallengeLeagueLeaderboardVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  
  
  GetLeagueMatchdayPredictionsVariablesBuilder getLeagueMatchdayPredictions ({required String leagueId, required String competitionId, required String matchday, }) {
    return GetLeagueMatchdayPredictionsVariablesBuilder(dataConnect, leagueId: leagueId,competitionId: competitionId,matchday: matchday,);
  }
  
  
  GetLeagueMatchdayMatchPredictionsVariablesBuilder getLeagueMatchdayMatchPredictions ({required String leagueId, required String competitionId, required String matchday, }) {
    return GetLeagueMatchdayMatchPredictionsVariablesBuilder(dataConnect, leagueId: leagueId,competitionId: competitionId,matchday: matchday,);
  }
  
  
  GetLeagueMatchPredictionsVariablesBuilder getLeagueMatchPredictions ({required String leagueId, required String matchId, }) {
    return GetLeagueMatchPredictionsVariablesBuilder(dataConnect, leagueId: leagueId,matchId: matchId,);
  }
  
  
  ListTeamsVariablesBuilder listTeams () {
    return ListTeamsVariablesBuilder(dataConnect, );
  }
  
  
  GetChallengeLeagueForCompetitionVariablesBuilder getChallengeLeagueForCompetition ({required String competitionId, required String type, }) {
    return GetChallengeLeagueForCompetitionVariablesBuilder(dataConnect, competitionId: competitionId,type: type,);
  }
  
  
  GetPendingDuelInvitesVariablesBuilder getPendingDuelInvites () {
    return GetPendingDuelInvitesVariablesBuilder(dataConnect, );
  }
  
  
  GetSentDuelInvitesVariablesBuilder getSentDuelInvites () {
    return GetSentDuelInvitesVariablesBuilder(dataConnect, );
  }
  
  
  GetMyDuelLeaguesVariablesBuilder getMyDuelLeagues () {
    return GetMyDuelLeaguesVariablesBuilder(dataConnect, );
  }
  
  
  GetUserFriendsVariablesBuilder getUserFriends ({required String uid, }) {
    return GetUserFriendsVariablesBuilder(dataConnect, uid: uid,);
  }
  
  
  ListMyFriendsVariablesBuilder listMyFriends () {
    return ListMyFriendsVariablesBuilder(dataConnect, );
  }
  
  
  ListPendingFriendRequestsVariablesBuilder listPendingFriendRequests () {
    return ListPendingFriendRequestsVariablesBuilder(dataConnect, );
  }
  
  
  ListBlockedUsersVariablesBuilder listBlockedUsers () {
    return ListBlockedUsersVariablesBuilder(dataConnect, );
  }
  
  
  GetFriendshipWithUserVariablesBuilder getFriendshipWithUser ({required String otherUid, }) {
    return GetFriendshipWithUserVariablesBuilder(dataConnect, otherUid: otherUid,);
  }
  
  
  SearchUsersByUsernameVariablesBuilder searchUsersByUsername ({required String likePrefix, }) {
    return SearchUsersByUsernameVariablesBuilder(dataConnect, likePrefix: likePrefix,);
  }
  
  
  GetUserProfileVariablesBuilder getUserProfile ({required String uid, }) {
    return GetUserProfileVariablesBuilder(dataConnect, uid: uid,);
  }
  
  
  ListMyNotificationsVariablesBuilder listMyNotifications () {
    return ListMyNotificationsVariablesBuilder(dataConnect, );
  }
  
  
  GetMyLeagueJoinRequestsVariablesBuilder getMyLeagueJoinRequests () {
    return GetMyLeagueJoinRequestsVariablesBuilder(dataConnect, );
  }
  
  
  GetLeagueJoinRequestsVariablesBuilder getLeagueJoinRequests ({required String leagueId, }) {
    return GetLeagueJoinRequestsVariablesBuilder(dataConnect, leagueId: leagueId,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'bolaverse',
    'bolaverse1-service',
  );

  BolaverseConnector({required this.dataConnect});
  static BolaverseConnector get instance {
    
    CacheSettings cacheSettings = CacheSettings(
      maxAge: Duration(milliseconds:0),
      storage: CacheStorage.persistent,
    );
    
    return BolaverseConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            cacheSettings: cacheSettings,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
