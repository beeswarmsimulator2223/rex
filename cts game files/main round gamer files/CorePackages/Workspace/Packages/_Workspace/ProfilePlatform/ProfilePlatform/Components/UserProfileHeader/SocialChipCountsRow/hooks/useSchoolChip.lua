-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow.hooks.useSchoolChip
-- Decompile time: 5.82 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local Navigation = require(Parent.Navigation)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Common.Types)

local TextKeys = require(ProfilePlatform.Common.TextKeys)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useNavigation = Navigation.useNavigation
local useLocalization = Localization.Hooks.useLocalization
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts

return function(a1)
    -- Line: 24
    -- upvalues: useNavigation (val), useProfileJsonComponent (val), Enums (val), useLocalization (val), TextKeys (val)
    -- upvalues: React (val), EventNames (val), AppPage (val), Contexts (val)
    local u2 = useNavigation()
    local school = useProfileJsonComponent(Enums.Components.UserProfileHeader).school
    local u13 = useLocalization({classmates = TextKeys.Classmates})
    local v1 = {school, u13}
    local u20 = React.useMemo(
        function() -- Line: 32; upvalues: school (val), u13 (val)
            if if not school then nil else school.isSameSchool then
                return u13.classmates
            end

            return nil
        end,
        v1
    )
    local v2 = {a1, u2}
    local u27 = React.useCallback(
        function() -- Line: 40; upvalues: a1 (val), EventNames (upval), u2 (val), AppPage (upval), Contexts (upval)
            a1.fireAnalyticsEvent(EventNames.SchoolButton)

            u2.navigate(
                AppPage.Schools,
                {extraProps = {source = Contexts.PlayerProfile}}
            )
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 49; upvalues: u20 (val), u27 (val)
            if u20 == nil then
                return nil
            end

            return {layoutOrder = 0, isDisabled = false, text = u20, onActivated = u27}
        end,
        {u20, u27}
    )
end