-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.TextLocalizer
-- Decompile time: 3.19 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local LocalizationContextConsumer = require(script.Parent.LocalizationContextConsumer)

return function(a1) -- Line: 8; upvalues: Roact (val), LocalizationContextConsumer (val)
    local locKey = a1.locKey
    local params = a1.params
    local render = a1.render

    assert(typeof(locKey) == "string", "String prop 'locKey' must be provided")
    assert(typeof(render) == "function", "Render prop must be a function")

    return Roact.createElement(
        LocalizationContextConsumer,
        {
            render = function(a1) -- Line: 17; upvalues: render (val), locKey (val), params (val)
                return render(a1:Format(locKey, params))
            end,
        }
    )
end