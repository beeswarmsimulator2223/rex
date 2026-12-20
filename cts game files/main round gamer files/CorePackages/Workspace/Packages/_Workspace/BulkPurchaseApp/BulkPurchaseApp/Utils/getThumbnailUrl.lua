-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.getThumbnailUrl
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local UserLib = require(Parent.UserLib)
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLib.Utils.Constants

local function getRbxThumbType(a1) -- Line: 9; upvalues: Constants (val); types: a1: string
    if a1 == "AvatarBundle" then
        return Constants.RbxthumbTypes.BundleThumbnail
    end

    return Constants.RbxthumbTypes.Asset
end

return function(a1, a2)
    -- Line: 16
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- types: a1: string, a2: string
    return getRbxthumbWithTypeSizeAndOptions(a1, if a2 ~= "AvatarBundle" then Constants.RbxthumbTypes.Asset else Constants.RbxthumbTypes.BundleThumbnail, 150)
end