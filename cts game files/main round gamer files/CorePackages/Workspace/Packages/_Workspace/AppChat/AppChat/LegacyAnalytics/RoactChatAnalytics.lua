-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.RoactChatAnalytics
-- Decompile time: 3.71 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Cryo = require(Parent.Cryo)
local u9 = {}
u9.__index = u9
u9.DiagCounters = {
    FetchedOlderConversation = game:DefineFastString("RoactChatFetchedOlderConversationCounter", "RoactChatFetchedOlderConversation"),
    UserLoadedChat = game:DefineFastString("RoactChatUserLoadedCounter", "RoactChatUserLoaded"),
}
u9.DiagCounters.ChatDetailsProfile = game:DefineFastString("RoactChatNavigationChatDetailsProfileCounter", "RoactChatNavigationChatDetailsProfile")
u9.DiagCounters.ChatConversationProfile = game:DefineFastString("RoactChatNavigationChatConversationProfileCounter", "RoactChatNavigationChatConversationProfile")
u9.NavigationEvents = {ChatDetailsProfile = "ChatDetailsProfile", ChatConversationProfile = "ChatConversationProfile"}
local u38 = {
    [u9.NavigationEvents.ChatConversationProfile] = {subpage = "peekView", page = "playerProfile", btn = "chatIcon"},
}
u38[u9.NavigationEvents.ChatDetailsProfile] = {subpage = "peekView", page = "playerProfile", btn = "chatDetailsMenu"}

function u9.new(a1, a2) -- Line: 44; upvalues: u9 (val)
    assert(a2, "RoactChatAnalytics must be passed the ID of the local user")

    local v1 = {
        hasAlreadyFetchedOlderConversations = false,
        _diagImpl = a1.Diag,
        _eventStreamImpl = a1.EventStream,
        localUserId = a2,
    }
    setmetatable(v1, u9)

    return v1
end

function u9.userFetchedOlderConversations(a1) -- Line: 58; upvalues: u9 (val)
    if a1.hasAlreadyFetchedOlderConversations then
        return
    end

    a1.hasAlreadyFetchedOlderConversations = true
    a1._eventStreamImpl:setRBXEventStream(
        "roactChat",
        "userFetchedOlderConversations",
        {uid = a1.localUserId}
    )

    a1._diagImpl:reportCounter(u9.DiagCounters.FetchedOlderConversation, 1)
end

function u9.loadGameLinkCardInChat(a1, a2, a3) -- Line: 76
    a1._eventStreamImpl:setRBXEventStream(
        "roactChat",
        "loadGameLinkCardInChat",
        {uid = a1.localUserId, cid = tostring(a2), pid = tostring(a3)}
    )
end

function u9.userLoadedChat(a1) -- Line: 87; upvalues: u9 (val)
    a1._eventStreamImpl:setRBXEventStream(
        "roactChat",
        "userLoadedChat",
        {uid = a1.localUserId}
    )

    a1._diagImpl:reportCounter(u9.DiagCounters.UserLoadedChat, 1)
end

function u9.navigate(a1, a2) -- Line: 99; upvalues: u38 (val), u9 (val), Cryo (val)
    assert(u38[a2], "Invalid navigation option given")
    a1._diagImpl:reportCounter(u9.DiagCounters[a2], 1)

    a1._eventStreamImpl:setRBXEventStream(
        "chat",
        "buttonClick",
        (Cryo.Dictionary.join(
            {uid = a1.localUserId},
            u38[a2]
        ))
    )
end

return u9