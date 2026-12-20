-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameLaunch.GameLaunch.LaunchGame
-- Decompile time: 2.84 ms

local Parent = script:FindFirstAncestor("GameLaunch").Parent
local default = require(Parent.LoggingProtocol).default
local Cryo = require(Parent.Cryo)

require(Parent.ExperienceService)

local ExperienceService = require(Parent.ExperienceService).ExperienceService
local GetFFlagMoveLuaExpLaunchBegin = require(Parent.ExperienceService).Flags.GetFFlagMoveLuaExpLaunchBegin
local FFlagDeferInExperienceRbxmDownload = require(Parent.SharedFlags).FFlagDeferInExperienceRbxmDownload
local FFlagEnableDeferredAssetManagerService = require(Parent.SharedFlags).FFlagEnableDeferredAssetManagerService
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local DeferredAssetManagerService = if not FFlagDeferInExperienceRbxmDownload then
    nil
else
    if not FFlagEnableDeferredAssetManagerService then nil else game:GetService("DeferredAssetManagerService")

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 21
    -- upvalues: GetFFlagMoveLuaExpLaunchBegin (val), default (val), Cryo (val)
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val), FFlagDeferInExperienceRbxmDownload (val)
    -- upvalues: FFlagEnableDeferredAssetManagerService (val), DeferredAssetManagerService (val)
    -- upvalues: ExperienceService (val)
    -- types: a1: string?, a2: string?, a3: table?, a5: string?, a6: function?, a7: boolean?
    if not GetFFlagMoveLuaExpLaunchBegin() then
        default:logEvent("experience_launch_begin")
    end

    local v1 = {placeId = tonumber(a1), referralPage = a2}

    if a3 then
        v1 = Cryo.Dictionary.join(v1, a3)
    end

    if FFlagLuaAppPlayButtonShowedMaturityRating then
        v1 = Cryo.Dictionary.join(
            v1,
            {showedMaturityRating = a7 == true}
        )
    end

    if FFlagDeferInExperienceRbxmDownload and FFlagEnableDeferredAssetManagerService then
        DeferredAssetManagerService.JoiningPlaceId = v1.placeId or 0
        DeferredAssetManagerService.JoiningUniverseId = tonumber(v1.universeId) or 0
    end

    ExperienceService:LaunchExperience(v1, a5, a6)
end