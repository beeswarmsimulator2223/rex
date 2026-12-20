-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.createExperienceDetailsPageTimer
-- Decompile time: 3.02 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local SduiSurfaceLoadTimeTracker = (require(Parent.SduiSharedUtilities)).SduiSurfaceLoadTimeTracker
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local EDPTTIConstants = require(Parent.GameDetailTelemetry).EDPTTIConstants
local EDP_TTI_EVENT_NAME = EDPTTIConstants.EDP_TTI_EVENT_NAME
local FIRST_MEDIA_RESOLVED = EDPTTIConstants.EDP_MILESTONE.FIRST_MEDIA_RESOLVED

return function(a1, a2)
    -- Line: 20
    -- upvalues: SduiSurfaceLoadTimeTracker (val), EDP_TTI_EVENT_NAME (val), TimeToInteractiveTracker (val)
    -- upvalues: FIRST_MEDIA_RESOLVED (val)
    -- types: a1: string, a2: table
    local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
        a1,
        {
            manualSurfaceReady = true,
            manualFunctionallyReady = true,
            startImmediately = true,
            eventName = EDP_TTI_EVENT_NAME,
            metadata = a2,
        }
    )
    local u8 = false
    local u9 = false
    local u10 = false
    local u11 = nil
    local trackSurfaceReady = v1.trackSurfaceReady

    local function finishSurfaceReady() -- Line: 38; upvalues: trackSurfaceReady (val), u11 (ref)
        trackSurfaceReady(u11)
    end

    function v1.trackSurfaceReady(a1)
        -- Line: 42
        -- upvalues: u8 (ref), TimeToInteractiveTracker (upval), EDP_TTI_EVENT_NAME (upval)
        -- upvalues: FIRST_MEDIA_RESOLVED (upval), u9 (ref), u11 (ref), u10 (ref), trackSurfaceReady (val)
        -- types: a1: table?
        if not u8 then
            u8 = true
            local mediaFound = if not a1 then nil else a1.mediaFound
            local v1 = if mediaFound ~= true then
                if mediaFound ~= false then "unknown" else "failed"
            else
                "success"

            TimeToInteractiveTracker.trackMilestone(
                EDP_TTI_EVENT_NAME,
                FIRST_MEDIA_RESOLVED,
                {id = v1}
            )
        end

        if u9 then
            return
        end

        u9 = true

        if u10 then
            trackSurfaceReady(a1)
        end
    end

    function v1.markPlayButtonReady() -- Line: 61; upvalues: u10 (ref), u9 (ref), trackSurfaceReady (val), u11 (ref)
        if u10 then
            return
        end

        u10 = true

        if u9 then
            trackSurfaceReady(u11)
        end
    end

    return v1
end