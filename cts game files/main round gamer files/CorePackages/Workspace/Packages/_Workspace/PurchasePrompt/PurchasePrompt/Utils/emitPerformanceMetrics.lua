-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.emitPerformanceMetrics
-- Decompile time: 4.02 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local Enums = require(Parent.PurchasePromptLite).Enums

require(PurchasePrompt.types)

local getTTIEventName = PurchasePromptLite.getTTIEventName
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Constants = require(PurchasePrompt.Misc.Constants)
local u34 = game:DefineFastInt("ProductPurchaseContainerFPSDuration", 2)
local SharedFlags = require(Parent.SharedFlags)
local FIntTTIUnifiedPurchaseSamplingRate = SharedFlags.FIntTTIUnifiedPurchaseSamplingRate
local FFlagEnableEdpPreviewPurchaseSurface = SharedFlags.FFlagEnableEdpPreviewPurchaseSurface
local FFlagEnableExperienceStorePurchaseSurface = SharedFlags.FFlagEnableExperienceStorePurchaseSurface
local FFlagEnableInExperiencePurchaseModalMetrics = require(PurchasePrompt.Flags.FFlagEnableInExperiencePurchaseModalMetrics)
local u45 = {
    [Enums.ProductPurchaseSurface.Catalog] = true,
    [Enums.ProductPurchaseSurface.EDP] = true,
}

if FFlagEnableInExperiencePurchaseModalMetrics then
    u45[Enums.ProductPurchaseSurface.InExperience] = true
end

if FFlagEnableEdpPreviewPurchaseSurface then
    u45[Enums.ProductPurchaseSurface.EDPPreview] = true
end

if FFlagEnableExperienceStorePurchaseSurface then
    u45[Enums.ProductPurchaseSurface.ExperienceStore] = true
end

function emitPerformanceMetrics(a1, a2) -- Line: 38; upvalues: u45 (val); types: a1: string
    if a2 ~= nil and u45[a2] then
        emitFPSMetrics(a1, a2)
        emitTTIMetrics(a2)
    end
end

function emitFPSMetrics(a1, a2)
    -- Line: 46
    -- upvalues: IntervalPerformanceTracker (val), Constants (val), u34 (val)
    -- types: a1: string
    IntervalPerformanceTracker:startTracking(Constants.PerformanceMetrics.Prefix.UnifiedPurchaseModal .. "_" .. a1 .. "_" .. a2, u34, nil, true, true)
    IntervalPerformanceTracker:startTracking(Constants.PerformanceMetrics.Prefix.PurchaseModal .. "_" .. a1 .. "_" .. a2, u34, nil, true, true)
end

function emitTTIMetrics(a1)
    -- Line: 67
    -- upvalues: getTTIEventName (val), TimeToInteractiveTracker (val), FIntTTIUnifiedPurchaseSamplingRate (val)
    TimeToInteractiveTracker.trackEnd(
        getTTIEventName(a1),
        {samplingRateOverride = FIntTTIUnifiedPurchaseSamplingRate}
    )
end

return emitPerformanceMetrics