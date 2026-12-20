-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations
-- Decompile time: 1.27 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent

require(Parent.Signals)

local SignalsUtils = require(Parent.SignalsUtils)
local CampaignStringsLoadingStatus = require(RobloxSubscriptionPurchaseApp.Enums.CampaignStringsLoadingStatus)
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)
local v1, v2 = SignalsUtils.createSessionScopedSignal({})
local v3 = nil
local v4 = nil

if FFlagClaimSheetWaitForCampaignStrings then
    local v5, v6 = SignalsUtils.createSessionScopedSignal(CampaignStringsLoadingStatus.Idle)
    v3 = v5
    v4 = v6
end

return {
    getCampaignLocalizations = v1,
    setCampaignLocalizations = v2,
    getStringsLoadingStatus = v3,
    setStringsLoadingStatus = v4,
}