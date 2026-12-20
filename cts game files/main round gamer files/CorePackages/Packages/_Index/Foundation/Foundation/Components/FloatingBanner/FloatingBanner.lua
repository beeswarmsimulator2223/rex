-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.FloatingBanner.FloatingBanner
-- Decompile time: 3.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Banner = require(Foundation.Components.Banner)

require(Foundation.Components.Banner.Banner)

local InternalFloatingElement = require(Foundation.Components.InternalFloatingElement)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local BannerSize = require(Foundation.Enums.BannerSize)
local CardDensity = require(Foundation.Enums.CardDensity)
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local ScreenRegion = require(Foundation.Providers.ScreenRegion.ScreenRegion)
local ScreenRegionKind = require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u60 = {testId = "--foundation-floating-banner"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 52
        -- upvalues: withDefaults (val), u60 (val), React (val), InternalFloatingElement (val), withCommonProps (val)
        -- upvalues: ElevationLayer (val), ScreenRegion (val), ScreenRegionKind (val), View (val), Banner (val)
        -- upvalues: BannerSize (val), CardDensity (val)
        local u5 = withDefaults(a1, u60)
        local v1, u10 = React.useState(false)
        local useEffect = React.useEffect
        local v2 = {u5.isOpen}

        useEffect(
            function() -- Line: 58; upvalues: u5 (val), u10 (val)
                if not u5.isOpen then
                    u10(false)
                end
            end,
            v2
        )

        local onClose = u5.onClose
        local primary = if not u5.actions then nil else u5.actions.primary
        local v3 = {primary}
        v2 = React.useMemo(
            function() -- Line: 66; upvalues: primary (val), u10 (val)
                if primary == nil then
                    return nil
                end

                return {
                    primary = {
                        onActivated = function() -- Line: 72; upvalues: u10 (upval), primary (upval)
                            u10(true)
                            primary.onActivated()
                        end,
                    },
                }
            end,
            v3
        )
        local v4 = {onClose}
        local v5 = React.useMemo(
            function() -- Line: 79; upvalues: onClose (val), u10 (val)
                if onClose == nil then
                    return nil
                end

                return function() -- Line: 83; upvalues: u10 (upval), onClose (upval)
                    u10(true)
                    onClose()
                end
            end,
            v4
        )
        local createElement = React.createElement
        local v6 = {}
        local isOpen = u5.isOpen and not v1
        v6.isOpen = isOpen
        v6.onCloseComplete = u5.onCloseComplete
        v6.layer = ElevationLayer.Floating
        v6.queue = {region = ScreenRegion.Bottom, kind = ScreenRegionKind.FloatingBanner}
        v6.ref = a2

        return createElement(
            InternalFloatingElement,
            withCommonProps(u5, v6),
            {
                Fill = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "shadow-overlay-100 size-full-0 auto-y radius-medium bg-surface-200",
                        testId = ("%*--fill"):format(u5.testId),
                    },
                    {
                        Banner = React.createElement(
                            Banner,
                            {
                                size = BannerSize.Small,
                                density = CardDensity.Compact,
                                title = u5.title,
                                description = u5.description,
                                thumbnail = u5.thumbnail,
                                actions = v2,
                                onClose = v5,
                                testId = ("%*--banner"):format(u5.testId),
                            }
                        ),
                    }
                ),
            }
        )
    end)
)