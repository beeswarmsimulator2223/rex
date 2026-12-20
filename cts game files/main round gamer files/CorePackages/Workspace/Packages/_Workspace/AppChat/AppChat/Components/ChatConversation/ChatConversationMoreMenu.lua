-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatConversationMoreMenu
-- Decompile time: 30.56 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local SharedFlags = require(Parent.SharedFlags)
local SquadExternalContractProvider = require(Parent.SquadsCore.SquadExternalContractProvider)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ConversationActionType = require(AppChat.Analytics.Enums.ConversationActionType)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatConversationTelemetryEvents = require(script.Parent.ChatConversationTelemetryEvents)
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useCurrentSquadId = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local useCurrentSquadParentChannelId = require(Parent.SquadsCore.Hooks).useCurrentSquadParentChannelId
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext
local EventNames = require(Parent.SquadsCore.EventNames)
local ScheduledSquadSheet = require(Parent.Squads.ScheduledSquadSheet)
local ScheduledSquadActionEnum = require(Parent.Squads.Enums).ScheduledSquadActionEnum
local ScheduledSquadActionSourceEnum = require(Parent.Squads.Enums).ScheduledSquadActionSourceEnum
local SquadButtonClickIntentionEnum = require(Parent.Squads.Enums).SquadButtonClickIntentionEnum
local SquadButtonSourceEnum = (require(Parent.Squads.Enums)).SquadButtonSourceEnum
local IconName = Foundation.Enums.IconName
local Menu = Foundation.Menu
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local useTokens = Foundation.Hooks.useTokens
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled

