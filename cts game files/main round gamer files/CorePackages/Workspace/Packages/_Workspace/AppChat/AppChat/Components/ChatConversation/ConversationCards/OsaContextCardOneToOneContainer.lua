-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationCards.OsaContextCardOneToOneContainer
-- Decompile time: 26.96 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local OsaContextCardOneToOne = require(AppChat.Components.ChatConversation.ConversationCards.OsaContextCardOneToOne)
local getThumbnailsForUserIds = require(AppChat.Users.getThumbnailsForUserIds)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local AppChatNetworking = require(Parent.AppChatNetworking)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)
local u50 = (require(AppChat.Logger)):new(script.Name)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
local useProfileName = require(AppChat.Hooks.useProfileName)
local DataStatus = require(Parent.DataHydration).DataStatus
local getCombinedNameFromId = UserProfiles.Selectors.getCombinedNameFromId
local getUsernameFromId = UserProfiles.Selectors.getUsernameFromId
local API = AppChatNetworking.rodux.GetConversationDetails.API
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local useIsGuiInChatVisible = require(AppChat.Hooks.useIsGuiInChatVisible)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useRecordModalSequenceResponseForConversation = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useIsChatUserMessagesEnabled = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: useDispatch (val), useGetOneToOneFriendIdFromConversationId (val), useChatPagePadding (val)
    -- upvalues: React (val), useIsChatUserMessagesEnabled (val), useIsRobloxSubscriber (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), FFlagAppChatUseUserProfileHydration (val), useProfileName (val)
    -- upvalues: useUserProfilesFetch (val), UserProfiles (val), useRecordModalSequenceResponseForConversation (val)
    -- upvalues: useGetConversationFromId (val), AppChatNetworking (val), useIsGuiInChatVisible (val), useSelector (val)
    -- upvalues: RoduxNetworking (val), API (val), u50 (val), getUsernameFromId (val), getCombinedNameFromId (val)
    -- upvalues: getThumbnailsForUserIds (val), Foundation (val), OsaContextCardOneToOne (val), DataStatus (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u6 = useGetOneToOneFriendIdFromConversationId(a1.conversationId) or ""
    local u8 = useChatPagePadding()
    local useMemo = React.useMemo
    local v1 = {u8.left, u8.right}
    local v2 = useMemo(
        function() -- Line: 44; upvalues: u8 (val)
            return {left = UDim.new(0, u8.left), right = UDim.new(0, u8.right)}
        end,
        v1
    )
    local v3 = useIsChatUserMessagesEnabled()
    v1 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else if u6 == "" then nil else u6)
    local u43 = nil
    local v4 = nil

    if not FFlagAppChatUseUserProfileHydration then
        u43 = useUserProfilesFetch({
            overrideRetryCount = 4,
            userIds = {u6},
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
    else
        v4 = useProfileName(u6)
    end

    local u47, u48 = React.useState(false)
    local u54 = useRecordModalSequenceResponseForConversation(a1.conversationId)
    local v5 = {u6}
    local v6 = React.useCallback(
        function() -- Line: 72; upvalues: a1 (val), u6 (val)
            if a1.openViewProfile then
                a1.openViewProfile(u6)
            end
        end,
        v5
    )
    local u64 = useGetConversationFromId(a1.conversationId)
    local u72 = u64

    if u72 then
        u72 = u64.osaAcknowledgementStatus
            == AppChatNetworking.Constants.OsaAcknowledgementStatusResponse.Unacknowledged
    end

    local v7 = React.useRef(nil)
    local v8 = useIsGuiInChatVisible(
        v7,
        {v7.current}
    )
    local u84 = if not u72 then false else v8
    local u89 = useSelector(function(a1_2) -- Line: 87; upvalues: AppChatNetworking (upval), a1 (val)
        return AppChatNetworking.rodux.RecordModalSequenceResponse.getStatus(a1_2, a1.conversationId)
    end)
    local v9, u94 = React.useState(nil)
    local v10, u99 = React.useState(nil)
    local useEffect = React.useEffect
    local v11 = {u72, u84, u89, u54, u47, u2, a1.conversationId}

    useEffect(
        function()
            -- Line: 95
            -- upvalues: u72 (val), u84 (val), u89 (val), RoduxNetworking (upval), u47 (val), u54 (val), u48 (val)
            -- upvalues: u64 (val), u2 (val), API (upval), a1 (val), u50 (upval)
            if u72
                and u84
                and u89 ~= RoduxNetworking.Enum.NetworkStatus.Fetching
                and not u47
                and u54 then
                ((u54("record_has_seen", "conversation_inline_top_modal", nil, "OsaContextCard")):andThen(function()
                    -- Line: 104
                    -- upvalues: u48 (upval), u64 (upval), u2 (upval), API (upval), a1 (upval)
                    u48(true)

                    if u64 and u64.source ~= "friends" then
                        u2(API(a1.conversationId))
                    end
                end)):catch(function(a1) -- Line: 112; upvalues: u50 (upval)
                    u50:error("Error in OsaContextCardOneToOneContainer -> recordModalSequenceResponseForConversation -> record_has_seen: " .. (tostring(a1)))
                end)
            end
        end,
        v11
    )

    local useEffect_2 = React.useEffect
    v11 = {}
    local data = if not FFlagAppChatUseUserProfileHydration then u43.data else nil
    v11[1] = u6
    v11[2] = data

    useEffect_2(
        function()
            -- Line: 131
            -- upvalues: FFlagAppChatUseUserProfileHydration (upval), u43 (ref), u6 (val), getUsernameFromId (upval)
            -- upvalues: u94 (val), u99 (val), getCombinedNameFromId (upval)
            if not FFlagAppChatUseUserProfileHydration and u43.data and u6 then
                local v1 = getUsernameFromId(u43.data, u6)
                u94(if not v1 then nil else "@" .. v1)
                u99(getCombinedNameFromId(u43.data, u6))
            end
        end,
        v11
    )

    v11 = {u6}
    local v12 = React.useMemo(
        function() -- Line: 139; upvalues: getThumbnailsForUserIds (upval), u6 (val)
            return getThumbnailsForUserIds({u6})[1]
        end,
        v11
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v13 = {}
    local createElement_2 = React.createElement
    local v14 = {
        displayName = if not FFlagAppChatUseUserProfileHydration then v10 else v4.combinedName,
    }
    v14.username = if not FFlagAppChatUseUserProfileHydration then
        v9
    else
        if not v4.username then nil else "@" .. v4.username
    v14.avatarThumbnail = v12
    v14.onAvatarActivated = v6
    v14.hasError = if not FFlagAppChatUseUserProfileHydration then
        not not u43.error
    else
        v4.status == DataStatus.Failed
    v14.isChatUserMessagesEnabled = v3
    v14.ref = v7
    v14.userId = u6
    v14.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v1
    v13.OsaContextCardOneToOne = createElement_2(OsaContextCardOneToOne, v14)

    return (createElement(
        View,
        {
            tag = "col size-full-0 auto-y align-x-center padding-top-xxlarge padding-bottom-large",
            padding = v2,
        },
        v13
    ))
end)