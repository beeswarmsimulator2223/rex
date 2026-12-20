-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.LayeredClothingCurrentSortStore.createLayeredClothingCurrentSortStore
-- Decompile time: 3.69 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local Cryo = require(Parent.Cryo)

require(Parent.Signals)

local SignalsExperimental = require(Parent.SignalsExperimental)
local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

local function createEmptyOrderedList() -- Line: 34
    return {}
end

local function createEmptyRemovedList() -- Line: 38
    return {}
end

local function alwaysNotifyEquals(a1, a2) -- Line: 46
    return false
end

return function()
    -- Line: 50
    -- upvalues: createSessionScopedSignal (val), createEmptyOrderedList (val), alwaysNotifyEquals (val)
    -- upvalues: createEmptyRemovedList (val), SignalsExperimental (val), Cryo (val)
    local v1, u4 = createSessionScopedSignal(createEmptyOrderedList, alwaysNotifyEquals)
    local u7, u8 = createSessionScopedSignal(createEmptyRemovedList)

    return {
        getOrderedList = v1,
        getRemovedList = u7,
        setCurrentSort = function(a1) -- Line: 54; upvalues: u4 (val); types: a1: table?
            if a1 == nil then
                return
            end

            u4(a1)
        end,
        clearCurrentSort = function() -- Line: 61; upvalues: SignalsExperimental (upval), u4 (val), u8 (val)
            SignalsExperimental.batch(function() -- Line: 62; upvalues: u4 (upval), u8 (upval)
                u4({})
                u8({})
            end)
        end,
        addRemovedItem = function(a1, a2) -- Line: 68; upvalues: u7 (val), u8 (val), Cryo (upval); types: a1: string, a2: string?
            local v1 = {[a1] = a2}
            u8(
                Cryo.Dictionary.join(
                    u7(false) or {},
                    v1
                )
            )
        end,
        clearRemovedItems = function() -- Line: 75; upvalues: u8 (val)
            u8({})
        end,
        reset = function() -- Line: 79; upvalues: SignalsExperimental (upval), u4 (val), u8 (val)
            SignalsExperimental.batch(function() -- Line: 80; upvalues: u4 (upval), u8 (upval)
                u4({})
                u8({})
            end)
        end,
    }
end