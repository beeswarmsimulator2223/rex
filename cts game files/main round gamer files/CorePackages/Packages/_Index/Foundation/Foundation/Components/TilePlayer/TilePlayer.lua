-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TilePlayer.TilePlayer
-- Decompile time: 3.54 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseTile = require(Foundation.Components.Tile.BaseTile)
local ControlState = require(Foundation.Enums.ControlState)
local Metadata = require(Foundation.Components.Metadata)
local MetadataSize = require(Foundation.Enums.MetadataSize)
local Text = require(Foundation.Components.Text)
local TileAspectRatio = require(Foundation.Enums.TileAspectRatio)
local TilePlayerAvatar = require(script.Parent.TilePlayerAvatar)

require(Foundation.Components.Types)
require(Foundation.Enums.UserPresence)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local u60 = {testId = "--foundation-tile-player"}
u60.Size = UDim2.fromScale(1, 0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 48
        -- upvalues: withDefaults (val), u60 (val), useTokens (val), React (val), ControlState (val), BaseTile (val)
        -- upvalues: TileAspectRatio (val), TilePlayerAvatar (val), Text (val), View (val), Metadata (val)
        -- upvalues: MetadataSize (val)
        local v1 = withDefaults(a1, u60)
        local v2 = useTokens()
        local v3, v4 = React.useBinding(ControlState.Default)

        return React.createElement(
            BaseTile,
            {
                mediaAspectRatio = TileAspectRatio.Ratio1x1,
                mediaBackgroundStyle = v2.Color.None,
                mediaContent = React.createElement(
                    TilePlayerAvatar,
                    {
                        userId = v1.userId,
                        userPresence = v1.userPresence,
                        includeProfileFrame = v1.includeProfileFrame,
                        backgroundStyle = v1.backgroundStyle,
                        controlState = if not v1.onActivated then nil else v3,
                        testId = v1.testId,
                    }
                ),
                title = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-title-small text-align-x-center text-truncate-split content-emphasis",
                        Text = v1.title,
                        testId = ("%*--title"):format(v1.testId),
                    }
                ),
                metadata = if not v1.metadata then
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
                    ),
                onActivated = v1.onActivated,
                onStateChanged = if not v1.onActivated then nil else v4,
                Size = v1.Size,
                maxSize = Vector2.new(v2.Size.Size_2400, (1 / 0)),
                AnchorPoint = v1.AnchorPoint,
                LayoutOrder = v1.LayoutOrder,
                Position = v1.Position,
                Visible = v1.Visible,
                ZIndex = v1.ZIndex,
                onAbsoluteSizeChanged = v1.onAbsoluteSizeChanged,
                onAbsolutePositionChanged = v1.onAbsolutePositionChanged,
                testId = v1.testId,
                ref = a2,
            }
        )
    end)
)