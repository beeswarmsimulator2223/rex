-- Script path: game:GetService("CorePackages").Packages._Index.SignalsReact.SignalsReact.useSignalState
-- Decompile time: 1.64 ms

local result
local Parent = script.Parent.Parent
local React = require(Parent.React)
local createEffect = require(Parent.Signals).createEffect
_, result = xpcall(
    function() -- Line: 8
        return game:DefineFastFlag("SignalsReactUseMutableSource", false)
    end,
    function() -- Line: 10
        return true
    end
)

local function getSignalVersion(a1) -- Line: 14
    local function dummyObserver() -- Line: 15; upvalues: a1 (val)
        return a1
    end

    local u2 = nil

    a1(function(a1) -- Line: 25; upvalues: u2 (ref), dummyObserver (val); types: a1: function
        u2 = a1
        return dummyObserver
    end)

    u2(dummyObserver, true)

    return (u2())
end

local function getSignalSnapshot(a1) -- Line: 37
    return a1(false)
end

local function subscribeToSignal(a1, a2) -- Line: 41; upvalues: createEffect (val); types: a2: function
    return createEffect(function(a1_2) -- Line: 42; upvalues: a2 (val), a1 (val)
        a2(a1(a1_2))
    end)
end

if result then
    return function(a1)
        -- Line: 47
        -- upvalues: React (val), getSignalVersion (val), getSignalSnapshot (val), subscribeToSignal (val)
        return React.useMutableSource(
            React.useMemo(
                function() -- Line: 48; upvalues: React (upval), a1 (val), getSignalVersion (upval)
                    return React.createMutableSource(a1, getSignalVersion)
                end,
                {a1}
            ),
            getSignalSnapshot,
            subscribeToSignal
        )
    end
end

return function(a1) -- Line: 55; upvalues: React (val), createEffect (val)
    local v1, u5 = React.useState(function() -- Line: 56; upvalues: a1 (val)
        return a1(false)
    end)
    local v2 = {a1}

    React.useLayoutEffect(
        function() -- Line: 60; upvalues: u5 (val), a1 (val), createEffect (upval)
            u5(a1(false))
            return createEffect(function(a1_2) -- Line: 62; upvalues: u5 (upval), a1 (upval)
                u5(a1(a1_2))
            end)
        end,
        v2
    )

    return v1
end