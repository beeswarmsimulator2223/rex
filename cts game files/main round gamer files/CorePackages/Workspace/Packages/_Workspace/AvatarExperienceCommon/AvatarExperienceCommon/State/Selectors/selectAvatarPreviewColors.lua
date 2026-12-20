-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectAvatarPreviewColors
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local join = (require(Parent.Dash)).join
local selectHasBodyTryOn = require(script.Parent.selectHasBodyTryOn)
local selectDefaultTryOnBodyColors = require(script.Parent.selectDefaultTryOnBodyColors)

return function(a1) -- Line: 9; upvalues: selectHasBodyTryOn (val), selectDefaultTryOnBodyColors (val), join (val)
    local OutfitTryOn = a1.AvatarExperience.AvatarScene.OutfitTryOn
    local AvatarEditor = a1.AvatarExperience.AvatarEditor
    local v1 = selectHasBodyTryOn(a1)
    local BodyColor3s = AvatarEditor.Character.BodyColor3s
    local BodyColor3s_2 = if not OutfitTryOn.DefaultTryOnBodyColorsToggled then
        OutfitTryOn.BodyColor3s
    else
        selectDefaultTryOnBodyColors(a1)

    if v1 and BodyColor3s and BodyColor3s_2 then
        return (join(BodyColor3s, BodyColor3s_2))
    end

    return BodyColor3s
end