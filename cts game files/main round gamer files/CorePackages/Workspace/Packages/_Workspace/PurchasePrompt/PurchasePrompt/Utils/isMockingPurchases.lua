-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isMockingPurchases
-- Decompile time: 0.83 ms

local Parent_2 = script.Parent.Parent
local RunService = game:GetService("RunService")
local RequestType = require(Parent_2.Enums.RequestType)

return function(a1) -- Line: 11; upvalues: RunService (val), RequestType (val)
    return RunService:IsStudio() and a1 ~= RequestType.AvatarCreationFee
end