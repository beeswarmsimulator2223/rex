-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetailTelemetry.GameDetailTelemetry.EDPTTIManager
-- Decompile time: 3.38 ms

local Parent = script:FindFirstAncestor("GameDetailTelemetry").Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local PageGate = require(Parent.PageGate)
local FFlagEnablePLTPrefetchCallbacks = PageGate.FFlagEnablePLTPrefetchCallbacks
local EDPTTIConstants = require(script.Parent.EDPTTIConstants)
local u25 = game:DefineFastFlag("EnableEDPTTIManagerColdWarmDetection", false)
local EDP_TTI_EVENT_NAME = EDPTTIConstants.EDP_TTI_EVENT_NAME
local FIRST_MEDIA_RESOLVED = EDPTTIConstants.EDP_MILESTONE.FIRST_MEDIA_RESOLVED
local u29 = false
local u30 = false
local u31 = false

return {
    startTracking = function(a1)
        -- Line: 22
        -- upvalues: u29 (ref), u30 (ref), u31 (ref), TimeToInteractiveTracker (val), EDP_TTI_EVENT_NAME (val)
        -- upvalues: u25 (val)
        -- types: a1: string
        u29 = false
        u30 = false
        u31 = false
        local v1 = TimeToInteractiveTracker.getEvents(false)[EDP_TTI_EVENT_NAME]

        if not v1 or not v1.startTime then
            TimeToInteractiveTracker.trackStart(EDP_TTI_EVENT_NAME, if not u25 then nil else true)

            TimeToInteractiveTracker.updateMetadata(
                EDP_TTI_EVENT_NAME,
                {page = a1}
            )
        end
    end,
    restartTracking = function(a1)
        -- Line: 41
        -- upvalues: u29 (ref), u30 (ref), u31 (ref), TimeToInteractiveTracker (val), EDP_TTI_EVENT_NAME (val)
        -- upvalues: u25 (val)
        -- types: a1: string
        u29 = false
        u30 = false
        u31 = false

        TimeToInteractiveTracker.trackStart(EDP_TTI_EVENT_NAME, if not u25 then nil else true)

        TimeToInteractiveTracker.updateMetadata(
            EDP_TTI_EVENT_NAME,
            {page = a1}
        )
    end,
    setImplementation = function(a1) -- Line: 55; upvalues: TimeToInteractiveTracker (val), EDP_TTI_EVENT_NAME (val); types: a1: string
        TimeToInteractiveTracker.updateMetadata(
            EDP_TTI_EVENT_NAME,
            {category = a1}
        )
    end,
    trackFunctionallyReady = function()
        -- Line: 61
        -- upvalues: u29 (ref), TimeToInteractiveTracker (val), EDP_TTI_EVENT_NAME (val), Milestone (val)
        -- upvalues: FFlagEnablePLTPrefetchCallbacks (val), PageGate (val)
        if u29 then
            return
        end

        u29 = true

        if TimeToInteractiveTracker.trackMilestone then
            TimeToInteractiveTracker.trackMilestone(EDP_TTI_EVENT_NAME, Milestone.FunctionallyReady)
        end

        if FFlagEnablePLTPrefetchCallbacks then
            PageGate.signal(PageGate.Page.ExperienceDetail, PageGate.Milestone.FunctionallyReady)
        end
    end,
    trackFirstMediaResolved = function(a1)
        -- Line: 75
        -- upvalues: u31 (ref), TimeToInteractiveTracker (val), EDP_TTI_EVENT_NAME (val), FIRST_MEDIA_RESOLVED (val)
        -- types: a1: string
        if u31 then
            return
        end

        u31 = true

        if TimeToInteractiveTracker.trackMilestone then
            TimeToInteractiveTracker.trackMilestone(
                EDP_TTI_EVENT_NAME,
                FIRST_MEDIA_RESOLVED,
                {id = a1}
            )
        end
    end,
    trackSurfaceReady = function(a1)
        -- Line: 86
        -- upvalues: u30 (ref), TimeToInteractiveTracker (val), EDP_TTI_EVENT_NAME (val), Milestone (val)
        -- types: a1: table?
        if u30 then
            return
        end

        u30 = true

        if a1 then
            TimeToInteractiveTracker.updateMetadata(EDP_TTI_EVENT_NAME, a1)
        end

        if TimeToInteractiveTracker.trackMilestone then
            TimeToInteractiveTracker.trackMilestone(EDP_TTI_EVENT_NAME, Milestone.SurfaceReady)
        end

        TimeToInteractiveTracker.trackEnd(EDP_TTI_EVENT_NAME)
    end,
}