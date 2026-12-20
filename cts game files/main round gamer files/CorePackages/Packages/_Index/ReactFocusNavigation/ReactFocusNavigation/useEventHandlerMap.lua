-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useEventHandlerMap
-- Decompile time: 1.47 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.FocusNavigation)

local FocusNavigationContext = require(script.Parent.FocusNavigationContext)
local useComposedRef = require(script.Parent.useComposedRef)
local useEventLifecycleRef = require(script.Parent.useEventLifecycleRef)

return function(a1, a2)
    -- Line: 12
    -- upvalues: React (val), FocusNavigationContext (val), useEventLifecycleRef (val), useComposedRef (val)
    local u5 = React.useContext(FocusNavigationContext)
    return useComposedRef(
        useEventLifecycleRef(
            React.useCallback(
                function(a1_2) -- Line: 15; upvalues: u5 (val), a1 (val); types: a1_2: userdata
                    if u5 then
                        assert(a1_2:IsA("GuiObject"), "Event handler maps can only be applied to GuiObjects")
                        u5:registerEventHandlers(a1_2, a1)
                    end
                end,
                {u5, a1}
            ),
            (React.useCallback(
                function(a1_2) -- Line: 22; upvalues: u5 (val), a1 (val); types: a1_2: userdata
                    if u5 then
                        assert(a1_2:IsA("GuiObject"), "Event handler maps can only be applied to GuiObjects")
                        u5:deregisterEventHandlers(a1_2, a1)
                    end
                end,
                {u5, a1}
            ))
        ),
        a2
    )
end