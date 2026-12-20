-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createThumbnailLatencyStore
-- Decompile time: 2.13 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 40; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, u9 = Signals.createSignal(nil)
    local u13, u14 = Signals.createSignal({})
    local v3 = Signals.createComputed(function(a1) -- Line: 45; upvalues: u13 (val)
        for i, j in u13(a1) do
            if j then
                return true
            end
        end

        return false
    end)
    local u19 = {}

    return {
        getStartTime = v1,
        getEndTime = v2,
        getThumbnailMap = u13,
        getAnyLoaded = v3,
        getIsLoaded = function(a1) -- Line: 55; upvalues: u19 (val), Signals (upval), u13 (val); types: a1: string
            local v1 = u19[a1]

            if v1 then
                return v1
            end

            local v2 = Signals.createComputed(function(a1_2) -- Line: 60; upvalues: u13 (upval), a1 (val)
                return (u13(a1_2))[a1] == true
            end)
            u19[a1] = v2

            return v2
        end,
        startTracking = function() -- Line: 67; upvalues: u4 (val), u9 (val), u14 (val)
            u4(os.clock())
            u9(nil)
            u14({})
        end,
        appendThumbnail = function(a1) -- Line: 76; upvalues: u13 (val), u14 (val); types: a1: string
            local v1 = u13(false)

            if v1[a1] ~= nil then
                return
            end

            local v2 = table.clone(v1)
            v2[a1] = false

            u14(v2)
        end,
        setThumbnailLoaded = function(a1) -- Line: 86; upvalues: u13 (val), u14 (val); types: a1: string
            local v1 = u13(false)

            if v1[a1] == true then
                return
            end

            local v2 = table.clone(v1)
            v2[a1] = true

            u14(v2)
        end,
        endTracking = function() -- Line: 96; upvalues: u9 (val)
            u9(os.clock())
        end,
    }
end