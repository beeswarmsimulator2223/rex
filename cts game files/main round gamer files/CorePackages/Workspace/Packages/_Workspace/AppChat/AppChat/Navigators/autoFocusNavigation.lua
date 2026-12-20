-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.autoFocusNavigation
-- Decompile time: 3.38 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), FocusNavigationUtils (val), ReactFocusNavigation (val)
    -- types: a2: number?
    return function(a1_2)
        -- Line: 10
        -- upvalues: React (upval), FocusNavigationUtils (upval), ReactFocusNavigation (upval), a1 (val)
        local u4 = React.useRef(nil)
        local u5 = {}
        local u10 = FocusNavigationUtils.useAutoFocus(u5, 0.1)
        local u15 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
        local v1 = {u10}

        React.useEffect(
            function() -- Line: 15; upvalues: u5 (val), u4 (val), u15 (val), u10 (val)
                u5[1] = u4.current
                local u13 = nil

                if u15 and u15.focusedGuiObject:getValue() ~= nil and u10 then
                    u13 = u10()
                end

                return function() -- Line: 21; upvalues: u13 (ref)
                    if u13 then
                        u13.cancel()
                    end
                end
            end,
            v1
        )

        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Selectable = false,
                Size = UDim2.new(1, 0, 1, 0),
                ref = u4,
            },
            {content = React.createElement(a1, a1_2)}
        )
    end
end