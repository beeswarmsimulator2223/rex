-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.trackTTIEventStart
-- Decompile time: 1.72 ms

local Parent = (script:FindFirstAncestor("TimeToInteractiveTracker")).Parent
require(script.Parent.Parent.types)

local now = require(script.Parent.Parent.Parent.Utils.now)
local FFlagLuaAppNavTTIMeasurementV2 = require(Parent.SharedFlags).FFlagLuaAppNavTTIMeasurementV2

return function(a1, a2) -- Line: 14; upvalues: FFlagLuaAppNavTTIMeasurementV2 (val), now (val); types: a2: table?
    local u2 = {}
    return function(a1_2, a2_2)
        -- Line: 20
        -- upvalues: FFlagLuaAppNavTTIMeasurementV2 (upval), a2 (val), a1 (val), now (upval), u2 (val)
        -- types: a1_2: string, a2_2: boolean?
        if FFlagLuaAppNavTTIMeasurementV2 and a2 then
            a2[a1_2] = nil
        end

        a1(function(a1) -- Line: 25; upvalues: a1_2 (val), now (upval), a2_2 (val), u2 (upval)
            local v1 = a1[a1_2]
            local v2 = now()
            local v3 = table.clone(a1)
            v3[a1_2] = {
                startTime = v2,
                metadata = if v1 == nil then {} else table.clone(v1.metadata),
            }

            if a2_2 then
                v3[a1_2].metadata.coldStart = not u2[a1_2]
                u2[a1_2] = true
            end

            return v3
        end)
    end
end