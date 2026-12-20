-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CurrentlyWearing.CurrentlyWearingCarousel
-- Decompile time: 13.74 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Constants = require(ProfilePlatform.Common.Constants)
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Enums = require(ProfilePlatform.Common.Enums)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useMarketplaceAnalyticsContext = require(ProfilePlatform.Hooks.useMarketplaceAnalyticsContext)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(ProfilePlatform.Common.AssetInfo)

local NetworkingCatalog = require(ProfilePlatform.Networking.NetworkingCatalog)
local FFlagProfilePlatformEnableInventory = require(Parent.SharedFlags).FFlagProfilePlatformEnableInventory
local FFlagProfilePlatformEnableStore = require(Parent.SharedFlags).FFlagProfilePlatformEnableStore
local FFlagProfilePlatformUseCatalogItemOpenedNewFields = require(ProfilePlatform.Flags.FFlagProfilePlatformUseCatalogItemOpenedNewFields)
local FFlagAddIEMProfilePage = require(Parent.SharedFlags).FFlagAddIEMProfilePage
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagProfileInspectAvatarCWEntry = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarCWEntry)
local GetInspectAvatarTooltipStore = require(ProfilePlatform.Stores.GetInspectAvatarTooltipStore)
local FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 = require(ProfilePlatform.Flags.FFlagSocialEnableProfileInspectAndBuyAnalyticsV2)
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local IXPService = game:GetService("IXPService")
local u113 = game:DefineFastString("SocialProfileCurrentlyWearingClickThroughLayer", "Social.ProfileCurrentlyWearingClickThrough")
local AssetsCarousel = require(ProfilePlatform.Components.AssetsCarousel)

