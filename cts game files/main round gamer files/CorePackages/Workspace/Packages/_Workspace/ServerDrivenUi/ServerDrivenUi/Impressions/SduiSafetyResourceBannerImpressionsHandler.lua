-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiSafetyResourceBannerImpressionsHandler
-- Decompile time: 1.18 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local SafetyResourceBannerAction = DiscoveryAnalytics.Constants.SafetyResourceBannerAction
local sendSafetyResourceBannerEvent = DiscoveryAnalytics.Events.sendSafetyResourceBannerEvent

require(Parent.SduiCoreSystem)

return function(a1, a2, a3, a4, a5)
    -- Line: 13
    -- upvalues: sendSafetyResourceBannerEvent (val), SafetyResourceBannerAction (val)
    -- types: a2: table, a3: table, a5: number?
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a3

    for i, j in a2, v2, v3 do
        v1 = v4 and v4[j] or {}
        sendSafetyResourceBannerEvent({
            action = SafetyResourceBannerAction.Impression,
            moderationCategory = v1.moderationCategory,
            url = v1.url,
            surface = v1.surface,
            textFilterRequestId = v1.textFilterRequestId,
        })
    end
end