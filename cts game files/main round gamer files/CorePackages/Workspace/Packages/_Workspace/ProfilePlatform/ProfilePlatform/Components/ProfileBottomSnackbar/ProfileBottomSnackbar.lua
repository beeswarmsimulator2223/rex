-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileBottomSnackbar.ProfileBottomSnackbar
-- Decompile time: 2.56 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SnackbarWrapper = AppBlox.SnackbarWrapper
local View = Foundation.View
local useOverlay = Foundation.Hooks.useOverlay
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: useOverlay (val), useTokens (val), React (val), ReactRoblox (val), View (val), SnackbarWrapper (val)
    -- types: a1: table
    local v1 = useOverlay()
    local v2 = useTokens()
    local onClose = a1.onClose
    local useCallback = React.useCallback
    local v3 = {onClose, a1.shownAt}
    local v4 = useCallback(
        function() -- Line: 34; upvalues: onClose (val)
            onClose()
        end,
        v3
    )

    if v1 == nil then
        return nil
    end

    return ReactRoblox.createPortal(
        React.createElement(
            View,
            {tag = "size-full", ZIndex = 999},
            {
                Snackbar = React.createElement(
                    SnackbarWrapper,
                    {
                        autoDismissDelaySeconds = 3,
                        hideCloseAffordance = true,
                        titleText = a1.titleText,
                        closeSnackbar = v4,
                        Position = UDim2.new(0.5, 0, 1, -v2.Padding.Large),
                        AnchorPoint = Vector2.new(0.5, 1),
                        dismissSwipeDirection = Enum.SwipeDirection.Down,
                    }
                ),
            }
        ),
        v1
    )
end)