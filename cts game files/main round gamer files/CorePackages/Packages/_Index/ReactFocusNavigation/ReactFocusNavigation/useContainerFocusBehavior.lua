-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.useContainerFocusBehavior
-- Decompile time: 1.94 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

require(Parent.FocusNavigation)

local FocusNavigationContext = require(script.Parent.FocusNavigationContext)
local useComposedRef = require(script.Parent.useComposedRef)
local useEventLifecycleRef = require(script.Parent.useEventLifecycleRef)

return function(a1, a2)
    -- Line: 13
    -- upvalues: React (val), FocusNavigationContext (val), useEventLifecycleRef (val), useComposedRef (val)
    local u5 = React.useContext(FocusNavigationContext)
    return useComposedRef(
        useEventLifecycleRef(
            React.useCallback(
                function(a1_2) -- Line: 16; upvalues: u5 (val), a1 (val); types: a1_2: userdata
                    if u5 then
                        assert(a1_2:IsA("GuiObject"), "FocusBehaviors can only be applied to GuiObjects")
                        u5:registerFocusBehavior(a1_2, a1)
                    end
                end,
                {u5, a1}
            ),
            (React.useCallback(
                function(a1_2) -- Line: 23; upvalues: u5 (val), a1 (val); types: a1_2: userdata
                    if u5 then
                        assert(a1_2:IsA("GuiObject"), "FocusBehaviors can only be applied to GuiObjects")
                        u5:deregisterFocusBehavior(a1_2, a1)
                    end
                end,
                {u5, a1}
            ))
        ),
        a2
    )
end