-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.normalizeBackgroundId
-- Decompile time: 0.50 ms

local NO_BACKGROUND_ASSET_ID = require(script.Parent.constants).NO_BACKGROUND_ASSET_ID
return function(a1) -- Line: 5; upvalues: NO_BACKGROUND_ASSET_ID (val); types: a1: number?
    if a1 ~= nil and a1 ~= NO_BACKGROUND_ASSET_ID then
        return a1
    end

    return nil
end