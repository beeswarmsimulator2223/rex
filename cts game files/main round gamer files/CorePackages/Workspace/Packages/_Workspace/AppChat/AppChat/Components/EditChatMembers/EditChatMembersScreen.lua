-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EditChatMembers.EditChatMembersScreen
-- Decompile time: 4.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local ParentContainerContext = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local EditChatMembersContainer = require(script.Parent.EditChatMembersContainer)
local Logger = require(script.Parent.Logger)

local function renderContainer(a1, a2, a3, a4, a5, a6)
    -- Line: 19
    -- upvalues: Roact (val), EditChatMembersContainer (val)
    return Roact.createElement(
        EditChatMembersContainer,
        {
            topBarHeight = a1.getScreenProps("topBarHeight", 0),
            conversation = a2,
            navigateToConversation = a3,
            navigateToToast = a4,
            setSystemButtonActivated = a5,
            setSystemButtonEnabled = a6,
        }
    )
end

local function RootedEditChatMembersContainer(a1)
    -- Line: 37
    -- upvalues: React (val), ParentContainerContext (val), Logger (val), renderContainer (val)
    local v1 = React.useContext(ParentContainerContext)
    local navigateToConversation = a1.navigateToConversation
    local openFriendsChatConversation = v1.openFriendsChatConversation

    return renderContainer(
        a1.navigation,
        a1.conversation,
        React.useCallback(
            function(a1)
                -- Line: 41
                -- upvalues: openFriendsChatConversation (val), Logger (upval), navigateToConversation (val)
                (openFriendsChatConversation(a1)):andThen(function(a1_2)
                    -- Line: 42
                    -- upvalues: Logger (upval), a1 (val), navigateToConversation (upval)
                    if not a1_2 then
                        Logger:warning("Failed to navigate to Friends Chat conversation {}", a1)
                        navigateToConversation(a1)
                    end
                end)
            end,
            {navigateToConversation, openFriendsChatConversation}
        ),
        a1.navigateToToast,
        a1.setSystemButtonActivated,
        a1.setSystemButtonEnabled
    )
end

local v1 = Roact.PureComponent:extend("EditChatMembersScreen")
v1.defaultProps = {}

local function getTabBarVisible(a1) -- Line: 63
    local navigation = a1 and a1.navigation

    if navigation and navigation.getScreenProps then
        return (navigation.getScreenProps("wideMode", false))
    end

    return false
end

function v1.navigationOptions(a1) -- Line: 68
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
    -- Line: 76
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val), Logger (val), EnumScreens (val)
    -- upvalues: GetTopBarStore (val)
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.ChatMembersPage")

    function a1.navigateToConversation(a1_2) -- Line: 82; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Conversation: {} from {screen}", a1_2)

        a1.props.navigation.navigate(
            EnumScreens.ChatConversation,
            {
                conversationId = a1_2,
                isRooted = a1.props.navigation.getParam("isRooted", false),
            }
        )
    end

    function a1.navigateToToast(a1_2) -- Line: 90; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Toast from {screen}")
        a1.props.navigation.navigate(EnumScreens.RoactChatToast, a1_2)
    end

    function a1.setSystemButtonActivated(a1) -- Line: 95; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        (GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.EditChatMembers,
            {systemButtonActivated = a1}
        )
    end

    function a1.setSystemButtonEnabled(a1) -- Line: 101; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        (GetTopBarStore(false)).setScreenTopBar(
            EnumScreens.EditChatMembers,
            {systemButtonEnabled = a1}
        )
    end
end

function v1.render(a1)
    -- Line: 108
    -- upvalues: ArgCheck (val), Logger (val), Roact (val), RootedEditChatMembersContainer (val), renderContainer (val)
    local v1 = ArgCheck.isNotNil(a1.props.navigation, "navigation in EditChatMembersScreen")
    local v2 = v1.getParam("conversation", nil)

    if not v2 then
        Logger:warning("Conversation info required to open {screen}")
        return nil
    end

    if v1.getParam("isRooted", false) then
        return Roact.createElement(
            RootedEditChatMembersContainer,
            {
                navigation = v1,
                conversation = v2,
                navigateToConversation = a1.navigateToConversation,
                navigateToToast = a1.navigateToToast,
                setSystemButtonActivated = a1.setSystemButtonActivated,
                setSystemButtonEnabled = a1.setSystemButtonEnabled,
            }
        )
    end

    return renderContainer(v1, v2, a1.navigateToConversation, a1.navigateToToast, a1.setSystemButtonActivated, a1.setSystemButtonEnabled)
end

function v1.didMount(a1) -- Line: 138; upvalues: Logger (val), GetTopBarStore (val), EnumScreens (val)
    Logger:info("{screen} mounted")

    ;(GetTopBarStore(false)).setScreenTopBar(
        EnumScreens.EditChatMembers,
        {
            backButtonEnabled = true,
            systemButtonText = "Feature.Chat.Action.Add",
            headerText = {raw = "Feature.Chat.Label.AddFriends", shouldLocalize = true},
        }
    )

    a1.setSystemButtonEnabled(false)
end

function v1.willUnmount(a1) -- Line: 152; upvalues: GetTopBarStore (val), EnumScreens (val)
    GetTopBarStore(false).clearScreenTopBar(EnumScreens.EditChatMembers)

    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end
end

return v1