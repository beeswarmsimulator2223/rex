-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Analytics.SocialUpsellAnalytics
-- Decompile time: 4.57 ms

local TelemetryService = game:GetService("TelemetryService")
local SocialUpsell = script:FindFirstAncestor("SocialUpsell")

require(SocialUpsell.Types)

local Parent = SocialUpsell.Parent
local Cryo = require(Parent.Cryo)
local UpsellEntrySurfaceType = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local UpsellComponent = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local UpsellStage = require(SocialUpsell.Analytics.Enum.UpsellStage)
local EventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.EventTypes
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u49 = {
    description = "Upsell Banner Analytics Event",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("FIntSocialUpsellEventThrottleHunderedthsPercent", 10000),
}
u49.lastUpdated = {2025, 9, 26}

function evaluateUpsellStage(a1, a2, a3)
    -- Line: 26
    -- upvalues: UpsellComponent (val), UpsellEntrySurfaceType (val), UpsellStage (val)
    if a2 ~= UpsellComponent.Modal then
        return UpsellStage.Fae
    end

    if a3 ~= UpsellComponent.Modal then
        return UpsellStage.FaeDetails
    end

    if a1 ~= UpsellEntrySurfaceType.Homepage
        and a1 ~= UpsellEntrySurfaceType.InExperienceChatInputBar
        and a1 ~= UpsellEntrySurfaceType.InExperienceVoiceChatIcon then
        return UpsellStage.FaeDetails
    end

    return UpsellStage.Fae
end

local function generateUpsellIdentifier(a1, a2, a3) -- Line: 52; types: a1: string?, a2: string?, a3: string?
    if a1 and a2 and a3 then
        return a1 .. a2 .. a3
    end

    return nil
end

function logUpsellEvent(a1, a2)
    -- Line: 63
    -- upvalues: Cryo (val), u49 (val), RbxAnalyticsService (val), TelemetryService (val)
    -- types: a2: table
    local v1 = Cryo.Dictionary.join(
        u49,
        {eventName = a1}
    )
    local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
    local v2 = {
        upsellEntrySurface = a2.upsellEntrySurface,
        upsellStage = a2.upsellStage,
        upsellImpressionId = a2.upsellImpressionId,
        upsellComponent = a2.upsellComponent,
        btn = a2.btn or nil,
        conversationId = a2.conversationId or nil,
    }
    v2.playSessionId = if PlaySessionId == "" then nil else PlaySessionId
    v2.clientTimeStamp = os.time()
    v2.upsellEntryComponent = a2.upsellEntryComponent
    local upsellPurpose = a2.upsellPurpose
    local upsellEntrySurface = a2.upsellEntrySurface
    local upsellComponent = a2.upsellComponent
    v2.upsellIdentifier = if not upsellPurpose then
        nil
    else
        if not upsellEntrySurface then
            nil
        else
            if upsellComponent then upsellPurpose .. upsellEntrySurface .. upsellComponent else nil
    v2.upsellPurpose = a2.upsellPurpose
    local v3 = {Enum.TelemetryStandardizedField.AddSessionInfo}

    table.insert(v3, Enum.TelemetryStandardizedField.AddPlaceId)
    table.insert(v3, Enum.TelemetryStandardizedField.AddUniverseId)

    TelemetryService:LogEvent(
        v1,
        {customFields = v2, standardizedFields = v3}
    )
end

return {evaluateUpsellStage = evaluateUpsellStage, logUpsellEvent = logUpsellEvent}