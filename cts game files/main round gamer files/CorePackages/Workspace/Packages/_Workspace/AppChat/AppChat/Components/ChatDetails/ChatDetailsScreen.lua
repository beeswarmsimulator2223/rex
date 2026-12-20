-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ChatDetailsScreen
-- Decompile time: 7.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local Roact = require(Parent.Roact)
local ChatDetailsContainer = require(script.Parent.ChatDetailsContainer)
local ChatDetailsNavigationOptions = require(script.Parent.ChatDetailsNavigationOptions)
local Logger = require(script.Parent.Logger)
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local GetRootedNavigationStore = require(AppChat.Stores.GetRootedNavigationStore)
local v1 = Roact.PureComponent:extend("ChatDetailsScreen")
v1.defaultProps = {}
v1.navigationOptions = ChatDetailsNavigationOptions.getNavigationOptions

function v1.init(a1)
    -- Line: 23
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val), Logger (val), EnumScreens (val)
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.ChatDetailsPage")

    function a1.navigateToEditChatMembers(a1_2) -- Line: 28; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To EditChatMembers from {screen}")

        a1.props.navigation.navigate(
            EnumScreens.EditChatMembers,
            {
                conversation = a1_2,
                isRooted = a1.props.navigation.getParam("isRooted", false),
            }
        )
    end

    function a1.navigateToToast(a1_2) -- Line: 36; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Toast from {screen}")
        a1.props.navigation.navigate(EnumScreens.RoactChatToast, a1_2)
    end

    function a1.navigateToDialog(a1_2, a2) -- Line: 41; upvalues: Logger (upval), a1 (val)
        Logger:info("Navigate To {} from {screen}", a1_2)
        a1.props.navigation.navigate(a1_2, a2)
    end

    function a1.closeRootedChatDetails() -- Line: 46; upvalues: a1 (val)
        local v1 = a1.props.navigation.getScreenProps("navigateToRootStack", nil)

        if v1 then
            v1()
            return
        end

        if a1.props.navigation.isFocused() then
            a1.props.navigation.goBack()
        end
    end

    function a1.navigateBack() -- Line: 55; upvalues: a1 (val)
        if a1.props.navigation.isFocused() then
            if a1.props.navigation.getParam("isRooted", false) then
                a1.closeRootedChatDetails()
                return
            end

            a1.props.navigation.goBack()
        end
    end

    function a1.navigateToConversation(a1_2) -- Line: 65; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Conversation from {screen}")

        a1.props.navigation.navigate(
            EnumScreens.ChatConversation,
            {
                conversationId = a1_2,
                isRooted = a1.props.navigation.getParam("isRooted", false),
            }
        )
    end

    function a1.navigateToChatLanding() -- Line: 73; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To ChatLanding from {screen}")

        if a1.props.navigation.getParam("isRooted", false) then
            a1.closeRootedChatDetails()
            return
        end

        if a1.props.navigation.getScreenProps("wideMode", false) then
            a1.props.navigation.navigate(EnumScreens.EmptyConversation)
            return
        end

        a1.props.navigation.navigate(EnumScreens.ChatLanding)
    end
end

function v1.render(a1) -- Line: 89; upvalues: Logger (val), Roact (val), ChatDetailsContainer (val)
    local navigation = a1.props.navigation
    assert(type(navigation) ~= "nil", "ChatDetailsScreen should be wrapped with Roact Navigation")

    local v1 = navigation.getParam("conversationId", nil)

    if v1 ~= nil then
        return Roact.createElement(
            ChatDetailsContainer,
            {
                topBarHeight = navigation.getScreenProps("topBarHeight", 0),
                wideMode = navigation.getScreenProps("wideMode", false),
                conversationId = v1,
                navigateBack = a1.navigateBack,
                navigateToEditChatMembers = a1.navigateToEditChatMembers,
                navigateToDialog = a1.navigateToDialog,
                navigateToToast = a1.navigateToToast,
                navigateToConversation = a1.navigateToConversation,
                navigateToChatLanding = a1.navigateToChatLanding,
            }
        )
    end

    Logger:warning("ConversationId is required to open {screen}")

    return nil
end

function v1.didMount(a1)
    -- Line: 112
    -- upvalues: Logger (val), GetTopBarStore (val), EnumScreens (val), ChatDetailsNavigationOptions (val)
    -- upvalues: GetRootedNavigationStore (val)
    Logger:info("{screen} mounted")
    GetTopBarStore(false).setScreenTopBar(EnumScreens.ChatDetails, ChatDetailsNavigationOptions.getTopBarConfig(a1.props.navigation))

    if a1.props.navigation.getParam("isRooted", false) then
        GetRootedNavigationStore(false).completeNavigation(a1.props.navigation.getParam("rootedNavigationRequestId", nil))
    end
end

function v1.willUnmount(a1) -- Line: 127
    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end
end

return v1