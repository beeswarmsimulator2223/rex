-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isAvatarItemPurchase
-- Decompile time: 9.96 ms

local Parent_2 = script.Parent.Parent
local RequestType = require(Parent_2.Enums.RequestType)
local u7 = {
    [RequestType.Asset] = true,
    [RequestType.Bundle] = true,
    [RequestType.Look] = true,
    [RequestType.RobuxUpsell] = true,
}

return function(a1) -- Line: 12; upvalues: u7 (val)
    return u7[a1] == true
end