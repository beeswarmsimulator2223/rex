-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingScreen
-- Decompile time: 14.65 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local TopBarProvider = require(AppChat.TopBarProvider)
local ArgCheck = require(Parent.ArgCheck)
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local ChatLandingContainer = require(script.Parent.ChatLandingContainer)
local Logger = require(script.Parent.Logger)
local getCurrentRoute = require(script.Parent.Utils.getCurrentRoute)
local ChatSearchBox = require(script.Parent.ChatSearchBox)
local CheckAndOpenChatPushUpsell = require(script.Parent.CheckAndOpenChatPushUpsell)
local ChatLandingPrompts = require(script.Parent.ChatLandingPrompts)
local resetForSquadLobbyForCompactMode = require(AppChat.Utils.resetForSquadLobbyForCompactMode)
local GetFFlagEnableAppChatInExperience = require(Parent.SharedFlags).GetFFlagEnableAppChatInExperience
local FFlagEnablePartyQuickStartButton = require(Parent.SharedFlags).FFlagEnablePartyQuickStartButton
local GetFFlagEnablePushNotificationsUpsellModalChat = require(Parent.SharedFlags).GetFFlagEnablePushNotificationsUpsellModalChat
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableHeaderBarButtonsUpdate = SharedFlags.FFlagEnableHeaderBarButtonsUpdate
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local FFlagAppChatIxpParallelScreenLayers = require(AppChat.Flags.FFlagAppChatIxpParallelScreenLayers)
local FStringAppChatLandingConversationRowsIxpLayer = require(AppChat.Flags.FStringAppChatLandingConversationRowsIxpLayer)
local FStringAppChatLandingConversationListIxpLayer = require(AppChat.Flags.FStringAppChatLandingConversationListIxpLayer)
local FStringAppChatLandingPerformanceIxpLayer = require(AppChat.Flags.FStringAppChatLandingPerformanceIxpLayer)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local v1 = Roact.PureComponent:extend("ChatLandingScreen")
v1.defaultProps = {}

function v1.navigationOptions(a1)
    -- Line: 45
    -- upvalues: GetFFlagEnableAppChatInExperience (val), FFlagEnableHeaderBarButtonsUpdate (val)
    -- upvalues: UniversalAppPolicy (val)
    local navigation = a1.navigation
    local v1 = navigation.getScreenProps("navigateToRootStack", nil)
    local v2 = navigation.getScreenProps("isInExperience", false)
    local v3 = GetFFlagEnableAppChatInExperience() and v2
    local v4 = if not navigation.getScreenProps("wideMode", false) then
        navigation.getScreenProps("appChatOuterPadding", 12)
    else
        navigation.getScreenProps("appChatInnerPadding", 12)

    if FFlagEnableHeaderBarButtonsUpdate then
        v4 = v4 - navigation.getScreenProps("topBarUtilityIconSideMargin", 0)
    end

    return {
        backButtonEnabled = false,
        isRoot = true,
        isTitleLeftAligned = true,
        shouldBoldHeader = true,
        headerText = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
            {raw = "Feature.Squads.Label.Party", shouldLocalize = true}
        else
            {raw = "CommonUI.Features.Label.Chat", shouldLocalize = true},
        closeButtonEnabled = v3 and not not v1,
        tabBarVisible = if v1 then nil else true,
        leftPaddingOverride = navigation.getScreenProps("appChatOuterPadding", 12),
        rightPaddingOverride = v4,
    }
end

