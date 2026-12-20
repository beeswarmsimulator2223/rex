-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useForwardRef
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 29; upvalues: React (val); types: a2: function
    local u5 = React.useRef(nil)
    local u9 = React.useRef(nil)
    local v1 = {a2}
    local v2 = React.useCallback(
        function(a1) -- Line: 33; upvalues: u9 (val), u5 (val), a2 (val); types: a1: userdata?
            if u9.current then
                u9.current()

                u9.current = nil
            end

            if a1 then
                u5.current = a1
                u9.current = a2(a1)
            end
        end,
        v1
    )

    React.useImperativeHandle(
        a1,
        function() -- Line: 44; upvalues: u5 (val)
            return u5.current
        end
    )

    return v2
end