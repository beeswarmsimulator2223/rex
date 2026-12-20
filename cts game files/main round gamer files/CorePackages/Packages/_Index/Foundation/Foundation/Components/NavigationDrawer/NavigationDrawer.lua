-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationDrawer.NavigationDrawer
-- Decompile time: 2.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local InternalDrawer = require(Foundation.Components.InternalDrawer)
local InternalDrawerBackdrop = require(Foundation.Enums.InternalDrawerBackdrop)
local InternalDrawerLayout = require(Foundation.Enums.InternalDrawerLayout)
local InternalDrawerShadow = require(Foundation.Enums.InternalDrawerShadow)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)

require(Foundation.Components.InternalDrawer.Types)
require(Foundation.Enums.OnCloseCallbackReason)

local SwipeBehavior = require(Foundation.Enums.SwipeBehavior)
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local useHardwareInsets = require(Foundation.Components.Sheet.useHardwareInsets)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local withDefaults = require(Foundation.Utility.withDefaults)
local u69 = {}
local u70 = {}
local u71 = {testId = "--foundation-navigation-drawer", width = 320}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 58
        -- upvalues: withDefaults (val), u71 (val), useElevation (val), ElevationLayer (val), useOverlay (val)
        -- upvalues: useHardwareInsets (val), useScaledValue (val), SwipeBehavior (val), React (val)
        -- upvalues: InternalDrawer (val), InternalDrawerSide (val), InternalDrawerBackdrop (val)
        -- upvalues: InternalDrawerLayout (val), InternalDrawerShadow (val), u69 (val), u70 (val)
        -- types: a1: table
        local v1 = withDefaults(a1, u71)
        local v2 = useElevation(
            ElevationLayer.Drawer,
            {stackAboveOwner = false}
        )
        local v3 = useHardwareInsets((useOverlay()))
        local v4 = useScaledValue(v1.width)
        local v5 = true

        if v1.swipe ~= SwipeBehavior.Open then
            v5 = v1.swipe == SwipeBehavior.OpenAndDismiss
        end

        local v6 = true

        if v1.swipe ~= SwipeBehavior.Dismiss then
            v6 = v1.swipe == SwipeBehavior.OpenAndDismiss
        end

        return React.createElement(
            InternalDrawer,
            {
                backgroundColor = "bg-surface-100",
                elevation = v2,
                isOpen = v1.isOpen,
                onRequestClose = v1.onClose,
                onOpenComplete = v1.onOpenComplete,
                onCloseComplete = v1.onCloseComplete,
                side = InternalDrawerSide.Start,
                width = v4,
                outerBleed = v3.left,
                backdrop = InternalDrawerBackdrop.Dismissible,
                layout = InternalDrawerLayout.FullBleed,
                shadow = InternalDrawerShadow.Overlay300,
                header = v1.header,
                footer = v1.footer,
                swipeToDismiss = if not v6 then nil else u69,
                swipeToOpen = if not v5 then nil else u70,
                onRequestOpen = v1.onOpen,
                testId = v1.testId,
                ref = a2,
            },
            v1.children
        )
    end)
)