-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useAsync
-- Decompile time: 1.47 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 17; upvalues: React (val); types: a1: function, a2: table
    local v1, u6 = React.useState({status = "loading"})
    React.useEffect(
        function() -- Line: 22; upvalues: u6 (val), a1 (val)
            u6({status = "loading"})

            local u5 = task.spawn(function() -- Line: 27; upvalues: u6 (upval), a1 (upval)
                xpcall(
                    function() -- Line: 28; upvalues: u6 (upval), a1 (upval)
                        u6({status = "ok", value = a1()})
                    end,
                    function(a1) -- Line: 33; upvalues: u6 (upval)
                        u6({status = "error", problem = a1})
                    end
                )
            end)

            return function() -- Line: 41; upvalues: u5 (val)
                task.cancel(u5)
            end
        end,
        a2
    )

    return v1
end