-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useIsDirectional
-- Decompile time: 2.14 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local Responsive = require(Parent.Responsive)

return function() -- Line: 6; upvalues: Responsive (val)
    local v1 = Responsive.useLastInput()
    local v2 = true

    if Responsive.usePreferredInput() ~= Responsive.Input.Directional then
        v2 = v1 == Responsive.Input.Directional
    end

    return v2
end