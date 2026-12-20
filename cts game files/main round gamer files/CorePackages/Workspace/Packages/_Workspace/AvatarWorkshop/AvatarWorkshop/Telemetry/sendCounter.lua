-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Telemetry.sendCounter
-- Decompile time: 1.54 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local Telemetry = require(AvatarWorkshop.Constants.Telemetry)
local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)

return function(a1, a2)
    -- Line: 12
    -- upvalues: FFlagAvatarWorkshopTelemetry (val), Telemetry (val), AvatarExperienceAnalytics (val)
    -- types: a1: string, a2: table?
    if not FFlagAvatarWorkshopTelemetry then
        return
    end

    local v1 = a2

    if a2 and a2.message then
        local v2 = #a2.message

        if Telemetry.MAX_MESSAGE_LENGTH < v2 then
            v2 = table.clone(a2)
            v2.message = string.sub(a2.message, 1, Telemetry.MAX_MESSAGE_LENGTH)
            v1 = v2
        end
    end

    AvatarExperienceAnalytics.sendAXCounterV2(a1, v1)
end