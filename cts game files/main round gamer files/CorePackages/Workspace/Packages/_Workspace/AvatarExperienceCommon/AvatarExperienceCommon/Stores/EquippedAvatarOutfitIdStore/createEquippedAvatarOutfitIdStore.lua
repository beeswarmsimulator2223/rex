-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.EquippedAvatarOutfitIdStore.createEquippedAvatarOutfitIdStore
-- Decompile time: 2.59 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent

require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local getCurrentlyWearingSavedOutfitId = require(AvatarExperienceCommon.Requests.getCurrentlyWearingSavedOutfitId)

return function() -- Line: 26; upvalues: createSessionScopedSignal (val), getCurrentlyWearingSavedOutfitId (val)
    local u2, u3 = createSessionScopedSignal(nil)
    local u4 = 0

    local function commitOutfitId(a1) -- Line: 31; upvalues: u2 (val), u3 (val); types: a1: string?
        if u2(false) == nil then
            u3(a1 or "")
        end
    end

    local function commitOutfitIdIfCurrent(a1, a2)
        -- Line: 37
        -- upvalues: u4 (ref), u2 (val), u3 (val)
        -- types: a1: number, a2: string?
        if a1 == u4 and u2(false) == nil then
            u3(a2 or "")
        end
    end

    return {
        getLastEquippedAvatarOutfitId = u2,
        setLastEquippedAvatarOutfitId = u3,
        fetchCurrentlyWearingSavedOutfitId = function() -- Line: 43; upvalues: u2 (val), u4 (ref), getCurrentlyWearingSavedOutfitId (upval), u3 (val)
            if u2(false) ~= nil then
                return
            end

            u4 = u4 + 1
            local u5 = u4

            ;(getCurrentlyWearingSavedOutfitId()):andThen(
                function(a1) -- Line: 50; upvalues: u5 (val), u4 (upval), u2 (upval), u3 (upval); types: a1: string?
                    if u5 == u4 and u2(false) == nil then
                        u3(a1 or "")
                    end
                end,
                function() -- Line: 52; upvalues: u5 (val), u4 (upval), u2 (upval), u3 (upval)
                    if u5 == u4 and u2(false) == nil then
                        u3("")
                    end
                end
            )
        end,
    }
end