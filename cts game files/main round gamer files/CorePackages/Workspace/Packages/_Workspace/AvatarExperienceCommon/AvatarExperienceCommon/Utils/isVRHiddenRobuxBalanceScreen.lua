-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isVRHiddenRobuxBalanceScreen
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local u11 = {}
u11[require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen.BackgroundGeneration] = true

return function(a1) -- Line: 21; upvalues: u11 (val); types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = u11[a1] == true
    end

    return v1
end