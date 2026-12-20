-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.makeOtterSpringValue
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local ReactOtter = require(Parent.ReactOtter)
local getUserSettings = require(script.Parent.getUserSettings)

return function(a1, a2) -- Line: 8; upvalues: getUserSettings (val), ReactOtter (val); types: a1: number
    if getUserSettings().ReducedMotion then
        return ReactOtter.instant(a1)
    end

    return ReactOtter.spring(a1, a2)
end