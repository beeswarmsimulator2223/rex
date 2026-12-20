-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileJson
-- Decompile time: 2.06 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Constants = require(ProfilePlatform.Common.Constants)
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)

return function()
    -- Line: 10
    -- upvalues: useProfileWrapperContext (val), useSelector (val), getDeepValue (val), Constants (val)
    local v1 = useProfileWrapperContext()
    local profileId = v1.profileId
    local profileType = v1.profileType

    return useSelector(function(a1)
        -- Line: 15
        -- upvalues: getDeepValue (upval), Constants (upval), profileType (val), profileId (val)
        return getDeepValue(a1, (("%*.Profiles.%*.%*"):format(Constants.RODUX_KEY, profileType, profileId)))
            or {}
    end)
end