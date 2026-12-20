-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.PlayerListVisibilityStore
-- Decompile time: 6.85 ms

local Parent = script.Parent.Parent.Parent
local Signals = require(Parent.Signals)
local u9, u10 = Signals.createSignal(true)
local u11 = false
local u16, u17 = Signals.createSignal({})
local v1 = Signals.createComputed(function(a1) -- Line: 37; upvalues: u9 (val), u16 (val)
    return u9(a1) and next(u16(a1)) == nil
end)
local u21 = nil

return {
    getVisible = u9,
    setVisible = function(a1) -- Line: 23; upvalues: u10 (val), u11 (ref); types: a1: boolean
        u10(a1)

        if u11 then
            UserSettings().GameSettings.PlayerListVisible = a1
        end
    end,
    setShouldPersistVisibility = function(a1) -- Line: 19; upvalues: u11 (ref); types: a1: boolean
        u11 = a1
    end,
    getEffectiveVisible = v1,
    setTempHide = function(a1, a2)
        -- Line: 43
        -- upvalues: u16 (val), u17 (val), u21 (ref), u9 (val), u10 (val)
        -- types: a1: string, a2: boolean?
        local v1 = next(u16(false)) == nil
        u17(function(a1_2) -- Line: 45; upvalues: a1 (val), a2 (val)
            local v1 = table.clone(a1_2)
            v1[a1] = if not a2 then nil else true

            return v1
        end)

        local v2 = next(u16(false)) == nil

        if v1 and not v2 then
            u21 = u9(false)
            return
        end

        if not v1 and v2 and u21 ~= nil then
            local v3 = u21
            u21 = nil

            if u9(false) ~= v3 then
                u10(v3)
            end
        end
    end,
    setTempHideSnapshot = function(a1) -- Line: 65; upvalues: u21 (ref); types: a1: boolean
        if u21 ~= nil then
            u21 = a1
        end
    end,
    reset = function() -- Line: 73; upvalues: u11 (ref), u21 (ref), u17 (val), u10 (val)
        u11 = false
        u21 = nil

        u17({})
        u10(true)
    end,
}