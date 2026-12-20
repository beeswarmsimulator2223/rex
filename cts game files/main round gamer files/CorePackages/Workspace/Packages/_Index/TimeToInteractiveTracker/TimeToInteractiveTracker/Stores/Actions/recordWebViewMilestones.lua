-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.recordWebViewMilestones
-- Decompile time: 5.76 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local u12 = (require(TimeToInteractiveTracker.Logger)):new(script.Name)
local FFlagDebugTimeToInteractiveTracker = require(TimeToInteractiveTracker.Utils.FFlagDebugTimeToInteractiveTracker)

require(script.Parent.Parent.types)
require(TimeToInteractiveTracker.Milestones.types)

local constants = require(TimeToInteractiveTracker.Milestones.constants)

return function(a1, a2) -- Line: 35; upvalues: FFlagDebugTimeToInteractiveTracker (val), u12 (val), constants (val)
    return function(a1_2, a2_2)
        -- Line: 36
        -- upvalues: a1 (val), FFlagDebugTimeToInteractiveTracker (upval), u12 (upval), constants (upval), a2 (val)
        -- types: a1_2: string, a2_2: table
        if #a2_2 == 0 then
            return
        end

        local v1 = a1(false)[a1_2]

        if FFlagDebugTimeToInteractiveTracker then
            if not v1 or not v1.startTime then
                u12:warning((("called before trackStart for eventName=%*"):format(a1_2)))
            end
        end

        if v1 and v1.startTime then
            local startTime = v1.startTime
            local Subphase = constants.DataProcessingCompleted.Subphase

            local function materializeSubphases(a1)
                -- Line: 63
                -- upvalues: startTime (val), Subphase (val)
                -- types: a1: table?
                local v1

                if a1 == nil then
                    return nil
                end

                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in a1, v3, v4 do
                    v1 = startTime + j.deltaMs / 1000

                    if j.name ~= Subphase.Decode then
                        if j.name ~= Subphase.DataUpdate then
                            if j.name ~= Subphase.TreeBuild then end
                        end
                    end

                    table.insert(
                        v2,
                        {name = j.name, timestamp = v1, deltaMs = j.deltaMs}
                    )
                end

                return v2
            end

            local u27 = {}

            for i, j in a2_2 do
                table.insert(
                    u27,
                    {
                        name = j.name,
                        id = j.id,
                        timestamp = startTime + j.deltaMs / 1000,
                        deltaMs = j.deltaMs,
                        subphases = materializeSubphases(j.subphases),
                    }
                )
            end

            a2(function(a1) -- Line: 110; upvalues: a1_2 (val), u27 (val)
                local v1 = a1[a1_2]

                if not v1 then
                    return a1
                end

                local v2 = table.clone(a1)
                local v3 = table.clone(v1)
                local v4 = if not v3.milestones then {} else table.clone(v3.milestones)

                for i, j in u27 do
                    table.insert(v4, j)
                end

                v3.milestones = v4
                v2[a1_2] = v3

                return v2
            end)
        end
    end
end