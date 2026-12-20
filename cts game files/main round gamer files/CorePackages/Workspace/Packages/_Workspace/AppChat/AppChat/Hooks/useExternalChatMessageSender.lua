-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useExternalChatMessageSender
-- Decompile time: 19.86 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Http = require(Parent.Http)

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local React = require(Parent.React)
local RetrievalStatus = Http.Enum.RetrievalStatus
local StatusCodes = Http.StatusCodes
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local NavigateIntoChat = require(AppChat.Actions.NavigateIntoChat)
local NavigateIntoChat_2 = require(AppChat.Conversations.Thunks.NavigateIntoChat)
local ReceivedConversation = require(AppChat.Conversations.Actions.ReceivedConversation)
local SendTextMessage = require(AppChat.Conversations.Thunks.SendTextMessage)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local createConversationFromFriendPlaceholder = require(AppChat.Conversations.createConversationFromFriendPlaceholder)
local EnumScreens = require(AppChat.EnumScreens)
local GetChatModerationStatusDataHydration = require(AppChat.Stores.GetChatModerationStatusDataHydration)

require(AppChat.Stores.GetConversationStore)

local getConversationSendEligibilityStatus = require(AppChat.Utils.getConversationSendEligibilityStatus)
local getUserSendEligibilityStatus = require(AppChat.Utils.getUserSendEligibilityStatus)
local navigateWithOsaGate = require(AppChat.Utils.navigateWithOsaGate)
local useAppPolicy = require(AppChat.Hooks.useAppPolicy)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useIsChatUserMessagesEnabled = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local useChatSettingsRetrievalStatus = require(AppChat.Hooks.useChatSettingsRetrievalStatus)
local useIsGroupChatEnabled = require(AppChat.Hooks.useIsGroupChatEnabled)
local isNavigationAvailable = (require(Parent.RobloxAppNavigation)).isNavigationAvailable

local function makeSendResult(a1, a2) -- Line: 61; types: a1: string, a2: string?
    return {conversationId = a2, status = a1}
end

