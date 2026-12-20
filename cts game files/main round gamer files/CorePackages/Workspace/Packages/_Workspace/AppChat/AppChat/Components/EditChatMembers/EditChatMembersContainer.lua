-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EditChatMembers.EditChatMembersContainer
-- Decompile time: 8.74 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local SocialLibraries = require(AppChat.SocialLibraries)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local memo = React.memo
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useState = React.useState
local useRef = React.useRef
local AppChatNetworking = require(Parent.AppChatNetworking)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local parseCreateConversationErrors = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local expandToGroupConversation = require(AppChat.Conversations.Thunks.expandToGroupConversation)
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local ResponseIndicator = SocialLibraries.Components.ResponseIndicator
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local SelectChatMembersContainer = require(AppChat.Components.SelectChatMembers.SelectChatMembersContainer)
local Conversation = require(AppChat.Models.Conversation)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local u79 = {minSelections = 1, maxSelections = 5, maxConversationSize = 5}
u79.systemButtonText = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Action.StartChatWithFriends"
else
    "Feature.Chat.Action.Create"
u79.pageHeaderText = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Heading.ChatWithConnections"
else
    "Feature.Chat.Heading.PartyWithConnections"

function u79.setSystemButtonActivated(a1) -- Line: 70
end

function u79.setSystemButtonEnabled(a1) -- Line: 71
end

return memo(function(a1)
    -- Line: 75
    -- upvalues: Cryo (val), u79 (val), useRef (val), useState (val), useAnalytics (val), useSelector (val)
    -- upvalues: useCallback (val), useDispatch (val), AppChatNetworking (val), createConversation (val), Promise (val)
    -- upvalues: parseCreateConversationErrors (val), Conversation (val), ConversationChannels (val)
    -- upvalues: expandToGroupConversation (val), useEffect (val), React (val), ResponseIndicator (val)
    -- upvalues: SelectChatMembersContainer (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u79, a1)
    local u9 = useRef({})
    local u12 = useRef(false)
    local u15, u16 = useState(false)
    local u18 = useAnalytics()
    local u24 = useSelector(
        useCallback(
            function(a1) -- Line: 82
                return a1.LocalUserId
            end,
            {}
        )
    )
    local u26 = useDispatch()
    local v1 = {u26}
    local u31 = useCallback(
        function(a1, a2) -- Line: 88; upvalues: u26 (val), AppChatNetworking (upval)
            return u26(AppChatNetworking.rodux.AddUserToConversation.API(a2, a1))
        end,
        v1
    )
    local v2 = {u26}
    local u36 = useCallback(
        function(a1) -- Line: 92; upvalues: u26 (val), createConversation (upval), u18 (val)
            return u26(createConversation("group", a1, u18, "userAddedParticipantToOneToOne"))
        end,
        v2
    )
    local v3 = {u6.navigateToToast}
    local u41 = useCallback(
        function(a1) -- Line: 98; upvalues: u6 (val)
            u6.navigateToToast({toastProps = {toastContent = {toastTitle = a1}}})
        end,
        v3
    )
    local v4 = {
        u26,
        u15,
        u16,
        u9,
        u6.navigateToConversation,
        u6.conversation.id,
        u6.conversation.conversationType,
        u6.conversation.participants,
        u6.conversation.source,
        u41,
        u18,
    }
    local u62 = useCallback(
        function(a1)
            -- Line: 120
            -- upvalues: u15 (val), Promise (upval), u6 (val), parseCreateConversationErrors (upval), u41 (val)
            -- upvalues: u16 (val), Conversation (upval), u31 (val), u9 (val), ConversationChannels (upval)
            -- upvalues: Cryo (upval), u24 (val), u26 (val), expandToGroupConversation (upval), u18 (val), u36 (val)
            if u15 then
                return Promise.resolve()
            end

            local id = u6.conversation.id
            local conversationType = u6.conversation.conversationType

            local function v1(a1_2)
                -- Line: 126
                -- upvalues: parseCreateConversationErrors (upval), a1 (val), u41 (upval), u16 (upval)
                local invalidParticipantText = if parseCreateConversationErrors(a1_2)
                    ~= "participant_chat_disabled" then
                    a1.networkErrorText
                else
                    a1.invalidParticipantText
                u41(invalidParticipantText)
                u16(false)
            end

            u16(true)

            if conversationType == Conversation.Type.MULTI_USER_CONVERSATION then
                return (u31(u9.current, id)):andThen(
                    function() -- Line: 138; upvalues: u6 (upval), id (val)
                        u6.navigateToConversation(id)
                    end,
                    v1
                )
            end

            if conversationType ~= Conversation.Type.ONE_TO_ONE_CONVERSATION then
                local invalidParticipantText = if parseCreateConversationErrors({Body = "conversationType not supported", StatusCode = 400})
                    ~= "participant_chat_disabled" then
                    a1.networkErrorText
                else
                    a1.invalidParticipantText
                u41(invalidParticipantText)
                u16(false)

                return Promise.reject(string.format("conversationType not supported: %q", (tostring(conversationType))))
            end

            if u6.conversation.hasGroupUp
                and u6.conversation.moderationType
                    == ConversationChannels.ModerationType.TrustedComms then
                u41(a1.cannotExpandToGroupChatActivePartyText)
                u16(false)

                return Promise.reject("Cannot expand to group chat while there is an active party if the chat has expanded chat features")
            end

            local v2 = Cryo.List.filter(
                Cryo.List.join(u9.current, u6.conversation.participants),
                function(a1) -- Line: 155; upvalues: u24 (upval)
                    return a1 ~= u24
                end
            )

            if u6.conversation.source ~= "channels" and u6.conversation.source ~= "chat" then
                return (u36(v2)):andThen(
                    function(a1) -- Line: 167; upvalues: u6 (upval)
                        u6.navigateToConversation(a1.id)
                    end,
                    v1
                )
            end

            return (u26((expandToGroupConversation(id, v2, u18)))):andThen(
                function(a1) -- Line: 163; upvalues: u6 (upval)
                    u6.navigateToConversation(a1.id)
                end,
                v1
            )
        end,
        v4
    )
    local v5 = {u6.setSystemButtonActivated, u62}

    useEffect(
        function() -- Line: 193; upvalues: u6 (val), u62 (val)
            u6.setSystemButtonActivated(u62)
        end,
        v5
    )

    local createElement = React.createElement
    v5 = {
        BackgroundTransparency = 1,
        Active = true,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local v6 = {}
    local v7 = u15
        and React.createElement(
            ResponseIndicator,
            {soakAreaTransparency = 0.8, soakAreaColor3 = Color3.fromRGB(25, 25, 25)}
        )
    v6.responseIndicator = v7
    v6.selectChatMembers = React.createElement(
        SelectChatMembersContainer,
        Cryo.Dictionary.join(
            u6,
            {
                maxSelections = u6.maxSelections - #u6.conversation.participants + 1,
                selectedUsersChanged = function(a1, a2) -- Line: 108; upvalues: u9 (val), Cryo (upval), u12 (val), u6 (val)
                    u9.current = Cryo.List.map(
                        a1,
                        function(a1) -- Line: 109
                            return a1.id
                        end
                    )
                    local v1 = a2 <= #a1

                    if u12.current ~= v1 then
                        u12.current = v1
                        u6.setSystemButtonEnabled(v1)
                    end
                end,
                localUserId = u24,
            }
        )
    )

    return createElement("ImageButton", v5, v6)
end)