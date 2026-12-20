-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useComposedRef
-- Decompile time: 1.72 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)

local function forwardRefValue(a1, a2) -- Line: 8; types: a2: userdata?
    if type(a1) == "function" then
        a1(a2)
        return
    end

    if type(a1) == "table" then
        a1.current = a2
    end
end

return function(a1, a2) -- Line: 21; upvalues: React (val)
    return (React.useCallback(
        function(a1_2) -- Line: 22; upvalues: a1 (val), a2 (val)
            if type(a1) == "function" then
                a1(a1_2)
            elseif type(a1) == "table" then
                a1.current = a1_2
            end

            if type(a2) == "function" then
                a2(a1_2)
                return
            end

            if type(a2) == "table" then
                a2.current = a1_2
            end
        end,
        {a1, a2}
    ))
end