local function isSuccessfulResponse(a1) -- Line: 68; upvalues: StatusCodes (val), AppChatNetworking (val)
    local responseBody = a1

    if responseBody then
        responseBody = false

        if a1.responseCode == StatusCodes.OK then
            responseBody = a1.responseBody
                and a1.responseBody.messages and a1.responseBody.messages[1]
        end
    end

    local status = responseBody and responseBody.status
    local v1 = false

    if responseBody ~= nil then
        v1 = true

        if status ~= nil then
            v1 = true

            if status ~= "" then
                v1 = status == AppChatNetworking.Constants.ResponseStatus.SUCCESS
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 79
    -- upvalues: useDispatch (val), GetChatModerationStatusDataHydration (val), useAppPolicy (val)
    -- upvalues: useChatSettingsRetrievalStatus (val), useSelector (val), useIsChatEnabled (val)
    -- upvalues: useIsChatUserMessagesEnabled (val), useIsGroupChatEnabled (val), RetrievalStatus (val), React (val)
    -- upvalues: getConversationSendEligibilityStatus (val), getUserSendEligibilityStatus (val)
    -- upvalues: ReceivedConversation (val), Promise (val), SendTextMessage (val), StatusCodes (val)
    -- upvalues: AppChatNetworking (val), navigateWithOsaGate (val), createConversationFromFriendPlaceholder (val)
    -- upvalues: createConversation (val), NavigateIntoChat_2 (val), NavigateIntoChat (val), EnumScreens (val)
    -- upvalues: isNavigationAvailable (val)
    -- types: a1: boolean
    local u2 = useDispatch()
    local u4 = GetChatModerationStatusDataHydration()
    local v1 = useAppPolicy(function(a1) -- Line: 82
        return a1.getCanUsePlatformChat()
    end)
    local v2 = useAppPolicy(function(a1) -- Line: 85
        return a1.getCanSeeChatTerminology()
    end)
    local v3 = useChatSettingsRetrievalStatus()
    local u15 = useSelector(function(a1) -- Line: 89
        return tonumber(a1.LocalUserId) or 0
    end)
    local v4 = useSelector(function(a1) -- Line: 92
        return a1.Navigation ~= nil
    end)
    local v5 = useIsChatEnabled()
    local v6 = useIsChatUserMessagesEnabled()
    local u24 = useIsGroupChatEnabled()
    local u28 = v3 ~= RetrievalStatus.Done
    local u38 = not u28

    if u38 then
        u38 = v1

        if u38 then
            u38 = v2

            if u38 then
                u38 = v5

                if u38 then
                    u38 = v6
                end
            end
        end
    end

    local v7 = {u38, u24, u4}
    local u51 = React.useCallback(
        function(a1, a2)
            -- Line: 107
            -- upvalues: getConversationSendEligibilityStatus (upval), u38 (val), u24 (val), u4 (val)
            -- types: a2: boolean
            return getConversationSendEligibilityStatus({
                scope = false,
                allowConversationStatusLoading = a2,
                conversation = a1,
                currentTimestamp = DateTime.now().UnixTimestamp,
                isAvailable = u38,
                isGroupChatEnabled = u24,
                timeoutStore = u4,
            })
        end,
        v7
    )
    local v8 = {u51}
    local u57 = React.useCallback(
        function(a1) -- Line: 120; upvalues: u51 (val)
            return u51(a1, false) == "eligible"
        end,
        v8
    )
    local v9 = {u38}
    local u63 = React.useCallback(
        function(a1) -- Line: 124; upvalues: getUserSendEligibilityStatus (upval), u38 (val); types: a1: string
            return getUserSendEligibilityStatus({
                scope = false,
                currentTimestamp = DateTime.now().UnixTimestamp,
                isAvailable = u38,
            })
                == "eligible"
        end,
        v9
    )
    local v10 = {u2, u51}
    local u72 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 133
            -- upvalues: u51 (val), u2 (val), ReceivedConversation (upval), Promise (upval), SendTextMessage (upval)
            -- upvalues: StatusCodes (upval), AppChatNetworking (upval), navigateWithOsaGate (upval)
            -- types: a2: boolean, a3: string
            return (a1:andThen(function(a1)
                -- Line: 135
                -- upvalues: u51 (upval), a2 (val), u2 (upval), ReceivedConversation (upval), Promise (upval)
                -- upvalues: SendTextMessage (upval), a3 (val), StatusCodes (upval), AppChatNetworking (upval)
                -- upvalues: navigateWithOsaGate (upval)
                local id = a1

                if id then
                    id = a1.id
                end

                if a1 ~= nil
                    and id ~= nil
                    and id ~= ""
                    and a1.source ~= "friends"
                    and u51(a1, a2) == "eligible" then
                    if a2 then
                        u2(ReceivedConversation(a1))
                    end

                    return Promise.new(function(a1)
                        -- Line: 151
                        -- upvalues: u2 (upval), SendTextMessage (upval), id (val), a3 (upval), StatusCodes (upval)
                        -- upvalues: AppChatNetworking (upval), navigateWithOsaGate (upval)
                        local function sendMessage()
                            -- Line: 152
                            -- upvalues: u2 (upval), SendTextMessage (upval), id (upval), a3 (upval), a1 (val)
                            -- upvalues: StatusCodes (upval), AppChatNetworking (upval)
                            (u2((SendTextMessage(id, a3, nil)))):andThen(
                                function(a1_2)
                                    -- Line: 153
                                    -- upvalues: a1 (upval), StatusCodes (upval), AppChatNetworking (upval), id (upval)
                                    local v1 = a1
                                    local responseBody = a1_2

                                    if responseBody then
                                        responseBody = false

                                        if a1_2.responseCode == StatusCodes.OK then
                                            responseBody = a1_2.responseBody
                                                and a1_2.responseBody.messages
                                                    and a1_2.responseBody.messages[1]
                                        end
                                    end

                                    local status = responseBody and responseBody.status
                                    local v2 = false

                                    if responseBody ~= nil then
                                        v2 = true

                                        if status ~= nil then
                                            v2 = true

                                            if status ~= "" then
                                                v2 = status
                                                    == AppChatNetworking.Constants.ResponseStatus.SUCCESS
                                            end
                                        end
                                    end

                                    v1(
                                        if not v2 then
                                            {status = "failure"}
                                        else
                                            {status = "success", conversationId = id}
                                    )
                                end,
                                function() -- Line: 159; upvalues: a1 (upval)
                                    a1({status = "failure"})
                                end
                            )
                        end

                        navigateWithOsaGate({
                            conversationId = id,
                            dispatch = u2,
                            onAccepted = function() -- Line: 167; upvalues: sendMessage (val)
                                sendMessage()
                            end,
                            onDeclined = function() -- Line: 170; upvalues: a1 (val)
                                a1({status = "declined"})
                            end,
                            onError = function() -- Line: 173; upvalues: a1 (val)
                                a1({status = "failure"})
                            end,
                        })
                    end)
                end

                return {status = "failure"}
            end)):catch(function() -- Line: 179
                return {status = "failure"}
            end)
        end,
        v10
    )
    local v11 = {u57, u15, u72}
    local u82 = React.useCallback(
        function(a1, a2)
            -- Line: 186
            -- upvalues: u57 (val), Promise (upval), createConversationFromFriendPlaceholder (upval), u15 (val)
            -- upvalues: u72 (val)
            -- types: a2: string
            if not u57(a1) then
                return Promise.resolve({status = "failure"})
            end

            local v1 = a1.source == "friends"

            if not v1 then
                return u72(Promise.resolve(a1), v1, a2)
            end

            local v2 = createConversationFromFriendPlaceholder(a1, u15)

            if v2 == nil then
                return Promise.resolve({status = "failure"})
            end

            return u72(v2, v1, a2)
        end,
        v11
    )
    local v12 = {u63, u2, u72}
    local u90 = React.useCallback(
        function(a1, a2)
            -- Line: 206
            -- upvalues: u63 (val), Promise (upval), u72 (val), u2 (val), createConversation (upval)
            -- types: a1: string, a2: string
            if not u63(a1) then
                return Promise.resolve({status = "failure"})
            end

            return u72(
                u2(
                    createConversation(
                        "one_to_one",
                        {a1}
                    )
                ),
                true,
                a2
            )
        end,
        v12
    )
    local v13 = {u2}
    local u96 = React.useCallback(
        function(a1)
            -- Line: 212
            -- upvalues: u2 (val), NavigateIntoChat_2 (upval), NavigateIntoChat (upval), EnumScreens (upval)
            -- types: a1: string?
            u2(
                NavigateIntoChat_2(
                    {conversationId = a1},
                    true
                )
            )

            if a1 == nil then
                u2(
                    NavigateIntoChat({screen = EnumScreens.ChatLanding, params = {}})
                )
            end
        end,
        v13
    )
    local u104 = not a1

    if u104 then
        u104 = isNavigationAvailable() or v4
    end

    return React.useMemo(
        function()
            -- Line: 225
            -- upvalues: u38 (val), u24 (val), u28 (val), u57 (val), u63 (val), u104 (val), u96 (val), u82 (val)
            -- upvalues: u90 (val)
            return {
                isAvailable = u38,
                isGroupChatEnabled = u24,
                isLoading = u28,
                canSendToConversation = u57,
                canSendToUser = u63,
                navigateToChat = if not u104 then nil else u96,
                sendToConversation = u82,
                sendToUser = u90,
            }
        end,
        {u38, u24, u28, u57, u63, u96, u104, u82, u90}
    )
end