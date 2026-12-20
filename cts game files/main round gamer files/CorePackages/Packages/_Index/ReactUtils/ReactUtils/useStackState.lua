-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useStackState
-- Decompile time: 1.74 ms

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local Parent = ReactUtils.Parent
local React = require(Parent.React)
local LUAU_ANALYZE_ERROR = require(ReactUtils.LUAU_ANALYZE_ERROR)

return function(a1) -- Line: 9; upvalues: React (val), LUAU_ANALYZE_ERROR (val); types: a1: table?
    local u7 = React.useRef(
        a1 or {}
    )
    assert(u7.current ~= nil, LUAU_ANALYZE_ERROR)

    local v1, u21 = React.useState(#u7.current)

    return {
        push = React.useCallback(
            function(a1) -- Line: 21; upvalues: u7 (val), u21 (val); types: a1: userdata
                table.insert(u7.current, a1)
                u21(#u7.current)
            end,
            {}
        ),
        pop = React.useCallback(
            function() -- Line: 26; upvalues: u7 (val), u21 (val)
                local v1 = table.remove(u7.current)
                u21(#u7.current)

                return v1
            end,
            {}
        ),
        getTop = React.useCallback(
            function() -- Line: 32; upvalues: u7 (val)
                return u7.current[#u7.current]
            end,
            {}
        ),
        clear = React.useCallback(
            function() -- Line: 36; upvalues: u7 (val), u21 (val)
                table.clear(u7.current)
                u21(0)
            end,
            {}
        ),
        size = v1,
    }
end