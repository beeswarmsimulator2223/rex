-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.useSmartSuggestions
-- Decompile time: 19.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local useCanAccessParty = require(Parent.Squads.useCanAccessParty)
local RoactRodux = require(Parent.RoactUtils).Hooks.RoactRodux
local useSelector = RoactRodux.useSelector
local useStore = RoactRodux.useStore
local Constants = require(AppChat.Components.EventReceivers.Constants)

require(AppChat.Components.EventReceivers.PlatformChatConversationTypes)

local useRealtimePlatformChatConversation = require(AppChat.Components.EventReceivers.useRealtimePlatformChatConversation)
local getDeepValue = require(AppChat.Utils.getDeepValue)
local MessageModel = require(AppChat.Models.MessageModel)
local Types = require(script.Parent.Types)
local SmartSuggestionActionHandler = require(script.Parent.SmartSuggestionActionHandler)
local fetchSmartSuggestions = require(script.Parent.fetchSmartSuggestions)
local useStartPartySuggestion = require(script.Parent.useStartPartySuggestion)
local createSmartSuggestionActionHandler = SmartSuggestionActionHandler.createSmartSuggestionActionHandler
local SuggestionType = Types.SuggestionType

local function getConversationMessages(a1, a2) -- Line: 48; upvalues: getDeepValue (val); types: a2: string?
    if a2 == nil then
        return nil
    end

    local v1 = getDeepValue(a1, (("ChatAppReducer.Conversations.%*"):format(a2)))

    if v1 ~= nil and v1.messages ~= nil then
        return v1.messages
    end

    return nil
end

local function getLatestUserMessageId(a1, a2)
    -- Line: 61
    -- upvalues: getDeepValue (val), OrderedMap (val), MessageModel (val)
    -- types: a2: string?
    local messages

    if a2 ~= nil then
        local v1 = getDeepValue(a1, (("ChatAppReducer.Conversations.%*"):format(a2)))
        messages = if v1 == nil then nil else if v1.messages ~= nil then v1.messages else nil
    else
        messages = nil
    end

    if messages ~= nil and messages.keys ~= nil and messages.values ~= nil then
        local v2

        for i = OrderedMap.Length(messages), 1, -1 do
            v2 = OrderedMap.GetByIndex(messages, i)

            if v2 and v2.senderType == MessageModel.SenderTypes.User then
                return v2.id
            end
        end

        return nil
    end

    return nil
end

