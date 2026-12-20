-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar
-- Decompile time: 2.64 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Responsive = require(Parent.Responsive)
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED

return function(a1)
    -- Line: 23
    -- upvalues: Foundation (val), Responsive (val), React (val), ReactRoblox (val), Snackbar_DEPRECATED (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useOverlay()
    local v2 = Foundation.Hooks.useTokens()
    local v3 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local useEffect = React.useEffect
    local v4 = {a1.autoDismissSeconds, a1.onClose}

    useEffect(
        function() -- Line: 30; upvalues: a1 (val)
            local u5 = task.delay(a1.autoDismissSeconds, a1.onClose)
            return function() -- Line: 32; upvalues: u5 (val)
                task.cancel(u5)
            end
        end,
        v4
    )

    if v1 == nil then
        return nil
    end

    return ReactRoblox.createPortal(
        React.createElement(
            Snackbar_DEPRECATED,
            {
                ZIndex = 999,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, -v2.Padding.XLarge),
                title = a1.title,
                action = a1.action,
                onClose = if not v3 then a1.onClose else nil,
                testId = a1.testId,
            }
        ),
        v1
    )
end