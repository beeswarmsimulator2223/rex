-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectColorAdjustmentButtonColor
-- Decompile time: 0.95 ms

local selectAvatarPreviewColors = require(script.Parent.selectAvatarPreviewColors)
return function(a1) -- Line: 3; upvalues: selectAvatarPreviewColors (val)
    local v1 = selectAvatarPreviewColors(a1)

    if not v1 then
        return Color3.new()
    end

    local headColor3 = v1.headColor3
    local torsoColor3 = v1.torsoColor3

    return headColor3 or torsoColor3 or Color3.new()
end