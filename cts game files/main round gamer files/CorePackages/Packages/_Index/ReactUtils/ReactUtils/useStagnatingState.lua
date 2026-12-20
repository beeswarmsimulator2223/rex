-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useStagnatingState
-- Decompile time: 2.47 ms

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local React = require(ReactUtils.Parent.React)

local function shallowEqual(a1, a2) -- Line: 22
    if a1 == a2 then
        return true
    end

    if (typeof(a1)) ~= typeof(a2) then
        return false
    end

    if typeof(a1) ~= "table" then
        return a1 == a2
    end

    assert(typeof(a2) == "table", "Luau")

    if #a1 ~= #a2 then
        return false
    end

    for i in a1 do
        if a1[i] ~= a2[i] then
            return false
        end
    end

    for j in a2 do
        if a1[j] ~= a2[j] then
            return false
        end
    end

    return true
end

return function(a1, a2) -- Line: 57; upvalues: React (val), shallowEqual (val); types: a2: table
    local v1 = React.useRef(a2)
    local u9 = React.useRef(0)

    if not shallowEqual(v1.current, a2) then
        v1.current = a2
        u9.current = u9.current + 1
    end

    local v2, u23 = React.useState({tick = u9.current, value = a1})
    local v3 = {a1}
    local v4 = React.useCallback(
        function(a1_2) -- Line: 71; upvalues: u23 (val), u9 (val), a1 (val)
            if typeof(a1_2) == "function" then
                u23(function(a1_3) -- Line: 73; upvalues: u9 (upval), a1 (upval), a1_2 (val)
                    local value = if a1_3.tick ~= u9.current then a1 else a1_3.value
                    return {tick = u9.current, value = a1_2(value)}
                end)
                return
            end

            u23({tick = u9.current, value = a1_2})
        end,
        v3
    )
    local value = if v2.tick ~= u9.current then a1 else v2.value

    return value, v4
end