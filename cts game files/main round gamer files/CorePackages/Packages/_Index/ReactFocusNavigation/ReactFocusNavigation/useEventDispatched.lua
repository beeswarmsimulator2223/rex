-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useEventDispatched
-- Decompile time: 1.18 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.FocusNavigation)

local FocusNavigationContext = require(script.Parent.FocusNavigationContext)

return function(a1) -- Line: 12; upvalues: React (val), FocusNavigationContext (val); types: a1: function
    local u4 = React.useContext(FocusNavigationContext)
    local u8 = React.useRef(a1)
    u8.current = a1
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 17; upvalues: u4 (val), u8 (val)
            if not u4 then
                return nil
            end

            local u6 = u4.eventDispatched:subscribe(function(a1) -- Line: 19; upvalues: u8 (upval)
                if a1 then
                    u8.current(a1)
                end
            end)

            return function() -- Line: 25; upvalues: u6 (val)
                u6:unsubscribe()
            end
        end,
        v1
    )
end