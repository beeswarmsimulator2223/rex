-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.resetTTIEvent
-- Decompile time: 0.90 ms

require(script.Parent.Parent.types)
return function(a1) -- Line: 7
    return function(a1_2) -- Line: 8; upvalues: a1 (val); types: a1_2: string
        a1(function(a1) -- Line: 9; upvalues: a1_2 (val)
            local v1 = a1[a1_2]

            if v1 == nil then
                return a1
            end

            local v2 = table.clone(a1)
            v2[a1_2] = {metadata = table.clone(v1.metadata)}

            return v2
        end)
    end
end