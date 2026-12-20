-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Stores.GetDrawerVisibleStore.createDrawerVisibleStore
-- Decompile time: 2.58 ms

local Parent = script:FindFirstAncestor("Drawer").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local FFlagEnableDrawerAnimatingHook = (require(Parent.SharedFlags)).FFlagEnableDrawerAnimatingHook

return function() -- Line: 20; upvalues: Signals (val), SignalsReact (val), FFlagEnableDrawerAnimatingHook (val)
    local u3, u4 = Signals.createSignal(false)
    local u8, u9 = Signals.createSignal(false)
    local u22 = nil
    local v1 = nil
    local v2 = nil

    if FFlagEnableDrawerAnimatingHook then
        local v3, v4 = Signals.createSignal(false)
        u22 = v3
        v1 = v4

        function v2() -- Line: 42; upvalues: SignalsReact (upval), u22 (ref)
            return SignalsReact.useSignalState(u22)
        end
    end

    return {
        getDrawerVisible = u3,
        getDrawerAnimating = u22,
        setDrawerVisible = function(a1) -- Line: 32; upvalues: u4 (val), u9 (val); types: a1: boolean
            u4(a1)

            if a1 then
                u9(true)
            end
        end,
        setDrawerShouldMount = u9,
        setDrawerAnimating = v1,
        useDrawerVisible = function() -- Line: 24; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        useDrawerShouldMount = function() -- Line: 28; upvalues: SignalsReact (upval), u8 (val)
            return SignalsReact.useSignalState(u8)
        end,
        useDrawerAnimating = v2,
    }
end