-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetModeratedItemsStore.createModeratedItemsStore
-- Decompile time: 2.55 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function() -- Line: 18; upvalues: createSignal (val), createComputed (val), Cryo (val)
    local u2, u3 = createSignal({})
    local u4 = {}

    return {
        getItems = u2,
        getIsModerated = function(a1) -- Line: 22; upvalues: u4 (val), createComputed (upval), u2 (val); types: a1: string
            if u4[a1] == nil then
                u4[a1] = (createComputed(function(a1_2) -- Line: 24; upvalues: u2 (upval), a1 (val)
                    return table.find(u2(a1_2), a1) ~= nil
                end))
            end

            return u4[a1]
        end,
        markReported = function(a1) -- Line: 31; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: string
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
        addModeratedItems = function(a1) -- Line: 38; upvalues: u2 (val), u3 (val), Cryo (upval); types: a1: table
            local v1 = u2(false)
            local v2 = {}

            for i, j in a1 do
                if not table.find(v1, j) then
                    table.insert(v2, j)
                end
            end

            if #v2 > 0 then
                u3((Cryo.List.join(v1, v2)))
            end
        end,
    }
end