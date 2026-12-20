-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createEditSession
-- Decompile time: 3.43 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)

require(MomentsCreation.Types.CreationFlowTypes)

local GetFFlagMomentsCreationAccurateDirtyTracking = require(MomentsCreation.Flags.GetFFlagMomentsCreationAccurateDirtyTracking)
local createSignal = Signals.createSignal

local function draftsEqual(a1, a2) -- Line: 28
    if a1 == a2 then
        return true
    end

    if type(a1) == "table" and type(a2) == "table" then
        for i, j in a1 do
            if a2[i] ~= j then
                return false
            end
        end

        for k, n in a2 do
            if a1[k] ~= n then
                return false
            end
        end

        return true
    end

    return false
end

return function()
    -- Line: 48
    -- upvalues: createSignal (val), GetFFlagMomentsCreationAccurateDirtyTracking (val), draftsEqual (val)
    local u2, u3 = createSignal(nil)
    local v1, u7 = createSignal(false)
    local u8 = nil

    return {
        getDraft = u2,
        getIsDirty = v1,
        begin = function(a1) -- Line: 53; upvalues: u8 (ref), u3 (val), u7 (val); types: a1: userdata?
            u8 = a1
            u3(a1)
            u7(false)
        end,
        update = function(a1)
            -- Line: 61
            -- upvalues: u3 (val), GetFFlagMomentsCreationAccurateDirtyTracking (upval), u7 (val), draftsEqual (upval)
            -- upvalues: u8 (ref)
            -- types: a1: userdata?
            u3(a1)

            if GetFFlagMomentsCreationAccurateDirtyTracking then
                u7(not draftsEqual(a1, u8))
                return
            end

            u7(true)
        end,
        commit = function() -- Line: 70; upvalues: u2 (val), u8 (ref), u7 (val)
            local v1 = u2(false)
            u8 = v1

            u7(false)

            return v1
        end,
        discard = function() -- Line: 77; upvalues: u3 (val), u8 (ref), u7 (val)
            u3(u8)
            u7(false)
        end,
    }
end