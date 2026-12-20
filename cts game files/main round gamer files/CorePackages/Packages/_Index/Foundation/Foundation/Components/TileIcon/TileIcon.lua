-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TileIcon.TileIcon
-- Decompile time: 3.43 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseTile = require(Foundation.Components.Tile.BaseTile)
local BaseTileMediaClipping = require(Foundation.Enums.BaseTileMediaClipping)
local ControlState = require(Foundation.Enums.ControlState)
local Metadata = require(Foundation.Components.Metadata)
local MetadataSize = require(Foundation.Enums.MetadataSize)
local Text = require(Foundation.Components.Text)
local TileAspectRatio = require(Foundation.Enums.TileAspectRatio)

require(script.Parent.TileIconIndicator)

local TileIconMedia = require(script.Parent.TileIconMedia)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local u65 = {testId = "--foundation-tile-icon"}
u65.Size = UDim2.fromScale(1, 0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 46
        -- upvalues: withDefaults (val), u65 (val), useTokens (val), React (val), ControlState (val), BaseTile (val)
        -- upvalues: TileAspectRatio (val), BaseTileMediaClipping (val), TileIconMedia (val), Text (val), View (val)
        -- upvalues: Metadata (val), MetadataSize (val)
        local v1 = withDefaults(a1, u65)
        local v2 = useTokens()
        local v3, v4 = React.useBinding(ControlState.Default)
        local createElement = React.createElement
        local v5 = {
            mediaAspectRatio = TileAspectRatio.Ratio1x1,
            mediaBackgroundStyle = v2.Color.None,
            mediaClippingStyle = BaseTileMediaClipping.None,
        }
        local createElement_2 = React.createElement
        local v6 = {}
        local name = if typeof(v1.icon) ~= "table" then v1.icon else v1.icon.name
        v6.icon = name
        v6.iconVariant = if typeof(v1.icon) ~= "table" then nil else v1.icon.variant
        v6.indicator = v1.indicator
        v6.controlState = if not v1.onActivated then nil else v3
        v6.testId = v1.testId
        v5.mediaContent = createElement_2(TileIconMedia, v6)
        v5.title = React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-title-small text-align-x-center text-truncate-split content-emphasis",
                Text = v1.label,
                testId = ("%*--label"):format(v1.testId),
            }
        )
        v5.metadata = if not v1.metadata then
            nil
        else
            React.createElement(
                View,
                {tag = "col align-x-center size-full-0 auto-y"},
                {
                    Metadata = React.createElement(
                        Metadata,
                        {
                            text = v1.metadata,
                            size = MetadataSize.Small,
                            testId = ("%*--metadata"):format(v1.testId),
                        }
                    ),
                }
            )
        v5.onActivated = v1.onActivated
        v5.onStateChanged = if not v1.onActivated then nil else v4
        v5.Size = v1.Size
        v5.maxSize = Vector2.new(v2.Size.Size_2400, (1 / 0))
        v5.AnchorPoint = v1.AnchorPoint
        v5.LayoutOrder = v1.LayoutOrder
        v5.Position = v1.Position
        v5.Visible = v1.Visible
        v5.ZIndex = v1.ZIndex
        v5.onAbsoluteSizeChanged = v1.onAbsoluteSizeChanged
        v5.onAbsolutePositionChanged = v1.onAbsolutePositionChanged
        v5.testId = v1.testId
        v5.ref = a2

        return createElement(BaseTile, v5)
    end)
)