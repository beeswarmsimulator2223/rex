-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.CreateNewChat.CreateNewChatContainer
-- Decompile time: 8.62 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local ResponseIndicator = require(AppChat.SocialLibraries).Components.ResponseIndicator
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local Promise = require(Parent.Promise)
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useIsGroupChatEnabled = require(AppChat.Hooks.useIsGroupChatEnabled)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useState = React.useState
local useRef = React.useRef
local AppNavBar = require(Parent.AppNavBar)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local Conversation = require(AppChat.Models.Conversation)

require(AppChat.Models.ConversationChannels)

local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local parseCreateConversationErrors = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local SelectChatMembersContainer = require(AppChat.Components.SelectChatMembers.SelectChatMembersContainer)
local EventNames = require(AppChat.Analytics.EventNames)
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local CreateConversationError = require(AppChat.Analytics.Enums.CreateConversationError)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagAppIaScrollAwayFixSocial = SharedFlags.FFlagAppIaScrollAwayFixSocial
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagFixPaginatedChatMembersCutoff = require(AppChat.Flags.FFlagFixPaginatedChatMembersCutoff)
local u94 = {minSelections = 1, maxSelections = 5, maxConversationSize = 5}
u94.systemButtonText = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Action.StartChatWithFriends"
else
    "Feature.Chat.Action.Create"
u94.pageHeaderText = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Heading.ChatWithConnections"
else
    if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
        "Feature.Chat.Heading.PartyWithFriends"
    else
        "Feature.Chat.Title.NewChat"
u94.conversation = Conversation.empty()

function u94.setSystemButtonActivated(a1) -- Line: 79
end

function u94.setSystemButtonEnabled(a1) -- Line: 80
end

function CreateNewChatContainer(a1)
    -- Line: 84
    -- upvalues: Cryo (val), u94 (val), useRef (val), useState (val), FFlagAppIaScrollAway (val)
    -- upvalues: FFlagAppIaScrollAwayFixSocial (val), useIsInExperience (val), useIsGroupChatEnabled (val)
    -- upvalues: useDispatch (val), useCallback (val), useAnalytics (val), Promise (val), createConversation (val)
    -- upvalues: parseCreateConversationErrors (val), EventNames (val), CreateConversationError (val), useEffect (val)
    -- upvalues: React (val), FFlagFixPaginatedChatMembersCutoff (val), AppNavBar (val), ResponseIndicator (val)
    -- upvalues: SelectChatMembersContainer (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u94, a1)
    local u9 = useRef({})
    local u12 = useRef(false)
    local u15, u16 = useState(false)
    local v1 = if not FFlagAppIaScrollAway then
        nil
    else
        if FFlagAppIaScrollAwayFixSocial then nil else useIsInExperience()
    local maxSelections = u6.maxSelections
    local maxConversationSize = u6.maxConversationSize
    local v2 = false

    if not useIsGroupChatEnabled() then
        maxSelections = 1
        maxConversationSize = 1
        v2 = true
    end

    local u33 = useDispatch()
    local v3 = {u6.navigateToToast}
    local u39 = useCallback(
        function(a1) -- Line: 105; upvalues: u6 (val)
            u6.navigateToToast({toastProps = {toastContent = {toastTitle = a1}}})
        end,
        v3
    )

    local function v4(a1, a2) -- Line: 115; upvalues: u9 (val), Cryo (upval), u12 (val), u6 (val)
        u9.current = Cryo.List.map(
            a1,
            function(a1) -- Line: 116
                return a1.id
            end
        )
        local v1 = a2 <= #a1

        if u12.current ~= v1 then
            u12.current = v1
            u6.setSystemButtonEnabled(v1)
        end
    end

    local u48 = useAnalytics()
    local v5 = {u33, u15, u16, u9, u6.navigateToConversation, u39, u48}
    local u66 = useCallback(
        function(a1)
            -- Line: 129
            -- upvalues: u15 (val), u9 (val), Promise (upval), u16 (val), u33 (val), createConversation (upval)
            -- upvalues: u48 (val), u6 (val), parseCreateConversationErrors (upval), u39 (val), EventNames (upval)
            -- upvalues: CreateConversationError (upval)
            if u15 or not u9.current then
                return Promise.resolve()
            end

            u16(true)

            local v1 = if #u9.current ~= 1 then "group" else "one_to_one"

            return ((u33((createConversation(v1, u9.current, u48, "userCreatedNewConversation")))):andThen(function(a1)
                -- Line: 150
                -- upvalues: u6 (upval)
                u6.navigateToConversation(a1.id)
            end)):catch(function(a1_2)
                -- Line: 154
                -- upvalues: parseCreateConversationErrors (upval), a1 (val), u39 (upval), u16 (upval), u48 (upval)
                -- upvalues: EventNames (upval), CreateConversationError (upval)
                local invalidParticipantText = if parseCreateConversationErrors(a1_2)
                    ~= "participant_chat_disabled" then
                    a1.networkErrorText
                else
                    a1.invalidParticipantText
                u39(invalidParticipantText)
                u16(false)

                if u48 then
                    u48.fireAnalyticsEvent(
                        EventNames.NewConversationCreated,
                        {
                            createConversationResult = CreateConversationError.FetchConversationError,
                        }
                    )
                end
            end)
        end,
        v5
    )
    local v6 = {u6.setSystemButtonActivated, u66}

    useEffect(
        function() -- Line: 184; upvalues: u6 (val), u66 (val)
            u6.setSystemButtonActivated(u66)
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {
        BackgroundTransparency = 1,
        Active = true,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 1, 0),
    }
    v6.Selectable = if not FFlagFixPaginatedChatMembersCutoff then nil else false
    local v7 = {
        UIPadding = if not FFlagAppIaScrollAway
            or FFlagAppIaScrollAwayFixSocial
                or v1 or not AppNavBar.getScrollAwayEnabled() or u6.topBarHeight == nil then
            nil
        else
            React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, u6.topBarHeight)}
            ),
    }
    local v8 = u15
        and React.createElement(
            ResponseIndicator,
            {soakAreaTransparency = 0.8, soakAreaColor3 = Color3.fromRGB(25, 25, 25)}
        )
    v7.responseIndicator = v8
    v7.selectChatMembers = React.createElement(
        SelectChatMembersContainer,
        Cryo.Dictionary.join(
            u6,
            {
                selectedUsersChanged = v4,
                maxSelections = maxSelections,
                maxConversationSize = maxConversationSize,
                canOnlyCreateOneToOneChat = v2,
            }
        )
    )

    return createElement("ImageButton", v6, v7)
end

return memo(CreateNewChatContainer)