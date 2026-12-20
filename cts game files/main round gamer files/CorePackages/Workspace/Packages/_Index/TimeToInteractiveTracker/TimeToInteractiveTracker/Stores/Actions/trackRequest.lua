-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.trackRequest
-- Decompile time: 3.73 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local u12 = (require(TimeToInteractiveTracker.Logger)):new(script.Name)
local FFlagDebugTimeToInteractiveTracker = require(TimeToInteractiveTracker.Utils.FFlagDebugTimeToInteractiveTracker)
local FFlagTimeToInteractiveTrackerWarningsRequireDebug = require(TimeToInteractiveTracker.Utils.FFlagTimeToInteractiveTrackerWarningsRequireDebug)

require(script.Parent.Parent.types)

local now = require(TimeToInteractiveTracker.Utils.now)
local Util = require(TimeToInteractiveTracker.Utils.Util)

return function(a1, a2)
    -- Line: 21
    -- upvalues: now (val), FFlagTimeToInteractiveTrackerWarningsRequireDebug (val)
    -- upvalues: FFlagDebugTimeToInteractiveTracker (val), u12 (val), Util (val)
    return function(a1_2, a2_2, a3)
        -- Line: 22
        -- upvalues: now (upval), a1 (val), FFlagTimeToInteractiveTrackerWarningsRequireDebug (upval)
        -- upvalues: FFlagDebugTimeToInteractiveTracker (upval), u12 (upval), a2 (val), Util (upval)
        -- types: a1_2: string, a3: string
        local v1 = now()
        local v2 = a1(false)[a1_2]

        if v2 and v2.startTime then
            local u13 = {name = a3, timestamp = v1, deltaMs = (v1 - v2.startTime) * 1000}
            a2(function(a1)
                -- Line: 45
                -- upvalues: a1_2 (val), Util (upval), a2_2 (val)
                -- upvalues: FFlagTimeToInteractiveTrackerWarningsRequireDebug (upval)
                -- upvalues: FFlagDebugTimeToInteractiveTracker (upval), u12 (upval), u13 (val)
                local v1 = a1[a1_2]

                if v1 and v1.milestones then
                    local v2
                    local v3 = Util.findLastMilestoneIndex(v1.milestones, a2_2)

                    if not v3 then
                        if not FFlagTimeToInteractiveTrackerWarningsRequireDebug then
                            u12:warning((("no milestone \"%*\" found for eventName=%*"):format(a2_2, a1_2)))
                            return a1
                        end

                        if not FFlagDebugTimeToInteractiveTracker then
                            return a1
                        end

                        u12:warning((("no milestone \"%*\" found for eventName=%*"):format(a2_2, a1_2)))

                        return a1
                    end

                    local v4 = table.clone(a1)
                    local v5 = table.clone(v1)
                    local v6 = table.clone(v1.milestones)
                    local v7 = table.clone(v6[v3])

                    table.insert(
                        if not v7.requests then {} else table.clone(v7.requests),
                        u13
                    )

                    v7.requests = v2
                    v6[v3] = v7
                    v5.milestones = v6
                    v4[a1_2] = v5

                    return v4
                end

                return a1
            end)

            return
        end

        if not FFlagTimeToInteractiveTrackerWarningsRequireDebug then
            u12:warning((("called before trackStart for eventName=%*"):format(a1_2)))
            return
        end

        if not FFlagDebugTimeToInteractiveTracker then
            return
        end

        u12:warning((("called before trackStart for eventName=%*"):format(a1_2)))
    end
end