-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EdpStoreAnalytics.EdpStoreAnalytics.EdpStoreAnalyticsLogger
-- Decompile time: 2.20 ms

local TelemetryService = game:GetService("TelemetryService")
local IXPService = game:GetService("IXPService")
local EdpStoreAnalytics = script:FindFirstAncestor("EdpStoreAnalytics")
local Parent = EdpStoreAnalytics.Parent
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local Constants = require(EdpStoreAnalytics.Constants)
local FFlagEnableDynamicEdpStorePreviewExposureLogging = require(EdpStoreAnalytics.Flags.FFlagEnableDynamicEdpStorePreviewExposureLogging)
local FStringEdpStorePreviewIXPLayersCommaSeparated = require(EdpStoreAnalytics.Flags.FStringEdpStorePreviewIXPLayersCommaSeparated)
local u36 = game:DefineFastInt("EdpStoreClicksDetectorThrottlingHundredthsPercent", 0)
local u42 = game:DefineFastInt("EdpStoreImpressionsDetectorThrottlingHundredthsPercent", 0)
local v1 = {}

local function sendLogEvent(a1) -- Line: 20; upvalues: u36 (val), TelemetryService (val); types: a1: table
    TelemetryService:LogEvent(
        {
            eventName = "experienceStoreProducts",
            description = "Event fired from the lua app for click events on the EDP store",
            backends = {"EventIngest"},
            throttlingPercentage = u36,
            lastUpdated = {25, 10, 23},
        },
        {customFields = a1}
    )
end

local function sendImpressionLogEvent(a1)
    -- Line: 35
    -- upvalues: Constants (val), u42 (val), TelemetryService (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        {
            description = "Event fired from the lua app for every impression on the EDP store or preview",
            eventName = Constants.ExperienceStoreEventName,
            backends = {"EventIngest"},
            throttlingPercentage = u42,
            lastUpdated = {25, 10, 23},
        },
        {customFields = a1}
    )
end

function v1.logEvent(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 48
    -- upvalues: sendLogEvent (val)
    -- types: a1: string, a2: string, a3: string?, a4: number?, a5: number?, a6: string?, a7: table?
    sendLogEvent({
        actionType = a1,
        productType = a2,
        locationType = a3,
        universeId = a4,
        productId = a5,
        itemId = a6,
    })
end

function v1.logImpression(a1) -- Line: 72; upvalues: sendImpressionLogEvent (val); types: a1: table
    sendImpressionLogEvent(a1)
end

function v1.logExperienceStoreExposure()
    -- Line: 78
    -- upvalues: FFlagEnableDynamicEdpStorePreviewExposureLogging (val)
    -- upvalues: FStringEdpStorePreviewIXPLayersCommaSeparated (val), IXPService (val), AppUserLayers (val)
    local v1

    if not FFlagEnableDynamicEdpStorePreviewExposureLogging then
        IXPService:LogUserLayerExposure(AppUserLayers.EconomyDeveloperMonetizationEdpVirtualProductsRanking)
        return
    end

    for i, j in string.split(FStringEdpStorePreviewIXPLayersCommaSeparated, ",") do
        v1 = string.match(j, "^%s*(.-)%s*$")

        if v1 ~= nil and v1 ~= "" then
            IXPService:LogUserLayerExposure(v1)
        end
    end
end

return v1