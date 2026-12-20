-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.RoactRodux.useSelector
-- Decompile time: 8.73 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useStore = require(script.Parent.useStore)

local function u20(a1, a2) -- Line: 52
    return a1 == a2
end

function useSelectorWithStore(a1, a2, a3) -- Line: 56; upvalues: React (val); types: a1: function, a2: function
    local u8
    _, u8 = React.useReducer(
        function(a1) -- Line: 61; types: a1: number
            return a1 + 1
        end,
        0
    )
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(nil)
    local u24 = React.useRef(nil)
    local u27 = a3:getState()
    local u28 = nil
    local success, err = pcall(function()
        -- Line: 73
        -- upvalues: a1 (val), u16 (val), u27 (val), u20 (val), u12 (val), u24 (val), a2 (val), u28 (ref)
        if a1 == u16.current and u27 == u20.current and not u12.current then
            u28 = u24.current
            return
        end

        local v1 = a1(u27)

        if u24.current ~= nil and a2(v1, u24.current) then
            u28 = u24.current
            return
        end

        u28 = v1
    end)

    if not success then
        if u12.current then
            err = string.format("%s\nThe error may be correlated with this previous error:\n%s\n\n", tostring(err), (tostring(u12.current)))
        end

        error(err)
    end

    React.useLayoutEffect(function()
        -- Line: 103
        -- upvalues: u16 (val), a1 (val), u20 (val), u27 (val), u24 (val), u28 (ref), u12 (val)
        u16.current = a1
        u20.current = u27
        u24.current = u28
        u12.current = nil
    end)

    local v1 = {a3}
    React.useLayoutEffect(
        function() -- Line: 110; upvalues: u20 (val), u16 (val), a2 (val), u24 (val), u12 (val), u8 (val), a3 (val)
            local u6 = a3.changed:connect(function(a1)
                -- Line: 111
                -- upvalues: u20 (upval), u16 (upval), a2 (upval), u24 (upval), u12 (upval), u8 (upval)
                local success, err = pcall(function()
                    -- Line: 112
                    -- upvalues: a1 (val), u20 (upval), u16 (upval), a2 (upval), u24 (upval)
                    if a1 == u20.current then
                        return false
                    end

                    assert(u16.current, "latestSelector")

                    local v1 = u16.current(a1)

                    if a2(v1, u24.current) then
                        return false
                    end

                    u24.current = v1
                    u20.current = a1

                    return true
                end)

                if not success then
                    err = err or "Error"
                    u12.current = err
                end

                if err then
                    u8(nil)
                end
            end)
            local u10 = a3:getState()
            local success, err = pcall(function()
                -- Line: 112
                -- upvalues: u10 (val), u20 (upval), u16 (upval), a2 (upval), u24 (upval)
                if u10 == u20.current then
                    return false
                end

                assert(u16.current, "latestSelector")

                local v1 = u16.current(u10)

                if a2(v1, u24.current) then
                    return false
                end

                u24.current = v1
                u20.current = u10

                return true
            end)

            if not success then
                err = err or "Error"
                u12.current = err
            end

            if err then
                u8(nil)
            end

            return function() -- Line: 146; upvalues: u6 (val)
                u6:disconnect()
            end
        end,
        v1
    )

    return u28
end

function useSelector(a1, a2)
    -- Line: 154
    -- upvalues: ArgCheck (val), Dash (val), u20 (val), useStore (val)
    -- types: a1: function, a2: function?
    ArgCheck.isNotNil(a1, "selector")
    ArgCheck.assert(Dash.isCallable(a1), "useSelector expects 'selector' to be callable")
    ArgCheck.isTypeOrNil(a2, "function", "equalityFn")

    return (useSelectorWithStore(a1, a2 or u20, (useStore())))
end

return useSelector