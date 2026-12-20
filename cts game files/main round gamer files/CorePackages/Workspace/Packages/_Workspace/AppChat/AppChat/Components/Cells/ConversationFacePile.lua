-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.ConversationFacePile
-- Decompile time: 18.24 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Logger = (require(Parent.Loggers)).Logger
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Foundation = require(Parent.Foundation)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local escapeRichFormatting = require(Parent.InlineRichText).escapeRichFormatting
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u60 = Logger:new(script.Name)
local useFoundationPresence = require(AppChat.Hooks.useFoundationPresence)
local UserPresence = Foundation.Enums.UserPresence
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u73 = DataHydration.Presence.PresenceStore.get()

local function groupPresenceAggregateEquals(a1, a2) -- Line: 32; types: a1: table, a2: table
    local v1 = false

    if a1.hasInExperienceUser == a2.hasInExperienceUser then
        v1 = a1.hasOnlineUser == a2.hasOnlineUser
    end

    return v1
end

local function getParticipantId(a1) -- Line: 65
    if type(a1) ~= "table" then
        if a1 ~= nil then
            return (tostring(a1))
        end

        return nil
    end

    local id = a1.id or a1.userId

    if id ~= nil then
        return (tostring(id))
    end

    return nil
end

local function getNonEmptyLocalUserId(a1) -- Line: 74
    if a1 ~= nil and a1 ~= "" then
        return (tostring(a1))
    end

    return nil
end

local function ConversationFacePileInner(a1)
    -- Line: 82
    -- upvalues: useLocalUserId (val), React (val), useSelector (val), Signals (val), u73 (val), PresenceType (val)
    -- upvalues: groupPresenceAggregateEquals (val), SignalsReact (val), useFoundationPresence (val), UserPresence (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), useIsRobloxSubscriber (val), UserTile (val), LayoutMode (val)
    -- upvalues: escapeRichFormatting (val)
    -- types: a1: table
    local v1, v2, v3
    local conversationId = a1.conversationId
    local v4 = useLocalUserId()
    local localUserId = a1.localUserId
    local v5 = (if localUserId == nil then
        nil
    else
        if localUserId ~= "" then tostring(localUserId) else nil)
        or (if v4 == nil then nil else if v4 ~= "" then tostring(v4) else nil) or ""
    local v6 = {conversationId}
    local v7 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 87; upvalues: conversationId (val)
                if a1 and a1.ChatAppReducer and a1.ChatAppReducer.Conversations then
                    return a1.ChatAppReducer.Conversations[conversationId]
                end

                return nil
            end,
            v6
        ))
    )
    local participants = a1.participants
        or (if not v7 then {} else if not v7.participants then {} else v7.participants)
    local u270 = {}

    if #participants ~= 1 then
        local id_2
        v3 = nil
        v1 = nil

        for i, j in participants, v3, v1 do
            if type(j) ~= "table" then
                v2 = if j == nil then nil else tostring(j)
            else
                id_2 = j.id or j.userId
                v2 = if id_2 == nil then nil else tostring(id_2)
            end

            if v2 and (tostring(v2)) ~= tostring(v5) then
                table.insert(u270, v2)
            end
        end
    else
        table.insert(u270, v5)
    end

    local useMemo = React.useMemo
    v1 = {table.concat(u270, ",")}
    v3 = SignalsReact.useSignalState(
        (useMemo(
            function()
                -- Line: 110
                -- upvalues: Signals (upval), u270 (val), u73 (upval), PresenceType (upval)
                -- upvalues: groupPresenceAggregateEquals (upval)
                return Signals.createComputed(
                    function(a1) -- Line: 111; upvalues: u270 (upval), u73 (upval), PresenceType (upval)
                        local userPresenceType, v1
                        local v2 = false
                        local v3 = false
                        local v4 = nil
                        local v5 = nil

                        for i, j in u270, v4, v5 do
                            v1 = u73.GetPresenceByUserId(j).data(a1)

                            if v1 then
                                userPresenceType = v1.userPresenceType

                                if userPresenceType == PresenceType.InGame
                                    or userPresenceType == PresenceType.InStudio then
                                    v2 = true
                                elseif userPresenceType == PresenceType.Online then
                                    v3 = true
                                end
                            end
                        end

                        return {hasInExperienceUser = v2, hasOnlineUser = v3}
                    end,
                    groupPresenceAggregateEquals
                )
            end,
            v1
        ))
    )
    v1 = u270[1] or v5
    local v8 = useFoundationPresence(v1)
    local None = UserPresence.None

    if not (#u270 >= 2) then
        None = v8.presence
    else
        local hasInExperienceUser = if not v3 then false else v3.hasInExperienceUser
        local hasOnlineUser = if not v3 then false else v3.hasOnlineUser

        if hasInExperienceUser then
            None = UserPresence.InExperience
        elseif hasOnlineUser then
            None = UserPresence.Active
        end
    end

    v2 = nil

    if FFlagEnableBlackbirdCheck and #participants == 2 then
        local id, v9
        local v10 = nil
        local v11 = nil

        for k, n in participants, v10, v11 do
            if type(n) ~= "table" then
                v9 = if n == nil then nil else tostring(n)
            else
                id = n.id or n.userId
                v9 = if id == nil then nil else tostring(id)
            end

            if v9 and (tostring(v9)) ~= tostring(v5) then
                v2 = tostring(v9)
                break
            end
        end
    end

    local v12 = useIsRobloxSubscriber(v2)
    local createElement = React.createElement
    local v13 = {userId = v1, facePileSecondUserId = u270[2] or nil, layoutMode = LayoutMode.wide}
    local titleText = if not a1.titleText then
        a1.titleText
    else
        escapeRichFormatting(a1.titleText)
    v13.title = titleText
    local subtitleText = if not a1.subtitleText then
        a1.subtitleText
    else
        escapeRichFormatting(a1.subtitleText)
    v13.subtitle = subtitleText
    v13.titleStyle = a1.titleStyle
    v13.subtitleStyle = a1.subtitleStyle
    v13.userPresenceType = None
    v13.onActivated = a1.onActivated
    v13.selectable = a1.selectable
    v13.customTextTruncation = Enum.TextTruncate.SplitWord
    v13.trustedConnectionIndicatorEnabled = a1.trustedConnectionIndicatorEnabled
    v13.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v12
    v13.shouldShowUnfilteredChatIndicator = a1.shouldShowUnfilteredChatIndicator

    return createElement(UserTile, v13)
end

return function(a1)
    -- Line: 189
    -- upvalues: u60 (val), React (val), ConversationFacePileInner (val)
    -- types: a1: table
    local conversationId = a1.conversationId

    if conversationId and conversationId ~= "" then
        local v1 = table.clone(a1)
        v1.conversationId = conversationId

        return React.createElement(ConversationFacePileInner, v1)
    end

    u60:warning("conversationId cannot be nil nor an empty string")

    return nil
end