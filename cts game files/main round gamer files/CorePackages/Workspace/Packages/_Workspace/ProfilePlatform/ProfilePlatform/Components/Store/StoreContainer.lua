-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Store.StoreContainer
-- Decompile time: 20.72 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local Constants = require(ProfilePlatform.Common.Constants)
local RoactUtils = require(Parent.RoactUtils)
local memoize = require(Parent.AppCommonLib).memoize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Enums = require(ProfilePlatform.Common.Enums)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local NetworkingCatalog = require(ProfilePlatform.Networking.NetworkingCatalog)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useMarketplaceAnalyticsContext = require(ProfilePlatform.Hooks.useMarketplaceAnalyticsContext)

require(ProfilePlatform.Common.AssetInfo)

local FFlagProfilePlatformNavigateToMarketplaceWebView = require(ProfilePlatform.Flags.FFlagProfilePlatformNavigateToMarketplaceWebView)
local Url = require(Parent.Http).Url
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagProfilePlatformUseCatalogItemOpenedNewFields = require(ProfilePlatform.Flags.FFlagProfilePlatformUseCatalogItemOpenedNewFields)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local GetFIntProfilePlatformMeTabStoreItemLimit = require(ProfilePlatform.Flags.GetFIntProfilePlatformMeTabStoreItemLimit)
local u103 = game:DefineFastInt("ProfilePlatformStoreItemLimit", 3)
local u109 = game:DefineFastFlag("ProfilePlatformHideStoreIfNoAssets", false)
local FFlagEnableCommunityProfileLoadingSkeletons = require(ProfilePlatform.Flags.FFlagEnableCommunityProfileLoadingSkeletons)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local HttpService = game:GetService("HttpService")
local StoreGrid = require(script.Parent.StoreGrid)
local StoreGridSkeleton = require(script.Parent.StoreGridSkeleton)
local u142 = memoize(function(a1, a2, a3) -- Line: 53; upvalues: Enums (val)
    local v1
    local v2 = {}
    local v3 = 1
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, a3

    for i, j in a1, v4, v5 do
        v1 = if j.itemType ~= Enums.ItemTypes.Bundle then
            v7[tostring(j.assetId)]
        else
            v6[tostring(j.assetId)]

        if v1 then
            v1.itemType = j.itemType
            v2[v3] = v1
            v3 = v3 + 1
        end
    end

    return v2
end)

