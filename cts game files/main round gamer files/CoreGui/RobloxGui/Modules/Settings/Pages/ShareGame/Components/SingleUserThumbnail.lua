-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.SingleUserThumbnail
-- Decompile time: 2.76 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local COLORS = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.COLORS
local Constants = require(Modules.Settings.Pages.ShareGame.Constants)
local Constants_2 = require(CorePackages.Workspace.Packages.UserLib).Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = (require(CorePackages.Workspace.Packages.UserLib)).Utils.getRbxthumbWithTypeSizeAndOptions
local InviteAvatarThumbnailSize = Constants.InviteAvatarThumbnailSize

return function(a1)
    -- Line: 27
    -- upvalues: Constants_2 (val), InviteAvatarThumbnailSize (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: Constants (val), React (val), COLORS (val)
    -- types: a1: table
    local user = a1.user
    local v1 = nil

    if user then
        v1 = getRbxthumbWithTypeSizeAndOptions(user.id, Constants.InviteAvatarRbxthumbType, Constants_2.RbxThumbnailSizeToNumberSize[InviteAvatarThumbnailSize])
    end

    if not v1 then
        v1 = "rbxasset://textures/ui/LuaApp/graphic/ph-avatar-portrait.png"
    end

    return React.createElement(
        "ImageLabel",
        {
            BorderSizePixel = 0,
            Size = a1.size,
            Position = a1.position,
            AnchorPoint = a1.anchorPoint,
            Image = v1,
            BackgroundColor3 = COLORS.FLINT,
            BackgroundTransparency = a1.backgroundTransparency,
        },
        {
            Corner = if not a1.square then
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                )
            else
                nil,
        }
    )
end