function v1.init(a1)
    -- Line: 86
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val)
    -- upvalues: FFlagAppChatIxpParallelScreenLayers (val), FStringAppChatLandingConversationRowsIxpLayer (val)
    -- upvalues: FStringAppChatLandingConversationListIxpLayer (val), FStringAppChatLandingPerformanceIxpLayer (val)
    -- upvalues: Logger (val), EnumScreens (val), getCurrentRoute (val), FFlagEnablePartyQuickStartButton (val)
    -- upvalues: resetForSquadLobbyForCompactMode (val), RoactNavigation (val), GetTopBarStore (val)
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.LandingPage")
    a1.conversationRowsIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatLandingConversationRowsIxpLayer)
    a1.conversationListIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatLandingConversationListIxpLayer)
    a1.performanceIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatLandingPerformanceIxpLayer)

    function a1.navigateToConversation(a1_2) -- Line: 106; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Conversation: {} from {screen}", a1_2)

        a1.props.navigation.navigate(
            EnumScreens.ChatConversation,
            {navigatedWithFocus = false, conversationId = a1_2}
        )

        a1.resetScreenTopBar()
    end

    function a1.navigateToCreateChat() -- Line: 115; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To CreateNewChat from {screen}")
        a1.props.navigation.push(EnumScreens.CreateNewChat)
    end

    function a1.navigateToToast(a1_2) -- Line: 120; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Toast from {screen}")
        a1.props.navigation.navigate(EnumScreens.RoactChatToast, a1_2)
    end

    function a1.navigateToPrivacy() -- Line: 125; upvalues: a1 (val), EnumScreens (upval), Logger (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.PrivacySettings]

        if not v1 then
            Logger:warning("PrivacySettings page was not set in navigateToLuaAppPages screenProps")
            return
        end

        Logger:info("Navigate To PrivacySettings from {screen}")
        v1()
    end

    function a1.navigateToSquadLobby(a1_2)
        -- Line: 136
        -- upvalues: Logger (upval), getCurrentRoute (upval), a1 (val), EnumScreens (upval)
        -- upvalues: FFlagEnablePartyQuickStartButton (upval), resetForSquadLobbyForCompactMode (upval)
        -- upvalues: RoactNavigation (upval)
        Logger:info("Navigate To SquadLobby from {screen}")

        local v1 = getCurrentRoute(a1.props.navigation.state)

        if v1
            and v1.params
            and v1.params.conversationId == a1_2
            and v1.routeName == EnumScreens.ChatConversation then
            a1.props.navigation.navigate(
                EnumScreens.SquadLobby,
                {conversationId = a1_2}
            )
            return
        end

        if FFlagEnablePartyQuickStartButton then
            resetForSquadLobbyForCompactMode(a1.props.navigation, a1_2)
            return
        end

        a1.props.navigation.reset(
            {
                RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatLanding}),
                RoactNavigation.Actions.navigate({routeName = EnumScreens.ChatConversation, params = {conversationId = a1_2}}),
                (RoactNavigation.Actions.navigate({routeName = EnumScreens.SquadLobby, params = {conversationId = a1_2}})),
            },
            3
        )
    end

    function a1.setScreenTopBar(a1) -- Line: 168; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        GetTopBarStore(false).setScreenTopBar(EnumScreens.ChatLanding, a1)
    end

    function a1.resetScreenTopBar() -- Line: 172; upvalues: GetTopBarStore (upval), EnumScreens (upval), a1 (val)
        local v1 = GetTopBarStore(false).getScreenTopBar(EnumScreens.ChatLanding)(false) or {}

        if v1.filterText == "" and v1.shouldRenderCenter then
            a1.setScreenTopBar({shouldRenderCenter = false, isSecondary = false})
        end
    end
end

