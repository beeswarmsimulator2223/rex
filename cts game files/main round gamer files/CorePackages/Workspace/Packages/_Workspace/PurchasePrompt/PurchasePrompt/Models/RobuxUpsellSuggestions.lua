-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Models.RobuxUpsellSuggestions
-- Decompile time: 2.20 ms

local Parent_2 = script.Parent.Parent
local RobuxUpsell = require(Parent_2.Models.RobuxUpsell)
local u7 = {}

function u7.new(a1) -- Line: 17; types: a1: table
    return {products = a1}
end

function u7.fromJson(a1) -- Line: 25; upvalues: RobuxUpsell (val), u7 (val); types: a1: table
    local v1 = {}

    for k, v in pairs(a1.products) do
        v1[k] = (RobuxUpsell.fromJson(v))
    end

    return u7.new(v1)
end

return u7