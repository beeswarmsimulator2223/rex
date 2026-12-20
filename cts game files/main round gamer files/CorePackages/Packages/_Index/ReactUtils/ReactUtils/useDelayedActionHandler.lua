-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useDelayedActionHandler
-- Decompile time: 2.08 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1, a2, a3) -- Line: 6; upvalues: React (val); types: a1: number, a2: number?, a3: function
    local u6 = React.useRef(nil)
    local u10 = React.useRef(0)
    local v1 = {u6}

    React.useEffect(
        function() -- Line: 38; upvalues: u6 (val)
            return function() -- Line: 39; upvalues: u6 (upval)
                local current = u6.current

                if current ~= nil then
                    task.cancel(current)
                end
            end
        end,
        v1
    )

    return function() -- Line: 15; upvalues: a2 (val), u10 (val), u6 (val), a1 (val), a3 (val)
        local v1 = os.clock()

        if a2 ~= nil and u10.current ~= nil and v1 - u10.current < a2 then
            return
        end

        u10.current = v1
        local current = u6.current

        if current ~= nil then
            task.cancel(current)
        end

        u6.current = task.delay(
            a1,
            function() -- Line: 33; upvalues: a3 (upval)
                a3()
            end
        )
    end
end