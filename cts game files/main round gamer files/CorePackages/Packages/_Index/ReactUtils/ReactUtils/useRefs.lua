-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useRefs
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 14; upvalues: React (val); types: a1: number
    local u5 = React.useRef({})
    local v1 = React.useRef(a1)

    if #u5.current < a1 then
        local v2
        local v3 = a1 - #u5.current

        for j = 1, v3 do
            v2 = React.createRef()
            v2.current = a2

            table.insert(u5.current, v2)
        end
    elseif a1 < v1.current then
        local v4 = a1 + 1
        local current_2 = v1.current

        for i = v4, current_2 do
            u5.current[i].current = a2
        end
    end

    v1.current = a1

    return (React.useMemo(
        function() -- Line: 33; upvalues: u5 (val), a1 (val)
            return table.move(
                u5.current,
                1,
                a1,
                1,
                {}
            )
        end,
        {a1}
    ))
end