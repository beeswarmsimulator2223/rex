-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFriendsChatBubbleMessageListViewModel
-- Decompile time: 16.44 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.ChatUIPrimitives.MessageList)

local ExpChatShared = require(Parent.ExpChatShared)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local GetConversationMessageListStore = require(Parent.AppChat.GetConversationMessageListStore)
local fetchOlderMessages = require(Parent.AppChat.fetchOlderMessages)
local useChatPlatform = require(Parent.ExpChatIntegration.useChatPlatform)
local FFlagFriendsChatPaginateOlderMessages = require(FriendsChat.Flags.FFlagFriendsChatPaginateOlderMessages)
local FIntFriendsChatBubbleMaxMessages = require(FriendsChat.Flags.FIntFriendsChatBubbleMaxMessages)
local useConversationEnvelopes = require(script.Parent.Parent.Message.BubbleEnvelopes.useConversationEnvelopes)
local getLocalUserId = require(script.Parent.Parent.Utils.getLocalUserId)
local useChatWindowReport = require(script.Parent.Parent.Utils.useChatWindowReport)
local useLocalize = require(script.Parent.Parent.Utils.useLocalize)

require(script.Parent.FriendsChatBubbleMessageListView)

local FriendsChatOsaSystemMessage = require(script.Parent.FriendsChatOsaSystemMessage)
local getOsaParticipantUserId = require(script.Parent.getOsaParticipantUserId)
local u92 = React.createBinding(0)
local u98 = ExpChatShared.Logger:new(script.Name)

local function isSameOsaState(a1, a2) -- Line: 67; types: a1: table, a2: table
    local v1 = false

    if a1.hasRecord == a2.hasRecord then
        v1 = false

        if a1.osaUserId == a2.osaUserId then
            v1 = a1.hasOlderPage == a2.hasOlderPage
        end
    end

    return v1
end

local function isBelowHideThreshold(a1) -- Line: 71; upvalues: ExpChatShared (val); types: a1: number
    return a1 < ExpChatShared.Config.ChatWindowMessageHideRootFadeThreshold
end

local function getTopFadeSequence(a1) -- Line: 77; types: a1: table
    local v1 = a1[1]
    local v2 = a1[2]

    if not (v2 <= 0) and not (v1 <= v2) then
        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(v2 / v1, 0),
            (NumberSequenceKeypoint.new(1, 0)),
        })
    end

    return NumberSequence.new(0)
end

