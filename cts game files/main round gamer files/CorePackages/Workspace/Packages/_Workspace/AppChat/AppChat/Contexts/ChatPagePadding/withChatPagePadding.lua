-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ChatPagePadding.withChatPagePadding
-- Decompile time: 0.96 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local Context = require(script.Parent.Context)

return function(a1) -- Line: 13; upvalues: Roact (val), Context (val); types: a1: function
    assert(type(a1) == "function", "Expect renderCallback to be a function.")
    return Roact.createElement(
        Context.Consumer,
        {render = a1}
    )
end