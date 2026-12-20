-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getUnifiedPurchaseModalType
-- Decompile time: 5.16 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local SharedFlags = require(Parent.SharedFlags)
local UnifiedPurchaseModalTypeEnum = require(Parent.IAPExperience).Enums.UnifiedPurchaseModalTypeEnum
local isMultiItemPurchase = require(PurchasePrompt.Utils.isMultiItemPurchase)
local RequestType = require(PurchasePrompt.Enums.RequestType)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = (require(PurchasePrompt.Parent.SharedFlags)).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase

return function(a1)
    -- Line: 15
    -- upvalues: RequestType (val), UnifiedPurchaseModalTypeEnum (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: isMultiItemPurchase (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    if a1 == RequestType.Experience then
        return UnifiedPurchaseModalTypeEnum.Experience
    end

    if FFlagAXMISWithBlackbird and a1 == RequestType.RobuxUpsell then
        return UnifiedPurchaseModalTypeEnum.MultiItem
    end

    if isMultiItemPurchase(a1) then
        return UnifiedPurchaseModalTypeEnum.MultiItem
    end

    if FFlagEnableUnifiedPurchaseFlowForDevSubs and a1 == RequestType.DeveloperSubscription then
        return UnifiedPurchaseModalTypeEnum.DeveloperSubscription
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase and a1 == RequestType.VIPServer then
        return UnifiedPurchaseModalTypeEnum.VIPServer
    end

    return UnifiedPurchaseModalTypeEnum.SingleItem
end