-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getProductTypeFromRequestType
-- Decompile time: 10.93 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local RequestType = require(PurchasePrompt.Enums.RequestType)
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local u14 = {}
u14[RequestType.Asset] = ProductTypeEnum.Asset
u14[RequestType.Bundle] = ProductTypeEnum.Bundle
u14[RequestType.GamePass] = ProductTypeEnum.Gamepass
u14[RequestType.Product] = ProductTypeEnum.Product
u14[RequestType.AvatarCreationFee] = ProductTypeEnum.AvatarCreationFee
u14[RequestType.Experience] = ProductTypeEnum.Experience
u14[RequestType.Look] = ProductTypeEnum.Look
u14[RequestType.DeveloperSubscription] = ProductTypeEnum.DeveloperSubscription
u14[RequestType.VIPServer] = ProductTypeEnum.VIPServer

function getProductTypeFromRequestType(a1) -- Line: 22; upvalues: u14 (val), ProductTypeEnum (val)
    return u14[a1] or ProductTypeEnum.Unknown
end

return getProductTypeFromRequestType