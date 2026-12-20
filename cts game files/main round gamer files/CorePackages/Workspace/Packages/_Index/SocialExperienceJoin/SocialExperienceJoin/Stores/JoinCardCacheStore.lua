-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Stores.JoinCardCacheStore
-- Decompile time: 3.35 ms

local Parent = script:FindFirstAncestor("SocialExperienceJoin").Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local u16 = Signals.createComputed(function(a1) -- Line: 27; upvalues: createSignal (val), Cryo (val)
    local u3, u4 = createSignal({})
    local v1, u8 = createSignal(nil)

    return {
        getPlayabilityEntries = u3,
        getUserSettings = v1,
        setPlayabilityEntry = function(a1, a2) -- Line: 31; upvalues: u3 (val), u4 (val), Cryo (upval); types: a1: string
            if a1 and a1 ~= "" then
                local v1 = u3(false)
                u4(
                    Cryo.Dictionary.join(
                        v1,
                        {[a1] = a2}
                    )
                )
            end
        end,
        setUserSettings = function(a1) -- Line: 39; upvalues: u8 (val)
            u8(a1)
        end,
        clearPlayabilityEntry = function(a1) -- Line: 43; upvalues: u3 (val), u4 (val), Cryo (upval); types: a1: string
            if a1 and a1 ~= "" then
                local v1 = u3(false)

                if v1[a1] == nil then
                    return
                end

                local join = Cryo.Dictionary.join
                local v2 = {}
                v2[a1] = Cryo.None

                u4(join(v1, v2))
            end
        end,
        clearCache = function(a1) -- Line: 54; upvalues: u3 (val), u4 (val), Cryo (upval), u8 (val); types: a1: string?
            if not a1 or a1 == "" then
                u4({})
            else
                local v1 = u3(false)
                local join = Cryo.Dictionary.join
                local v2 = {}
                v2[a1] = Cryo.None

                u4(join(v1, v2))
            end

            u8(nil)
        end,
    }
end)

return {
    get = function() -- Line: 75; upvalues: u16 (val)
        return u16(false)
    end,
}