-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatConversationScreen
-- Decompile time: 30.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local ArgCheck = require(Parent.ArgCheck)
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local Cryo = require(Parent.Cryo)
local readingMessagesIsEnabled = require(script.Parent.Utils.readingMessagesIsEnabled)
local ChatConversationContainer = require(script.Parent.ChatConversationContainer)
local Logger = require(script.Parent.Logger)
local FFlagAppChatMomentShareCardNavigation = (require(Parent.SharedFlags)).FFlagAppChatMomentShareCardNavigation
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local FFlagAppChatIxpParallelScreenLayers = require(AppChat.Flags.FFlagAppChatIxpParallelScreenLayers)
local FStringAppChatConversationComposerIxpLayer = require(AppChat.Flags.FStringAppChatConversationComposerIxpLayer)
local FStringAppChatConversationPerformanceIxpLayer = require(AppChat.Flags.FStringAppChatConversationPerformanceIxpLayer)
local FStringAppChatConversationMessagesIxpLayer = require(AppChat.Flags.FStringAppChatConversationMessagesIxpLayer)
local FFlagAppChatMomentShareCard = require(AppChat.Flags.FFlagAppChatMomentShareCard)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local FFlagAppChatFixBackButtonOnRotation = require(AppChat.Flags.FFlagAppChatFixBackButtonOnRotation)
local canPopParentStack = require(AppChat.Utils.canPopParentStack)

local function getBackButtonConfig(a1)
    -- Line: 38
    -- upvalues: FFlagAppChatFixBackButtonOnRotation (val), canPopParentStack (val)
    local v1 = a1.getScreenProps("wideMode", false)

    if FFlagAppChatFixBackButtonOnRotation and canPopParentStack(a1) then
        return true, false
    end

    return not v1, v1
end

local v1 = Roact.PureComponent:extend("ChatConversationScreen")
v1.defaultProps = {}

function v1.navigationOptions(a1)
    -- Line: 50
    -- upvalues: FFlagAppChatFixBackButtonOnRotation (val), canPopParentStack (val)
    local v1, v2
    local navigation = a1.navigation
    local v3 = navigation.getScreenProps("wideMode", false)

    if not FFlagAppChatFixBackButtonOnRotation or not canPopParentStack(navigation) then
        v1 = not v3
        v2 = v3
    else
        v1 = true
        v2 = false
    end

    return {
        tabBarVisible = false,
        lockIconEnabled = true,
        absorbInput = false,
        backButtonEnabled = v1,
        isRoot = v2,
    }
end

