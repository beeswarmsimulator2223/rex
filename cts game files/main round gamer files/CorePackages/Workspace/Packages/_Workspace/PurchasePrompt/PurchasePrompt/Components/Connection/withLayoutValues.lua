-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.withLayoutValues
-- Decompile time: 4.13 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local LayoutValuesContext = require(script.Parent.LayoutValuesContext)

return function(a1) -- Line: 12; upvalues: Roact (val), LayoutValuesContext (val)
    assert(type(a1) == "function", "Expect withLayoutValues callback to be a function.")
    return Roact.createElement(
        LayoutValuesContext.Consumer,
        {render = a1}
    )
end