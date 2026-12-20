-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.MultiTextLocalizer
-- Decompile time: 3.26 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local Roact = PurchasePromptDeps.Roact
local t = PurchasePromptDeps.t
local LocalizationContextConsumer = require(script.Parent.LocalizationContextConsumer)
local u20 = t.strictInterface({locKeys = t.table, render = t.callback})
local u27 = t.strictInterface({key = t.string, params = t.optional(t.table)})

return function(a1) -- Line: 20; upvalues: u20 (val), u27 (val), Roact (val), LocalizationContextConsumer (val)
    assert((u20(a1)))

    for k, v in pairs(a1.locKeys) do
        assert((u27(v)))
    end

    local render = a1.render

    return Roact.createElement(
        LocalizationContextConsumer,
        {
            render = function(a1_2) -- Line: 29; upvalues: a1 (val), render (val)
                local v1 = {}

                for k, v in pairs(a1.locKeys) do
                    v1[k] = (a1_2:Format(v.key, v.params))
                end

                return render(v1)
            end,
        }
    )
end