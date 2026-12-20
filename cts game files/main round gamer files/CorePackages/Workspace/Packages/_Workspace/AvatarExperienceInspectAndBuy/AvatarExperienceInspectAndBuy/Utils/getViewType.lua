-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getViewType
-- Decompile time: 1.00 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local u14 = game:DefineFastInt("MobileBreakpointInspectAndBuy", 850)

return function(a1) -- Line: 13; upvalues: ViewType (val), u14 (val); types: a1: userdata
    local Wide = ViewType.Wide

    if a1.Y < a1.X and a1.X < u14 then
        return ViewType.WideLandscape
    end

    if a1.X < u14 then
        Wide = ViewType.Compact
    end

    return Wide
end