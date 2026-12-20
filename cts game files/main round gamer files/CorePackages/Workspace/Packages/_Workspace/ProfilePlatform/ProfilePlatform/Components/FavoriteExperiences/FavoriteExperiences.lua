-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.FavoriteExperiences.FavoriteExperiences
-- Decompile time: 24.17 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local Url = require(Parent.Http).Url
local NetworkingGames = require(ProfilePlatform.Networking.NetworkingGames)
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local SquareCollectionGridView = require(ProfilePlatform.BaseComponents.CollectionGridViews.SquareCollectionGridView)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useRenderExperienceTile = require(ProfilePlatform.Hooks.Tiles.useRenderExperienceTile)
local useRenderExperienceTile_DEPRECATED = require(ProfilePlatform.Hooks.Tiles.useRenderExperienceTile_DEPRECATED)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useSendItemImpressions = require(ProfilePlatform.Hooks.useSendItemImpressions)
local useGenerateImpressionsTag = require(ProfilePlatform.Hooks.useGenerateImpressionsTag)
local formatExperienceDetailsForImpressions = require(ProfilePlatform.Hooks.formatExperienceDetailsForImpressions)
local Enums = require(ProfilePlatform.Common.Enums)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local TextKeys = require(ProfilePlatform.Common.TextKeys)

require(ProfilePlatform.Common.Types)

local ContentType = require(Parent.UnifiedLogging).ContentType
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local SharedFlags = require(Parent.SharedFlags)
local u127 = game:DefineFastFlag("ProfilePlatformFavoritesNavigateToWeb_V2", false)
local u133 = game:DefineFastFlag("ProfilePlatformFavoritesEnableProfilePlatformClickAnalytics", false)
local FFlagProfilePlatformFavoritesEnableGameDetailAnalytics = SharedFlags.FFlagProfilePlatformFavoritesEnableGameDetailAnalytics
local FFlagProfilePlatformEnableImpressions = require(Parent.SharedFlags).FFlagProfilePlatformEnableImpressions
local FFlagProfilePlatformImproveGameDetailsAnalytics = require(Parent.SharedFlags).FFlagProfilePlatformImproveGameDetailsAnalytics
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u149 = {}

local function getSquareExperienceTileHeight(a1) -- Line: 65; types: a1: number
    return a1 + 42
end

local function useFavoriteExperiences(a1)
    -- Line: 69
    -- upvalues: useDispatch (val), useProfileJsonComponent (val), Enums (val), u149 (val), React (val), Cryo (val)
    -- upvalues: NetworkingGames (val), useSelector (val), getDeepValue (val)
    -- types: a1: string
    local u2 = useDispatch()
    local experiences = useProfileJsonComponent(Enums.Components.FavoriteExperiences).experiences

    if not experiences then
        experiences = u149
    end

    local v1 = {experiences}
    local u16 = React.useMemo(
        function() -- Line: 75; upvalues: Cryo (upval), experiences (val)
            return Cryo.List.map(
                experiences,
                function(a1, a2) -- Line: 76
                    return (tostring(a1.universeId))
                end
            )
        end,
        v1
    )
    local v2 = {u16}

    React.useEffect(
        function() -- Line: 81; upvalues: u16 (val), Cryo (upval), u2 (val), NetworkingGames (upval)
            if u16 ~= nil and not Cryo.isEmpty(u16) then
                u2(NetworkingGames.GetExperiencesDetails.API(u16)):catch(function(a1) -- Line: 83
                end)
            end
        end,
        v2
    )

    local u26 = useSelector(function(a1) -- Line: 89; upvalues: getDeepValue (upval), u149 (upval)
        return getDeepValue(a1, "ProfilePlatform.Games.byGameId") or u149
    end)
    local v3 = {u16, u26}
    v1 = React.useMemo(
        function() -- Line: 93; upvalues: u16 (val), u26 (val)
            local v1 = {}

            for i, j in u16 do
                if u26[j] then
                    table.insert(v1, u26[j])
                end
            end

            return v1
        end,
        v3
    )

    if experiences and #v1 == #u16 then
        return v1
    end

    return u149
end

