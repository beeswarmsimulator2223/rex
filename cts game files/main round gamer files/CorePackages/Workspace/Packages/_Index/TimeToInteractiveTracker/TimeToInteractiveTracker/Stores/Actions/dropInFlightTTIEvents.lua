-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.dropInFlightTTIEvents
-- Decompile time: 1.53 ms

require(script.Parent.Parent.types)
return function(a1) -- Line: 7
    return function() -- Line: 8; upvalues: a1 (val)
        local u0 = {}
        a1(function(a1) -- Line: 10; upvalues: u0 (val)
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                if not j then
                    table.insert(u0, i)
                elseif j.startTime == nil then
                    v1[i] = j
                elseif j.sent ~= true then
                    table.insert(u0, i)
                else
                    v1[i] = j
                end
            end

            return v1
        end)

        return u0
    end
end