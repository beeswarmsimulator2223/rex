-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.destroyTTIEvent
-- Decompile time: 0.95 ms

require(script.Parent.Parent.types)
return function(a1) -- Line: 7
    return function(a1_2) -- Line: 8; upvalues: a1 (val); types: a1_2: string
        a1(function(a1) -- Line: 9; upvalues: a1_2 (val)
            if a1[a1_2] == nil then
                return a1
            end

            local v1 = table.clone(a1)
            v1[a1_2] = nil

            return v1
        end)
    end
end