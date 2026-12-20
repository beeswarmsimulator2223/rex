-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useEventLifecycleRef
-- Decompile time: 0.70 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)

return function(a1, a2) -- Line: 8; upvalues: React (val); types: a1: function, a2: function?
    local u5 = React.useRef(nil)
    return (React.useCallback(
        function(a1_2) -- Line: 10; upvalues: u5 (val), a2 (val), a1 (val); types: a1_2: userdata?
            if u5.current and a2 then
                a2(u5.current)
            end

            if a1_2 then
                a1(a1_2)
            end

            u5.current = a1_2
        end,
        {a1, a2}
    ))
end