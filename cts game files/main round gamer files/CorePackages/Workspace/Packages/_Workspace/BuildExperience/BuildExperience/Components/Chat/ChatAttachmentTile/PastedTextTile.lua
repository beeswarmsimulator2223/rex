-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.PastedTextTile
-- Decompile time: 1.65 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AttachmentIcon = require(script.Parent.AttachmentIcon)
local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)
local IconTextTileContent = require(script.Parent.IconTextTileContent)
local TileAspectRatio = require(script.Parent.TileAspectRatio)
local collapseWhitespace = require(script.Parent.collapseWhitespace)
local truncateWithEllipsis = require(script.Parent.truncateWithEllipsis)

return function(a1)
    -- Line: 21
    -- upvalues: React (val), ChatAttachmentTile (val), TileAspectRatio (val), IconTextTileContent (val)
    -- upvalues: AttachmentIcon (val), truncateWithEllipsis (val), collapseWhitespace (val)
    local v1 = a1.testId or "PastedTextTile"
    return React.createElement(
        ChatAttachmentTile,
        {isMedia = false, aspectRatio = TileAspectRatio.Landscape, tile = a1, testId = v1},
        {
            Content = React.createElement(
                IconTextTileContent,
                {
                    iconName = AttachmentIcon.PastedText,
                    text = truncateWithEllipsis(collapseWhitespace(a1.text), 27),
                    testId = ("%*.Content"):format(v1),
                }
            ),
        }
    )
end