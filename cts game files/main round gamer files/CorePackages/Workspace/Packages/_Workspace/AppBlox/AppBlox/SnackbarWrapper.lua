-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.SnackbarWrapper
-- Decompile time: 4.74 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useDeviceInsets = require(Parent.Responsive).useDeviceInsets
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local FFlagFixOverlayTopInsetForDeviceSafeInsets = require(Parent.SharedFlags).FFlagFixOverlayTopInsetForDeviceSafeInsets
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local useScaledValue = Foundation.Hooks.useScaledValue
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: React (val), FFlagTrustedFriendStarEnabled (val), useSelector (val)
    -- upvalues: FFlagFixOverlayTopInsetForDeviceSafeInsets (val), useDeviceInsets (val)
    -- upvalues: shouldUseDeviceSafeInsets (val), useScaledValue (val), Snackbar_DEPRECATED (val)
    -- types: a1: table
    local v1
    local useEffect = React.useEffect
    local v2 = {a1.closeSnackbar, a1.autoDismissDelaySeconds}

    useEffect(
        function() -- Line: 47; upvalues: a1 (val)
            local u9 = nil

            if a1.autoDismissDelaySeconds then
                u9 = task.delay(a1.autoDismissDelaySeconds, a1.closeSnackbar)
            end

            return function() -- Line: 54; upvalues: u9 (ref)
                if u9 then
                    task.cancel(u9)

                    u9 = nil
                end
            end
        end,
        v2
    )

    local dismissSwipeDirection = if not FFlagTrustedFriendStarEnabled then
        nil
    else
        a1.dismissSwipeDirection
    local useCallback = React.useCallback
    local v3 = {a1.closeSnackbar, dismissSwipeDirection}
    local v4 = useCallback(
        function(a1_2, a2) -- Line: 63; upvalues: dismissSwipeDirection (val), a1 (val)
            if a2 == (dismissSwipeDirection or Enum.SwipeDirection.Up) then
                a1.closeSnackbar()
            end
        end,
        v3
    )
    v2 = if not a1.buttonText or not a1.onButtonActivated then
        nil
    else
        {text = a1.buttonText, onActivated = a1.onButtonActivated}
    v3 = useSelector(function(a1) -- Line: 75
        return a1.GlobalGuiInset or {left = 0, top = 0, right = 0, bottom = 0}
    end)
    local v5 = useSelector(function(a1) -- Line: 84
        return a1.TopBar.statusBarHeight
    end)
    local top = 0

    if FFlagFixOverlayTopInsetForDeviceSafeInsets then
        v1 = useDeviceInsets()
        top = if not shouldUseDeviceSafeInsets then 0 else v1.top
    end

    v1 = useScaledValue(20)
    local Position = a1.Position or UDim2.new(0.5, 0, 0, v1 + v3.top + v5 + top)
    local createElement = React.createElement
    local v6 = {}
    local AnchorPoint = a1.AnchorPoint or Vector2.new(0.5, 0)
    v6.AnchorPoint = AnchorPoint
    v6.Position = Position
    v6.AutomaticSize = Enum.AutomaticSize.XY
    v6.BackgroundTransparency = 1
    v6.Selectable = false
    v6.Active = true
    v6[React.Event.TouchSwipe] = v4

    return createElement(
        "Frame",
        v6,
        {
            React.createElement(
                Snackbar_DEPRECATED,
                {
                    title = a1.titleText,
                    icon = a1.icon,
                    action = v2,
                    onClose = if not a1.hideCloseAffordance then a1.closeSnackbar else nil,
                }
            ),
        }
    )
end)