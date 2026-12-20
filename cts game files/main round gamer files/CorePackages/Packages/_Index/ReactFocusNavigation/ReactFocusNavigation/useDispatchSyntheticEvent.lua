-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useDispatchSyntheticEvent
-- Decompile time: 1.10 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.FocusNavigation)

local FocusNavigationContext = require(script.Parent.FocusNavigationContext)

return function() -- Line: 16; upvalues: React (val), FocusNavigationContext (val)
    local u3 = React.useContext(FocusNavigationContext)
    return (React.useCallback(
        function(a1, a2, a3) -- Line: 20; upvalues: u3 (val); types: a1: string, a2: userdata
            if u3 then
                assert(a2:IsA("GuiObject"), "Synthetic events must be dispatched on GuiObjects")
                return u3:dispatchSyntheticEvent(a1, a2, a3)
            end

            if _G.__DEV__ then
                warn("useDispatchSyntheticEvent: No FocusNavigationService available in context")
            end

            return false
        end,
        {u3}
    ))
end