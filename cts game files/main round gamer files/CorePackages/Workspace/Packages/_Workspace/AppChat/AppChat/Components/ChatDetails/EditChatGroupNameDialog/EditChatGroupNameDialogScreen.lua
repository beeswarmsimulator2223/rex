-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.EditChatGroupNameDialog.EditChatGroupNameDialogScreen
-- Decompile time: 4.56 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local EditChatGroupNameDialogContainer = require(script.Parent.EditChatGroupNameDialogContainer)
local Logger = require(script.Parent.Logger)
local v1 = Roact.PureComponent:extend("EditChatGroupNameDialogScreen")
v1.defaultProps = {}

function v1.init(a1) -- Line: 14
    function a1.onEditChatGroupNameDialogClose() -- Line: 15; upvalues: a1 (val)
        a1.props.navigation.goBack()
    end
end

function v1.render(a1) -- Line: 20; upvalues: Logger (val), Roact (val), EditChatGroupNameDialogContainer (val)
    local navigation = a1.props.navigation
    assert(type(navigation) ~= "nil", "EditChatGroupNameDialogScreen should be wrapped with Roact Navigation")

    local v1 = navigation.getParam("conversationId", nil)

    if v1 ~= nil then
        return Roact.createElement(
            EditChatGroupNameDialogContainer,
            {conversationId = v1, onModalClose = a1.onEditChatGroupNameDialogClose}
        )
    end

    Logger:warning("ConversationId is required to open {screen}")

    return nil
end

function v1.didMount(a1) -- Line: 36; upvalues: Logger (val)
    Logger:info("{screen} mounted")
end

return v1