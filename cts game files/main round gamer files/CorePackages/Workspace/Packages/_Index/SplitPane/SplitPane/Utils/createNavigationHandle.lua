-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.createNavigationHandle
-- Decompile time: 6.96 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local Signals = require(Parent.Signals)
local Navigation = require(Parent.Navigation)
local OnScreenStore = require(script.Parent.Parent.Stores.OnScreenStore)
local routeIdentity = require(script.Parent.routeIdentity)
local getRouteKeyIsInNavigationState = Navigation.getRouteKeyIsInNavigationState

local function createNavigationHandle(a1, a2, a3)
    -- Line: 36
    -- upvalues: Signals (val), getRouteKeyIsInNavigationState (val), OnScreenStore (val), routeIdentity (val)
    -- types: a3: function?
    local v1 = if type(a2) ~= "string" then nil else a2
    local u12, u13 = Signals.createSignal(v1)
    local u19 = if type(a2) ~= "function" then nil else a2
    local u26 = Signals.createComputed(function(a1_2)
        -- Line: 45
        -- upvalues: u12 (val), a1 (val), getRouteKeyIsInNavigationState (upval)
        local v1 = u12(a1_2)
        local v2 = a1(a1_2)
        local v3 = false

        if v1 ~= nil then
            v3 = false

            if v2 ~= nil then
                v3 = getRouteKeyIsInNavigationState(v1, v2)
            end
        end

        return v3
    end)
    local u30 = Signals.createComputed(function(a1_2)
        -- Line: 51
        -- upvalues: u12 (val), a1 (val), OnScreenStore (upval), routeIdentity (upval)
        local u3 = u12(a1_2)
        local v1 = a1(a1_2)

        if u3 ~= nil and v1 ~= nil then
            local v2 = OnScreenStore.getRouteOnScreen(a1_2, u3)

            if v2 ~= nil then
                return v2.isOnScreen == true
            end

            return routeIdentity.findOnFocusedPath(
                v1,
                function(a1) -- Line: 65; upvalues: u3 (val)
                    return a1.key == u3
                end
            )
                ~= nil
        end

        return false
    end)
    local u34, u35 = Signals.createSignal(false)
    local u39 = Signals.createComputed(function(a1) -- Line: 73; upvalues: u34 (val), u26 (val)
        return u34(a1) and not u26(a1)
    end)
    local u40 = {}
    local u41 = false

    local function destroy() -- Line: 79; upvalues: u41 (ref), u40 (val), a3 (val)
        if u41 then
            return
        end

        u41 = true

        for i, j in u40 do
            j()
        end

        if a3 ~= nil then
            a3()
        end
    end

    local u45 = {key = v1}

    function u45.isOpen(a1) -- Line: 94; upvalues: u41 (ref), u26 (val)
        return not u41 and u26(a1)
    end

    function u45.isFocused(a1) -- Line: 97; upvalues: u41 (ref), u30 (val)
        return not u41 and u30(a1)
    end

    function u45.onClosed(a1)
        -- Line: 100
        -- upvalues: u39 (val), u41 (ref), Signals (upval), u40 (val)
        -- types: a1: function
        if u39(false) then
            a1()
            return function() -- Line: 103
            end
        end

        if u41 then
            return function() -- Line: 106
            end
        end

        local u9 = nil
        u9 = Signals.createEffect(function(a1_2) -- Line: 109; upvalues: u39 (upval), a1 (val), u9 (ref)
            if u39(a1_2) then
                a1()

                task.defer(function() -- Line: 112; upvalues: u9 (upval)
                    u9()
                end)
            end
        end)

        table.insert(u40, u9)

        return u9
    end

    function u45.onFocusChanged(a1)
        -- Line: 120
        -- upvalues: u41 (ref), u30 (val), Signals (upval), u40 (val)
        -- types: a1: function
        if u41 then
            return function() -- Line: 122
            end
        end

        local u5 = u30(false)
        local v1 = Signals.createEffect(function(a1_2) -- Line: 125; upvalues: u30 (upval), u5 (ref), a1 (val)
            local v1 = u30(a1_2)

            if v1 ~= u5 then
                u5 = v1
                a1(v1)
            end
        end)

        table.insert(u40, v1)

        return v1
    end

    u45.destroy = destroy

    if u19 ~= nil then
        local u52 = nil
        u52 = (Signals.createEffect(function(a1_2)
            -- Line: 144
            -- upvalues: u12 (val), routeIdentity (upval), a1 (val), u19 (val), u13 (val), u45 (val), u52 (ref)
            if u12(false) ~= nil then
                return
            end

            local v1 = routeIdentity.findOnFocusedPath(a1(a1_2), u19)

            if v1 ~= nil then
                u13(v1.key)

                u45.key = v1.key
                task.defer(function() -- Line: 152; upvalues: u52 (upval)
                    u52()
                end)
            end
        end))

        table.insert(u40, u52)
    end

    table.insert(
        u40,
        (Signals.createEffect(function(a1) -- Line: 162; upvalues: u26 (val), u35 (val)
            if u26(a1) then
                u35(true)
            end
        end))
    )

    table.insert(
        u40,
        (Signals.createEffect(function(a1) -- Line: 170; upvalues: u39 (val), destroy (val)
            if u39(a1) then
                task.defer(destroy)
            end
        end))
    )

    return u45
end

return {
    new = createNavigationHandle,
    fromRoduxStore = function(a1, a2) -- Line: 183; upvalues: Signals (val), createNavigationHandle (val)
        local function read() -- Line: 184; upvalues: a1 (val)
            local Navigation = a1:getState().Navigation

            if Navigation then
                return Navigation.roactNavigationState
            end

            return nil
        end

        local createSignal = Signals.createSignal
        local Navigation = a1:getState().Navigation
        local v1, u14 = createSignal(if not Navigation then nil else Navigation.roactNavigationState)
        local u22 = if a1.changed == nil then
            nil
        else
            a1.changed:connect(function() -- Line: 192; upvalues: u14 (val), a1 (val)
                local Navigation = a1:getState().Navigation
                u14(if not Navigation then nil else Navigation.roactNavigationState)
            end)

        return (createNavigationHandle(
            v1,
            a2,
            function() -- Line: 196; upvalues: u22 (val)
                if u22 ~= nil then
                    u22:disconnect()
                end
            end
        ))
    end,
}