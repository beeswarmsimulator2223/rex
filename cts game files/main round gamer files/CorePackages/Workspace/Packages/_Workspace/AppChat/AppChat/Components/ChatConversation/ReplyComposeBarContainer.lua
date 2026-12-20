-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ReplyComposeBarContainer
-- Decompile time: 10.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ReplyComposeBar = require(script.Parent.ReplyComposeBar)
local populateUserWithState = require(AppChat.Users.populateUserWithState)
local UserProfiles = require(Parent.UserProfiles)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local GetReplyingToStore = require(AppChat.Stores.GetReplyingToStore)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatConversationTelemetryEvents = require(script.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local useProfileName = require(AppChat.Hooks.useProfileName)
local u73 = {
    LayoutOrder = 3,
    unknownUserKey = "Feature.Chat.Label.UnknownUser",
    replyingToYourselfKey = "Feature.Chat.Label.ReplyingToYourself",
    replyingToOthersKey = "Feature.Chat.Label.ReplyingToOthers",
}

function u73.close() -- Line: 46
end

local function getTargetMessageInfoFromSignals(a1, a2, a3) -- Line: 55; types: a1: string?, a2: string?, a3: string?
    return {
        targetMessageSenderId = a1,
        targetMessageId = a2,
        targetMessageLength = if not a3 then nil else #a3,
    }
end

function ReplyComposeBarContainer(a1)
    -- Line: 63
    -- upvalues: Cryo (val), u73 (val), useLocalUserId (val), useTelemetry (val), ChatConversationTelemetryLayer (val)
    -- upvalues: GetReplyingToStore (val), GetConversationMessageStore (val), useSignalState (val), React (val)
    -- upvalues: ChatConversationTelemetryEvents (val), useSelector (val), populateUserWithState (val)
    -- upvalues: FFlagAppChatUseUserProfileHydration (val), useProfileName (val), UserProfiles (val)
    -- upvalues: useLocalization (val), ReplyComposeBar (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u73, a1)
    local v1 = useLocalUserId()
    local u12 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local v2 = GetReplyingToStore(false)
    local u18 = GetConversationMessageStore(false)
    local u21 = useSignalState(v2.getMessageId)
    local v3 = {u21, u18}
    local v4 = React.useMemo(
        function() -- Line: 71; upvalues: u21 (val), u18 (val)
            if u21 == nil then
                return nil
            end

            return u18.messages(false)[u21]
        end,
        v3
    )
    local u33 = if not v4 or not v4.sender_user_id then nil else tostring(v4.sender_user_id)
    local content = if not v4 then nil else v4.content

    React.useEffect(
        function()
            -- Line: 83
            -- upvalues: u12 (val), ChatConversationTelemetryEvents (upval), u33 (val), u21 (val), content (val)
            u12.emit(
                ChatConversationTelemetryEvents.ConversationInputBarReplyComposeRendered,
                {
                    targetMessageSenderId = u33,
                    targetMessageId = u21,
                    targetMessageLength = if not content then nil else #content,
                }
            )
            return function() -- Line: 88
            end
        end,
        {}
    )

    local v5 = useSelector(function(a1) -- Line: 92; upvalues: u33 (val), populateUserWithState (upval)
        local v1 = if not a1 then
            nil
        else
            if not a1.Users then nil else if not u33 then nil else a1.Users[u33]

        if v1 then
            return {targetUser = populateUserWithState(a1, v1)}
        end

        return {}
    end)
    local v6 = nil
    local v7 = nil

    if not FFlagAppChatUseUserProfileHydration then
        v6 = UserProfiles.Hooks.useUserProfilesFetch({
            userIds = if not u33 then {} else {u33},
            query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
        })
    else
        v7 = useProfileName(u33)
    end

    local displayName = if not v5.targetUser or not v5.targetUser.displayName then
        if not FFlagAppChatUseUserProfileHydration then
            if not v6.data then
                u6.unknownUserKey
            else
                if not v6.data.userProfiles then
                    u6.unknownUserKey
                else
                    if not v6.data.userProfiles[1] then
                        u6.unknownUserKey
                    else
                        if not v6.data.userProfiles[1].names then
                            u6.unknownUserKey
                        else
                            UserProfiles.Selectors.getCombinedNameFromId(v6.data, u33)
        else
            v7.combinedName or u6.unknownUserKey
    else
        if v5.targetUser.displayName ~= "" then
            v5.targetUser.displayName
        else
            if not FFlagAppChatUseUserProfileHydration then
                if not v6.data then
                    u6.unknownUserKey
                else
                    if not v6.data.userProfiles then
                        u6.unknownUserKey
                    else
                        if not v6.data.userProfiles[1] then
                            u6.unknownUserKey
                        else
                            if not v6.data.userProfiles[1].names then
                                u6.unknownUserKey
                            else
                                UserProfiles.Selectors.getCombinedNameFromId(v6.data, u33)
            else
                v7.combinedName or u6.unknownUserKey
    local v8 = if displayName ~= u6.unknownUserKey then {} else {replyingToUserName = displayName}

    return React.createElement(
        ReplyComposeBar,
        {
            LayoutOrder = u6.LayoutOrder,
            replyingToUserText = useLocalization({
                replyingToUserText = if not (v1 == u33) then
                    {
                        u6.replyingToOthersKey,
                        DISPLAY_NAME = useLocalization(v8).replyingToUserName or displayName,
                    }
                else
                    u6.replyingToYourselfKey,
            }).replyingToUserText,
            replyingToUserContent = content,
            replyingToUserId = if v8 then nil else if not v5.targetUser then nil else u33,
            onCloseActivated = React.useCallback(
                function()
                    -- Line: 140
                    -- upvalues: u12 (val), ChatConversationTelemetryEvents (upval), u33 (val), u21 (val), content (val)
                    -- upvalues: u6 (val)
                    u12.emit(
                        ChatConversationTelemetryEvents.ConversationInputBarReplyComposeCancelBtnActivated,
                        {
                            targetMessageSenderId = u33,
                            targetMessageId = u21,
                            targetMessageLength = if not content then nil else #content,
                        }
                    )

                    u6.close()
                end,
                {u6.close, u12, u33, u21, content}
            ),
        }
    )
end

return React.memo(ReplyComposeBarContainer)