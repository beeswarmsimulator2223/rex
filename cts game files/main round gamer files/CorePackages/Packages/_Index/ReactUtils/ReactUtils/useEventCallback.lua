-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useEventCallback
-- Decompile time: 0.57 ms

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local React = require(ReactUtils.Parent.React)
local useRefToState = require(ReactUtils.useRefToState)

return function(a1) -- Line: 10; upvalues: useRefToState (val), React (val); types: a1: function
    local u3 = useRefToState(a1)
    return React.useCallback(
        function(...) -- Line: 12; upvalues: u3 (val)
            return u3.current(...)
        end,
        {}
    )
end