function v1.init(a1)
    -- Line: 63
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val)
    -- upvalues: FFlagAppChatIxpParallelScreenLayers (val), FStringAppChatConversationComposerIxpLayer (val)
    -- upvalues: FStringAppChatConversationPerformanceIxpLayer (val), FStringAppChatConversationMessagesIxpLayer (val)
    -- upvalues: Roact (val), Logger (val), EnumScreens (val), FFlagAppChatFixBackButtonOnRotation (val)
    -- upvalues: canPopParentStack (val), GetTopBarStore (val), Cryo (val), readingMessagesIsEnabled (val)
    local v1, v2
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.ConversationPage")
    a1.composerIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatConversationComposerIxpLayer)
    a1.performanceIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatConversationPerformanceIxpLayer)
    a1.messagesIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatConversationMessagesIxpLayer)
    a1.toastProps = nil
    a1.inputBoxRef = Roact.createRef()
    a1.lastHeaderText = nil
    a1.lastIsPrivateConversation = nil
    local navigation = a1.props.navigation
    local getParam = navigation.getParam

    if getParam then
        getParam = navigation.getParam("conversationId", nil)
    end

    function a1.navigateToConversationOverlay()
        -- Line: 96
        -- upvalues: Logger (upval), getParam (val), a1 (val), navigation (val), EnumScreens (upval)
        Logger:info("Navigate To ConversationOverlay: {} from {screen}", getParam)

        local getParam_2 = a1.props.navigation.getParam
            and a1.props.navigation.getParam("conversationId", nil)
        navigation.navigate(
            EnumScreens.ConversationOverlay,
            {isOverlay = true, conversationId = getParam_2}
        )
    end

    function a1.navigateToChatDetails()
        -- Line: 106
        -- upvalues: a1 (val), Logger (upval), navigation (val), EnumScreens (upval)
        local getParam = a1.props.navigation.getParam
            and a1.props.navigation.getParam("conversationId", nil)
        Logger:info("Navigate To ChatDetails: {} from {screen}", getParam)

        navigation.navigate(
            EnumScreens.ChatDetails,
            {
                conversationId = getParam,
                isRooted = a1.props.navigation.getParam("isRooted", false),
            }
        )
    end

    local v3 = navigation.getScreenProps("wideMode", false)
    local v4 = navigation.getScreenProps("wideMode", false)

    if not FFlagAppChatFixBackButtonOnRotation or not canPopParentStack(navigation) then
        v1 = not v4
        v2 = v4
    else
        v1 = true
        v2 = false
    end

    local setScreenTopBar = GetTopBarStore(false).setScreenTopBar
    local ChatConversation = EnumScreens.ChatConversation
    local v5 = {
        navigateToChatDetails = a1.navigateToChatDetails,
        conversationId = getParam,
        backButtonEnabled = v1,
        isRoot = v2,
    }
    local v6 = if not v3 then
        navigation.getScreenProps("appChatOuterPadding", 12)
    else
        navigation.getScreenProps("appChatInnerPadding", 12)
    v5.leftPaddingOverride = v6
    v5.rightPaddingOverride = navigation.getScreenProps("appChatOuterPadding", 12)

    setScreenTopBar(ChatConversation, v5)

    function a1.writeScreenTopBar()
        -- Line: 129
        -- upvalues: a1 (val), FFlagAppChatFixBackButtonOnRotation (upval), canPopParentStack (upval)
        -- upvalues: GetTopBarStore (upval), EnumScreens (upval)
        local v1, v2
        local v3 = if not a1.props.navigation.getParam then
            nil
        else
            a1.props.navigation.getParam("conversationId", nil)
        local v4 = a1.props.navigation.getScreenProps("wideMode", false)
        local navigation = a1.props.navigation
        local v5 = navigation.getScreenProps("wideMode", false)

        if not FFlagAppChatFixBackButtonOnRotation or not canPopParentStack(navigation) then
            v1 = not v5
            v2 = v5
        else
            v1 = true
            v2 = false
        end

        local v6 = {
            navigateToChatDetails = a1.navigateToChatDetails,
            conversationId = v3,
            backButtonEnabled = v1,
            isRoot = v2,
        }
        v5 = if not v4 then
            a1.props.navigation.getScreenProps("appChatOuterPadding", 12)
        else
            a1.props.navigation.getScreenProps("appChatInnerPadding", 12)
        v6.leftPaddingOverride = v5
        v6.rightPaddingOverride = a1.props.navigation.getScreenProps("appChatOuterPadding", 12)

        if a1.lastHeaderText ~= nil then
            v6.headerText = a1.lastHeaderText
        end

        if a1.lastIsPrivateConversation ~= nil then
            v6.isPrivateConversation = a1.lastIsPrivateConversation
        end

        GetTopBarStore(false).setScreenTopBar(EnumScreens.ChatConversation, v6)
    end

    function a1.queueNavigationToToast(a1_2) -- Line: 157; upvalues: a1 (val)
        if not a1.props.navigation.isFocused() then
            a1.toastProps = a1_2
            return
        end

        a1.navigateToToast(a1_2)

        a1.toastProps = nil
    end

    function a1.onDidFocus() -- Line: 167; upvalues: a1 (val)
        a1.writeScreenTopBar()
        a1.setInputBarCloseCallback(a1.releaseFocus)

        if a1.toastProps then
            a1.navigateToToast(a1.toastProps)

            a1.toastProps = nil
        end
    end

    function a1.releaseFocus() -- Line: 181; upvalues: a1 (val)
        if a1.inputBoxRef and a1.inputBoxRef:getValue() then
            a1.inputBoxRef:getValue():ReleaseFocus()
        end
    end

    function a1.onWillBlur() -- Line: 187; upvalues: a1 (val)
        a1.releaseFocus()
        a1.setInputBarCloseCallback()
    end

    function a1.navigateToToast(a1_2)
        -- Line: 193
        -- upvalues: Logger (upval), a1 (val), EnumScreens (upval), Cryo (upval)
        Logger:info("Navigate To Toast from {screen}")

        a1.props.navigation.navigate(
            EnumScreens.RoactChatToast,
            Cryo.Dictionary.union(
                a1_2,
                {isOverlay = true}
            )
        )
    end

    function a1.openViewProfile(a1_2) -- Line: 202; upvalues: a1 (val), EnumScreens (upval), Logger (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.ViewUserProfile]

        if not v1 then
            Logger:warning("UserProfile page was not set in navigateToLuaAppPages screenProps")
            return
        end

        Logger:info("Navigate To UserProfile from {screen}")

        v1(
            a1_2,
            {}
        )
    end

    function a1.openGameDetailsPage(a1_2, a2) -- Line: 214; upvalues: a1 (val), EnumScreens (upval), Logger (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.GameDetail]

        if not v1 then
            Logger:warning("GameDetail page was not set in navigateToLuaAppPages screenProps")
            return
        end

        Logger:info("Navigate To GameDetail from " .. (tostring(a2)))
        v1(a1_2, a2)
    end

    function a1.getOpenMomentsImmersive() -- Line: 227; upvalues: a1 (val), EnumScreens (upval)
        return (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.MomentsImmersive]
    end

    function a1.navigateToChatConversation(a1_2) -- Line: 232; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Conversation: {} from {screen}", a1_2)

        a1.props.navigation.navigate(
            EnumScreens.ChatConversation,
            {conversationId = a1_2}
        )
    end

    function a1.navigateToScreen(a1_2, a2, a3) -- Line: 237; upvalues: Logger (upval), a1 (val), Cryo (upval)
        Logger:info("Navigate To Screen: {} from {screen}", a1_2)

        local navigation = a1.props.navigation
        local getParam = navigation
            and navigation.getParam and navigation.getParam("conversationId", nil)

        if a2 then
            a1.props.navigation.navigate(
                a1_2,
                Cryo.Dictionary.union(
                    {conversationId = getParam, isOverlay = a3},
                    a2
                )
            )
            return
        end

        a1.props.navigation.navigate(
            a1_2,
            {conversationId = getParam}
        )
    end

    function a1.navigateBack() -- Line: 257; upvalues: a1 (val)
        if a1.props.navigation.isFocused() then
            a1.props.navigation.goBack()
        end
    end

    function a1.navigateToChatLanding() -- Line: 263; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To ChatLanding from {screen}")

        if a1.props.navigation.getScreenProps("wideMode", false) then
            a1.props.navigation.navigate(EnumScreens.EmptyConversation)
            return
        end

        a1.props.navigation.navigate(EnumScreens.ChatLanding)
    end

    function a1.navigateToSquadLobby(a1_2) -- Line: 273; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To SquadLobby from {screen}")

        a1.props.navigation.navigate(
            EnumScreens.SquadLobby,
            {conversationId = a1_2}
        )
    end

    function a1.updateConversationTitle(a1_2)
        -- Line: 278
        -- upvalues: a1 (val), GetTopBarStore (upval), EnumScreens (upval)
        local v1 = if not a1_2 then
            {raw = "CommonUI.Features.Label.Chat", shouldLocalize = true}
        else
            {shouldLocalize = false, raw = a1_2}
        a1.lastHeaderText = v1

        ;(GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.ChatConversation,
            {headerText = v1}
        )
    end

    function a1.setInputBarCloseCallback(a1) -- Line: 294; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        (GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.ChatLanding,
            {closeInputBar = a1}
        )
    end

    function a1.getReadingMessagesIsEnabled() -- Line: 298; upvalues: readingMessagesIsEnabled (upval), a1 (val)
        return readingMessagesIsEnabled(a1.props.navigation)
    end

    function a1.updatePrivateConversationTopBar(a1_2)
        -- Line: 302
        -- upvalues: a1 (val), GetTopBarStore (upval), EnumScreens (upval)
        a1.lastIsPrivateConversation = a1_2
        ;(GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.ChatConversation,
            {isPrivateConversation = a1_2}
        )
    end
