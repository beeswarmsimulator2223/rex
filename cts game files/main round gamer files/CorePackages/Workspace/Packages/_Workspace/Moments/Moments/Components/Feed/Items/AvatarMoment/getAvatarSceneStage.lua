-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.getAvatarSceneStage
-- Decompile time: 0.59 ms

local createAvatarSceneStage = require(script.Parent.createAvatarSceneStage)
local u5 = nil

return function() -- Line: 9; upvalues: u5 (ref), createAvatarSceneStage (val)
    if u5 == nil then
        u5 = createAvatarSceneStage()
    end

    return u5
end