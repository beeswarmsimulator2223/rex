-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.createTimeToInteractiveStore
-- Decompile time: 5.50 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local createSignal = (require(Parent.Signals)).createSignal
local FFlagEnableTTIRecordWebViewMilestones = require(Parent.SharedFlags).FFlagEnableTTIRecordWebViewMilestones
local FFlagLuaAppNavTTIMeasurementV2 = require(Parent.SharedFlags).FFlagLuaAppNavTTIMeasurementV2
local FFlagTTITrackerDropEventsOnAppHide = require(TimeToInteractiveTracker.Utils.FFlagTTITrackerDropEventsOnAppHide)
local getAppLifecycleObserverService = require(TimeToInteractiveTracker.Utils.getAppLifecycleObserverService)
local FFlagTTITrackerDropEventsOnJoinAttempt = require(TimeToInteractiveTracker.Utils.FFlagTTITrackerDropEventsOnJoinAttempt)
local getOnNewJoinAttempt = require(TimeToInteractiveTracker.Utils.getOnNewJoinAttempt)
local updateTTIEventMetadata = require(script.Parent.Actions.updateTTIEventMetadata)
local trackTTIEventStart = require(script.Parent.Actions.trackTTIEventStart)
local trackTTIEventEnd = require(script.Parent.Actions.trackTTIEventEnd)
local trackMilestone = require(script.Parent.Actions.trackMilestone)
local trackSubphase = require(script.Parent.Actions.trackSubphase)
local trackRequest = require(script.Parent.Actions.trackRequest)
local recordWebViewMilestones = require(script.Parent.Actions.recordWebViewMilestones)
local resetTTIEvent = require(script.Parent.Actions.resetTTIEvent)
local destroyTTIEvent = require(script.Parent.Actions.destroyTTIEvent)
local dropInFlightTTIEvents = require(script.Parent.Actions.dropInFlightTTIEvents)
local discardOlderNavigationStarts = require(script.Parent.Actions.discardOlderNavigationStarts)
local logTTIDiscard = require(TimeToInteractiveTracker.Utils.logTTIDiscard)
local hasNavigationCommitted = require(TimeToInteractiveTracker.Utils.hasNavigationCommitted)
local constants = require(TimeToInteractiveTracker.Milestones.constants)
local navigationEventPrefix = require(TimeToInteractiveTracker.Utils.navigationEventPrefix)
local useTTIRenderAndMountedTracking = require(TimeToInteractiveTracker.Hooks.useTTIRenderAndMountedTracking)

require(script.Parent.types)

return function()
    -- Line: 38
    -- upvalues: createSignal (val), trackTTIEventEnd (val), FFlagTTITrackerDropEventsOnAppHide (val)
    -- upvalues: getAppLifecycleObserverService (val), FFlagLuaAppNavTTIMeasurementV2 (val), dropInFlightTTIEvents (val)
    -- upvalues: hasNavigationCommitted (val), logTTIDiscard (val), FFlagTTITrackerDropEventsOnJoinAttempt (val)
    -- upvalues: getOnNewJoinAttempt (val), updateTTIEventMetadata (val), trackTTIEventStart (val), trackMilestone (val)
    -- upvalues: trackSubphase (val), trackRequest (val), FFlagEnableTTIRecordWebViewMilestones (val)
    -- upvalues: recordWebViewMilestones (val), resetTTIEvent (val), destroyTTIEvent (val)
    -- upvalues: discardOlderNavigationStarts (val), constants (val), navigationEventPrefix (val)
    -- upvalues: useTTIRenderAndMountedTracking (val)
    local v1
    local u2, v2 = createSignal({})
    local v3 = {}
    local v4, v5 = trackTTIEventEnd(v2, v3)

    if FFlagTTITrackerDropEventsOnAppHide then
        v1 = getAppLifecycleObserverService()

        if not FFlagLuaAppNavTTIMeasurementV2 then
            if v1 then
                v1.OnHide:Connect((dropInFlightTTIEvents(v2)))
            end
        elseif v1 then
            local u16 = dropInFlightTTIEvents(v2)
            v1.OnHide:Connect(function()
                -- Line: 49
                -- upvalues: u2 (val), u16 (val), hasNavigationCommitted (upval), logTTIDiscard (upval)
                local v1 = u2(false)

                for i, j in u16() do
                    if hasNavigationCommitted(v1[j]) then
                        logTTIDiscard(j, "backgrounded")
                    end
                end
            end)
        elseif v1 then
            v1.OnHide:Connect((dropInFlightTTIEvents(v2)))
        end
    end

    if FFlagTTITrackerDropEventsOnJoinAttempt then
        v1 = getOnNewJoinAttempt()

        if not FFlagLuaAppNavTTIMeasurementV2 then
            if v1 then
                v1:Connect((dropInFlightTTIEvents(v2)))
            end
        elseif v1 then
            local u38 = dropInFlightTTIEvents(v2)
            v1:Connect(function()
                -- Line: 67
                -- upvalues: u2 (val), u38 (val), hasNavigationCommitted (upval), logTTIDiscard (upval)
                local v1 = u2(false)

                for i, j in u38() do
                    if hasNavigationCommitted(v1[j]) then
                        logTTIDiscard(j, "joinAttempt")
                    end
                end
            end)
        elseif v1 then
            v1:Connect((dropInFlightTTIEvents(v2)))
        end
    end

    return {
        getEvents = u2,
        setEvents = v2,
        updateMetadata = updateTTIEventMetadata(v2),
        trackStart = trackTTIEventStart(v2, v3),
        trackEnd = v4,
        trackEndAtNextFrame = v5,
        trackMilestone = trackMilestone(u2, v2),
        trackSubphase = trackSubphase(u2, v2),
        trackRequest = trackRequest(u2, v2),
        recordWebViewMilestones = if not FFlagEnableTTIRecordWebViewMilestones then nil else recordWebViewMilestones(u2, v2),
        resetEvent = resetTTIEvent(v2),
        destroyEvent = destroyTTIEvent(v2),
        discardOlderNavigationStarts = discardOlderNavigationStarts(v2, v3),
        Milestone = constants,
        NAVIGATION_EVENT_PREFIX = navigationEventPrefix,
        Hooks = {
            useTTIRenderAndMountedTracking = useTTIRenderAndMountedTracking(trackMilestone(u2, v2)),
        },
    }
end