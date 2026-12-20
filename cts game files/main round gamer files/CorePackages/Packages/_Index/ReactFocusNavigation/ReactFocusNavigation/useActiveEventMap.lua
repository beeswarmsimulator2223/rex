-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useActiveEventMap
-- Decompile time: 1.33 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.FocusNavigation)

local FocusNavigationContext = require(script.Parent.FocusNavigationContext)

return function() -- Line: 13; upvalues: React (val), FocusNavigationContext (val)
    local u3 = React.useContext(FocusNavigationContext)
    local u8 = if not u3 then {} else u3.activeEventMap:getValue()
    local u13, u14 = React.useState(u8)
    local v1 = {u3}

    React.useEffect(
        function() -- Line: 18; upvalues: u13 (val), u8 (val), u14 (val), u3 (val)
            if u13 ~= u8 then
                u14(u8)
            end

            if not u3 then
                return nil
            end

            local u11 = u3.activeEventMap:subscribe(u14)

            return function() -- Line: 27; upvalues: u11 (val)
                u11:unsubscribe()
            end
        end,
        v1
    )

    return u13
end