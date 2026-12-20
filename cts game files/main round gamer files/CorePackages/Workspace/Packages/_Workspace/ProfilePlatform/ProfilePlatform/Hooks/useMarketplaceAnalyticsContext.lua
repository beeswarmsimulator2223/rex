-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useMarketplaceAnalyticsContext
-- Decompile time: 1.84 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)

return function()
    -- Line: 13
    -- upvalues: useProfileWrapperContext (val), React (val), Enums (val), Contexts (val), AppPage (val)
    local u1 = useProfileWrapperContext()
    return React.useMemo(
        function() -- Line: 16; upvalues: u1 (val), Enums (upval), Contexts (upval), AppPage (upval)
            if u1.profileType == Enums.ProfileTypes.Community then
                return Contexts.CommunityProfile
            end

            if u1.profileType == Enums.ProfileTypes.User then
                return Contexts.PlayerProfile
            end

            return AppPage.ProfilePlatform
        end,
        {u1.profileType}
    )
end