-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useFocusedGuiObject
-- Decompile time: 2.68 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local FocusNavigationContext = require(script.Parent.FocusNavigationContext)

return function() -- Line: 11; upvalues: React (val), FocusNavigationContext (val)
    local u3 = React.useContext(FocusNavigationContext)
    local u8 = if not u3 then nil else u3.focusedGuiObject:getValue()
    local u13, u14 = React.useState(u8)
    local v1 = {u3}

    React.useEffect(
        function() -- Line: 16; upvalues: u13 (val), u8 (val), u14 (val), u3 (val)
            if u13 ~= u8 then
                u14(u8)
            end

            if not u3 then
                return nil
            end

            local u11 = u3.focusedGuiObject:subscribe(u14)

            return function() -- Line: 25; upvalues: u11 (val)
                u11:unsubscribe()
            end
        end,
        v1
    )

    return u13
end