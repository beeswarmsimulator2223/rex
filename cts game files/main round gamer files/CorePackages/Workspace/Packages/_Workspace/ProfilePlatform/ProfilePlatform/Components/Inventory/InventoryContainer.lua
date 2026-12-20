-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Inventory.InventoryContainer
-- Decompile time: 8.59 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Constants = require(ProfilePlatform.Common.Constants)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Url = require(Parent.Http).Url
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Enums = require(ProfilePlatform.Common.Enums)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local NetworkingCatalog = require(ProfilePlatform.Networking.NetworkingCatalog)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useMarketplaceAnalyticsContext = require(ProfilePlatform.Hooks.useMarketplaceAnalyticsContext)
local AssetsCarousel = require(ProfilePlatform.Components.AssetsCarousel)

require(ProfilePlatform.Common.AssetInfo)

local FFlagProfilePlatformUseCatalogItemOpenedNewFields = require(ProfilePlatform.Flags.FFlagProfilePlatformUseCatalogItemOpenedNewFields)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 38
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val), useDispatch (val)
    -- upvalues: useLocalization (val), TextKeys (val), useMarketplaceAnalyticsContext (val), React (val)
    -- upvalues: EventNames (val), FFlagProfilePlatformUseCatalogItemOpenedNewFields (val), Enums (val)
    -- upvalues: useProfileJsonComponent (val), useSelector (val), Constants (val), AppPage (val), Url (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), NetworkingCatalog (val)
    -- upvalues: AssetsCarousel (val)
    -- types: a1: table
    local u2 = useProfileWrapperContext()
    local u4 = useProfileAnalyticsContext()
    local profileId = u2.profileId
    local u7 = useDispatch()
    local v1 = useLocalization({inventory = TextKeys.Inventory})
    local u14 = useMarketplaceAnalyticsContext()
    local useCallback = React.useCallback
    local v2 = {u4, u2.navigateTo.itemDetails, u2.externalAnalytics.catalogAnalytics}
    local v3 = useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 50
            -- upvalues: u2 (val), u4 (val), EventNames (upval)
            -- upvalues: FFlagProfilePlatformUseCatalogItemOpenedNewFields (upval), Enums (upval), u14 (val)
            -- types: a1: string, a2: string, a3: string?, a4: string?, a5: number?
            local v1
            u2.navigateTo.itemDetails(a1)

            local fireAnalyticsEvent = u4.fireAnalyticsEvent
            local CatalogItemOpened = EventNames.CatalogItemOpened

            if not FFlagProfilePlatformUseCatalogItemOpenedNewFields then
                v1 = {positionInComponent = tostring(a5)}
                v1.component = tostring(Enums.Components.Inventory)
                v1.itemId = tostring(a1)
            else
                v1 = {
                    btnContext = tostring(Enums.Components.Inventory),
                    btnUnitId = tostring(a1),
                    btnSortPosition = tostring(a5),
                }
            end

            fireAnalyticsEvent(CatalogItemOpened, v1)
            u2.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(u14, a1, a2, Enums.Components.Inventory, a5)
        end,
        v2
    )
    local assets = useProfileJsonComponent(Enums.Components.Inventory).assets

    if not assets then
        assets = {}
    end

    local u34 = useSelector(function(a1) -- Line: 83; upvalues: Constants (upval)
        return a1[Constants.RODUX_KEY].AssetDetails or {}
    end)
    local v4 = {assets, u34}
    local v5 = React.useMemo(
        function() -- Line: 87; upvalues: assets (val), u34 (val)
            local v1
            local v2 = {}

            for i, j in assets do
                v1 = u34[tostring(j.assetId)]

                if v1 then
                    v1.itemType = j.itemType
                    table.insert(v2, v1)
                end
            end

            return v2
        end,
        v4
    )
    local v6 = React.useCallback(function()
        -- Line: 100
        -- upvalues: AppPage (upval), Url (upval), profileId (val), TextKeys (upval), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), u7 (val), NavigateDown (upval)
        local v1 = {
            name = AppPage.GenericWebPage,
            detail = string.format("%susers/%s/inventory", Url.BASE_URL, profileId),
            extraProps = {titleKey = TextKeys.Inventory},
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        u7(NavigateDown(v1))
    end)
    local v7 = {assets, u7}

    React.useEffect(
        function() -- Line: 115; upvalues: u7 (val), NetworkingCatalog (upval), assets (val)
            u7(NetworkingCatalog.GetItemAndBundleDetails.API(assets))
        end,
        v7
    )

    if #v5 > 0 then
        return (React.createElement(
            AssetsCarousel,
            {
                title = v1.inventory,
                layoutOrder = a1.layoutOrder,
                assets = v5,
                openItemDetails = v3,
                onActivateHeader = v6,
            }
        ))
    end

    return nil
end