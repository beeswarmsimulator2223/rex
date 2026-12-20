-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.LoadingScreenMilestones.LoadingScreenMilestones
-- Decompile time: 22.16 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local FFlagTTIEventStreamPlaySessionContext = require(Parent.SharedFlags).FFlagTTIEventStreamPlaySessionContext
local RbxAnalyticsService = if not FFlagTTIEventStreamPlaySessionContext then
    nil
else
    if not game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId") then
        nil
    else
        game:GetService("RbxAnalyticsService")
local Constants = require(script.Parent.Constants)

require(script.Parent.Types)

local LoadingMilestoneTelemetry = require(script.Parent.LoadingMilestoneTelemetry)
local LoadingMilestoneTracker = require(script.Parent.LoadingMilestoneTracker)
local tryMilestoneOperation = require(script.Parent.tryMilestoneOperation)
local AbortReason = Constants.AbortReason
local Outcome = Constants.Outcome
local Milestone = Constants.Milestone
local u49 = nil

local function getTreatmentSubcategory(a1) -- Line: 29; upvalues: Constants (val)
    return (if a1.host ~= Constants.Host.DeferredJoin then "" else "DeferredJoin_")
        .. (if not a1.reducedMotion then "" else "ReducedMotion_")
            .. (if not a1.holdEnabled then "HoldOff" else "HoldOn")
end

local function readPlaySessionContext(a1)
    -- Line: 35
    -- upvalues: Constants (val), RbxAnalyticsService (val), tryMilestoneOperation (val)
    if a1.host == Constants.Host.DeferredJoin then
        local destinationUniverseId = a1.destinationUniverseId
        return {
            universeId = if not destinationUniverseId then
                nil
            else
                if not (destinationUniverseId > 0) then nil else destinationUniverseId,
        }
    end

    local u13 = nil

    if RbxAnalyticsService then
        tryMilestoneOperation(function() -- Line: 43; upvalues: u13 (ref), RbxAnalyticsService (upval)
            u13 = RbxAnalyticsService:GetPlaySessionId()
        end)
    end

    return {
        playSessionId = if u13 == "" then nil else u13,
        universeId = if not (0 < game.GameId) then nil else game.GameId,
    }
end

