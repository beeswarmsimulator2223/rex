-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Actions.PromptNativeUpsellSuggestions
-- Decompile time: 1.67 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(PurchasePrompt.Models.RobuxUpsell)

local u18 = makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 10; types: a1: table, a2: number, a3: string, a4: string?
        return {products = a1, selection = a2, virtualItemBadgeType = a3, experimentVariant = a4}
    end
)
local v1 = {
    name = u18.name,
    __call = function(a1, a2, a3, a4, a5)
        -- Line: 29
        -- upvalues: u18 (val)
        -- types: a2: table, a3: number, a4: string, a5: string?
        return u18(a2, a3, a4, a5)
    end,
}

setmetatable(v1, v1)

return v1