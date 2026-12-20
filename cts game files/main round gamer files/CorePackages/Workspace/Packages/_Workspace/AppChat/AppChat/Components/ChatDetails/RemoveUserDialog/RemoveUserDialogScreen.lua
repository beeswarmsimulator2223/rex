-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.RemoveUserDialog.RemoveUserDialogScreen
-- Decompile time: 2.04 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local RemoveUserDialogContainer = require(script.Parent.RemoveUserDialogContainer)
local Logger = require(script.Parent.Logger)
local v1 = Roact.PureComponent:extend("RemoveUserDialog")
v1.defaultProps = {}

function v1.init(a1) -- Line: 14
    function a1.onRemoveUserDialogClose() -- Line: 15; upvalues: a1 (val)
        a1.props.navigation.goBack()
    end
end

function v1.render(a1) -- Line: 20; upvalues: Logger (val), Roact (val), RemoveUserDialogContainer (val)
    local navigation = a1.props.navigation
    assert(type(navigation) ~= "nil", "RemoveUserDialog should be wrapped with Roact Navigation")

    local v1 = navigation.getParam("conversationId", nil)
    local v2 = navigation.getParam("participantId", nil)

    if v1 ~= nil and v2 ~= nil then
        return Roact.createElement(
            RemoveUserDialogContainer,
            {
                conversationId = v1,
                participantId = v2,
                onModalClose = a1.onRemoveUserDialogClose,
            }
        )
    end

    Logger:warning("ConversationId and participantId are required to open {screen}")

    return nil
end

function v1.didMount(a1) -- Line: 38; upvalues: Logger (val)
    Logger:info("{screen} mounted")
end

return v1