-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useDebounce
-- Decompile time: 1.14 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 7; upvalues: React (val); types: a2: number?
    local v1, u6 = React.useState(a1)
    local v2 = {a1, a2}

    React.useLayoutEffect(
        function() -- Line: 10; upvalues: u6 (val), a1 (val), a2 (val)
            if a2 ~= nil and a2 ~= 0 then
                local u6_2 = task.delay(
                    a2,
                    function() -- Line: 11; upvalues: u6 (upval), a1 (upval)
                        u6(a1)
                    end
                )
                return function() -- Line: 22; upvalues: u6_2 (val)
                    task.cancel(u6_2)
                end
            end

            u6(a1)
        end,
        v2
    )

    return v1
end