function v1.render(a1)
    -- Line: 183
    -- upvalues: Logger (val), ArgCheck (val), Roact (val), TopBarProvider (val), EnumScreens (val)
    -- upvalues: ChatLandingContainer (val), ChatSearchBox (val), FFlagChatPushUpsellPromptsEnabled (val)
    -- upvalues: ChatLandingPrompts (val), GetFFlagEnablePushNotificationsUpsellModalChat (val)
    -- upvalues: CheckAndOpenChatPushUpsell (val)
    local u16
    Logger:info("{screen} render")

    local u11 = ArgCheck.isNotNil(a1.props.navigation, "navigation in ChatLandingScreen")

    if not u11 then
        u16 = ""
    else
        u16 = u11.getParam("key", "")

        if not u16 then
            u16 = ""
        end
    end

    local u22 = u11.getScreenProps("showSearchRow", true)
    local u26 = u11.getScreenProps("topBarHeight", 0)

    return Roact.createElement(
        TopBarProvider,
        {
            screenName = EnumScreens.ChatLanding,
            render = function(a1_2)
                -- Line: 192
                -- upvalues: EnumScreens (upval), ArgCheck (upval), Roact (upval), ChatLandingContainer (upval)
                -- upvalues: u22 (val), u11 (val), a1 (val), u16 (val), ChatSearchBox (upval), u26 (val)
                -- upvalues: FFlagChatPushUpsellPromptsEnabled (upval), ChatLandingPrompts (upval)
                -- upvalues: GetFFlagEnablePushNotificationsUpsellModalChat (upval), CheckAndOpenChatPushUpsell (upval)
                local v1 = a1_2.getScreenTopBar(EnumScreens.ChatLanding)
                ArgCheck.isType(v1, "table", "screenTopBar")

                local createElement = Roact.createElement
                local v2 = {}
                local shouldRenderCenter = v1.shouldRenderCenter or u22
                v2.isShowingFilterBox = shouldRenderCenter
                v2.filterText = v1.filterText
                v2.topBarHeight = u11.getScreenProps("topBarHeight", 0)
                v2.navigateToAddFriends = a1.props.navigation.getScreenProps(
                    "navigateToAddFriends",
                    {}
                )
                v2.navigateToConversation = a1.navigateToConversation
                v2.navigateToCreateChat = a1.navigateToCreateChat
                v2.navigateToPrivacy = a1.navigateToPrivacy
                v2.navigateToSquadLobby = a1.navigateToSquadLobby
                v2.navigateToToast = a1.navigateToToast
                v2.key = "ChatLanding" .. u16
                local v3 = createElement(ChatLandingContainer, v2)

                if u22 then
                    return Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                        {
                            UIListLayout = Roact.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    FillDirection = Enum.FillDirection.Vertical,
                                    VerticalAlignment = Enum.VerticalAlignment.Top,
                                    VerticalFlex = Enum.UIFlexAlignment.Fill,
                                    Padding = UDim.new(0, 0),
                                }
                            ),
                            ChatSearchBox = Roact.createElement(
                                ChatSearchBox,
                                {
                                    height = u26,
                                    initialText = v1.filterText,
                                    onFilter = function(a1) -- Line: 226; upvalues: a1_2 (val), EnumScreens (upval)
                                        a1_2.setScreenTopBar(
                                            EnumScreens.ChatLanding,
                                            {filterText = a1}
                                        )
                                    end,
                                }
                            ),
                            v3,
                        }
                    )
                end

                if FFlagChatPushUpsellPromptsEnabled then
                    local v4 = u11.getScreenProps("renderChatLandingPrompts", nil)

                    if v4 then
                        return Roact.createFragment({
                            v3,
                            ChatLandingPrompts = Roact.createElement(
                                ChatLandingPrompts,
                                {renderPrompts = v4}
                            ),
                        })
                    end
                end

                if GetFFlagEnablePushNotificationsUpsellModalChat() and not FFlagChatPushUpsellPromptsEnabled then
                    return Roact.createFragment({
                        v3,
                        CheckAndOpenChatPushUpsell = Roact.createElement(CheckAndOpenChatPushUpsell),
                    })
                end

                return v3
            end,
        }
    )
end

function v1.didMount(a1)
    -- Line: 260
    -- upvalues: Logger (val), GetFFlagEnableAppChatInExperience (val), SharedFlags (val), UniversalAppPolicy (val)
    Logger:info("{screen} mounted")

    local navigation = a1.props.navigation
    local v1 = navigation.getScreenProps("navigateToRootStack", nil)
    local v2 = navigation.getScreenProps("isInExperience", false)
    local v3 = GetFFlagEnableAppChatInExperience() and v2
    local v4 = if not navigation.getScreenProps("wideMode", false) then
        navigation.getScreenProps("appChatOuterPadding", 12)
    else
        navigation.getScreenProps("appChatInnerPadding", 12)

    if SharedFlags.FFlagEnableHeaderBarButtonsUpdate then
        v4 = v4 - navigation.getScreenProps("topBarUtilityIconSideMargin", 0)
    end

    a1.setScreenTopBar({
        shouldRenderCenter = false,
        filterText = "",
        backButtonEnabled = false,
        isRoot = true,
        isTitleLeftAligned = true,
        shouldBoldHeader = true,
        headerText = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
            {raw = "Feature.Squads.Label.Party", shouldLocalize = true}
        else
            {raw = "CommonUI.Features.Label.Chat", shouldLocalize = true},
        closeButtonEnabled = v3 and not not v1,
        leftPaddingOverride = navigation.getScreenProps("appChatOuterPadding", 12),
        rightPaddingOverride = v4,
    })
end

function v1.willUnmount(a1) -- Line: 302
    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end

    if a1.conversationRowsIxpSubscription then
        a1.conversationRowsIxpSubscription.remove()
    end

    if a1.conversationListIxpSubscription then
        a1.conversationListIxpSubscription.remove()
    end

    if a1.performanceIxpSubscription then
        a1.performanceIxpSubscription.remove()
    end
end

return v1