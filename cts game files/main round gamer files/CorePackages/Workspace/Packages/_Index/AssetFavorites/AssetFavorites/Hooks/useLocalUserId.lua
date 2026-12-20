-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AssetFavorites.AssetFavorites.Hooks.useLocalUserId
-- Decompile time: 0.70 ms

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local StudioService = if not RunService:IsStudio() then nil else game:GetService("StudioService")

return function(a1) -- Line: 5; upvalues: Players (val), StudioService (val)
    local v1 = a1 or Players

    if v1.LocalPlayer then
        return v1.LocalPlayer.UserId
    end

    if StudioService then
        return StudioService:GetUserId()
    end

    return 0
end