return function(a1)
    -- Line: 47
    -- upvalues: useDispatch (val), useProfileWrapperContext (val), useProfileAnalyticsContext (val)
    -- upvalues: FFlagProfilePlatformEnableInventory (val), useLocalization (val), TextKeys (val)
    -- upvalues: useMarketplaceAnalyticsContext (val), FFlagAddIEMProfilePage (val)
    -- upvalues: FFlagProfileInspectAvatarCWEntry (val), useLocalUserId (val), Enums (val), useNavigation (val)
    -- upvalues: React (val), GetInspectAvatarTooltipStore (val), FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 (val)
    -- upvalues: EventNames (val), IXPService (val), u113 (val), FFlagProfilePlatformEnableStore (val)
    -- upvalues: FFlagProfilePlatformUseCatalogItemOpenedNewFields (val), useProfileJsonComponent (val), Constants (val)
    -- upvalues: useSelector (val), NetworkingCatalog (val), AssetsCarousel (val), FFlagAXEnableProfileTab (val)
    -- types: a1: table
    local v1
    local u2 = useDispatch()
    local u4 = useProfileWrapperContext()
    local u6 = useProfileAnalyticsContext()
    local v2 = if not FFlagProfilePlatformEnableInventory then
        nil
    else
        useLocalization({currentlyWearing = TextKeys.CurrentlyWearing})
    local u15 = useMarketplaceAnalyticsContext()
    local source = if not FFlagAddIEMProfilePage then nil else u4.sourceInfo.source
    local v3 = if not FFlagProfileInspectAvatarCWEntry then nil else useLocalUserId()
    local v4 = if not FFlagProfileInspectAvatarCWEntry then
        nil
    else
        (tostring(u4.profileId)) == tostring(v3)
    local v5 = FFlagProfileInspectAvatarCWEntry
        and not v4 and source ~= Enums.Sources.InExperienceProfile
    local u54 = if not FFlagProfileInspectAvatarCWEntry then nil else useNavigation()

    if not FFlagProfileInspectAvatarCWEntry then
        v1 = nil
    else
        local v6 = {u54, if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then nil else u6}
        v1 = React.useCallback(
            function()
                -- Line: 72
                -- upvalues: GetInspectAvatarTooltipStore (upval)
                -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 (upval), u6 (val), EventNames (upval)
                -- upvalues: u54 (val), Enums (upval)
                GetInspectAvatarTooltipStore(false).permanentlyDismiss()

                if FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
                    u6.fireAnalyticsEvent(EventNames.CurrentlyWearingHeaderButton)
                end

                u54.navigate(Enums.Screens.InspectAvatarSheet)
            end,
            v6
        )
    end

    local useCallback_2 = React.useCallback
    local v7 = {
        u4.navigateTo.itemOrBundleDetails,
        u4.externalAnalytics.catalogAnalytics,
        u4.navigateTo.tryOnItem,
        u4.navigateTo.inspectAvatar,
        source,
    }
    local v8 = useCallback_2(
        function(a1, a2, a3, a4, a5)
            -- Line: 87
            -- upvalues: FFlagAddIEMProfilePage (upval), source (val), Enums (upval), u4 (val), IXPService (upval)
            -- upvalues: u113 (upval), FFlagProfilePlatformEnableStore (upval), u6 (val), EventNames (upval)
            -- upvalues: FFlagProfilePlatformUseCatalogItemOpenedNewFields (upval), u15 (val)
            -- types: a1: string, a2: string, a3: string?, a4: string?, a5: number?
            local v1

            if FFlagAddIEMProfilePage and source == Enums.Sources.InExperienceProfile then
                u4.navigateTo.inspectAvatar()
                return
            end

            u4.navigateTo.itemOrBundleDetails(a1, a2)
            IXPService:LogFlagLinkedUserLayerExposure(u113)

            if not FFlagProfilePlatformEnableStore then
                u6.fireAnalyticsEvent(EventNames.CatalogItemOpened)
                u4.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(u15, a1, a2)

                return
            end

            local fireAnalyticsEvent = u6.fireAnalyticsEvent
            local CatalogItemOpened = EventNames.CatalogItemOpened

            if not FFlagProfilePlatformUseCatalogItemOpenedNewFields then
                v1 = {
                    source = tostring(Enums.Components.CurrentlyWearing),
                    positionInComponent = tostring(a5),
                }
                v1.component = tostring(Enums.Components.CurrentlyWearing)
                v1.itemId = tostring(a1)
            else
                v1 = {
                    btnContext = tostring(Enums.Components.CurrentlyWearing),
                    btnUnitId = tostring(a1),
                    btnSortPosition = tostring(a5),
                }
            end

            fireAnalyticsEvent(CatalogItemOpened, v1)
            u4.externalAnalytics.catalogAnalytics.clickCatalogItemFromProfile(u15, a1, a2, tostring(Enums.Components.CurrentlyWearing), a5)
        end,
        v7
    )
    local assets = useProfileJsonComponent(Enums.Components.CurrentlyWearing).assets

    if not assets then
        assets = {}
    end

    local v9 = {assets}
    local v10 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 138; upvalues: Constants (upval), assets (val), Enums (upval)
                local v1
                local BundleDetails = a1[Constants.RODUX_KEY].BundleDetails or {}
                local AssetDetails = a1[Constants.RODUX_KEY].AssetDetails or {}
                local v2 = {}
                local v3 = 1
                local v4 = nil
                local v5 = nil

                for i, j in assets, v4, v5 do
                    v1 = if j.itemType ~= Enums.ItemTypes.Bundle then
                        AssetDetails[tostring(j.assetId)]
                    else
                        BundleDetails[tostring(j.assetId)]

                    if v1 then
                        v1.itemType = j.itemType
                        v2[v3] = v1
                        v3 = v3 + 1
                    end
                end

                return v2
            end,
            v9
        ))
    )
    local v11 = {assets, u2}

    React.useEffect(
        function() -- Line: 161; upvalues: assets (val), u2 (val), NetworkingCatalog (upval)
            if #assets > 0 then
                u2(NetworkingCatalog.GetItemAndBundleDetails.API(assets))
            end
        end,
        v11
    )

    if #v10 > 0 then
        return (React.createElement(
            AssetsCarousel,
            {
                title = if not FFlagProfilePlatformEnableInventory then nil else v2.currentlyWearing,
                layoutOrder = a1.layoutOrder,
                assets = v10,
                openItemDetails = v8,
                onActivateHeader = if not v5 then nil else v1,
                tileVariant = if not FFlagAXEnableProfileTab then nil else u4.currentlyWearingVariant,
            }
        ))
    end

    return nil
end