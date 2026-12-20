-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.LeaveGroupDialog.LeaveGroupDialogScreen
-- Decompile time: 3.29 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local Roact = require(Parent.Roact)
local LeaveGroupDialogContainer = require(script.Parent.LeaveGroupDialogContainer)
local Logger = require(script.Parent.Logger)
local v1 = Roact.PureComponent:extend("LeaveGroupDialogScreen")
v1.defaultProps = {}

function v1.init(a1) -- Line: 16; upvalues: Logger (val), EnumScreens (val)
    function a1.onLeaveGroupDialogClose() -- Line: 17; upvalues: a1 (val)
        a1.props.navigation.goBack()
    end

    function a1.onLeaveGroupSuccess() -- Line: 21; upvalues: a1 (val), Logger (upval), EnumScreens (upval)
        local navigation = a1.props.navigation

        if not navigation.getParam("isRooted", false) then
            if navigation.getScreenProps("wideMode", false) then
                Logger:info("Navigate To ChatLanding with EmptyConversation from {screen}")
                navigation.navigate(EnumScreens.EmptyConversation)

                return
            end

            Logger:info("Navigate To ChatLanding from {screen}")
            navigation.navigate(EnumScreens.ChatLanding)

            return
        end

        Logger:info("Close rooted ChatDetails after leave from {screen}")

        local v1 = navigation.getScreenProps("navigateToRootStack", nil)

        if v1 then
            v1()
            return
        end

        if navigation.isFocused() then
            navigation.goBack()
        end
    end
end

function v1.render(a1) -- Line: 45; upvalues: Logger (val), Roact (val), LeaveGroupDialogContainer (val)
    local navigation = a1.props.navigation
    assert(type(navigation) ~= "nil", "LeaveGroupDialogScreen should be wrapped with Roact Navigation")

    local v1 = navigation.getParam("conversationId", nil)

    if v1 ~= nil then
        return Roact.createElement(
            LeaveGroupDialogContainer,
            {
                conversationId = v1,
                isRooted = navigation.getParam("isRooted", false),
                onModalClose = a1.onLeaveGroupDialogClose,
                onLeaveSuccess = a1.onLeaveGroupSuccess,
            }
        )
    end

    Logger:warning("ConversationId is required to open {screen}")

    return nil
end

function v1.didMount(a1) -- Line: 65; upvalues: Logger (val)
    Logger:info("{screen} mounted")
end

return v1