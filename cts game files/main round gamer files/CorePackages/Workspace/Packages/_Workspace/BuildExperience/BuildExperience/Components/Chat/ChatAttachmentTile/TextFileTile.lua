-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.TextFileTile
-- Decompile time: 2.59 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AttachmentIcon = require(script.Parent.AttachmentIcon)
local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)
local IconTextTileContent = require(script.Parent.IconTextTileContent)
local TileAspectRatio = require(script.Parent.TileAspectRatio)
local truncateWithEllipsis = require(script.Parent.truncateWithEllipsis)

local function splitFileName(a1) -- Line: 25; upvalues: truncateWithEllipsis (val); types: a1: string
    local v1 = truncateWithEllipsis(a1, 20)
    local v2, v3 = string.match(a1, "^(.+)%.([^.]+)$")

    if v1 ~= a1 and v2 and v3 and #v3 <= 6 then
        return (truncateWithEllipsis(v2, 12)), ((".%*"):format(v3))
    end

    return v1, nil
end

return function(a1)
    -- Line: 34
    -- upvalues: truncateWithEllipsis (val), React (val), ChatAttachmentTile (val), TileAspectRatio (val)
    -- upvalues: IconTextTileContent (val), AttachmentIcon (val)
    local v1, v2
    local v3 = a1.testId or "TextFileTile"
    local fileName = a1.fileName
    local v4 = truncateWithEllipsis(fileName, 20)
    local v5, v6 = string.match(fileName, "^(.+)%.([^.]+)$")

    if v4 == fileName or not v5 or not v6 or not (#v6 <= 6) then
        v1 = v4
        v2 = nil
    else
        v1 = truncateWithEllipsis(v5, 12)
        v2 = (".%*"):format(v6)
    end

    return React.createElement(
        ChatAttachmentTile,
        {isMedia = false, aspectRatio = TileAspectRatio.Square, tile = a1, testId = v3},
        {
            Content = React.createElement(
                IconTextTileContent,
                {
                    iconName = AttachmentIcon.TextFile,
                    text = v1,
                    suffix = v2,
                    testId = ("%*.Content"):format(v3),
                }
            ),
        }
    )
end