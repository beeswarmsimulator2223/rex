-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetSelectedUsersStore.createSelectedUsersStore
-- Decompile time: 5.10 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local Signal = require(Parent.AppCommonLib).Signal
local ArraySet = (require(AppChat.DataStructures)).ArraySet

return function() -- Line: 35; upvalues: Signals (val), ArraySet (val), Signal (val)
    local u3, u4 = Signals.createSignal(0)
    local u11, u12 = Signals.createSignal(
        ArraySet.new({})
    )
    local u16 = Signals.createComputed(function(a1) -- Line: 43; upvalues: u11 (val), u3 (val)
        local v1 = u11(a1)
        local v2 = u3(a1)

        return v1:size() < v2
    end)
    local u20 = Signals.createComputed(function(a1) -- Line: 49; upvalues: u11 (val)
        return u11(a1):size()
    end)
    local u24 = Signals.createComputed(function(a1) -- Line: 54; upvalues: u11 (val)
        return u11(a1):toArray()
    end)
    local u27 = Signal.new()
    local u28 = {}
    local u29 = {}

    local function emitMaxSizeExceeded() -- Line: 66; upvalues: u27 (ref)
        u27:fire()
    end

    local function addUserId(a1)
        -- Line: 116
        -- upvalues: u11 (val), u16 (val), u27 (ref), u12 (val)
        -- types: a1: string
        if u11(false):has(a1) then
            return true
        end

        if not u16(false) then
            u27:fire()
            return false
        end

        u12(function(a1_2) -- Line: 130; upvalues: a1 (val)
            local v1 = a1_2:clone()
            v1:add(a1)

            return v1
        end)

        return true
    end

    return {
        setMaxSize = function(a1) -- Line: 70; upvalues: u4 (val); types: a1: number
            u4(function(a1_2) -- Line: 71; upvalues: a1 (val)
                return a1
            end)
        end,
        getSelectedUserIdsCount = function() -- Line: 84; upvalues: u20 (val)
            return u20
        end,
        getSelectedUserIdAtIndex = function(a1) -- Line: 88; upvalues: u28 (ref), Signals (upval), u11 (val); types: a1: number
            if not u28[a1] then
                u28[a1] = (Signals.createComputed(function(a1_2) -- Line: 90; upvalues: u11 (upval), a1 (val)
                    return u11(a1_2):at(a1)
                end))
            end

            return u28[a1]
        end,
        getIsUserSelected = function(a1) -- Line: 98; upvalues: u29 (ref), Signals (upval), u11 (val); types: a1: string
            if not u29[a1] then
                u29[a1] = (Signals.createComputed(function(a1_2) -- Line: 100; upvalues: u11 (upval), a1 (val)
                    return u11(a1_2):has(a1)
                end))
            end

            return u29[a1]
        end,
        getMaxSize = function() -- Line: 108; upvalues: u3 (val)
            return u3
        end,
        getSelectedUserIdsArray = function() -- Line: 112; upvalues: u24 (val)
            return u24
        end,
        addUserId = addUserId,
        removeUserId = function(a1) -- Line: 139; upvalues: u12 (val); types: a1: string
            u12(function(a1_2) -- Line: 140; upvalues: a1 (val)
                if not a1_2:has(a1) then
                    return a1_2
                end

                local v1 = a1_2:clone()
                v1:remove(a1)

                return v1
            end)
        end,
        toggleUserId = function(a1) -- Line: 150; upvalues: u11 (val), u12 (val), addUserId (val); types: a1: string
            if not u11(false):has(a1) then
                return (addUserId(a1))
            end

            u12(function(a1_2) -- Line: 140; upvalues: a1 (val)
                if not a1_2:has(a1) then
                    return a1_2
                end

                local v1 = a1_2:clone()
                v1:remove(a1)

                return v1
            end)

            return true
        end,
        clearStore = function()
            -- Line: 161
            -- upvalues: u27 (ref), Signal (upval), u28 (ref), u29 (ref), u12 (val), ArraySet (upval)
            u27 = Signal.new()
            u28 = {}
            u29 = {}

            u12(function(a1) -- Line: 165; upvalues: ArraySet (upval)
                return ArraySet.new({})
            end)
        end,
        onMaxSizeExceeded = function(a1) -- Line: 76; upvalues: u27 (ref); types: a1: function
            local u5 = u27:connect(a1)
            return function() -- Line: 79; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        hasUserId = function(a1) -- Line: 170; upvalues: u11 (val); types: a1: string
            return u11(false):has(a1)
        end,
        getCount = function() -- Line: 175; upvalues: u11 (val)
            return u11(false):size()
        end,
    }
end