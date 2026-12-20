-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.ResourceTile
-- Decompile time: 1.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local AttachmentIcon = require(script.Parent.AttachmentIcon)
local ChatAttachmentTile = require(script.Parent.ChatAttachmentTile)

require(BuildExperience.Chat.chatTypes)

local IconTextTileContent = require(script.Parent.IconTextTileContent)
local TileAspectRatio = require(script.Parent.TileAspectRatio)

return function(a1)
    -- Line: 17
    -- upvalues: React (val), ChatAttachmentTile (val), TileAspectRatio (val), IconTextTileContent (val)
    -- upvalues: AttachmentIcon (val)
    local v1 = a1.testId or "ResourceTile"
    local attachment = a1.attachment
    local createElement = React.createElement
    local v2 = {isMedia = false, aspectRatio = TileAspectRatio.Square, tile = a1, testId = v1}
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {iconName = AttachmentIcon.fromResourceAttachment(attachment)}
    local name = if attachment.type ~= "resource_link" then
        attachment.resource.uri
    else
        attachment.name
    v4.text = name
    v4.testId = ("%*.Content"):format(v1)
    v3.Content = createElement_2(IconTextTileContent, v4)

    return createElement(ChatAttachmentTile, v2, v3)
end