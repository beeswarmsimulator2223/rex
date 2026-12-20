-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useCTAActionHandlers
-- Decompile time: 4.63 ms

local GuiService = game:GetService("GuiService")
local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SocialCommon = require(Parent.SocialCommon)
local Localization = require(Parent.Localization)
local FriendsNetworking = require(Parent.FriendsNetworking)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalUserId = RobloxAppHooks.useLocalUserId
local useLocalization = Localization.Hooks.useLocalization
local EnteredChatFromEntryPoint = require(Parent.AppChat.EnteredChatFromEntryPoint)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local FriendshipOriginSourceType = FriendsNetworking.Enums.FriendshipOriginSourceType
local ButtonTypes = require(Parent.UserList).Enums.ButtonTypes
local TextKeys = require(SocialTabsPage.Common.TextKeys)

require(SocialTabsPage.Common.Types)

local friendingActions = require(SocialTabsPage.Utils.friendingActions)
local NotificationTypeList = GuiService:GetNotificationTypeList()

return function()
    -- Line: 31
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), useLocalization (val), TextKeys (val)
    -- upvalues: ButtonTypes (val), EnteredChatFromEntryPoint (val), ChatEntryPointNames (val), GuiService (val)
    -- upvalues: NotificationTypeList (val), friendingActions (val), FriendshipOriginSourceType (val)
    local u1 = useDispatch()
    local u3 = useLocalUserId()
    local u7 = React.useRef({})
    local u34 = useLocalization({
        friendRequestSent = TextKeys.FriendRequestSent,
        friendAdded = TextKeys.FriendAdded,
        invalidTargetUserError = TextKeys.InvalidTargetUserError,
        alreadyFriendError = TextKeys.AlreadyFriendError,
        maxFriendsError = TextKeys.MaxFriendsError,
        invalidNicknameError = TextKeys.InvalidNicknameError,
        unauthorizedError = TextKeys.UnauthorizedError,
        userBannedError = TextKeys.UserBannedError,
        userBlockedError = TextKeys.UserBlockedError,
        userNotPassedCaptchaError = TextKeys.UserNotPassedCaptchaError,
        tooManyRequestsError = TextKeys.TooManyRequestsError,
        defaultFriendingError = TextKeys.DefaultFriendingError,
    })

    return React.useMemo(
        function()
            -- Line: 51
            -- upvalues: ButtonTypes (upval), u1 (val), EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval)
            -- upvalues: GuiService (upval), NotificationTypeList (upval), u7 (val), friendingActions (upval), u3 (val)
            -- upvalues: FriendshipOriginSourceType (upval), u34 (val)
            local v1 = {}

            v1[ButtonTypes.Chat] = function(a1)
                -- Line: 53
                -- upvalues: u1 (upval), EnteredChatFromEntryPoint (upval), ChatEntryPointNames (upval)
                -- upvalues: GuiService (upval), NotificationTypeList (upval)
                -- types: a1: string
                u1(EnteredChatFromEntryPoint(ChatEntryPointNames.SocialTab))
                GuiService:BroadcastNotification(a1, NotificationTypeList.LAUNCH_CONVERSATION)
            end

            v1[ButtonTypes.Add] = function(a1)
                -- Line: 58
                -- upvalues: u7 (upval), friendingActions (upval), u1 (upval), u3 (upval)
                -- upvalues: FriendshipOriginSourceType (upval), u34 (upval)
                -- types: a1: string
                if u7.current[a1] then
                    return
                end

                u7.current[a1] = true
                ;(friendingActions.executeAddFriend({
                    dispatch = u1,
                    currentUserId = u3,
                    targetUserId = a1,
                    friendshipOriginSourceType = FriendshipOriginSourceType.UserProfile.rawValue(),
                    localized = u34,
                })):finally(function() -- Line: 71; upvalues: u7 (upval), a1 (val)
                    u7.current[a1] = nil
                end)
            end

            v1[ButtonTypes.Accept] = function(a1)
                -- Line: 76
                -- upvalues: u7 (upval), friendingActions (upval), u1 (upval), u3 (upval), u34 (upval)
                -- types: a1: string
                if u7.current[a1] then
                    return
                end

                u7.current[a1] = true
                ;(friendingActions.executeAcceptFriendRequest({dispatch = u1, currentUserId = u3, targetUserId = a1, localized = u34})):finally(function()
                    -- Line: 88
                    -- upvalues: u7 (upval), a1 (val)
                    u7.current[a1] = nil
                end)
            end

            return v1
        end,
        {u1, u3, u34}
    )
end