return function(a1)
    -- Line: 76
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val), useDispatch (val), React (val)
    -- upvalues: FFlagEnableCommunityProfileLoadingSkeletons (val), useMarketplaceAnalyticsContext (val)
    -- upvalues: EventNames (val), FFlagProfilePlatformUseCatalogItemOpenedNewFields (val), Enums (val)
    -- upvalues: useProfileJsonComponent (val), Constants (val), u142 (val), useSelector (val)
    -- upvalues: FFlagAXEnableProfileTab (val), useProfileFormFactor (val)
    -- upvalues: GetFIntProfilePlatformMeTabStoreItemLimit (val), u103 (val), HttpService (val)
    -- upvalues: FFlagProfilePlatformNavigateToMarketplaceWebView (val), Url (val), AppPage (val), TextKeys (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), NetworkingCatalog (val)
    -- upvalues: StoreGridSkeleton (val), u109 (val), StoreGrid (val), Dash (val)
    -- types: a1: table
    local v1
    local u2 = useProfileWrapperContext()
    local u4 = useProfileAnalyticsContext()
    local u6 = useDispatch()
    local v2, u15 = React.useState(not not FFlagEnableCommunityProfileLoadingSkeletons)
    local u17 = useMarketplaceAnalyticsContext()
    local useCallback = React.useCallback
    local v3 = {
        u4,
        u2.navigateTo.itemOrBundleDetails,
        u2.externalAnalytics.catalogAnalytics,
    }
    local v4 = useCallback(
        function(a1, a2, a3)
            -- Line: 85
            -- upvalues: u2 (val), u4 (val), EventNames (upval)
            -- upvalues: FFlagProfilePlatformUseCatalogItemOpenedNewFields (upval), Enums (upval), u17 (val)
            -- types: a1: string, a2: string, a3: number?
            local v1
            u2.navigateTo.itemOrBundleDetails(a1, a2)

            local fireAnalyticsEvent = u4.fireAnalyticsEvent
            local CatalogItemOpened = EventNames.CatalogItemOpened

            if not FFlagProfilePlatformUseCatalogItemOpenedNewFields then
                v1 = {
                    source = tostring(Enums.Components.Store),
                    positionInComponent = tostring(a3),
                }
                v1.component = tostring(Enums.Components.Store)
                v1.itemId = tostring(a1)
            else
                v1 = {
                    btnContext = tostring(Enums.Components.Store),
                    btnUnitId = tostring(a1),
                    btnSortPosition = tostring(a3),
                }
            end

            fireAnalyticsEvent(CatalogItemOpened, v1)
            u2.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(u17, a1, a2, tostring(Enums.Components.Store), a3)
        end,
        v3
    )
    local assets = useProfileJsonComponent(Enums.Components.Store).assets

    if not assets then
        assets = {}
    end

    local v5 = {assets}
    local v6 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 119; upvalues: Constants (upval), u142 (upval), assets (val)
                return u142(
                    assets,
                    a1[Constants.RODUX_KEY].BundleDetails or {},
                    a1[Constants.RODUX_KEY].AssetDetails or {}
                )
            end,
            v5
        ))
    )
    v5 = if not FFlagAXEnableProfileTab then nil else useProfileFormFactor()
    local v7 = if not FFlagAXEnableProfileTab then nil else u2.forceFullView == true
    local v8 = if not FFlagAXEnableProfileTab then
        nil
    else
        v5.formFactor == Enums.ProfileFormFactor.Wide
    local v9 = if not FFlagAXEnableProfileTab then 3 else if not v7 then 3 else if not v8 then 3 else 6
    local name = useProfileJsonComponent(Enums.Components.Store).name
    local profileType = u2.profileType
    local profileId = u2.profileId
    local u110 = if profileType ~= Enums.ProfileTypes.Community then
        name
    else
        HttpService:UrlEncode(name)

    if not FFlagProfilePlatformNavigateToMarketplaceWebView then
        v1 = nil
    else
        local v10 = {u4, name, profileType, profileId}
        v1 = React.useCallback(
            function()
                -- Line: 160
                -- upvalues: u4 (val), EventNames (upval), profileType (val), Enums (upval), Url (upval)
                -- upvalues: profileId (val), u110 (val), AppPage (upval), TextKeys (upval)
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u6 (val)
                -- upvalues: NavigateDown (upval)
                u4.fireAnalyticsEvent(EventNames.StoreHeaderButton)

                local v1 = if profileType ~= Enums.ProfileTypes.Community then
                    string.format("%scatalog?CreatorName=%s", Url.BASE_URL, u110)
                else
                    string.format("%scommunities/%s/CommunityName/#!/store", Url.BASE_URL, profileId)
                local v2 = {
                    name = AppPage.GenericWebPage,
                    detail = v1,
                    extraProps = {titleKey = TextKeys.Store},
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v2))
                    return
                end

                u6(NavigateDown(v2))
            end,
            v10
        )
    end

    local useCallback_4 = React.useCallback
    local v11 = {u2.navigateTo.catalogSearch, name, u4}
    local v12 = useCallback_4(
        function() -- Line: 186; upvalues: u4 (val), EventNames (upval), u2 (val), name (val)
            u4.fireAnalyticsEvent(EventNames.StoreHeaderButton)
            u2.navigateTo.catalogSearch(name)
        end,
        v11
    )
    local v13 = {assets, u6}

    React.useEffect(
        function()
            -- Line: 198
            -- upvalues: u6 (val), NetworkingCatalog (upval), assets (val)
            -- upvalues: FFlagEnableCommunityProfileLoadingSkeletons (upval), u15 (val)
            (u6(NetworkingCatalog.GetItemAndBundleDetails.API(assets)):catch(function(a1) -- Line: 199
            end)):finally(function()
                -- Line: 199
                -- upvalues: FFlagEnableCommunityProfileLoadingSkeletons (upval), u15 (upval)
                if FFlagEnableCommunityProfileLoadingSkeletons then
                    u15(false)
                end
            end)
        end,
        v13
    )

    if FFlagEnableCommunityProfileLoadingSkeletons and v2 then
        return React.createElement(
            StoreGridSkeleton,
            {
                layoutOrder = a1.layoutOrder,
                numSkeletons = #assets,
                numColumns = if not FFlagAXEnableProfileTab then 3 else v9,
            }
        )
    end

    if u109 and #v6 == 0 then
        return nil
    end

    return React.createElement(
        StoreGrid,
        {
            layoutOrder = a1.layoutOrder,
            assets = Dash.slice(v6, 1, if not FFlagAXEnableProfileTab then u103 else if not v7 then u103 else if not v8 then u103 else GetFIntProfilePlatformMeTabStoreItemLimit()),
            numColumns = if not FFlagAXEnableProfileTab then 3 else v9,
            openItemDetails = v4,
            navigateToCatalogSearch = if not FFlagProfilePlatformNavigateToMarketplaceWebView then v12 else v1,
        }
    )
end