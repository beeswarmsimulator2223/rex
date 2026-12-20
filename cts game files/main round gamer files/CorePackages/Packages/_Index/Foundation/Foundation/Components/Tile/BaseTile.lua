-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tile.BaseTile
-- Decompile time: 10.17 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseTileContent = require(script.Parent.BaseTileContent)
local BaseTileMedia = require(script.Parent.BaseTileMedia)
local BaseTileMediaClipping = require(Foundation.Enums.BaseTileMediaClipping)
local TileAspectRatio = require(Foundation.Enums.TileAspectRatio)

require(Foundation.Components.Types)

local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local joinBindables = require(Foundation.Utility.joinBindables)
local mapBindable = require(Foundation.Utility.mapBindable)
local useCursor = require(Foundation.Providers.Cursor.useCursor)
local useGuiControlState = require(Foundation.Utility.Control.useGuiControlState)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)

local function isHeightBounded(a1) -- Line: 39; types: a1: userdata
    local v1 = true

    if a1.Y.Scale == 0 then
        v1 = a1.Y.Offset ~= 0
    end

    return v1
end

local u63 = {
    isContained = false,
    testId = "--foundation-base-tile",
    mediaAspectRatio = TileAspectRatio.Ratio16x9,
    mediaClippingStyle = BaseTileMediaClipping.Default,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 87
        -- upvalues: withDefaults (val), u63 (val), useTokens (val), React (val), useCursor (val), mapBindable (val)
        -- upvalues: joinBindables (val), useGuiControlState (val), getTestIdTag (val), BaseTileMedia (val)
        -- upvalues: BaseTileContent (val)
        local v1, v2, v3
        local v4 = withDefaults(a1, u63)
        local u7 = useTokens()
        local v5 = {u7}
        local v6 = useCursor(
            (React.useMemo(
                function() -- Line: 90; upvalues: u7 (val)
                    return {
                        radius = UDim.new(0, u7.Radius.Medium),
                        offset = u7.Size.Size_200,
                        borderWidth = u7.Stroke.Thicker,
                    }
                end,
                v5
            ))
        )
        local Size = v4.Size

        if not Size then
            Size = UDim2.fromOffset(250 * u7.Config.UI.Scale, 0)
        end

        local v7 = mapBindable(
            Size,
            function(a1) -- Line: 99; types: a1: userdata
                local v1 = true

                if a1.Y.Scale == 0 then
                    v1 = a1.Y.Offset ~= 0
                end

                if v1 then
                    return Enum.AutomaticSize.None
                end

                return Enum.AutomaticSize.Y
            end
        )
        local u41 = true

        if typeof(Size) == "UDim2" then
            u41 = true

            if Size.Y.Scale == 0 then
                u41 = Size.Y.Offset ~= 0
            end
        end

        local u45 = React.useRef(nil)

        if u41 and u45.current == nil then
            local v8, v9
            v8, v1 = React.createBinding(0)
            v9, v2 = React.createBinding(0)
            u45.current = {tileHeight = v8, setTileHeight = v1, contentHeight = v9, setContentHeight = v2}
        end

        local onAbsoluteSizeChanged = v4.onAbsoluteSizeChanged
        v2 = {Size, u41, onAbsoluteSizeChanged}
        v1 = React.useMemo(
            function()
                -- Line: 118
                -- upvalues: u45 (val), u41 (val), joinBindables (upval), Size (val), onAbsoluteSizeChanged (val)
                local current = u45.current

                if u41 and current ~= nil then
                    return {
                        mediaMaxHeight = joinBindables(
                            {
                                size = Size,
                                tileHeight = current.tileHeight,
                                contentHeight = current.contentHeight,
                            },
                            function(a1) -- Line: 128
                                local size = a1.size
                                local v1 = true

                                if size.Y.Scale == 0 then
                                    v1 = size.Y.Offset ~= 0
                                end

                                if v1 then
                                    return (math.max(a1.tileHeight - a1.contentHeight, 0))
                                end

                                return nil
                            end
                        ),
                        onTileAbsoluteSizeChanged = function(a1)
                            -- Line: 133
                            -- upvalues: current (val), onAbsoluteSizeChanged (upval)
                            -- types: a1: userdata
                            current.setTileHeight(a1.AbsoluteSize.Y)

                            if onAbsoluteSizeChanged ~= nil then
                                onAbsoluteSizeChanged(a1)
                            end
                        end,
                        onContentAbsoluteSizeChanged = function(a1) -- Line: 139; upvalues: current (val); types: a1: userdata
                            current.setContentHeight(a1.AbsoluteSize.Y)
                        end,
                    }
                end

                return nil
            end,
            v2
        )
        local onActivated = v4.onActivated
        local onSecondaryActivated = v4.onSecondaryActivated
        local onStateChanged = v4.onStateChanged
        local v10 = true

        if onActivated == nil then
            v10 = onSecondaryActivated ~= nil
        end

        local v11 = true

        if v4.minSize == nil then
            v11 = v4.maxSize ~= nil
        end

        local containedBackgroundStyle = if not v4.isContained then
            nil
        else
            v4.containedBackgroundStyle or u7.Color.Shift.Shift_200
        local v12 = useGuiControlState(if not (onStateChanged ~= nil) then nil else a2, onStateChanged)
        local v13 = v10 or v3
        local v14 = {
            AnchorPoint = v4.AnchorPoint,
            AutomaticSize = v7,
            BackgroundColor3 = if containedBackgroundStyle == nil then
                nil
            else
                mapBindable(
                    containedBackgroundStyle,
                    function(a1) -- Line: 164
                        return a1.Color3
                    end
                ),
            BackgroundTransparency = if containedBackgroundStyle == nil then
                1
            else
                mapBindable(
                    containedBackgroundStyle,
                    function(a1) -- Line: 169
                        return a1.Transparency
                    end
                ),
            BorderSizePixel = 0,
            LayoutOrder = v4.LayoutOrder,
            Position = v4.Position,
            Size = Size,
            Visible = v4.Visible,
            ZIndex = v4.ZIndex,
            ref = if not v3 then a2 else v12,
        }
        local AbsoluteSize = React.Change.AbsoluteSize
        local onTileAbsoluteSizeChanged = if v1 == nil then
            onAbsoluteSizeChanged
        else
            v1.onTileAbsoluteSizeChanged
        v14[AbsoluteSize] = onTileAbsoluteSizeChanged
        v14[React.Change.AbsolutePosition] = v4.onAbsolutePositionChanged
        v14[React.Tag] = (getTestIdTag(v4.testId))

        if v13 then
            v14.Active = v10
            v14.AutoButtonColor = false
            v14.Selectable = v10
            v14.SelectionImageObject = v6
            v14.Text = ""
            v14[React.Event.Activated] = onActivated
            v14[React.Event.SecondaryActivated] = onSecondaryActivated
        end

        local createElement = React.createElement
        local v15 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, u7.Radius.Medium)}
            ),
            SizeConstraint = if not v11 then
                nil
            else
                React.createElement(
                    "UISizeConstraint",
                    {MinSize = v4.minSize, MaxSize = v4.maxSize}
                ),
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_5 = React.createElement
        local v16 = {
            LayoutOrder = 1,
            content = v4.mediaContent,
            clippingStyle = v4.mediaClippingStyle,
            aspectRatio = v4.mediaAspectRatio,
        }
        local mediaBackgroundStyle = v4.mediaBackgroundStyle or u7.Color.Shift.Shift_200
        v16.backgroundStyle = mediaBackgroundStyle
        v16.isSizeConstrained = v11
        v16.isContained = v4.isContained
        v16.tileSize = Size
        v16.maxHeight = if v1 == nil then nil else v1.mediaMaxHeight
        v16.testId = ("%*--media"):format(v4.testId)
        v15.Media = createElement_5(BaseTileMedia, v16)
        v15.Content = React.createElement(
            BaseTileContent,
            {
                LayoutOrder = 2,
                title = v4.title,
                metadata = v4.metadata,
                contentAction = v4.contentAction,
                footer = v4.footer,
                isContained = v4.isContained,
                onAbsoluteSizeChanged = if v1 == nil then nil else v1.onContentAbsoluteSizeChanged,
                testId = v4.testId,
            }
        )

        return createElement(if not v13 then "Frame" else "TextButton", v14, v15)
    end)
)