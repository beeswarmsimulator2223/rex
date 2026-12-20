-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.ProfileTypes.mergeProfileStateAndResponse
-- Decompile time: 4.18 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)

require(ProfilePlatform.Common.Enums)
require(ProfilePlatform.Common.Types)

local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local FFlagProfilePlatformEnableLazyLoadingComponents = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableLazyLoadingComponents)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: getDeepValue (val), FFlagProfilePlatformEnableLazyLoadingComponents (val), Cryo (val)
    -- types: a3: table?
    local v1 = getDeepValue(a1, (("%*"):format(a2.profileId))) or {}
    local componentOrdering = if not FFlagProfilePlatformEnableLazyLoadingComponents then
        a2.componentOrdering or v1.componentOrdering
    else
        if not a2.onlyEssentialComponents then
            a2.componentOrdering or v1.componentOrdering
        else
            v1.componentOrdering or a2.componentOrdering
    local components = v1.components or {}
    local v2 = {}

    for i, j in a3 or {} do
        v2[j] = Cryo.None
    end

    return Cryo.Dictionary.join(
        a1,
        {
            [a2.profileId] = {
                profileType = a2.profileType,
                profileId = a2.profileId,
                componentOrdering = componentOrdering,
                components = Cryo.Dictionary.join(components, a2.components, v2),
            },
        }
    )
end