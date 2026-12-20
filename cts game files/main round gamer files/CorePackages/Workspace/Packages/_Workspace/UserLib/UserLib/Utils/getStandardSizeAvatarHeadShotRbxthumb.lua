-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb
-- Decompile time: 1.99 ms

local getRbxthumbWithTypeSizeAndOptions = require(script.Parent.getRbxthumbWithTypeSizeAndOptions)
local Constants = require(script.Parent.Constants)

return function(a1, a2)
    -- Line: 8
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- types: a1: string, a2: boolean?
    return getRbxthumbWithTypeSizeAndOptions(a1, Constants.RbxthumbTypes.AvatarHeadShot, 150, nil, nil, a2)
end