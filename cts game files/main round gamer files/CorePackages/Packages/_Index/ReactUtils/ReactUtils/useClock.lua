-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useClock
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function() -- Line: 7; upvalues: React (val)
    local u3, u4 = React.useBinding(0)
    React.useEffect(
        function() -- Line: 10; upvalues: u4 (val), u3 (val)
            local u2 = task.spawn(function() -- Line: 11; upvalues: u4 (upval), u3 (upval)
                local v1

                while true do
                    v1 = task.wait()
                    u4(u3:getValue() + v1)
                end
            end)
            return function() -- Line: 18; upvalues: u2 (val)
                task.cancel(u2)
            end
        end,
        {}
    )

    return u3
end