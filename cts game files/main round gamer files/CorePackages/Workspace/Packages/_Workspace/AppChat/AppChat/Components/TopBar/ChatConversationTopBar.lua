-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.ChatConversationTopBar
-- Decompile time: 15.82 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local ChatTopBarBase = require(script.Parent.ChatTopBarBase)
local createBackFunc = require(script.Parent.createBackFunc)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local HeaderBarTitleLeftAligned = require(AppChat.Components.ChatConversation.HeaderBarTitleLeftAligned)
local useChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SignalsReact = require(Parent.SignalsReact)
local AppHeaderBar = require(Parent.AppHeaderBar)
local SquadJoinButton = require(Parent.Squads.SquadJoinButton)
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapper = require(Parent.Squads.SquadComponentAccessWrapper)
local SharedFlags = require(Parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingAlwaysShowCallButton = SharedFlags.FFlagFriendsCallingAlwaysShowCallButton
local FFlagFriendsCallingDebugTraceLua = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local FFlagFriendsCallingBugBashReportInChat = require(Parent.FriendsCalling.FFlagFriendsCallingBugBashReportInChat)
local BugBashReportButton = if not FFlagFriendsCallingBugBashReportInChat then
    nil
else
    require(Parent.FriendsCalling.BugBashReportButton)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local useIsCallButtonEligible = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(AppChat.Hooks.useIsCallButtonEligible)
local useIsCallButtonDisabled = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(Parent.FriendsCalling.useIsCallButtonDisabled)
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local startConversationCall = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(AppChat.Utils.startConversationCall)
local useSignalState = SignalsReact.useSignalState

local function noOp() -- Line: 55
    return nil
end

return function(a1)
    -- Line: 64
    -- upvalues: GetTopBarStore (val), useSignalState (val), FFlagFriendsCallingClientGate_DEV (val)
    -- upvalues: useIsCallButtonEligible (val), useIsCallButtonDisabled (val), useChatPlacementContext (val)
    -- upvalues: useLocalization (val), AppHeaderBar (val), createBackFunc (val), startConversationCall (val)
    -- upvalues: React (val), FFlagFriendsCallingDebugTraceLua (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FFlagFriendsCallingAlwaysShowCallButton (val), GetFFlagIsSquadEnabled (val), Foundation (val)
    -- upvalues: FFlagFriendsCallingBugBashReportInChat (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: DomLocators (val), BugBashReportButton (val), SquadComponentAccessWrapper (val), SquadJoinButton (val)
    -- upvalues: EnumScreens (val), SquadButtonSourceEnum (val), HeaderBarTitleLeftAligned (val), ChatTopBarBase (val)
    -- upvalues: noOp (val)
    -- types: a1: table
    local u92, v1
    local screenName = a1.screenName
    local navigation = a1.navigation
    local v2 = useSignalState((GetTopBarStore(false).getScreenTopBar(screenName)))
    local headerText = v2.headerText

    if not headerText then
        headerText = {}
    end

    local backButtonEnabled = v2.backButtonEnabled
    local isRoot = v2.isRoot
    local conversationId = v2.conversationId
    local u23 = if not FFlagFriendsCallingClientGate_DEV then
        false
    else
        if not useIsCallButtonEligible then false else useIsCallButtonEligible(conversationId)
    local u27 = if not FFlagFriendsCallingClientGate_DEV then false else useIsCallButtonDisabled()
    local navigateToChatDetails = v2.navigateToChatDetails
    local rightPaddingOverride = v2.rightPaddingOverride
    local u34 = useChatPlacementContext()
    local u49 = useLocalization({headerText = headerText.shouldLocalize and headerText.raw or nil})
    local v3 = navigation.getScreenProps("navigateToRootStack", nil)
    local makeBackButton = AppHeaderBar.makeBackButton
    local v4 = createBackFunc({navigation = navigation, navigateToRootStack = v3, isRoot = isRoot})
    local u78 = if not backButtonEnabled then nil else makeBackButton(v4)

    if startConversationCall == nil then
        u92 = nil
    else
        v1 = {conversationId}
        u92 = React.useCallback(
            function()
                -- Line: 102
                -- upvalues: conversationId (val), startConversationCall (upval)
                -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), FriendsCallingTelemetrySurface (upval)
                if conversationId == nil then
                    return
                end

                startConversationCall(conversationId, if not FFlagFriendsCallingDebugTraceLua then nil else FriendsCallingTelemetrySurface.ChatConversationTopBar)
            end,
            v1
        )
    end

    local v5 = FFlagFriendsCallingClientGate_DEV

    if v5 then
        v5 = false

        if conversationId ~= nil then
            v5 = u23 or FFlagFriendsCallingAlwaysShowCallButton
        end
    end

    v1 = not FFlagFriendsCallingClientGate_DEV and GetFFlagIsSquadEnabled() and conversationId ~= nil
    local u143 = if not v5 then
        if not v1 then
            nil
        else
            function()
                -- Line: 150
                -- upvalues: React (upval), Foundation (upval), SquadComponentAccessWrapper (upval)
                -- upvalues: conversationId (val), SquadJoinButton (upval), navigation (val), EnumScreens (upval)
                -- upvalues: SquadButtonSourceEnum (upval), u34 (val)
                local createElement = React.createElement
                local View = Foundation.View
                local v1 = {}
                local createElement_2 = React.createElement
                local v2 = SquadComponentAccessWrapper
                local createElement_3 = React.createElement
                local v3 = SquadJoinButton
                local v4 = {
                    isFullWidth = false,
                    isInCard = false,
                    layoutOrder = 0,
                    shouldAnimate = true,
                    shouldShowSignifier = true,
                    conversationId = conversationId,
                    onActivated = function() -- Line: 164; upvalues: navigation (upval), EnumScreens (upval), conversationId (upval)
                        navigation.navigate(
                            EnumScreens.SquadLobby,
                            {conversationId = conversationId}
                        )
                    end,
                    squadButtonSource = SquadButtonSourceEnum.ChatConversationScreen,
                    squadLocation = u34.chatPlacement,
                }
                v1.GroupUpButton = createElement_2(
                    v2,
                    {parentChannelId = conversationId},
                    createElement_3(v3, v4)
                )

                return createElement(
                    View,
                    {tag = "row align-x-right auto-xy"},
                    v1
                )
            end
    else
        if not u92 then
            if not v1 then
                nil
            else
                function()
                    -- Line: 150
                    -- upvalues: React (upval), Foundation (upval), SquadComponentAccessWrapper (upval)
                    -- upvalues: conversationId (val), SquadJoinButton (upval), navigation (val), EnumScreens (upval)
                    -- upvalues: SquadButtonSourceEnum (upval), u34 (val)
                    local createElement = React.createElement
                    local View = Foundation.View
                    local v1 = {}
                    local createElement_2 = React.createElement
                    local v2 = SquadComponentAccessWrapper
                    local createElement_3 = React.createElement
                    local v3 = SquadJoinButton
                    local v4 = {
                        isFullWidth = false,
                        isInCard = false,
                        layoutOrder = 0,
                        shouldAnimate = true,
                        shouldShowSignifier = true,
                        conversationId = conversationId,
                        onActivated = function()
                            -- Line: 164
                            -- upvalues: navigation (upval), EnumScreens (upval), conversationId (upval)
                            navigation.navigate(
                                EnumScreens.SquadLobby,
                                {conversationId = conversationId}
                            )
                        end,
                        squadButtonSource = SquadButtonSourceEnum.ChatConversationScreen,
                        squadLocation = u34.chatPlacement,
                    }
                    v1.GroupUpButton = createElement_2(
                        v2,
                        {parentChannelId = conversationId},
                        createElement_3(v3, v4)
                    )

                    return createElement(
                        View,
                        {tag = "row align-x-right auto-xy"},
                        v1
                    )
                end
        else
            function()
                -- Line: 125
                -- upvalues: React (upval), Foundation (upval), FFlagFriendsCallingBugBashReportInChat (upval)
                -- upvalues: u92 (val), u27 (val), FFlagFriendsCallingAlwaysShowCallButton (upval), u23 (val)
                -- upvalues: FFlagDebugAppChatEnableDomLocators (upval), DomLocators (upval)
                -- upvalues: BugBashReportButton (upval)
                local createElement = React.createElement
                local View = Foundation.View
                local v1 = {
                    CallButton = React.createElement(
                        Foundation.IconButton,
                        {
                            isCircular = true,
                            icon = Foundation.Enums.IconName.Phone,
                            size = Foundation.Enums.InputSize.Medium,
                            onActivated = u92,
                            isDisabled = u27 or FFlagFriendsCallingAlwaysShowCallButton and not u23,
                            testId = if not FFlagDebugAppChatEnableDomLocators then
                                nil
                            else
                                DomLocators.chatConversationTopBarButton("call"),
                            LayoutOrder = if not FFlagFriendsCallingBugBashReportInChat then nil else 1,
                        }
                    ),
                }
                v1.BugBashReport = if not FFlagFriendsCallingBugBashReportInChat
                    or not BugBashReportButton then
                    nil
                else
                    React.createElement(
                        BugBashReportButton,
                        {LayoutOrder = 2}
                    )

                return createElement(
                    View,
                    {
                        tag = if not FFlagFriendsCallingBugBashReportInChat then
                            "row align-x-right align-y-center auto-xy"
                        else
                            "row align-x-right align-y-center gap-xsmall auto-xy",
                    },
                    v1
                )
            end

    return React.createElement(
        ChatTopBarBase,
        {
            screenName = screenName,
            navigation = navigation,
            renderLeft = noOp,
            renderCenter = function()
                -- Line: 177
                -- upvalues: headerText (val), u49 (val), React (upval), HeaderBarTitleLeftAligned (upval), u78 (val)
                -- upvalues: u143 (val), conversationId (val), navigateToChatDetails (val), rightPaddingOverride (val)
                return React.createElement(
                    HeaderBarTitleLeftAligned,
                    {
                        renderLeft = u78,
                        renderRight = u143,
                        titleText = headerText.shouldLocalize and u49.headerText or headerText.raw or "",
                        conversationId = conversationId or "",
                        navigateToChatDetails = navigateToChatDetails
                            or function() -- Line: 184
                            end,
                        ignoreRightMargin = rightPaddingOverride ~= nil,
                    }
                )
            end,
        }
    )
end