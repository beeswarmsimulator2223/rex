-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SocialUtil
-- Decompile time: 2.15 ms

local v1 = {}
local CorePackages = game:GetService("CorePackages")
local getRbxthumbWithTypeSizeAndOptions = require(CorePackages.Workspace.Packages.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = (require(CorePackages.Workspace.Packages.UserLib)).Utils.Constants
local Size100x100 = Enum.ThumbnailSize.Size100x100
local AvatarThumbnail = Enum.ThumbnailType.AvatarThumbnail

function v1.GetPlayerImage(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: Size100x100 (val), AvatarThumbnail (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    if not a2 then
        a2 = Size100x100
    end

    local v1 = if a3 then a3 else AvatarThumbnail
    local v2 = 0

    if v1 ~= Enum.ThumbnailType.HeadShot and v1 ~= Enum.ThumbnailType.AvatarBust then
        if v1 ~= Enum.ThumbnailType.AvatarThumbnail then
            return "ThumbnailErrorForSocialUtil.GetPlayerImage"
        end

        if a2 == Enum.ThumbnailSize.Size48x48
            or a2 == Enum.ThumbnailSize.Size60x60
            or a2 == Enum.ThumbnailSize.Size100x100 then
            v2 = 100
        elseif a2 == Enum.ThumbnailSize.Size150x150
            or a2 == Enum.ThumbnailSize.Size180x180
            or a2 == Enum.ThumbnailSize.Size352x352 then
            v2 = 352
        elseif a2 == Enum.ThumbnailSize.Size420x420 then
            v2 = 720
        end

        return getRbxthumbWithTypeSizeAndOptions(a1, Constants.RbxthumbTypes.Avatar, v2)
    end

    return getRbxthumbWithTypeSizeAndOptions(a1, Constants.RbxthumbTypes.AvatarHeadShot, if a2 ~= Enum.ThumbnailSize.Size48x48 then if a2 ~= Enum.ThumbnailSize.Size60x60 then 150 else 60 else 48)
end

return v1