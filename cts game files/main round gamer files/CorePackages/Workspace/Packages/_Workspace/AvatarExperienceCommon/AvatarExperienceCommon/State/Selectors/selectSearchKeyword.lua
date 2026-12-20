-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectSearchKeyword
-- Decompile time: 2.70 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local FFlagUseNavigationSelectors = require(Parent.SharedFlags).FFlagUseNavigationSelectors
local FFlagSignalsNavP3gAvatarExperience = require(Parent.SharedFlags).FFlagSignalsNavP3gAvatarExperience
local Selectors = require(Parent.NavigationRodux).Selectors
local GetLegacyNavigationStore = require(Parent.NavigationRodux).GetLegacyNavigationStore
local selectCurrentAvatarRoute = require(AvatarExperienceCommon.State.Selectors.selectCurrentAvatarRoute)

return function(a1)
    -- Line: 10
    -- upvalues: FFlagSignalsNavP3gAvatarExperience (val), GetLegacyNavigationStore (val)
    -- upvalues: FFlagUseNavigationSelectors (val), Selectors (val), selectCurrentAvatarRoute (val), AvatarScreen (val)
    local Navigation = if not FFlagSignalsNavP3gAvatarExperience then
        if not FFlagUseNavigationSelectors then
            a1.Navigation and a1.Navigation.currentRoute
        else
            a1.Navigation and Selectors.selectCurrentRoactNavigationRoute(a1)
    else
        GetLegacyNavigationStore(false).getCurrentRoute(false)
    local params = Navigation
        and Navigation.params
            and Navigation.params.searchParams
                and Navigation.params.searchParams.searchKeyword

    if params then
        return params
    end

    local v1 = selectCurrentAvatarRoute(a1)

    if v1 and v1.name == AvatarScreen.CatalogSearch then
        local key = v1.key
        return a1.Search
            and a1.Search.SearchesInCatalog
                and a1.Search.SearchesInCatalog[key]
                    and a1.Search.SearchesInCatalog[key].keyword
    end

    return nil
end