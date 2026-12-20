-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useCtaActionHandlers
-- Decompile time: 12.28 ms

local GuiService = game:GetService("GuiService")
local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local RoactUtils = require(Parent.RoactUtils)
local Localization = require(Parent.Localization)
local SocialCommon = require(Parent.SocialCommon)
local Enums = require(UserList.Common.Enums)
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local FFlagUserListCtaAnalyticsEnabled = require(Parent.SharedFlags).FFlagUserListCtaAnalyticsEnabled
local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local reportCtaActivated = require(UserList.Analytics.reportCtaActivated)
local FFlagUserListRowViewCta = require(UserList.Flags.FFlagUserListRowViewCta)
local useEntitySelectionHandler = require(UserList.Hooks.useEntitySelectionHandler)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local ButtonTypes = Enums.ButtonTypes
local TextKeys = require(UserList.Common.TextKeys)

require(UserList.Common.Types)

local friendingActions = require(UserList.Cta.friendingActions)
local useFriendingHandlers = require(UserList.Hooks.useFriendingHandlers)
local FFlagUserListClientRowProps = require(Parent.SharedFlags).FFlagUserListClientRowProps
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local NotificationTypeList = GuiService:GetNotificationTypeList()

return function(a1)
    -- Line: 40
    -- upvalues: useDispatch (val), React (val), useLocalization (val), TextKeys (val)
    -- upvalues: FFlagUserListCtaAnalyticsEnabled (val), FFlagUserRowCtaAnalytics (val)
    -- upvalues: FFlagUserListCanonicalCtaAnalytics (val), FFlagUserListRowViewCta (val)
    -- upvalues: useEntitySelectionHandler (val), FFlagUserListClientRowProps (val), SetCurrentToastMessage (val)
    -- upvalues: friendingActions (val), useFriendingHandlers (val), ButtonTypes (val), reportCtaActivated (val)
    -- upvalues: EnteredChatFromEntryPoint (val), GuiService (val), NotificationTypeList (val), Enums (val)
    local u2 = useDispatch()
    local u6 = React.useRef({})
    local u33 = useLocalization({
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
    local friendshipOriginSourceType = if not a1 then nil else a1.friendshipOriginSourceType
    local chatEntryPoint = if not a1 then nil else a1.chatEntryPoint
    local onCtaActivated = nil

    if FFlagUserListCtaAnalyticsEnabled and not FFlagUserRowCtaAnalytics then
        onCtaActivated = if not a1 then nil else a1.onCtaActivated
    end

    local analytics = nil

    if FFlagUserListCanonicalCtaAnalytics then
        analytics = if not a1 then nil else a1.analytics
    end

    local u66 = nil

    if FFlagUserListRowViewCta then
        local v1 = {friendshipOriginSourceType or false}
        u66 = useEntitySelectionHandler(
            nil,
            (React.useMemo(
                function() -- Line: 75; upvalues: friendshipOriginSourceType (val)
                    return {friendshipOriginSourceType = friendshipOriginSourceType}
                end,
                v1
            ))
        )
    end

    local u84 = nil

    if FFlagUserListClientRowProps then
        local v2 = {u2}
        u84 = useFriendingHandlers({
            showToast = React.useCallback(
                function(a1, a2)
                    -- Line: 83
                    -- upvalues: u2 (val), SetCurrentToastMessage (upval), friendingActions (upval)
                    -- types: a1: string, a2: boolean
                    local v1 = {
                        isLocalized = true,
                        toastMessage = a1,
                        toastIcon = if not a2 then friendingActions.FRIEND_ADD_ICON else nil,
                    }
                    u2(SetCurrentToastMessage(v1))
                end,
                v2
            ),
            friendshipOriginSourceType = friendshipOriginSourceType,
        })
    end

    return (React.useMemo(
        function()
            -- Line: 97
            -- upvalues: ButtonTypes (upval), FFlagUserListCtaAnalyticsEnabled (upval), onCtaActivated (ref)
            -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval), FFlagUserRowCtaAnalytics (upval)
            -- upvalues: reportCtaActivated (upval), analytics (ref), chatEntryPoint (val), u2 (val)
            -- upvalues: EnteredChatFromEntryPoint (upval), GuiService (upval), NotificationTypeList (upval), u6 (val)
            -- upvalues: FFlagUserListClientRowProps (upval), u84 (ref), friendingActions (upval)
            -- upvalues: friendshipOriginSourceType (val), u33 (val), FFlagUserListRowViewCta (upval), u66 (ref)
            -- upvalues: Enums (upval)
            local v1 = {}

            v1[ButtonTypes.Chat] = function(a1, a2)
                -- Line: 99
                -- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), onCtaActivated (upval), ButtonTypes (upval)
                -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval), FFlagUserRowCtaAnalytics (upval)
                -- upvalues: reportCtaActivated (upval), analytics (upval), chatEntryPoint (upval), u2 (upval)
                -- upvalues: EnteredChatFromEntryPoint (upval), GuiService (upval), NotificationTypeList (upval)
                -- types: a1: string, a2: number?
                if FFlagUserListCtaAnalyticsEnabled and onCtaActivated ~= nil then
                    onCtaActivated({buttonType = ButtonTypes.Chat, userId = a1})
                end

                if FFlagUserListCanonicalCtaAnalytics and not FFlagUserRowCtaAnalytics then
                    reportCtaActivated(analytics, ButtonTypes.Chat, a1, a2)
                end

                if chatEntryPoint ~= nil then
                    u2(EnteredChatFromEntryPoint(chatEntryPoint))
                end

                GuiService:BroadcastNotification(a1, NotificationTypeList.LAUNCH_CONVERSATION)
            end

            v1[ButtonTypes.Add] = function(a1, a2)
                -- Line: 114
                -- upvalues: u6 (upval), FFlagUserListCtaAnalyticsEnabled (upval), onCtaActivated (upval)
                -- upvalues: ButtonTypes (upval), FFlagUserListCanonicalCtaAnalytics (upval)
                -- upvalues: FFlagUserRowCtaAnalytics (upval), reportCtaActivated (upval), analytics (upval)
                -- upvalues: FFlagUserListClientRowProps (upval), u84 (upval), friendingActions (upval), u2 (upval)
                -- upvalues: friendshipOriginSourceType (upval), u33 (upval)
                -- types: a1: string, a2: number?
                if u6.current[a1] then
                    return
                end

                u6.current[a1] = true

                if FFlagUserListCtaAnalyticsEnabled and onCtaActivated ~= nil then
                    onCtaActivated({buttonType = ButtonTypes.Add, userId = a1})
                end

                if FFlagUserListCanonicalCtaAnalytics and not FFlagUserRowCtaAnalytics then
                    reportCtaActivated(analytics, ButtonTypes.Add, a1, a2)
                end

                if FFlagUserListClientRowProps then
                    (u84[ButtonTypes.Add](
                        a1,
                        function() -- Line: 127; upvalues: friendingActions (upval), a1 (val)
                            friendingActions.refreshCTA(a1)
                        end
                    )):finally(function() -- Line: 130; upvalues: u6 (upval), a1 (val)
                        u6.current[a1] = nil
                    end)
                    return
                end

                ;(friendingActions.executeAddFriend({
                    dispatch = u2,
                    targetUserId = a1,
                    friendshipOriginSourceType = friendshipOriginSourceType,
                    localized = u33,
                })):finally(function() -- Line: 141; upvalues: u6 (upval), a1 (val)
                    u6.current[a1] = nil
                end)
            end

            v1[ButtonTypes.Accept] = function(a1, a2)
                -- Line: 147
                -- upvalues: u6 (upval), FFlagUserListCtaAnalyticsEnabled (upval), onCtaActivated (upval)
                -- upvalues: ButtonTypes (upval), FFlagUserListCanonicalCtaAnalytics (upval)
                -- upvalues: FFlagUserRowCtaAnalytics (upval), reportCtaActivated (upval), analytics (upval)
                -- upvalues: FFlagUserListClientRowProps (upval), u84 (upval), friendingActions (upval), u2 (upval)
                -- upvalues: u33 (upval)
                -- types: a1: string, a2: number?
                if u6.current[a1] then
                    return
                end

                u6.current[a1] = true

                if FFlagUserListCtaAnalyticsEnabled and onCtaActivated ~= nil then
                    onCtaActivated({buttonType = ButtonTypes.Accept, userId = a1})
                end

                if FFlagUserListCanonicalCtaAnalytics and not FFlagUserRowCtaAnalytics then
                    reportCtaActivated(analytics, ButtonTypes.Accept, a1, a2)
                end

                if FFlagUserListClientRowProps then
                    (u84[ButtonTypes.Accept](
                        a1,
                        function() -- Line: 160; upvalues: friendingActions (upval), a1 (val)
                            friendingActions.refreshCTA(a1)
                        end
                    )):finally(function() -- Line: 163; upvalues: u6 (upval), a1 (val)
                        u6.current[a1] = nil
                    end)
                    return
                end

                ;(friendingActions.executeAcceptFriendRequest({dispatch = u2, targetUserId = a1, localized = u33})):finally(function()
                    -- Line: 173
                    -- upvalues: u6 (upval), a1 (val)
                    u6.current[a1] = nil
                end)
            end

            v1[ButtonTypes.Dismiss] = function(a1, a2)
                -- Line: 179
                -- upvalues: u6 (upval), FFlagUserListCtaAnalyticsEnabled (upval), onCtaActivated (upval)
                -- upvalues: ButtonTypes (upval), FFlagUserListCanonicalCtaAnalytics (upval)
                -- upvalues: FFlagUserRowCtaAnalytics (upval), reportCtaActivated (upval), analytics (upval)
                -- upvalues: FFlagUserListClientRowProps (upval), u84 (upval), friendingActions (upval), u2 (upval)
                -- upvalues: u33 (upval)
                -- types: a1: string, a2: number?
                if u6.current[a1] then
                    return
                end

                u6.current[a1] = true

                if FFlagUserListCtaAnalyticsEnabled and onCtaActivated ~= nil then
                    onCtaActivated({buttonType = ButtonTypes.Dismiss, userId = a1})
                end

                if FFlagUserListCanonicalCtaAnalytics and not FFlagUserRowCtaAnalytics then
                    reportCtaActivated(analytics, ButtonTypes.Dismiss, a1, a2)
                end

                if FFlagUserListClientRowProps then
                    (u84[ButtonTypes.Dismiss](
                        a1,
                        function() -- Line: 192; upvalues: friendingActions (upval), a1 (val)
                            friendingActions.refreshCTA(a1)
                        end
                    )):finally(function() -- Line: 195; upvalues: u6 (upval), a1 (val)
                        u6.current[a1] = nil
                    end)
                    return
                end

                ;(friendingActions.executeDeclineFriendRequest({dispatch = u2, targetUserId = a1, localized = u33})):finally(function()
                    -- Line: 205
                    -- upvalues: u6 (upval), a1 (val)
                    u6.current[a1] = nil
                end)
            end

            local View = ButtonTypes.View
            v1[View] = if not FFlagUserListRowViewCta then
                nil
            else
                function(a1, a2)
                    -- Line: 212
                    -- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), onCtaActivated (upval), ButtonTypes (upval)
                    -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval), FFlagUserRowCtaAnalytics (upval)
                    -- upvalues: reportCtaActivated (upval), analytics (upval), u66 (upval), Enums (upval)
                    -- types: a1: string, a2: number?
                    if FFlagUserListCtaAnalyticsEnabled and onCtaActivated ~= nil then
                        onCtaActivated({buttonType = ButtonTypes.View, userId = a1})
                    end

                    if FFlagUserListCanonicalCtaAnalytics and not FFlagUserRowCtaAnalytics then
                        reportCtaActivated(analytics, ButtonTypes.View, a1, a2)
                    end

                    u66(a1, Enums.EntityType.User)
                end

            return v1
        end,
        {
            u2,
            u33,
            friendshipOriginSourceType,
            onCtaActivated,
            chatEntryPoint,
            analytics,
            u66,
            u84,
        }
    ))
end