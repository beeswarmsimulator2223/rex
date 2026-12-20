-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Models.ExperienceInfo
-- Decompile time: 0.96 ms

local CorePackages = game:GetService("CorePackages")
local MockId = require(script.Parent.Parent.MockId)
local PlayabilityStatusEnum = (require(CorePackages.Workspace.Packages.DiscoveryTypes)).PlayabilityStatusEnum

return {
    mock = function() -- Line: 26; upvalues: MockId (val), PlayabilityStatusEnum (val)
        return {
            universeId = MockId(),
            name = "",
            rootPlaceId = MockId(),
            isPlayable = true,
            playabilityStatus = PlayabilityStatusEnum.Playable,
        }
    end,
    fromGetPlayabilityStatus = function(a1) -- Line: 38
        return {
            universeId = tostring(a1.universeId),
            isPlayable = a1.isPlayable,
            playabilityStatus = a1.playabilityStatus,
        }
    end,
    fromGetExperienceInfo = function(a1) -- Line: 48
        return {
            universeId = tostring(a1.id),
            rootPlaceId = tostring(a1.rootPlaceId),
            name = a1.name,
        }
    end,
}