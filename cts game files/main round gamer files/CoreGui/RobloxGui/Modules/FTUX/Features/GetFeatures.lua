-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Features.GetFeatures
-- Decompile time: 0.62 ms

local Parent = script.Parent.Parent
local Features = Parent.Features
local PlatformEnum = require(Parent.Enums.PlatformEnum)
local EnableSafetyBubbleDummy = require(Features.EnableSafetyBubbleDummy)

function GetFeatures(a1) -- Line: 8; upvalues: PlatformEnum (val), EnableSafetyBubbleDummy (val)
    if a1 == PlatformEnum.QuestVR then
        EnableSafetyBubbleDummy()
    end
end

return GetFeatures