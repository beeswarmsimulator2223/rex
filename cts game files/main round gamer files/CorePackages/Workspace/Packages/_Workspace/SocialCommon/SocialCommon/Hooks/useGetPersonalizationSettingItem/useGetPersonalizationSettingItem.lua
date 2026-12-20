-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useGetPersonalizationSettingItem.useGetPersonalizationSettingItem
-- Decompile time: 5.18 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy
local IconName = (require(Parent.Foundation)).Enums.IconName
local SocialPersonalizationSurfaceKeys = require(SocialCommon.Enums.SocialPersonalizationSurfaceKeys)
local Gear = IconName.Gear
local u28 = {}

u28[SocialPersonalizationSurfaceKeys.Friends_AddFriends_PeopleYouMayKnow] = function(a1) -- Line: 22
    return a1.getShowInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow()
end

u28[SocialPersonalizationSurfaceKeys.Home_PeopleYouMayKnow] = function(a1) -- Line: 25
    return a1.getShowInContextPersonalizedRecommendationsHomePeopleYouMayKnow()
end

u28[SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search] = function(a1) -- Line: 28
    return a1.getShowInContextPersonalizedRecommendationsFriendsAddFriendsSearch()
end

u28[SocialPersonalizationSurfaceKeys.Search_Omnisearch_People] = function(a1) -- Line: 31
    return a1.getShowInContextPersonalizedRecommendationsSearchOmnisearchPeople()
end

return function(a1)
    -- Line: 44
    -- upvalues: useAppPolicy (val), u28 (val), useLocalization (val), React (val), Gear (val)
    -- types: a1: table
    local surfaceKey = a1.surfaceKey
    local openPersonalizationSettings = a1.openPersonalizationSettings
    local u5 = useAppPolicy(function(a1) -- Line: 48; upvalues: u28 (upval), surfaceKey (val)
        if not a1.getShowInContextPersonalizedRecommendationsSettings() then
            return false
        end

        local v1 = u28[surfaceKey]

        if v1 then
            return (v1(a1))
        end

        return false
    end)
    local personalizationSettingsLabel = useLocalization({personalizationSettingsLabel = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"}).personalizationSettingsLabel

    return React.useMemo(
        function()
            -- Line: 61
            -- upvalues: u5 (val), Gear (upval), personalizationSettingsLabel (val), openPersonalizationSettings (val)
            -- upvalues: surfaceKey (val)
            if not u5 then
                return nil
            end

            return {
                id = "personalizationSettings",
                icon = Gear,
                text = personalizationSettingsLabel,
                onActivated = function() -- Line: 69; upvalues: openPersonalizationSettings (upval), surfaceKey (upval)
                    openPersonalizationSettings(surfaceKey)
                end,
            }
        end,
        {u5, personalizationSettingsLabel, surfaceKey, openPersonalizationSettings}
    )
end