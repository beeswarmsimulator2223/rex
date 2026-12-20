-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetVersionInformationStore.createVersionInformationStore
-- Decompile time: 2.08 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 20; upvalues: createSessionScopedSignal (val)
    local u2, u3 = createSessionScopedSignal(function() -- Line: 22
        return nil
    end)
    return {
        getDraft = u2,
        setDraft = function(a1, a2, a3) -- Line: 27; upvalues: u3 (val); types: a1: number, a2: string, a3: string
            u3({placeId = a1, title = a2, description = a3})
        end,
        clearDraft = function(a1) -- Line: 35; upvalues: u2 (val), u3 (val); types: a1: number
            local v1 = u2()

            if v1 ~= nil and v1.placeId == a1 then
                u3(nil)
            end
        end,
        reset = function() -- Line: 42; upvalues: u3 (val)
            u3(nil)
        end,
    }
end