end

function v1.didUpdate(a1, a2) -- Line: 309; upvalues: GetTopBarStore (val), EnumScreens (val)
    local navigation = a2.navigation
        and a2.navigation.getParam and a2.navigation.getParam("conversationId", nil)
    local navigation_2 = a1.props.navigation
        and a1.props.navigation.getParam
            and a1.props.navigation.getParam("conversationId", nil)

    if navigation ~= navigation_2 then
        a1.lastHeaderText = nil
        a1.lastIsPrivateConversation = nil

        ;(GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.ChatConversation,
            {conversationId = navigation_2}
        )
    end
end

function v1.render(a1)
    -- Line: 327
    -- upvalues: ArgCheck (val), FFlagAppChatMomentShareCard (val), FFlagAppChatMomentShareCardNavigation (val)
    -- upvalues: Roact (val), RoactNavigation (val), ChatConversationContainer (val)
    local v1 = ArgCheck.isNotNil(a1.props.navigation, "navigation in ChatConversationScreen")
    local v2 = if not FFlagAppChatMomentShareCard then
        nil
    else
        if not FFlagAppChatMomentShareCardNavigation then nil else a1.getOpenMomentsImmersive()
    local v3 = Roact.createElement(
        RoactNavigation.NavigationEvents,
        {onDidFocus = a1.onDidFocus, onWillBlur = a1.onWillBlur}
    )
    local v4 = v1.getParam("conversationId", nil)
    v4 = v4 and tostring(v4) or nil

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            container = Roact.createElement(
                ChatConversationContainer,
                {
                    topBarHeight = v1.getScreenProps("topBarHeight", 0),
                    wideMode = v1.getScreenProps("wideMode", false),
                    openGameDetailsPage = a1.openGameDetailsPage,
                    openMomentsDeepLink = v2,
                    getReadingMessagesIsEnabled = a1.getReadingMessagesIsEnabled,
                    conversationId = v4,
                    inputBoxRef = a1.inputBoxRef,
                    updateConversationTitle = a1.updateConversationTitle,
                    updatePrivateConversationTopBar = a1.updatePrivateConversationTopBar,
                    releaseInputBarFocus = a1.releaseFocus,
                    navigateBack = a1.navigateBack,
                    navigateToToast = a1.queueNavigationToToast,
                    openViewProfile = a1.openViewProfile,
                    navigateToChatConversation = a1.navigateToChatConversation,
                    navigateToChatLanding = a1.navigateToChatLanding,
                    navigateToScreen = a1.navigateToScreen,
                    navigateToSquadLobby = a1.navigateToSquadLobby,
                    navigateToConversationOverlay = a1.navigateToConversationOverlay,
                    navigation = a1.props.navigation,
                }
            ),
            eventsAdapter = v3,
        }
    )
