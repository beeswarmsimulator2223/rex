-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.trackMilestone
-- Decompile time: 5.52 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local u12 = (require(TimeToInteractiveTracker.Logger)):new(script.Name)
local FFlagDebugTimeToInteractiveTracker = require(TimeToInteractiveTracker.Utils.FFlagDebugTimeToInteractiveTracker)
local FFlagTimeToInteractiveTrackerWarningsRequireDebug = require(TimeToInteractiveTracker.Utils.FFlagTimeToInteractiveTrackerWarningsRequireDebug)

require(script.Parent.Parent.types)

local now = require(TimeToInteractiveTracker.Utils.now)
local getMemoryMb = require(TimeToInteractiveTracker.Utils.getMemoryMb)
local FFlagTTITrackerMemoryTracking = require(TimeToInteractiveTracker.Utils.FFlagTTITrackerMemoryTracking)

return function(a1, a2)
    -- Line: 22
    -- upvalues: now (val), FFlagTimeToInteractiveTrackerWarningsRequireDebug (val)
    -- upvalues: FFlagDebugTimeToInteractiveTracker (val), u12 (val), FFlagTTITrackerMemoryTracking (val)
    -- upvalues: getMemoryMb (val)
    return function(a1_2, a2_2, a3)
        -- Line: 23
        -- upvalues: now (upval), a1 (val), FFlagTimeToInteractiveTrackerWarningsRequireDebug (upval)
        -- upvalues: FFlagDebugTimeToInteractiveTracker (upval), u12 (upval), FFlagTTITrackerMemoryTracking (upval)
        -- upvalues: getMemoryMb (upval), a2 (val)
        -- types: a1_2: string
        local v1 = now()
        local v2 = a1(false)[a1_2]

        if v2 and v2.startTime then
            local v3 = (v1 - v2.startTime) * 1000
            local v4 = if not FFlagTTITrackerMemoryTracking then nil else getMemoryMb()
            local u17 = {name = a2_2}
            u17.id = if not a3 then nil else a3.id
            u17.timestamp = v1
            u17.deltaMs = v3
            u17.totalMemoryMB = if not v4 then nil else v4.totalMemoryMB
            u17.luaHeapMB = if not v4 then nil else v4.luaHeapMB

            a2(function(a1) -- Line: 52; upvalues: a1_2 (val), u17 (val)
                local v1
                local v2 = a1[a1_2]

                if not v2 then
                    return a1
                end

                local v3 = table.clone(a1)
                local v4 = table.clone(v2)

                table.insert(
                    if not v4.milestones then {} else table.clone(v4.milestones),
                    u17
                )

                v4.milestones = v1
                v3[a1_2] = v4

                return v3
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