return {
    start = function(a1)
        -- Line: 53
        -- upvalues: u49 (ref), AbortReason (val), Constants (val), LoadingMilestoneTracker (val)
        -- upvalues: LoadingMilestoneTelemetry (val), Outcome (val), Milestone (val)
        -- upvalues: FFlagTTIEventStreamPlaySessionContext (val), readPlaySessionContext (val)
        -- upvalues: tryMilestoneOperation (val), Parent (val)
        if u49 then
            u49.abort(AbortReason.Replaced)
        end

        local u7 = nil
        local u8 = nil
        local u9 = nil
        local u10 = {}
        local u32 = (if a1.host ~= Constants.Host.DeferredJoin then "" else "DeferredJoin_")
            .. (if not a1.reducedMotion then "" else "ReducedMotion_")
                .. (if not a1.holdEnabled then "HoldOff" else "HoldOn")
        local page = a1.page
        local u35 = {}
        u35.category = Constants.CATEGORY
        u35.page = page
        u35.subcategory = u32

        local function discard() -- Line: 70; upvalues: u7 (ref), LoadingMilestoneTracker (upval)
            local v1 = u7
            u7 = nil

            if v1 then
                return LoadingMilestoneTracker.discardMilestoneTracker(v1)
            end

            return true
        end

        local function reportOutcome(a1) -- Line: 79; upvalues: LoadingMilestoneTelemetry (upval), u35 (ref)
            LoadingMilestoneTelemetry.countMilestonesOutcome(u35, a1)
        end

        local function record(a1, a2)
            -- Line: 83
            -- upvalues: u49 (upval), u8 (ref), u10 (val), u7 (ref), LoadingMilestoneTracker (upval), Outcome (upval)
            -- upvalues: LoadingMilestoneTelemetry (upval), u35 (ref)
            -- types: a1: string
            local v1 = if not a2 then a1 else a1 .. "/" .. a2

            if u49 == u8 and not u10[v1] then
                u10[v1] = true
                local v2 = u7

                if v2 and not LoadingMilestoneTracker.recordMilestone(v2, a1, a2) then
                    u49 = nil
                    local v3 = u7
                    u7 = nil

                    if v3 then
                        LoadingMilestoneTracker.discardMilestoneTracker(v3)
                    end

                    local InstrumentationError = Outcome.InstrumentationError
                    LoadingMilestoneTelemetry.countMilestonesOutcome(u35, InstrumentationError)
                end
            end
        end

        u8 = {
            dismissRequested = function(a1)
                -- Line: 98
                -- upvalues: u49 (upval), u8 (ref), u9 (ref), Milestone (upval), u10 (val), u7 (ref)
                -- upvalues: LoadingMilestoneTracker (upval), Outcome (upval), LoadingMilestoneTelemetry (upval)
                -- upvalues: u35 (ref)
                if u49 == u8 then
                    u9 = u9 or a1
                end

                local DismissRequested = Milestone.DismissRequested
                local v1 = if not a1 then DismissRequested else DismissRequested .. "/" .. a1

                if u49 == u8 then
                    if u10[v1] then
                        return
                    end

                    u10[v1] = true
                    local v2 = u7

                    if v2 and not LoadingMilestoneTracker.recordMilestone(v2, DismissRequested, a1) then
                        u49 = nil
                        local v3 = u7
                        u7 = nil

                        if v3 then
                            LoadingMilestoneTracker.discardMilestoneTracker(v3)
                        end

                        local InstrumentationError = Outcome.InstrumentationError
                        LoadingMilestoneTelemetry.countMilestonesOutcome(u35, InstrumentationError)
                    end
                end
            end,
            contentVisible = function(a1)
                -- Line: 104
                -- upvalues: u10 (val), Milestone (upval), u49 (upval), u8 (ref), u7 (ref)
                -- upvalues: LoadingMilestoneTracker (upval), Outcome (upval), LoadingMilestoneTelemetry (upval)
                -- upvalues: u35 (ref)
                if u10[Milestone.ScreenVisible] and not u10[Milestone.DismissStarted] then
                    local ContentVisible = Milestone.ContentVisible
                    local v1 = if not a1 then ContentVisible else ContentVisible .. "/" .. a1

                    if u49 == u8 then
                        if u10[v1] then
                            return
                        end

                        u10[v1] = true
                        local v2 = u7

                        if v2 and not LoadingMilestoneTracker.recordMilestone(v2, ContentVisible, a1) then
                            u49 = nil
                            local v3 = u7
                            u7 = nil

                            if v3 then
                                LoadingMilestoneTracker.discardMilestoneTracker(v3)
                            end

                            local InstrumentationError = Outcome.InstrumentationError
                            LoadingMilestoneTelemetry.countMilestonesOutcome(u35, InstrumentationError)
                        end
                    end
                end
            end,
            record = function(a1)
                -- Line: 110
                -- upvalues: u49 (upval), u8 (ref), u10 (val), u7 (ref), LoadingMilestoneTracker (upval)
                -- upvalues: Outcome (upval), LoadingMilestoneTelemetry (upval), u35 (ref)
                local v1 = a1

                if u49 == u8 then
                    if u10[v1] then
                        return
                    end

                    u10[v1] = true
                    local v2 = u7

                    if v2 and not LoadingMilestoneTracker.recordMilestone(v2, a1, nil) then
                        u49 = nil
                        local v3 = u7
                        u7 = nil

                        if v3 then
                            LoadingMilestoneTracker.discardMilestoneTracker(v3)
                        end

                        local InstrumentationError = Outcome.InstrumentationError
                        LoadingMilestoneTelemetry.countMilestonesOutcome(u35, InstrumentationError)
                    end
                end
            end,
            complete = function()
                -- Line: 113
                -- upvalues: u49 (upval), u8 (ref), Outcome (upval), u7 (ref)
                -- upvalues: FFlagTTIEventStreamPlaySessionContext (upval), readPlaySessionContext (upval), a1 (val)
                -- upvalues: LoadingMilestoneTracker (upval), u9 (ref), u10 (val), Milestone (upval), u32 (val)
                -- upvalues: Constants (upval), LoadingMilestoneTelemetry (upval), u35 (ref)
                if u49 ~= u8 then
                    return
                end

                u49 = nil
                local Completed = Outcome.Completed
                local v1 = u7

                if v1 then
                    local v2, v3
                    local completeMilestoneTracker = LoadingMilestoneTracker.completeMilestoneTracker
                    local v4 = false

                    if u9 ~= nil then
                        v4 = u10[Milestone.DismissStarted] == true
                    end

                    local v5 = false

                    if u32 == "HoldOn" then
                        v5 = u9 == Constants.DismissSource.NormalReady
                    end

                    v2, v3, v4 = completeMilestoneTracker(v1, v4, u9, v5, if not FFlagTTIEventStreamPlaySessionContext then nil else readPlaySessionContext(a1))

                    if v2 and v3 ~= nil and u9 then
                        v2 = LoadingMilestoneTelemetry.reportAddedWait(u35, v3, u9)
                    end

                    if v2 and u10[Milestone.ScreenVisible] and u10[Milestone.DismissStarted] then
                        local reportContentVisibility = LoadingMilestoneTelemetry.reportContentVisibility
                        local v6 = u10[Milestone.ContentVisible .. "/" .. Constants.ContentId.Title]
                            == true
                        local v7 = u10[Milestone.ContentVisible .. "/" .. Constants.ContentId.Creator]
                            == true
                        local v8 = u10[Milestone.ContentVisible .. "/" .. Constants.ContentId.Thumbnail]
                            == true
                        v2 = reportContentVisibility(u35, v6, v7, v8)
                    end

                    if v2 and v4 ~= nil then
                        v2 = LoadingMilestoneTelemetry.reportHoldGateHit(u35, v4)
                    end

                    if not v2 then
                        local v9 = u7
                        u7 = nil

                        if v9 then
                            LoadingMilestoneTracker.discardMilestoneTracker(v9)
                        end

                        Completed = Outcome.InstrumentationError
                    end
                end

                u7 = nil
                LoadingMilestoneTelemetry.countMilestonesOutcome(u35, Completed)
            end,
            abort = function(a1)
                -- Line: 157
                -- upvalues: u49 (upval), u8 (ref), u7 (ref), LoadingMilestoneTracker (upval), Outcome (upval)
                -- upvalues: LoadingMilestoneTelemetry (upval), u35 (ref)
                if u49 ~= u8 then
                    return
                end

                u49 = nil
                local v1 = u7
                u7 = nil
                local InstrumentationError = if not (if not v1 then
                    true
                else
                    LoadingMilestoneTracker.discardMilestoneTracker(v1)) then
                    Outcome.InstrumentationError
                else
                    a1

                LoadingMilestoneTelemetry.countMilestonesOutcome(u35, InstrumentationError)
            end,
        }
        u49 = u8
        local u60 = false

        if tryMilestoneOperation(function()
                -- Line: 169
                -- upvalues: u35 (ref), LoadingMilestoneTelemetry (upval), u32 (val), page (val), Parent (upval)
                -- upvalues: u7 (ref), u60 (ref), LoadingMilestoneTracker (upval)
                u35 = LoadingMilestoneTelemetry.getMilestoneSessionMetadata(u32, page)

                if LoadingMilestoneTelemetry.countMilestonesStarted(u35) then
                    local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
                    u7 = TimeToInteractiveTracker
                    u60 = LoadingMilestoneTracker.startMilestoneTracker(TimeToInteractiveTracker, u35)
                end
            end)
            and u60 then
            return u8
        end

        u8.abort(AbortReason.InitializationFailed)

        return nil
    end,
    AbortReason = AbortReason,
    Page = Constants.Page,
    Milestone = Milestone,
    DismissSource = Constants.DismissSource,
}