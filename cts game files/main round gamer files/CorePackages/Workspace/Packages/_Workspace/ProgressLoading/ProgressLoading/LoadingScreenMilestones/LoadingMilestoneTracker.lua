-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.LoadingScreenMilestones.LoadingMilestoneTracker
-- Decompile time: 5.98 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local FFlagTTIEventStreamPlaySessionContext = require(Parent.SharedFlags).FFlagTTIEventStreamPlaySessionContext

require(script.Parent.Types)

local Constants = require(script.Parent.Constants)
local tryMilestoneOperation = require(script.Parent.tryMilestoneOperation)
local FIntLoadingScreenMilestonesSampleRate = require(ProgressLoading.Flags.FIntLoadingScreenMilestonesSampleRate)

local function getAddedWait(a1) -- Line: 33; upvalues: Constants (val)
    local v1 = (a1.getEvents(false))[Constants.EVENT_NAME]
    local deltaMs = nil
    local deltaMs_2 = nil

    if v1 and v1.milestones then
        local name
        local v2 = nil
        local v3 = nil

        for i, j in v1.milestones, v2, v3 do
            name = j.name

            if name ~= Constants.Milestone.DismissRequested then
                if name == Constants.Milestone.DismissStarted then
                    deltaMs_2 = j.deltaMs
                end
            elseif deltaMs == nil then
                deltaMs = j.deltaMs
            elseif name == Constants.Milestone.DismissStarted then
                deltaMs_2 = j.deltaMs
            end
        end
    end

    if deltaMs and deltaMs_2 and deltaMs <= deltaMs_2 then
        return deltaMs_2 - deltaMs
    end

    return nil
end

local function getHoldGateHit(a1) -- Line: 50; upvalues: Constants (val)
    local v1 = (a1.getEvents(false))[Constants.EVENT_NAME]
    local deltaMs = nil
    local deltaMs_2 = nil

    if v1 and v1.milestones then
        local name
        local v2 = nil
        local v3 = nil

        for i, j in v1.milestones, v2, v3 do
            name = j.name

            if name ~= Constants.Milestone.DismissRequested
                or j.id ~= Constants.DismissSource.NormalReady then
                if name == Constants.Milestone.DismissGateReleased and deltaMs_2 == nil then
                    deltaMs_2 = j.deltaMs
                end
            elseif deltaMs == nil then
                deltaMs = j.deltaMs
            elseif name == Constants.Milestone.DismissGateReleased and deltaMs_2 == nil then
                deltaMs_2 = j.deltaMs
            end
        end
    end

    if deltaMs ~= nil and deltaMs_2 ~= nil then
        return deltaMs < deltaMs_2
    end

    return nil
end

return {
    startMilestoneTracker = function(a1, a2) -- Line: 14; upvalues: tryMilestoneOperation (val), Constants (val)
        return tryMilestoneOperation(function() -- Line: 15; upvalues: a1 (val), Constants (upval), a2 (val)
            a1.trackStart(Constants.EVENT_NAME)

            a1.updateMetadata(
                Constants.EVENT_NAME,
                {
                    category = a2.category,
                    page = a2.page,
                    subcategory = a2.subcategory,
                }
            )
        end)
    end,
    recordMilestone = function(a1, a2, a3) -- Line: 25; upvalues: tryMilestoneOperation (val), Constants (val); types: a2: string
        return tryMilestoneOperation(function() -- Line: 26; upvalues: a1 (val), Constants (upval), a2 (val), a3 (val)
            local v1 = if not a3 then nil else {id = a3}
            a1.trackMilestone(Constants.EVENT_NAME, a2, v1)
        end)
    end,
    completeMilestoneTracker = function(a1, a2, a3, a4, a5)
        -- Line: 71
        -- upvalues: tryMilestoneOperation (val), getAddedWait (val), getHoldGateHit (val), Constants (val)
        -- upvalues: FIntLoadingScreenMilestonesSampleRate (val), FFlagTTIEventStreamPlaySessionContext (val)
        -- types: a2: boolean, a4: boolean?
        local u5 = nil
        local u6 = nil
        local v1 = u6

        return (tryMilestoneOperation(function()
            -- Line: 80
            -- upvalues: u5 (ref), a2 (val), getAddedWait (upval), a1 (val), u6 (ref), a4 (val), getHoldGateHit (upval)
            -- upvalues: a3 (val), Constants (upval), FIntLoadingScreenMilestonesSampleRate (upval)
            -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), a5 (val)
            local v1
            u5 = if not a2 then nil else getAddedWait(a1)
            u6 = if not a4 then nil else getHoldGateHit(a1)

            if a3 then
                v1 = {dismissSource = a3}
                a1.updateMetadata(Constants.EVENT_NAME, v1)
            end

            v1 = {samplingRateOverride = FIntLoadingScreenMilestonesSampleRate}

            if FFlagTTIEventStreamPlaySessionContext and a5 then
                v1.playSessionId = a5.playSessionId
                v1.universeId = a5.universeId
            end

            a1.trackEnd(Constants.EVENT_NAME, v1)
        end)), u5, v1
    end,
    discardMilestoneTracker = function(a1) -- Line: 97; upvalues: tryMilestoneOperation (val), Constants (val)
        return tryMilestoneOperation(function() -- Line: 98; upvalues: a1 (val), Constants (upval)
            a1.destroyEvent(Constants.EVENT_NAME)
        end)
    end,
}