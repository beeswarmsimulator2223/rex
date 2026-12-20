-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.ImageTile
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)
local TileAspectRatio = require(script.Parent.TileAspectRatio)
local Image = Foundation.Image

return function(a1) -- Line: 20; upvalues: React (val), ChatAttachmentTile (val), TileAspectRatio (val), Image (val)
    local v1 = a1.testId or "ImageTile"
    local createElement = React.createElement
    local v2 = {isMedia = true}
    local Square = if a1.imageAspectRatio == nil then
        TileAspectRatio.Square
    else
        TileAspectRatio.fit(a1.imageAspectRatio)
    v2.aspectRatio = Square
    v2.tile = a1
    v2.testId = v1

    return createElement(
        ChatAttachmentTile,
        v2,
        {
            Content = React.createElement(
                Image,
                {
                    tag = "size-full radius-medium",
                    ImageContent = a1.image,
                    ScaleType = Enum.ScaleType.Crop,
                    testId = ("%*.Image"):format(v1),
                }
            ),
        }
    )
end