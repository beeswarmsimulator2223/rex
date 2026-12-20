-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.fetchReferralEligibility
-- Decompile time: 3.35 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local Url = require(Parent.Http).Url
local HttpRequest = require(script.Parent.HttpRequest)
local u17 = Url.APIS_URL .. "subscriptions/v2/referral-eligibility?"

return function(a1) -- Line: 14; upvalues: u17 (val), Url (val), HttpRequest (val); types: a1: number
    local v1 = u17 .. Url:makeQueryString({referrerId = tostring(a1)})
    return (HttpRequest.new():get(v1)):andThen(
        function(a1) -- Line: 19
            if a1 and a1.eligibility == "Eligible" then
                return {eligible = true}
            end

            return {eligible = false, reason = if not a1 then nil else a1.ineligibilityReason}
        end,
        function() -- Line: 24
            return {eligible = false}
        end
    )
end