return function(a1)
    -- Line: 114
    -- upvalues: useDispatch (val), useProfileWrapperContext (val), u133 (val), useProfileAnalyticsContext (val)
    -- upvalues: FFlagProfilePlatformEnableImpressions (val), useGenerateImpressionsTag (val), Enums (val)
    -- upvalues: useLocalization (val), TextKeys (val), React (val), EventNames (val), u127 (val), AppPage (val)
    -- upvalues: Url (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: getSquareExperienceTileHeight (val), useFavoriteExperiences (val)
    -- upvalues: FFlagProfilePlatformFavoritesEnableGameDetailAnalytics (val), useRoactService (val)
    -- upvalues: RoactAnalyticsCommonGameEvents (val), FFlagProfilePlatformImproveGameDetailsAnalytics (val)
    -- upvalues: useRenderExperienceTile (val), useRenderExperienceTile_DEPRECATED (val)
    -- upvalues: formatExperienceDetailsForImpressions (val), useSendItemImpressions (val), ContentType (val)
    -- upvalues: Cryo (val), SquareCollectionGridView (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1 = useProfileWrapperContext()
    local u8 = if not u133 then nil else useProfileAnalyticsContext()
    local v2 = if not FFlagProfilePlatformEnableImpressions then
        nil
    else
        useGenerateImpressionsTag(Enums.Components.FavoriteExperiences)
    local profileId = v1.profileId
    local v3 = useLocalization({title = TextKeys.Favorites})
    local v4 = if not u133 then nil else {profileId, u8}
    local v5 = React.useCallback(
        function()
            -- Line: 131
            -- upvalues: u133 (upval), u8 (val), EventNames (upval), u127 (upval), AppPage (upval), Url (upval)
            -- upvalues: profileId (val), TextKeys (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u2 (val), NavigateDown (upval)
            if u133 and u8 then
                u8.fireAnalyticsEvent(EventNames.FavoriteExperienceSeeAll)
            end

            if u127 then
                local v1 = {
                    name = AppPage.GenericWebPage,
                    detail = string.format("%susers/%s/favorites#!/places", Url.BASE_URL, profileId),
                    extraProps = {titleKey = TextKeys.Favorites},
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                u2(NavigateDown(v1, nil))
            end
        end,
        v4
    )
    local v6 = not u127
    local u46 = useFavoriteExperiences(profileId)
    local u51 = if not FFlagProfilePlatformFavoritesEnableGameDetailAnalytics then
        nil
    else
        useRoactService(RoactAnalyticsCommonGameEvents)
    local useCallback_2 = React.useCallback
    local v7 = if not FFlagProfilePlatformFavoritesEnableGameDetailAnalytics then
        {u8}
    else
        {u8, u46, u51, a1.layoutOrder}
    local v8 = useCallback_2(
        function(a1_2, a2, a3)
            -- Line: 165
            -- upvalues: u133 (upval), u8 (val), EventNames (upval)
            -- upvalues: FFlagProfilePlatformFavoritesEnableGameDetailAnalytics (upval), u46 (val), u51 (val)
            -- upvalues: AppPage (upval), a1 (val), FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
            -- upvalues: profileId (val)
            -- types: a2: number, a3: number?
            if u133 then
                u8.fireAnalyticsEvent(
                    EventNames.FavoriteExperienceOpened,
                    {experienceId = a1_2.experienceId, positionInComponent = a2}
                )
            end

            if FFlagProfilePlatformFavoritesEnableGameDetailAnalytics then
                local v1 = 0

                if u46 then
                    v1 = #u46
                end

                local v2 = if not FFlagProfilePlatformImproveGameDetailsAnalytics then nil else profileId
                u51.reportOpenGameDetailFromProfile(a1_2.rootPlaceId, a2, v1, a1_2.experienceId, AppPage.ProfilePlatform, a1.layoutOrder, a3 or 1, v2)
            end
        end,
        v7
    )
    local v9 = if not FFlagProfilePlatformEnableImpressions then
        useRenderExperienceTile_DEPRECATED("ProfileFavoriteExperienceTile", v8)
    else
        useRenderExperienceTile(v2, "ProfileFavoriteExperienceTile", v8)

    if not FFlagProfilePlatformEnableImpressions then
        v7 = nil
    else
        local v10 = {u46}
        v7 = React.useMemo(
            function() -- Line: 198; upvalues: formatExperienceDetailsForImpressions (upval), u46 (val)
                return formatExperienceDetailsForImpressions(u46)
            end,
            v10
        )
    end

    local v11 = if not FFlagProfilePlatformEnableImpressions then
        nil
    else
        useSendItemImpressions(v7, 3, ContentType.Game, a1.layoutOrder, Enums.Components.FavoriteExperiences)

    if not Cryo.isEmpty(u46) then
        return (React.createElement(
            SquareCollectionGridView,
            {
                getItemHeight = getSquareExperienceTileHeight,
                hideHeaderButton = v6,
                items = u46,
                layoutOrder = a1.layoutOrder,
                onActivateHeader = v5,
                renderItem = v9,
                title = v3.title,
                impressionsTag = if not FFlagProfilePlatformEnableImpressions then nil else v2,
                sendImpressions = if not FFlagProfilePlatformEnableImpressions then nil else v11,
                overrides = {numColumns = 3},
            }
        ))
    end

    return nil
end