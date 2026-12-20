-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.MediaGalleryCarousel
-- Decompile time: 8.99 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

require(script.Parent.MediaGalleryTypes)

local u36 = UDim2.fromScale(0.4, 0.512)
local u40 = UDim2.fromScale(0.25, 0.33)
local u41 = {numItemsShown = 3.5, itemAspectRatio = 1.7777777777777777, itemPadding = 16}
u41.borderRadius = UDim.new(0, 8)

return function(a1)
    -- Line: 40
    -- upvalues: Cryo (val), u41 (val), React (val), Button (val), ButtonType (val), u36 (val), ImageSetLabel (val)
    -- upvalues: u40 (val), Images (val)
    -- types: a1: table
    local createElement_3, v1, v2
    local u160 = Cryo.Dictionary.join(u41, a1)
    local v3, u11 = React.useState(Vector2.zero)
    local useCallback = React.useCallback
    local v4 = {u160.itemAspectRatio, u160.numItemsShown}
    local v5 = useCallback(
        function(a1) -- Line: 44; upvalues: u160 (val), u11 (val); types: a1: userdata
            local v1 = (a1.AbsoluteSize.X - u160.itemPadding * (u160.numItemsShown - 1))
                / u160.numItemsShown
            u11(Vector2.new(v1, v1 / u160.itemAspectRatio))
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {u160.items, u160.onVideoPlayActivated, u160.onPreviewActivated}
    local u166 = useCallback_2(
        function(a1) -- Line: 55; upvalues: u160 (val)
            if u160.onVideoPlayActivated and u160.items[a1].isYouTubeVideo then
                return u160.onVideoPlayActivated(a1)
            end

            if u160.onPreviewActivated then
                return u160.onPreviewActivated(a1)
            end
        end,
        v6
    )
    v4 = {}
    local v7 = nil
    local v8 = nil

    for i, j in u160.items, v7, v8 do
        v1 = "Item" .. i
        createElement_3 = React.createElement
        v2 = {
            LayoutOrder = i,
            Size = UDim2.fromOffset(v3.X, v3.Y),
            Image = j.imageId,
            ScaleType = Enum.ScaleType.Crop,
            BackgroundTransparency = 1,
            AutoButtonColor = false,
        }

        v2[React.Event.Activated] = function() -- Line: 82; upvalues: u166 (val), i (val)
            u166(i)
        end

        v4[v1] = (createElement_3(
            "ImageButton",
            v2,
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = u160.borderRadius}
                ),
                PlayButton = if not j.isYouTubeVideo then
                    nil
                else
                    React.createElement(
                        Button,
                        {
                            buttonType = ButtonType.PrimaryContextual,
                            size = u36,
                            anchorPoint = Vector2.new(0.5, 0.5),
                            position = UDim2.fromScale(0.5, 0.5),
                            onActivated = function() -- Line: 95; upvalues: u166 (val), i (val)
                                u166(i)
                            end,
                        }
                    ),
                PlayIcon = if not j.isYouTubeVideo then
                    nil
                else
                    React.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            ZIndex = 2,
                            Size = u40,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Image = Images["icons/common/play"],
                        }
                    ),
            }
        ))
    end

    return React.createElement(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.XY,
            ScrollBarImageTransparency = 1,
            ScrollingDirection = Enum.ScrollingDirection.X,
            ClipsDescendants = false,
            [React.Change.AbsoluteSize] = v5,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, u160.itemPadding),
                }
            ),
            Items = React.createElement(
                React.Fragment,
                {},
                v4
            ),
        }
    )
end