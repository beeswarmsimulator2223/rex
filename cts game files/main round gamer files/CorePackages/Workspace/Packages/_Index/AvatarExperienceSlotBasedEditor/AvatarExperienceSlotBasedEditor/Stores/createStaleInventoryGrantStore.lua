-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createStaleInventoryGrantStore
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)

return function() -- Line: 19; upvalues: Signals (val), Cryo (val)
    local u3, u4 = Signals.createSignal({})
    local u5 = {}

    return {
        getStaleSearchUuids = u3,
        getRemovedItemIds = function(a1) -- Line: 30; upvalues: u5 (val); types: a1: string
            return u5[a1]
        end,
        isSearchUuidStale = function(a1) -- Line: 26; upvalues: u3 (val); types: a1: string
            return u3(false)[a1] == true
        end,
        markSearchUuidStale = function(a1, a2)
            -- Line: 34
            -- upvalues: u5 (val), Cryo (upval), u3 (val), u4 (val)
            -- types: a1: string, a2: table?
            if a2 then
                local v1 = u5[a1]

                if not v1 then
                    u5[a1] = (table.clone(a2))
                else
                    for i, j in a2 do
                        if not Cryo.List.find(v1, j) then
                            v1[#v1 + 1] = j
                        end
                    end
                end
            end

            if u3(false)[a1] == true then
                return
            end

            u4(
                Cryo.Dictionary.join(
                    u3(false),
                    {[a1] = true}
                )
            )
        end,
        clearSearchUuidStale = function(a1) -- Line: 55; upvalues: u5 (val), u3 (val), u4 (val), Cryo (upval); types: a1: string
            u5[a1] = nil

            if not (u3(false)[a1] == true) then
                return
            end

            local join = Cryo.Dictionary.join
            local v1 = u3(false)
            local v2 = {}
            v2[a1] = Cryo.None

            u4(join(v1, v2))
        end,
    }
end