return function(a1)
    -- Line: 89
    -- upvalues: useLocalize (val), React (val), getTopFadeSequence (val), useConversationEnvelopes (val)
    -- upvalues: FFlagFriendsChatPaginateOlderMessages (val), FIntFriendsChatBubbleMaxMessages (val), Signals (val)
    -- upvalues: GetConversationStore (val), GetConversationMessageListStore (val), getOsaParticipantUserId (val)
    -- upvalues: isSameOsaState (val), SignalsReact (val), FriendsChatOsaSystemMessage (val), useChatPlatform (val)
    -- upvalues: getLocalUserId (val), fetchOlderMessages (val), u98 (val), u92 (val), isBelowHideThreshold (val)
    -- upvalues: useChatWindowReport (val)
    -- types: a1: table
    local u2 = useLocalize()
    local u6, u7 = React.useBinding(0)
    local u12 = React.useCallback(
        function(a1) -- Line: 93; upvalues: u7 (val); types: a1: userdata
            u7(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local u16 = React.useRef(nil)
    local v1 = {u12}

    React.useEffect(
        function() -- Line: 98; upvalues: u16 (val), u12 (val)
            local current = u16.current

            if current then
                u12(current)
            end
        end,
        v1
    )

    local u26, u27 = React.useBinding(0)
    local v2 = {u26, u27}
    local u34 = React.useCallback(
        function(a1) -- Line: 106; upvalues: u26 (val), u27 (val); types: a1: userdata
            local v1 = math.clamp(a1.Y, 0, 16)

            if v1 ~= u26:getValue() then
                u27(v1)
            end
        end,
        v2
    )
    local v3 = {u6, u26}
    local v4 = React.useMemo(
        function() -- Line: 113; upvalues: React (upval), u6 (val), u26 (val), getTopFadeSequence (upval)
            return (React.joinBindings({u6, u26})):map(getTopFadeSequence)
        end,
        v3
    )
    local conversationId = a1.conversationId
    local u46 = useConversationEnvelopes({conversationId = conversationId, shouldReadMessages = a1.hasConversationId})
    local u51 = if not FFlagFriendsChatPaginateOlderMessages then
        nil
    else
        if FIntFriendsChatBubbleMaxMessages ~= 0 then
            nil
        else
            if not a1.isRealConversation then nil else conversationId
    local u54 = u51 ~= nil
    local v5 = {conversationId, u54}
    local v6 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 134
                -- upvalues: Signals (upval), GetConversationStore (upval), conversationId (val), u54 (val)
                -- upvalues: GetConversationMessageListStore (upval), getOsaParticipantUserId (upval)
                -- upvalues: isSameOsaState (upval)
                return Signals.createComputed(
                    function(a1)
                        -- Line: 135
                        -- upvalues: GetConversationStore (upval), conversationId (upval), u54 (upval)
                        -- upvalues: GetConversationMessageListStore (upval), getOsaParticipantUserId (upval)
                        local v1 = GetConversationStore(a1).getConversation(conversationId, a1)
                        local v2 = if not u54 then
                            nil
                        else
                            GetConversationMessageListStore(a1).getMetadata(conversationId, a1)
                        local v3 = {hasRecord = v1 ~= nil, osaUserId = getOsaParticipantUserId(v1)}
                        local v4 = false

                        if v2 ~= nil then
                            v4 = false

                            if v2.nextPageCursor ~= nil then
                                v4 = not v2.fetchedOldest
                            end
                        end

                        v3.hasOlderPage = v4

                        return v3
                    end,
                    isSameOsaState
                )
            end,
            v5
        ))
    )
    local osaUserId = v6.osaUserId
    local u76 = if osaUserId == nil then
        "end"
    else
        if not a1.shouldOpenToOsaSystemMessage then "end" else "start"
    local hasLoadedNewestPage = not a1.isRealConversation or v6.hasRecord

    if hasLoadedNewestPage then
        hasLoadedNewestPage = true

        if u76 ~= "end" then
            hasLoadedNewestPage = a1.hasLoadedNewestPage
        end
    end

    local shouldOpenToOsaSystemMessage = a1.shouldOpenToOsaSystemMessage

    if FFlagFriendsChatPaginateOlderMessages then
        local v7 = React.useRef(nil)

        if hasLoadedNewestPage then
            if v7.current == nil or v7.current.conversationId ~= conversationId then
                v7.current = {
                    conversationId = conversationId,
                    atDisclosure = a1.shouldOpenToOsaSystemMessage,
                }
            end
        end

        local current = v7.current

        if current ~= nil and current.conversationId == conversationId then
            shouldOpenToOsaSystemMessage = current.atDisclosure
        end
    end

    local u148 = if u54
        and (not a1.hasLoadedNewestPage or not shouldOpenToOsaSystemMessage and v6.hasOlderPage) then
        nil
    else
        osaUserId
    local chatWindowSettings = a1.chatWindowSettings
    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local v8 = {conversationId, u148, chatWindowSettings, isSpatialUIEnabled, u2}
    local u178 = React.useMemo(
        function()
            -- Line: 185
            -- upvalues: u148 (val), React (upval), FriendsChatOsaSystemMessage (upval), conversationId (val)
            -- upvalues: chatWindowSettings (val), isSpatialUIEnabled (val), u2 (val)
            if u148 == nil then
                return nil
            end

            return React.createElement(
                FriendsChatOsaSystemMessage,
                {
                    conversationId = conversationId,
                    userId = u148,
                    chatWindowSettings = chatWindowSettings,
                    isSpatialUIEnabled = isSpatialUIEnabled,
                    localize = u2,
                }
            )
        end,
        v8
    )
    local getTransparencyStore = useChatPlatform().getTransparencyStore
    local v9 = {getTransparencyStore}
    local u187 = React.useCallback(
        function() -- Line: 201; upvalues: getTransparencyStore (val)
            getTransparencyStore(false).resetAllTransparency()
        end,
        v9
    )
    local u189 = getLocalUserId()
    local v10 = {u46, u189, u178, u76, u187, u34, u51}
    v9 = React.useMemo(
        function()
            -- Line: 207
            -- upvalues: u51 (val), fetchOlderMessages (upval), u98 (upval), u46 (val), u189 (val), u178 (val)
            -- upvalues: u76 (val), u187 (val), u34 (val)
            local v1 = nil

            if u51 ~= nil then
                local u2 = u51

                function v1() -- Line: 211; upvalues: fetchOlderMessages (upval), u2 (val), u98 (upval)
                    (fetchOlderMessages(u2)):catch(function(a1) -- Line: 212; upvalues: u98 (upval), u2 (upval)
                        u98:warning((("Failed to fetch older messages for %*: %*"):format(u2, (tostring(a1)))))
                    end)
                end
            end

            return {
                displayMode = "bubble",
                maxGroupGapMs = 300000,
                getMessageEnvelopes = u46.getEnvelopes,
                observingUserId = if not u189 then nil else tostring(u189),
                header = u178,
                initialScrollPosition = u76,
                onUserScrollInput = u187,
                onCanvasPositionChanged = u34,
                onNearOldestMessage = v1,
            }
        end,
        v10
    )
    local textTransparency = a1.textTransparency

    if not textTransparency then
        textTransparency = u92
    end

    local v11 = {textTransparency}

    return {
        layoutOrder = a1.layoutOrder,
        conversationId = conversationId,
        isReady = hasLoadedNewestPage,
        topInset = a1.topInset,
        textTransparency = textTransparency,
        messagesVisible = React.useMemo(
            function() -- Line: 241; upvalues: textTransparency (val), isBelowHideThreshold (upval)
                return textTransparency:map(isBelowHideThreshold)
            end,
            v11
        ),
        topFade = v4,
        maskRef = u16,
        onMaskAbsoluteSizeChanged = u12,
        onSlotAbsoluteSizeChanged = useChatWindowReport(a1.onAbsoluteSizeChanged),
        onSlotAbsolutePositionChanged = useChatWindowReport(a1.onAbsolutePositionChanged),
        onHovered = a1.onHovered,
        onUnhovered = a1.onUnhovered,
        messageListProps = v9,
    }
end