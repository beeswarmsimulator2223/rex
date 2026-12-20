-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.CreateNewChat.CreateNewChatScreen
-- Decompile time: 5.89 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local ArgCheck = require(Parent.ArgCheck)
local Roact = require(Parent.Roact)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local CreateNewChatContainer = require(script.Parent.CreateNewChatContainer)
local Logger = require(script.Parent.Logger)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local v1 = Roact.PureComponent:extend("CreateNewChatScreen")
v1.defaultProps = {}

local function getTabBarVisible(a1) -- Line: 22
    local navigation = a1 and a1.navigation

    if navigation and navigation.getScreenProps then
        return (navigation.getScreenProps("wideMode", false))
    end

    return false
end

function v1.navigationOptions(a1) -- Line: 27
    local navigation = a1 and a1.navigation
    return {
        tabBarVisible = if not navigation then
            false
        else
            if not navigation.getScreenProps then
                false
            else
                navigation.getScreenProps("wideMode", false),
    }
end

function v1.init(a1)
    -- Line: 35
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val), Logger (val), EnumScreens (val)
    -- upvalues: GetTopBarStore (val)
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.ChatMembersPage")

    function a1.navigateToConversation(a1_2) -- Line: 41; upvalues: a1 (val), Logger (upval), EnumScreens (upval)
        local navigation = a1.props.navigation
        Logger:info("Navigate To Conversation: {} from {screen}", a1_2)

        if navigation.getScreenProps("wideMode", false) then
            navigation.navigate(
                EnumScreens.ChatConversation,
                {conversationId = a1_2}
            )
            return
        end

        navigation.replace(
            EnumScreens.ChatConversation,
            {conversationId = a1_2}
        )
    end

    function a1.navigateToToast(a1_2) -- Line: 52; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Toast from {screen}")
        a1.props.navigation.navigate(EnumScreens.RoactChatToast, a1_2)
    end

    function a1.setSystemButtonActivated(a1) -- Line: 57; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        (GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.CreateNewChat,
            {systemButtonActivated = a1}
        )
    end

    function a1.setSystemButtonEnabled(a1) -- Line: 63; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        (GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.CreateNewChat,
            {systemButtonEnabled = a1}
        )
    end
end

function v1.render(a1) -- Line: 70; upvalues: ArgCheck (val), Roact (val), CreateNewChatContainer (val)
    return Roact.createElement(
        CreateNewChatContainer,
        {
            topBarHeight = (ArgCheck.isNotNil(a1.props.navigation, "navigation in CreateNewChatScreen")).getScreenProps("topBarHeight", 0),
            navigateToConversation = a1.navigateToConversation,
            navigateToToast = a1.navigateToToast,
            setSystemButtonActivated = a1.setSystemButtonActivated,
            setSystemButtonEnabled = a1.setSystemButtonEnabled,
        }
    )
end

function v1.didMount(a1)
    -- Line: 82
    -- upvalues: Logger (val), GetTopBarStore (val), EnumScreens (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: UniversalAppPolicy (val)
    Logger:info("{screen} mounted")

    GetTopBarStore(false).setScreenTopBar(
        EnumScreens.CreateNewChat,
        {
            backButtonEnabled = true,
            headerText = {
                shouldLocalize = true,
                raw = if not GetFFlagIsSquadEnabled() then
                    "Feature.Chat.Heading.ChatWithConnections"
                else
                    if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
                        "Feature.Chat.Heading.PartyWithFriends"
                    else
                        "Feature.Chat.Title.NewChat",
            },
            systemButtonText = if not GetFFlagIsSquadEnabled() then
                "Feature.Chat.Action.StartChatWithFriends"
            else
                "Feature.Chat.Action.Create",
        }
    )

    a1.setSystemButtonEnabled(false)
end

function v1.willUnmount(a1) -- Line: 102; upvalues: GetTopBarStore (val), EnumScreens (val)
    GetTopBarStore(false).clearScreenTopBar(EnumScreens.CreateNewChat)

    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end
end

return v1