end

function v1.didMount(a1) -- Line: 371; upvalues: Logger (val), GetTopBarStore (val), EnumScreens (val)
    Logger:info("{screen} mounted")

    local navigation = a1.props.navigation
    local v1 = navigation.getScreenProps("wideMode", false)
    local setScreenTopBar = GetTopBarStore(false).setScreenTopBar
    local ChatConversation = EnumScreens.ChatConversation
    local v2 = {}
    local v3 = if not v1 then
        navigation.getScreenProps("appChatOuterPadding", 12)
    else
        navigation.getScreenProps("appChatInnerPadding", 12)
    v2.leftPaddingOverride = v3
    v2.rightPaddingOverride = navigation.getScreenProps("appChatOuterPadding", 12)

    setScreenTopBar(ChatConversation, v2)
end

function v1.willUnmount(a1) -- Line: 383; upvalues: GetTopBarStore (val), EnumScreens (val)
    GetTopBarStore(false).clearScreenTopBar(EnumScreens.ChatConversation)

    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end

    if a1.composerIxpSubscription then
        a1.composerIxpSubscription.remove()
    end

    if a1.performanceIxpSubscription then
        a1.performanceIxpSubscription.remove()
    end

    if a1.messagesIxpSubscription then
        a1.messagesIxpSubscription.remove()
    end
end

return v1