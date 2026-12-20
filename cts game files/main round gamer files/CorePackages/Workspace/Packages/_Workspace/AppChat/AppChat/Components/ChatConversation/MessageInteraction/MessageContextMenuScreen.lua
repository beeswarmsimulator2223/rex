-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageInteraction.MessageContextMenuScreen
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local MessageContextMenuContainer = require(script.Parent.MessageContextMenuContainer)

function MessageContextMenuScreen()
    -- Line: 12
    -- upvalues: useNavigation (val), React (val), MessageContextMenuContainer (val)
    local v1 = useNavigation()
    return React.createElement(
        MessageContextMenuContainer,
        {
            messageId = v1.getParam("messageId"),
            conversationId = v1.getParam("conversationId"),
            inputBoxRef = v1.getParam("inputBoxRef"),
        }
    )
end

return MessageContextMenuScreen