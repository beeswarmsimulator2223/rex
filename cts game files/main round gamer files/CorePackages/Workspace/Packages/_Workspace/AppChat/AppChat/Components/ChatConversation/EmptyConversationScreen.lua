-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.EmptyConversationScreen
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local EmptyConversationPage = require(script.Parent.EmptyConversationPage)
local v1 = Roact.PureComponent:extend("EmptyConversationScreen")
v1.defaultProps = {}

function v1.render(a1) -- Line: 13; upvalues: Roact (val), EmptyConversationPage (val)
    local navigation = a1.props.navigation
    assert(type(navigation) ~= "nil", "ChatConversationScreen should be wrapped with Roact Navigation")

    return Roact.createElement(
        EmptyConversationPage,
        {topBarHeight = navigation.getScreenProps("topBarHeight", 0)}
    )
end

return v1