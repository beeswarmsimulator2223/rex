-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalFloatingElement.InternalFloatingElement
-- Decompile time: 8.41 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local usePrevious = (require(Parent.ReactUtils)).usePrevious
local Constants = require(Foundation.Constants)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(Foundation.Enums.ElevationLayer)

local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local useElevation = require(Foundation.Providers.Elevation.useElevation)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local useOverlayTransition = require(Foundation.Utility.useOverlayTransition)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useStableContainer = require(Foundation.Utility.useStableContainer)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

require(Foundation.Providers.ScreenRegion.ScreenRegion)

local ScreenRegionKind = require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
local useRegionEntry = require(Foundation.Providers.ScreenRegion.useRegionEntry)
local u90 = {testId = "--foundation-floating-element"}

local function FloatingContent(a1)
    -- Line: 62
    -- upvalues: Dash (val), useTokens (val), useOverlay (val), useElevation (val), useScaledValue (val)
    -- upvalues: Constants (val), useStableContainer (val), React (val), View (val), withCommonProps (val)
    -- upvalues: ElevationOwnerScope (val), ReactRoblox (val)
    local u5 = Dash.assign(
        {LayoutOrder = 1},
        a1
    )
    local u7 = useTokens()
    local v1 = useOverlay()
    local v2 = useElevation(
        u5.layer,
        {stackAboveOwner = false}
    )
    local v3 = useScaledValue(Constants.FLOATING_MAX_WIDTH)
    local v4, v5 = useStableContainer()
    local v6, u25 = React.useBinding(0)
    local Large = u7.Padding.Large
    local Size_800 = u7.Size.Size_800
    local u30 = Size_800 - Large
    local v7 = React.createElement(
        View,
        {
            tag = "size-full",
            ZIndex = v2.zIndex,
            testId = ("%*--container"):format(u5.testId),
        },
        {
            Transition = React.createElement(
                View,
                {
                    ZIndex = v2.zIndex,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = u5.progress:map(function(a1) -- Line: 87; upvalues: u30 (val), u7 (val); types: a1: number
                        return UDim2.new(0.5, 0, 1, u30 + (1 - a1) * u7.Size.Size_800)
                    end),
                    Size = v6:map(function(a1) -- Line: 90; upvalues: u30 (val), Size_800 (val); types: a1: number
                        return UDim2.new(1, u30 * 2, 0, a1 + Size_800 * 2)
                    end),
                    sizeConstraint = {MaxSize = Vector2.new(v3 + Size_800 * 2, (1 / 0))},
                    GroupTransparency = if not u5.isAnimating then
                        nil
                    else
                        u5.progress:map(function(a1) -- Line: 98; types: a1: number
                            return 1 - a1
                        end),
                    ref = v5,
                    testId = ("%*--transition"):format(u5.testId),
                }
            ),
        }
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            Overlay = if v1 ~= nil then ReactRoblox.createPortal(v7, v1) else v7,
            StableContent = ReactRoblox.createPortal(
                React.createElement(
                    View,
                    {tag = "col align-x-center size-full", padding = UDim.new(0, Size_800)},
                    {
                        Content = React.createElement(
                            View,
                            Dash.assign(
                                withCommonProps(
                                    u5,
                                    {
                                        tag = "col align-x-center size-full-0 auto-y",
                                        ref = u5.forwardRef,
                                    }
                                ),
                                {
                                    onAbsoluteSizeChanged = function(a1) -- Line: 119; upvalues: u25 (val), u5 (val); types: a1: userdata
                                        u25(a1.AbsoluteSize.Y)

                                        if u5.onAbsoluteSizeChanged then
                                            u5.onAbsoluteSizeChanged(a1)
                                        end
                                    end,
                                }
                            ),
                            React.createElement(
                                ElevationOwnerScope,
                                {owner = v2},
                                u5.children
                            )
                        ),
                    }
                ),
                v4
            ),
        }
    )
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 137
        -- upvalues: withDefaults (val), u90 (val), React (val), useRegionEntry (val), ScreenRegionKind (val)
        -- upvalues: useOverlayTransition (val), usePrevious (val), FloatingContent (val), Dash (val)
        local u5 = withDefaults(a1, u90)
        local v1, u10 = React.useState(false)
        local queue = u5.queue
        local region = if not queue then nil else queue.region
        local v2 = {}
        local kind = if not queue then ScreenRegionKind.FloatingBanner else queue.kind
        v2.kind = kind
        v2.isOpen = u5.isOpen
        v2.isMounted = v1
        local v3 = useRegionEntry(region, v2)
        local onCloseComplete = u5.onCloseComplete
        local v4 = {}
        local isOpen = u5.isOpen and v3.isVisible
        v4.isOpen = isOpen

        function v4.onExited() -- Line: 155; upvalues: u5 (val), onCloseComplete (val)
            if not u5.isOpen and onCloseComplete then
                onCloseComplete()
            end
        end

        local u43 = useOverlayTransition(v4)
        local u46 = usePrevious(u5.isOpen)
        local useEffect = React.useEffect
        local v5 = {u46, u5.isOpen, u43.isMounted, onCloseComplete}

        useEffect(
            function() -- Line: 164; upvalues: u46 (val), u5 (val), u43 (val), onCloseComplete (val)
                if u46 and not u5.isOpen and not u43.isMounted and onCloseComplete then
                    onCloseComplete()
                end
            end,
            v5
        )

        local useLayoutEffect = React.useLayoutEffect
        v5 = {u43.isMounted}

        useLayoutEffect(
            function() -- Line: 172; upvalues: u10 (val), u43 (val)
                u10(u43.isMounted)
            end,
            v5
        )

        if not u43.isMounted then
            return nil
        end

        return React.createElement(
            FloatingContent,
            Dash.assign(
                {},
                u5,
                {
                    progress = u43.progress,
                    isAnimating = u43.isAnimating,
                    forwardRef = a2,
                }
            )
        )
    end)
)