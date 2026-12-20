-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.GalleryButtonContentView
-- Decompile time: 2.93 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommon = require(Parent.CapturesCommon)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent_2.Types)

local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Image = Foundation.Image
local View = Foundation.View
local getContentFromObject = CapturesCommon.Utils.getContentFromObject

local function renderThumbnailSlot(a1, a2, a3)
    -- Line: 33
    -- upvalues: React (val), View (val), Image (val), getContentFromObject (val)
    -- types: a2: table, a3: boolean
    return React.createElement(
        View,
        {
            tag = "position-center-center anchor-center-center size-full",
            scale = a2.scale,
            ZIndex = if not a3 then 1 else 2,
        },
        {
            Thumbnail = React.createElement(
                Image,
                {
                    tag = "position-center-center anchor-center-center size-600-600 radius-small",
                    ImageContent = if not a1 then nil else getContentFromObject(a1),
                    imageStyle = a2.style,
                    ScaleType = Enum.ScaleType.Crop,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 55
    -- upvalues: React (val), View (val), renderThumbnailSlot (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "size-1000-1000"},
        {
            GalleryThumbnail1 = renderThumbnailSlot(a1.slotCaptures[1], a1.thumbnails[1], a1.activeSlot == 1),
            GalleryThumbnail2 = renderThumbnailSlot(a1.slotCaptures[2], a1.thumbnails[2], a1.activeSlot == 2),
            GalleryIcon = React.createElement(
                View,
                {
                    tag = "position-center-center anchor-center-center size-full",
                    scale = a1.iconScale,
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            name = IconName.ImageStacked,
                            size = IconSize.Large,
                            style = a1.iconStyle,
                        }
                    ),
                }
            ),
        }
    )
end