-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.LayoutValuesProvider
-- Decompile time: 13.33 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local LayoutValues = require(PurchasePrompt.Services.LayoutValues)
local LayoutValuesContext = require(script.Parent.LayoutValuesContext)

return function(a1) -- Line: 15; upvalues: LayoutValues (val), Roact (val), LayoutValuesContext (val)
    return Roact.createElement(
        LayoutValuesContext.Provider,
        {value = (LayoutValues.new(a1.isTenFootInterface)).layout},
        Roact.oneChild(a1[Roact.Children])
    )
end