-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetDeletedMomentsStore.createDeletedMomentsStore
-- Decompile time: 1.86 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local createSignal = Signals.createSignal

return function() -- Line: 27; upvalues: createSignal (val), Cryo (val)
    local u2, u3 = createSignal({})
    return {
        getDeletedIds = u2,
        markDeleted = function(a1) -- Line: 30; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: string
            local v1 = u2(false)

            if not table.find(v1, a1) then
                u3(
                    (Cryo.List.join(
                        v1,
                        {a1}
                    ))
                )
            end
        end,
    }
end