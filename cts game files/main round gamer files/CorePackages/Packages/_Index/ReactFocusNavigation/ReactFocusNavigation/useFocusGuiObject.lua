-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useFocusGuiObject
-- Decompile time: 0.93 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local mockableWarn = (require(Parent.FocusNavigationUtils)).mockableWarn
local FocusNavigationContext = require(script.Parent.FocusNavigationContext)

return function() -- Line: 10; upvalues: React (val), FocusNavigationContext (val), mockableWarn (val)
    local u3 = React.useContext(FocusNavigationContext)
    return React.useCallback(
        function(a1, a2) -- Line: 13; upvalues: u3 (val), mockableWarn (upval); types: a1: userdata?, a2: boolean?
            if u3 then
                u3:focusGuiObject(a1, not not a2)
                return
            end

            if _G.__DEV__ then
                mockableWarn("Could not capture focus with no FocusNavigationService.\n\nIntroduce a ReactFocusNavigation.FocusNavigationProvider above this component in the tree and provide it with a value returned from FocusNavigationService.new(...)")
            end
        end,
        {u3}
    )
end