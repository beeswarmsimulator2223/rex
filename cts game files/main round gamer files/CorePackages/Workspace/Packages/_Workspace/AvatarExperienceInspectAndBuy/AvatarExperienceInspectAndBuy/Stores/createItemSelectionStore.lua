-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Stores.createItemSelectionStore
-- Decompile time: 1.84 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local Signals = require(Parent.Signals)

require(Parent.AXCommon)

return function() -- Line: 38; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal({})
    local u5 = {}

    return {
        getItemDataMap = u3,
        getItemData = function(a1) -- Line: 44; upvalues: u5 (val), Signals (upval), u3 (val); types: a1: string
            if u5[a1] == nil then
                u5[a1] = (Signals.createComputed(function(a1_2) -- Line: 46; upvalues: u3 (upval), a1 (val)
                    return u3(a1_2)[a1]
                end))
            end

            return u5[a1]
        end,
        setItemData = function(a1, a2) -- Line: 54; upvalues: u3 (val), u4 (val); types: a1: string, a2: table
            local v1 = table.clone(u3(false))
            v1[a1] = a2

            u4(v1)
        end,
        clearItemData = function(a1) -- Line: 60; upvalues: u3 (val), u4 (val); types: a1: string
            local v1 = table.clone(u3(false))
            v1[a1] = nil

            u4(v1)
        end,
        clearAll = function() -- Line: 66; upvalues: u4 (val)
            u4({})
        end,
    }
end