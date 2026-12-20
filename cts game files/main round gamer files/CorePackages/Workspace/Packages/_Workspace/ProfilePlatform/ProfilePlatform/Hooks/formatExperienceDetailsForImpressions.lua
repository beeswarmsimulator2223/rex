-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.formatExperienceDetailsForImpressions
-- Decompile time: 1.43 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)

require(ProfilePlatform.Common.Types)

return function(a1) -- Line: 9; upvalues: Cryo (val); types: a1: table?
    if not a1 then
        return {}
    end

    return Cryo.Dictionary.map(
        a1,
        function(a1) -- Line: 14
            return {
                id = a1.experienceId,
                universeId = tonumber(a1.experienceId),
                placeId = tonumber(a1.rootPlaceId),
            }
        end
    )
end