return React.memo(function(a1)
    -- Line: 59
    -- upvalues: useTelemetry (val), ChatConversationTelemetryLayer (val), useDispatch (val), useTokens (val)
    -- upvalues: useLocalization (val), useCurrentSquadId (val), useCurrentSquadParentChannelId (val), React (val)
    -- upvalues: SquadExternalContractContext (val), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), EventNames (val), ScheduledSquadActionEnum (val)
    -- upvalues: ScheduledSquadActionSourceEnum (val), leaveSquad (val), SquadPromptType (val)
    -- upvalues: SquadButtonSourceEnum (val), SquadButtonClickIntentionEnum (val), ChatConversationTelemetryEvents (val)
    -- upvalues: ConversationActionType (val), IconName (val), Foundation (val), ScheduledSquadSheet (val), Menu (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local u4 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local u6 = useDispatch()
    local v1 = useTokens()
    local u11 = useLocalization({
        joinParty = "Feature.Squads.Label.JoinParty",
        moreText = "CommonUI.Features.Label.More",
        scheduleAParty = "Feature.Squads.Action.ScheduleAParty",
        startParty = "Feature.Squads.Label.StartParty",
        viewParty = "Feature.Squads.Label.ViewParty",
    })
    local u13 = useCurrentSquadId()
    local u15 = useCurrentSquadParentChannelId()
    local u19 = React.useContext(SquadExternalContractContext)
    local u23 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
        true
    else
        u19.useIsChatEnabled()
    local v2, u28 = React.useState(false)
    local u32, u33 = React.useState(false)
    local v3, u44 = React.useState(a1.tooltipText and a1.tooltipText ~= "")
    local u48 = React.useRef(nil)
    local v4 = {u33}
    local u62 = useAppFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = u32,
        customEventHandlers = React.useMemo(
            function() -- Line: 83; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u33 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 86; upvalues: u33 (upval)
                        a1.cancelled = true
                        u33(false)
                    end),
                }

                return v1
            end,
            v4
        ),
    })
    local v5 = {u62}
    local v6 = React.useCallback(
        function(a1) -- Line: 101; upvalues: u48 (val), u62 (val); types: a1: userdata?
            u48.current = a1

            if type(u62) == "function" then
                u62(a1)
            end
        end,
        v5
    )
    v5 = {u32}

    React.useEffect(
        function() -- Line: 108; upvalues: u48 (val)
            if u48 and u48.current then
                u48.current.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
                u48.current.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
                u48.current.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
                u48.current.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
                u48.current.SelectionGroup = true
            end
        end,
        v5
    )

    local v7 = React.useCallback(
        function() -- Line: 119; upvalues: u33 (val)
            u33(false)
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v8 = {
        u19.setSquadPrompt,
        a1.conversationId,
        u13,
        u19.squadLocation,
        u19.fireSquadAnalytics,
    }
    local u96 = useCallback_3(
        function()
            -- Line: 124
            -- upvalues: u28 (val), u19 (val), EventNames (upval), ScheduledSquadActionEnum (upval), a1 (val)
            -- upvalues: ScheduledSquadActionSourceEnum (upval), u13 (val)
            u28(true)

            u19.fireSquadAnalytics(
                EventNames.ScheduledSquadAction,
                {
                    actionType = ScheduledSquadActionEnum.ScheduleParty,
                    conversationId = a1.conversationId,
                    source = ScheduledSquadActionSourceEnum.ChatConversationMoreMenu,
                    squadId = u13,
                    squadLocation = u19.squadLocation,
                }
            )
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v9 = {
        a1.navigateToSquadLobby,
        a1.conversationId,
        a1.conversation and a1.conversation.hasGroupUp,
        u13,
        u15,
        u19,
        u23,
    }
    local u126 = useCallback_4(
        function()
            -- Line: 145
            -- upvalues: u13 (val), a1 (val), u15 (val), u6 (val), leaveSquad (upval), SquadPromptType (upval)
            -- upvalues: u19 (val), u23 (val), EventNames (upval), SquadButtonSourceEnum (upval)
            -- upvalues: SquadButtonClickIntentionEnum (upval)
            if not u13 or a1.conversationId == u15 then
                a1.navigateToSquadLobby(a1.conversationId)
            else
                u6(
                    leaveSquad(
                        SquadPromptType.JoinAnotherSquad,
                        u19.setSquadPrompt,
                        function() -- Line: 148; upvalues: a1 (upval)
                            a1.navigateToSquadLobby(a1.conversationId)
                        end,
                        u19.squadLocation,
                        u23
                    )
                )
            end

            local fireSquadAnalytics = u19.fireSquadAnalytics
            local EnterSquadButtonPressed = EventNames.EnterSquadButtonPressed
            local v1 = {
                conversationId = a1.conversationId,
                squadButtonSource = SquadButtonSourceEnum.ChatConversationMoreMenu,
                squadId = u13,
                squadLocation = u19.squadLocation,
            }
            local View = if not a1.conversation then
                if not a1.conversation then
                    SquadButtonClickIntentionEnum.Create
                else
                    if not a1.conversation.hasGroupUp then
                        SquadButtonClickIntentionEnum.Create
                    else
                        SquadButtonClickIntentionEnum.Join
            else
                if not a1.conversation.hasGroupUp then
                    if not a1.conversation then
                        SquadButtonClickIntentionEnum.Create
                    else
                        if not a1.conversation.hasGroupUp then
                            SquadButtonClickIntentionEnum.Create
                        else
                            SquadButtonClickIntentionEnum.Join
                else
                    if a1.conversationId ~= u15 then
                        if not a1.conversation then
                            SquadButtonClickIntentionEnum.Create
                        else
                            if not a1.conversation.hasGroupUp then
                                SquadButtonClickIntentionEnum.Create
                            else
                                SquadButtonClickIntentionEnum.Join
                    else
                        SquadButtonClickIntentionEnum.View
            v1.userIntention = View

            fireSquadAnalytics(EnterSquadButtonPressed, v1)
        end,
        v9
    )
    local v10 = {u126, u96}
    v8 = React.useCallback(
        function(a1) -- Line: 180; upvalues: u126 (val), u96 (val), u33 (val)
            if a1 == "createJoinViewParty" then
                u126()
            elseif a1 == "scheduleParty" then
                u96()
            end

            u33(false)
        end,
        v10
    )
    local v11 = {u32, u4}
    v9 = React.useCallback(
        function()
            -- Line: 195
            -- upvalues: u4 (val), ChatConversationTelemetryEvents (upval), u32 (val), ConversationActionType (upval)
            -- upvalues: u33 (val)
            local emit = u4.emit
            local ConversationMoreMenuBtnClicked = ChatConversationTelemetryEvents.ConversationMoreMenuBtnClicked
            local v1 = {}
            local CloseMoreMenu = if not u32 then
                ConversationActionType.OpenMoreMenu
            else
                ConversationActionType.CloseMoreMenu
            v1.action = CloseMoreMenu

            emit(ConversationMoreMenuBtnClicked, v1)
            u33(not u32)
        end,
        v11
    )
    v10 = React.useCallback(
        function() -- Line: 203; upvalues: u44 (val)
            u44(false)
        end,
        {}
    )
    local useMemo_2 = React.useMemo
    local v12 = {
        a1.conversation and a1.conversation.hasGroupUp,
        a1.conversationId,
        u15,
    }
    v11 = useMemo_2(
        function() -- Line: 208; upvalues: a1 (val), u15 (val), u11 (val), IconName (upval)
            local v1 = {}
            local v2 = {
                icon = "icons/menu/groups",
                id = "createJoinViewParty",
                isDisabled = false,
                isChecked = false,
            }
            local viewParty = if not a1.conversation then
                if not a1.conversation then
                    u11.startParty
                else
                    if not a1.conversation.hasGroupUp then
                        u11.startParty
                    else
                        u11.joinParty
            else
                if not a1.conversation.hasGroupUp then
                    if not a1.conversation then
                        u11.startParty
                    else
                        if not a1.conversation.hasGroupUp then
                            u11.startParty
                        else
                            u11.joinParty
                else
                    if a1.conversationId ~= u15 then
                        if not a1.conversation then
                            u11.startParty
                        else
                            if not a1.conversation.hasGroupUp then
                                u11.startParty
                            else
                                u11.joinParty
                    else
                        u11.viewParty
            v2.text = viewParty

            table.insert(v1, v2)

            table.insert(
                v1,
                {
                    id = "scheduleParty",
                    isDisabled = false,
                    isChecked = false,
                    icon = IconName.Calendar,
                    text = u11.scheduleAParty,
                }
            )

            return v1
        end,
        v12
    )
    local v13 = React.useRef(nil)
    local createElement = React.createElement
    local View = Foundation.View
    local v14 = {}
    local createElement_2 = React.createElement
    local IconButton = Foundation.IconButton
    local v15 = {isCircular = true, testId = "ChatConversationMoreMenuButton"}
    local v16 = {name = Foundation.Enums.IconName.PlusLarge}
    local Filled = if not u32 then
        Foundation.Enums.IconVariant.Regular
    else
        Foundation.Enums.IconVariant.Filled
    v16.variant = Filled
    v15.icon = v16
    local Standard = if not u32 then
        Foundation.Enums.ButtonVariant.Utility
    else
        Foundation.Enums.ButtonVariant.Standard
    v15.variant = Standard
    v15.LayoutOrder = a1.layoutOrder
    v15.onActivated = v9
    v15.size = Foundation.Enums.InputSize.Medium
    v15.ref = v13
    v14.MoreMenuButton = createElement_2(IconButton, v15)
    v14.ScheduledSquadSheet = React.createElement(
        ScheduledSquadSheet,
        {
            conversationId = a1.conversationId,
            isOpen = v2,
            onClose = function() -- Line: 270; upvalues: u28 (val)
                u28(false)
            end,
        }
    )
    v14.Menu = React.createElement(
        Menu,
        {
            anchorRef = v13,
            items = v11,
            isOpen = u32,
            onActivated = v8,
            onPressedOutside = v7,
            ref = v6,
            side = PopoverSide.Top,
        }
    )
    v14.Tooltip = React.createElement(
        Foundation.Popover.Root,
        {isOpen = v3},
        {
            Anchor = React.createElement(
                Foundation.Popover.Anchor,
                {anchorRef = v13}
            ),
            Content = React.createElement(
                Foundation.Popover.Content,
                {
                    hasArrow = true,
                    align = {offset = 0, position = PopoverAlign.Start},
                    backgroundStyle = v1.Inverse.Surface.Surface_0,
                    onPressedOutside = v10,
                },
                {
                    TooltipText = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-wrap padding-small content-inverse-emphasis text-body-small",
                            Text = a1.tooltipText,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(
        View,
        {tag = "auto-xy align-y-center"},
        v14
    )
end)