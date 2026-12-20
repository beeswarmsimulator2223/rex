-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectCurrentAvatarRoute
-- Decompile time: 1.58 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local FFlagUseNavigationSelectors = require(Parent.SharedFlags).FFlagUseNavigationSelectors
local FFlagSignalsNavP3gAvatarExperience = require(Parent.SharedFlags).FFlagSignalsNavP3gAvatarExperience
local Selectors = require(Parent.NavigationRodux).Selectors
local GetLegacyNavigationStore = (require(Parent.NavigationRodux)).GetLegacyNavigationStore

return function(a1)
    -- Line: 8
    -- upvalues: FFlagSignalsNavP3gAvatarExperience (val), GetLegacyNavigationStore (val)
    -- upvalues: FFlagUseNavigationSelectors (val), Selectors (val)
    local Navigation = if not FFlagSignalsNavP3gAvatarExperience then
        if not FFlagUseNavigationSelectors then
            a1.Navigation and a1.Navigation.currentRoute
        else
            a1.Navigation and Selectors.selectCurrentRoactNavigationRoute(a1)
    else
        GetLegacyNavigationStore(false).getCurrentRoute(false)
    local params = Navigation and Navigation.params and Navigation.params.fromAvatarRoute

    return params and params.current
end