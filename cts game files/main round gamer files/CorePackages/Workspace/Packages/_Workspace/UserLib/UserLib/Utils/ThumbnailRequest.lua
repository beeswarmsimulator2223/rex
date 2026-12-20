-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Utils.ThumbnailRequest
-- Decompile time: 1.15 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Constants = require(UserLib.Utils.Constants)
local u9 = {}

function u9.new() -- Line: 17; upvalues: Constants (val)
    return {
        thumbnailType = Constants.RbxAvatarThumbnailTypesFromEnum.HeadShot,
        thumbnailSize = Constants.RbxThumbnailSizes.Size150x150,
    }
end

function u9.fromData(a1, a2) -- Line: 26; upvalues: u9 (val)
    local v1 = u9.new()
    v1.thumbnailType = a1
    v1.thumbnailSize = a2

    return v1
end

return u9