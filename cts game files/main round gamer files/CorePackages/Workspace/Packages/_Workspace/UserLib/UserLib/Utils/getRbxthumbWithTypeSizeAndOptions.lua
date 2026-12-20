-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
-- Decompile time: 2.97 ms

local Parent = (script:FindFirstAncestor("UserLib")).Parent
local Constants = require(script.Parent.Constants)
local SharedFlags = require(Parent.SharedFlags)
local u14 = {}
u14[Constants.RbxthumbTypes.Avatar] = SharedFlags.FFlagAXBackgroundsInAvatarThumbnails
u14[Constants.RbxthumbTypes.AvatarBust] = SharedFlags.FFlagAXBackgroundsInAvatarBustThumbnails
u14[Constants.RbxthumbTypes.AvatarHeadShot] = SharedFlags.FFlagAXBackgroundsInHeadshotThumbnails
u14[Constants.RbxthumbTypes.Outfit] = SharedFlags.FFlagAXBackgroundsInOutfitThumbnails

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 14
    -- upvalues: u14 (val), Constants (val)
    -- types: a1: string, a3: number, a4: boolean?, a5: boolean?, a6: boolean?
    local v1 = string.format("rbxthumb://type=%s&id=%s&w=%d&h=%d", a2, tostring(a1), a3, a3)

    if a4 then
        v1 = v1 .. "&filters=circular"
    end

    if a5 then
        v1 = v1 .. "&timestamp=" .. os.time()
    end

    if u14[a2] then
        v1 = v1 .. "&includeBackground=true"
    end

    if a6 and a2 == Constants.RbxthumbTypes.AvatarHeadShot then
        v1 = v1 .. "&includeprofileframe=true"
    end

    return v1
end