local function isMessageCommitted(a1, a2, a3)
    -- Line: 77
    -- upvalues: getDeepValue (val), OrderedMap (val)
    -- types: a2: string, a3: string
    local messages, v1

    if a2 ~= nil then
        v1 = getDeepValue(a1, (("ChatAppReducer.Conversations.%*"):format(a2)))
        messages = if v1 == nil then nil else if v1.messages ~= nil then v1.messages else nil
    else
        messages = nil
    end

    v1 = false

    if messages ~= nil then
        v1 = false

        if messages.values ~= nil then
            v1 = OrderedMap.Get(messages, a3) ~= nil
        end
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 82
    -- upvalues: useCanAccessParty (val), useStartPartySuggestion (val), useStore (val), React (val)
    -- upvalues: getLatestUserMessageId (val), useSelector (val), createSmartSuggestionActionHandler (val), Cryo (val)
    -- upvalues: SuggestionType (val), fetchSmartSuggestions (val), Constants (val), getDeepValue (val)
    -- upvalues: OrderedMap (val), useRealtimePlatformChatConversation (val)
    -- types: a1: string, a2: function, a3: function
    local v1 = useStartPartySuggestion(a1, (useCanAccessParty()))
    local canStartParty = v1.canStartParty
    local startParty = v1.startParty
    local u12 = useStore()
    local v2 = {a1}
    local u21 = useSelector(
        (React.useCallback(
            function(a1_2) -- Line: 92; upvalues: getLatestUserMessageId (upval), a1 (val)
                return (getLatestUserMessageId(a1_2, a1))
            end,
            v2
        ))
    )
    local v3 = {a2, a3, startParty}
    local u29 = React.useMemo(
        function()
            -- Line: 96
            -- upvalues: createSmartSuggestionActionHandler (upval), a2 (val), a3 (val), startParty (val)
            return createSmartSuggestionActionHandler({sendMessage = a2, sendGameLinkChatMessage = a3, startParty = startParty})
        end,
        v3
    )
    local u33, u34 = React.useState({})
    local v4, u39 = React.useState(false)
    local v5 = {u33, canStartParty}
    local v6 = React.useMemo(
        function() -- Line: 106; upvalues: Cryo (upval), u33 (val), SuggestionType (upval), canStartParty (val)
            return Cryo.List.filter(
                u33,
                function(a1) -- Line: 107; upvalues: SuggestionType (upval), canStartParty (upval)
                    local v1 = true

                    if a1.type == SuggestionType.StartParty then
                        v1 = canStartParty
                    end

                    return v1
                end
            )
        end,
        v5
    )
    local u50 = React.useRef({requestId = 0, previousNewestUserMessageId = u21, newestMessageConversationId = a1})
    local v7 = {a1}
    local u56 = React.useCallback(
        function() -- Line: 122; upvalues: a1 (val), u50 (val), fetchSmartSuggestions (upval), u34 (val), u39 (val)
            if a1 == nil then
                return
            end

            local current = u50.current
            current.requestId = current.requestId + 1
            local requestId = u50.current.requestId

            ;((fetchSmartSuggestions(a1)):andThen(function(a1)
                -- Line: 129
                -- upvalues: u50 (upval), requestId (val), u34 (upval), u39 (upval)
                -- types: a1: table
                if u50.current.requestId ~= requestId then
                    return
                end

                u34(a1)
                u39(false)
            end)):catch(function() -- Line: 136
            end)
        end,
        v7
    )
    local v8 = {a1, u56}

    React.useEffect(
        function() -- Line: 143; upvalues: u34 (val), u39 (val), u56 (val), u50 (val)
            u34({})
            u39(false)
            u56()

            return function() -- Line: 147; upvalues: u50 (upval)
                local current = u50.current
                current.requestId = current.requestId + 1
                u50.current.pendingRealtimeNotification = nil
            end
        end,
        v8
    )

    v8 = {a1, u12, u56}
    local v9 = React.useCallback(
        function(a1_2)
            -- Line: 154
            -- upvalues: Constants (upval), a1 (val), u12 (val), getLatestUserMessageId (upval), getDeepValue (upval)
            -- upvalues: OrderedMap (upval), u50 (val), u56 (val)
            if a1_2.Type
                ~= Constants.PlatformChatConversation.Types.ConversationSuggestionsGenerated then
                return
            end

            if a1 ~= nil and a1_2.ConversationId == a1 then
                local messages
                local v1 = u12:getState()

                if a1_2.MessageId == (getLatestUserMessageId(v1, a1)) then
                    if u50.current.newestMessageConversationId == a1
                        and u50.current.previousNewestUserMessageId == a1_2.MessageId then
                        u56()
                        return
                    end

                    u50.current.pendingRealtimeNotification = {conversationId = a1, messageId = a1_2.MessageId}

                    return
                end

                local MessageId = a1_2.MessageId

                if a1 ~= nil then
                    local v2 = getDeepValue(v1, (("ChatAppReducer.Conversations.%*"):format(a1)))
                    messages = if v2 == nil then
                        nil
                    else
                        if v2.messages ~= nil then v2.messages else nil
                else
                    messages = nil
                end

                local v3 = false

                if messages ~= nil then
                    v3 = false

                    if messages.values ~= nil then
                        v3 = OrderedMap.Get(messages, MessageId) ~= nil
                    end
                end

                if v3 then
                    return
                end

                u50.current.pendingRealtimeNotification = {conversationId = a1, messageId = a1_2.MessageId}
            end
        end,
        v8
    )

    useRealtimePlatformChatConversation(
        v9,
        {v9}
    )

    local v10 = {u21, a1, u12, u56}
    React.useEffect(
        function()
            -- Line: 196
            -- upvalues: u50 (val), u21 (val), a1 (val), u34 (val), u39 (val), u56 (val), u12 (val)
            -- upvalues: getDeepValue (upval), OrderedMap (upval)
            local previousNewestUserMessageId = u50.current.previousNewestUserMessageId
            local newestMessageConversationId = u50.current.newestMessageConversationId
            u50.current.previousNewestUserMessageId = u21
            u50.current.newestMessageConversationId = a1

            if previousNewestUserMessageId == u21 or newestMessageConversationId ~= a1 then
                return
            end

            local current = u50.current
            current.requestId = current.requestId + 1

            u34({})
            u39(false)

            local pendingRealtimeNotification = u50.current.pendingRealtimeNotification

            if pendingRealtimeNotification ~= nil and pendingRealtimeNotification.conversationId == a1 then
                local messages

                if pendingRealtimeNotification.messageId == u21 then
                    u50.current.pendingRealtimeNotification = nil
                    u56()

                    return
                end

                local v1 = u12:getState()
                local messageId = pendingRealtimeNotification.messageId

                if a1 ~= nil then
                    local v2 = getDeepValue(v1, (("ChatAppReducer.Conversations.%*"):format(a1)))
                    messages = if v2 == nil then
                        nil
                    else
                        if v2.messages ~= nil then v2.messages else nil
                else
                    messages = nil
                end

                local v3 = false

                if messages ~= nil then
                    v3 = false

                    if messages.values ~= nil then
                        v3 = OrderedMap.Get(messages, messageId) ~= nil
                    end
                end

                if v3 then
                    u50.current.pendingRealtimeNotification = nil
                end
            end
        end,
        v10
    )

    v10 = {u29, a1}

    return {
        suggestions = v6,
        areSuggestionsDismissed = v4,
        onActivated = React.useCallback(
            function(a1_2) -- Line: 227; upvalues: u39 (val), u29 (val), a1 (val)
                u39(true)

                local v1 = u29(a1_2, a1)

                if typeof(v1) == "table" and typeof(v1.catch) == "function" then
                    v1:catch(function() -- Line: 232; upvalues: u39 (upval)
                        u39(false)
                    end)
                end
            end,
            v10
        ),
    }
end