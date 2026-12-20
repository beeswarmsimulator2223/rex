-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createInventorySearchStore
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local Signals = require(Parent.Signals)

return function(a1) -- Line: 23; upvalues: Signals (val); types: a1: function?
    local u4, u5 = Signals.createSignal("")
    return {
        getQuery = u4,
        getIsSearchActive = Signals.createComputed(function(a1) -- Line: 25; upvalues: u4 (val)
            return u4(a1) ~= ""
        end),
        setQuery = function(a1_2) -- Line: 29; upvalues: a1 (val), u4 (val), u5 (val); types: a1_2: string
            if a1 and a1_2 ~= u4(false) then
                a1()
            end

            u5(a1_2)
        end,
        clearQuery = function() -- Line: 36; upvalues: a1 (val), u4 (val), u5 (val)
            if a1 and u4(false) ~= "" then
                a1()
            end

            u5("")
        end,
    }
end