-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getRbxThumbType
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local Constants = require(Parent.UserLib).Utils.Constants

return function(a1) -- Line: 7; upvalues: Constants (val); types: a1: string
    if a1 == "Bundle" then
        return Constants.RbxthumbTypes.BundleThumbnail
    end

    if a1 == "Asset" then
        return Constants.RbxthumbTypes.Asset
    end

    return nil
end