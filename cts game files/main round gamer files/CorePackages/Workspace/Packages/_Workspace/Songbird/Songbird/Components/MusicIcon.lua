-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.MusicIcon
-- Decompile time: 2.04 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local createNextOrder = (require(Songbird.Parent.ReactUtils)).createNextOrder
local getFFlagSongbirdMusicIconThumbnail = require(Songbird.Flags.getFFlagSongbirdMusicIconThumbnail)

return function(a1)
    -- Line: 17
    -- upvalues: createNextOrder (val), Foundation (val), getFFlagSongbirdMusicIconThumbnail (val), React (val)
    -- types: a1: table
    local v1 = createNextOrder()
    local v2 = Foundation.Hooks.useTokens()
    local Size_900 = v2.Size.Size_900
    local thumbnailUrl = getFFlagSongbirdMusicIconThumbnail() and a1.thumbnailUrl

    return React.createElement(
        Foundation.View,
        {
            Size = UDim2.fromOffset(Size_900, Size_900),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ClipsDescendants = if not thumbnailUrl then nil else true,
            backgroundStyle = if thumbnailUrl then nil else {Transparency = 0, Color3 = Color3.fromRGB(43, 45, 50)},
            cornerRadius = UDim.new(0, v2.Radius.Medium),
            LayoutOrder = if not getFFlagSongbirdMusicIconThumbnail() then nil else a1.layoutOrder,
            ZIndex = v1(),
        },
        {
            Thumbnail = if not thumbnailUrl then
                nil
            else
                React.createElement(
                    Foundation.Image,
                    {tag = "size-full", Image = a1.thumbnailUrl, ZIndex = v1()}
                ),
            Icon = if thumbnailUrl then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        name = "icons/common/music",
                        size = Foundation.Enums.IconSize.Medium,
                        Position = UDim2.new(0.5, -1, 0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        ZIndex = v1(),
                    }
                ),
        }
    )
end