-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Telemetry.sendStat
-- Decompile time: 3.45 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: FFlagAvatarWorkshopTelemetry (val), AvatarExperienceAnalytics (val)
    -- types: a1: string, a2: number, a3: table?
    if not FFlagAvatarWorkshopTelemetry then
        return
    end

    AvatarExperienceAnalytics.sendAXStat({statName = a1, deltaMs = a2, metaData = a3})
end