-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.UserUrlPatterns
-- Decompile time: 1.35 ms

return function(a1) -- Line: 1
    return {
        profile = a1.fromString("www:users/{userId}/profile?friendshipSourceType={sourceType|}"),
        group = a1.fromString("www:communities/{groupId}/{groupName|}#!/about"),
        forumComment = a1.fromString("www:communities/{groupId}#!/forums/{categoryId}/post/{postId}/comment/{commentId}"),
        friends = a1.fromString("www:users/{userId}/friends"),
        inventory = a1.fromString("www:users/{userId}/inventory"),
        search = a1.fromString("www:search/users?{keyword}"),
        profileWithFriendshipSourceType = a1.fromString("www:users/{userId}/profile?friendshipSourceType={sourceType}"),
        followers = a1.fromString("www:users/{userId}/friends#!/followers"),
        following = a1.fromString("www:users/{userId}/friends#!/following"),
        report = function(a1_2) -- Line: 15; upvalues: a1 (val)
            return a1.fromString("www:abusereport/embedded/chat?id={userId}&{actionName}&{conversationId}&{redirecturl}")({
                actionName = "chat",
                userId = a1_2.userId,
                conversationId = a1_2.conversationId,
                redirecturl = a1.fromString("www:home")(),
            })
        end,
        appsflyer = function(a1_2) -- Line: 28; upvalues: a1 (val)
            return a1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
                mobileUrl = a1.fromString("mobilenav:profile?userId={userId}&friendshipSourceType={sourceType}")(a1_2),
                webUrl = a1.fromString("www:users/{userId}/profile?friendshipSourceType={sourceType}")(a1_2),
            })
        end,
    }
end