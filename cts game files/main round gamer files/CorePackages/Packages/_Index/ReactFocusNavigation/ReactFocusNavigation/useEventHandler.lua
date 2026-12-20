-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useEventHandler
-- Decompile time: 1.76 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.FocusNavigation)

local FocusNavigationContext = require(script.Parent.FocusNavigationContext)
local useComposedRef = require(script.Parent.useComposedRef)
local useEventLifecycleRef = require(script.Parent.useEventLifecycleRef)

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: React (val), FocusNavigationContext (val), useEventLifecycleRef (val), useComposedRef (val)
    -- types: a1: string
    local u7 = React.useContext(FocusNavigationContext)
    return useComposedRef(
        useEventLifecycleRef(
            React.useCallback(
                function(a1_2) -- Line: 17; upvalues: u7 (val), a1 (val), a2 (val), a3 (val); types: a1_2: userdata
                    if u7 then
                        assert(a1_2:IsA("GuiObject"), "Event handlers can only be applied to GuiObjects")
                        u7:registerEventHandler(a1_2, a1, a2, a3)
                    end
                end,
                {u7, a1, a2, a3}
            ),
            (React.useCallback(
                function(a1_2) -- Line: 24; upvalues: u7 (val), a1 (val), a2 (val), a3 (val); types: a1_2: userdata
                    if u7 then
                        assert(a1_2:IsA("GuiObject"), "Event handlers can only be applied to GuiObjects")
                        u7:deregisterEventHandler(a1_2, a1, a2, a3)
                    end
                end,
                {u7, a1, a2, a3}
            ))
        ),
        a4
    )
end