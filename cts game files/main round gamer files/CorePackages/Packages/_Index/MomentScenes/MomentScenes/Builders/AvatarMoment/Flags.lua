-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.AvatarMoment.Flags
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("MomentScenes")).Parent
local SafeFlags = require(Parent.SafeFlags)

return {
    MomentScenesAvatarMomentUserId = SafeFlags.createGetFFlag("MomentScenesAvatarMomentUserId")(),
    MomentScenesAvatarMomentDefaultClothing = SafeFlags.createGetFFlag("MomentScenesAvatarMomentDefaultClothing")(),
}