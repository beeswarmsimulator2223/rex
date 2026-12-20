-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.getSubscriptionPurchaseUrl
-- Decompile time: 6.93 ms

local ContentProvider = game:GetService("ContentProvider")
local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local FFlagEnablePlusReferralLandingSheet = (require(Parent.SharedFlags)).FFlagEnablePlusReferralLandingSheet

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: ContentProvider (val), FFlagEnablePlusReferralLandingSheet (val)
    -- types: a1: string, a2: string?, a3: number?
    local BaseUrl = ContentProvider.BaseUrl
    local v1 = if not a2 then
        string.format("%supgrades/paymentmethods?ctx=subscription&type=Blackbird&id=%s", BaseUrl, a1)
    else
        string.format("%supgrades/paymentmethods?ctx=subscription&type=Blackbird&id=%s&paymentSessionId=%s", BaseUrl, a1, a2)

    if FFlagEnablePlusReferralLandingSheet and a3 then
        v1 = v1 .. "&referrerId=" .. tostring(a3)
    end

    return v1
end