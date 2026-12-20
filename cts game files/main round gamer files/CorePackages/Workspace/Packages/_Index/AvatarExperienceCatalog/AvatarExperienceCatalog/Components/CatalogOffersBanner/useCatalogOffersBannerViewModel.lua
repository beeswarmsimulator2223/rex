-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogOffersBanner.useCatalogOffersBannerViewModel
-- Decompile time: 8.60 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local useNetworking = require(Parent.AvatarExperienceCommon).Hooks.useNetworking
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingElementNameEnums = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface

require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.MarketplaceOffersBannerTypes)

local marketplaceOffersBannerDisplay = require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.marketplaceOffersBannerDisplay)
local useAXCatalogStoreContext = require(AvatarExperienceCatalog.Context.useAXCatalogStoreContext)

require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)

local catalogOffersBannerImpressionsStore = require(AvatarExperienceCatalog.Stores.catalogOffersBannerImpressionsStore)
local useCatalogOffersBannerDismissHydration = require(AvatarExperienceCatalog.Hooks.useCatalogOffersBannerDismissHydration)
local useCatalogOffersBannerOffersFetch = require(AvatarExperienceCatalog.Hooks.useCatalogOffersBannerOffersFetch)
local catalogOffersBannerAppStorage = require(AvatarExperienceCatalog.Utils.catalogOffersBannerAppStorage)

require(script.Parent.CatalogOffersBannerView)

local CatalogOffersBannerOfferModals = require(script.Parent.CatalogOffersBannerOfferModals)
local getMarketplaceOffersBannerOfferDisplayId = marketplaceOffersBannerDisplay.getMarketplaceOffersBannerOfferDisplayId
local getMarketplaceOffersBannerOfferDisplayTitle = marketplaceOffersBannerDisplay.getMarketplaceOffersBannerOfferDisplayTitle
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogOffersAutoOpenFTUXSheet = AvatarExperienceFlags.FFlagAXCatalogOffersAutoOpenFTUXSheet
local FFlagAXUpdateOffersEndsUIWithBadge = AvatarExperienceFlags.FFlagAXUpdateOffersEndsUIWithBadge

local function blendShiftFillForOpaqueGuiObject(a1, a2) -- Line: 69; types: a1: table, a2: userdata
    local v1 = 1 - math.clamp(a1.Transparency, 0, 1)
    return Color3.new(a1.Color3.R * v1 + a2.R * (1 - v1), a1.Color3.G * v1 + a2.G * (1 - v1), a1.Color3.B * v1 + a2.B * (1 - v1))
end

return function(a1)
    -- Line: 97
    -- upvalues: useAXCatalogStoreContext (val), useNetworking (val), useTokens (val), React (val)
    -- upvalues: useLocalization (val), catalogOffersBannerAppStorage (val)
    -- upvalues: getMarketplaceOffersBannerOfferDisplayId (val), useSignalState (val)
    -- upvalues: FFlagAXCatalogOffersAutoOpenFTUXSheet (val), useCatalogOffersBannerDismissHydration (val)
    -- upvalues: useCatalogOffersBannerOffersFetch (val), getMarketplaceOffersBannerOfferDisplayTitle (val)
    -- upvalues: catalogOffersBannerImpressionsStore (val), sendUnifiedEventLog (val), UnifiedEventLogEnums (val)
    -- upvalues: UnifiedLoggingSurface (val), UnifiedLoggingElementNameEnums (val), HttpService (val)
    -- upvalues: CatalogOffersBannerOfferModals (val), FFlagAXUpdateOffersEndsUIWithBadge (val)
    -- upvalues: blendShiftFillForOpaqueGuiObject (val)
    -- types: a1: table
    local catalogOffersBannerStore = useAXCatalogStoreContext().catalogOffersBannerStore
    local v1 = useNetworking()
    local v2 = useTokens()
    local u11, u12 = React.useState(nil)
    local u16, u17 = React.useState(nil)
    local v3, u22 = React.useState(false)
    local v4, u27 = React.useState(false)
    local v5 = useLocalization({okModalButton = "CommonUI.Controls.Action.OK"})
    local v6 = React.useCallback(
        function() -- Line: 119; upvalues: u27 (val), u22 (val), u17 (val)
            u27(false)
            u22(false)
            u17(nil)
        end,
        {}
    )
    local v7 = {u11}
    local v8 = React.useCallback(
        function()
            -- Line: 125
            -- upvalues: u11 (val), catalogOffersBannerAppStorage (upval)
            -- upvalues: getMarketplaceOffersBannerOfferDisplayId (upval), u17 (val), u22 (val)
            if u11 and u11.modal then
                catalogOffersBannerAppStorage.writeSeenOfferSheetForCurrentOffer(getMarketplaceOffersBannerOfferDisplayId(u11))
                u17(u11.modal)
                u22(true)
            end
        end,
        v7
    )
    local v9 = React.useCallback(
        function() -- Line: 133; upvalues: u27 (val)
            u27(true)
        end,
        {}
    )
    v7 = React.useCallback(
        function() -- Line: 137; upvalues: u27 (val)
            u27(false)
        end,
        {}
    )
    local u54 = useSignalState(catalogOffersBannerStore.getPayload)
    local u57 = useSignalState(catalogOffersBannerStore.getDismissed)
    local v10 = {u54}

    React.useLayoutEffect(
        function() -- Line: 144; upvalues: u54 (val), catalogOffersBannerAppStorage (upval), u12 (val)
            u12(if u54 ~= nil then catalogOffersBannerAppStorage.resolveVisibleOffer(u54) else nil)
        end,
        v10
    )

    local v11 = {u16, u11, if not u11 then nil else getMarketplaceOffersBannerOfferDisplayId(u11)}
    React.useEffect(
        function()
            -- Line: 152
            -- upvalues: u11 (val), u16 (val), getMarketplaceOffersBannerOfferDisplayId (upval)
            -- upvalues: FFlagAXCatalogOffersAutoOpenFTUXSheet (upval), catalogOffersBannerAppStorage (upval), u17 (val)
            -- upvalues: u22 (val)
            if u11 ~= nil and u11.modal ~= nil then
                if u16 ~= nil then
                    return
                end

                local v1 = getMarketplaceOffersBannerOfferDisplayId(u11)

                if FFlagAXCatalogOffersAutoOpenFTUXSheet
                    and catalogOffersBannerAppStorage.shouldAutoOpenOfferSheetForCurrentOffer(v1) then
                    catalogOffersBannerAppStorage.writeSeenOfferSheetForCurrentOffer(v1)
                    u17(u11.modal)
                    u22(true)
                end
            end
        end,
        v11
    )

    useCatalogOffersBannerDismissHydration(catalogOffersBannerStore, u54)
    useCatalogOffersBannerOffersFetch(catalogOffersBannerStore, v1)

    local u95 = if u11 == nil then nil else getMarketplaceOffersBannerOfferDisplayTitle(u11)
    local useEffect_2 = React.useEffect
    local v12 = {u57, u95, a1.onBannerVisibleChanged}

    useEffect_2(
        function() -- Line: 176; upvalues: a1 (val), u95 (val), u57 (val)
            local onBannerVisibleChanged = a1.onBannerVisibleChanged

            if onBannerVisibleChanged then
                local v1 = false

                if u95 ~= nil then
                    v1 = not u57
                end

                onBannerVisibleChanged(v1)
            end
        end,
        v12
    )

    v12 = {u57, u11, u95}
    React.useEffect(
        function()
            -- Line: 184
            -- upvalues: u57 (val), u11 (val), u95 (val), catalogOffersBannerImpressionsStore (upval)
            -- upvalues: sendUnifiedEventLog (upval), UnifiedEventLogEnums (upval), UnifiedLoggingSurface (upval)
            -- upvalues: UnifiedLoggingElementNameEnums (upval), HttpService (upval)
            if not u57
                and u11
                and u95
                and u11.offerId
                and not catalogOffersBannerImpressionsStore.hasSeenOfferId(u11.offerId) then
                catalogOffersBannerImpressionsStore.addOfferId(u11.offerId)

                sendUnifiedEventLog({
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
                    surface = UnifiedLoggingSurface.CATALOG,
                    elementName = UnifiedLoggingElementNameEnums.CATALOG_OFFERS_BANNER,
                    elementMetadata = HttpService:JSONEncode({offerId = u11.offerId}),
                })
            end
        end,
        v12
    )

    if not u57 and u54 ~= nil and u11 ~= nil and u95 ~= nil then
        v10 = u11.modal ~= nil
        v11 = if not u16 then
            nil
        else
            React.createElement(
                CatalogOffersBannerOfferModals,
                {
                    modal = u16,
                    offersModalOpen = v3,
                    termsModalOpen = v4,
                    okButtonText = v5.okModalButton,
                    onCloseOffersModal = v6,
                    onOpenTermsModal = v9,
                    onCloseTermsModal = v7,
                }
            )
        local v13 = if not FFlagAXUpdateOffersEndsUIWithBadge then
            nil
        else
            {
                Transparency = 0,
                Color3 = blendShiftFillForOpaqueGuiObject(v2.Color.Shift.Shift_200, v2.Color.Surface.Surface_0.Color3),
            }

        return {
            status = "visible",
            viewProps = {
                rootTags = if not FFlagAXUpdateOffersEndsUIWithBadge then
                    "col auto-y size-full-0 bg-shift-200"
                else
                    "col auto-y size-full-0",
                backgroundStyle = if not FFlagAXUpdateOffersEndsUIWithBadge then nil else v13,
                Size = a1.Size,
                Position = a1.Position,
                iconName = u11.icon,
                expirationTimeInUTC = if not FFlagAXUpdateOffersEndsUIWithBadge then nil else u11.expirationTimeInUTC,
                iconEmphasisStyle = v2.Color.System.Emphasis,
                titleContentEmphasisStyle = v2.Color.Content.Emphasis,
                titleText = u95,
                onCloseActivated = function()
                    -- Line: 221
                    -- upvalues: catalogOffersBannerAppStorage (upval), getMarketplaceOffersBannerOfferDisplayId (upval)
                    -- upvalues: u11 (val), u54 (val), u12 (val), catalogOffersBannerStore (val)
                    catalogOffersBannerAppStorage.writeDismissedForCurrentOffer(getMarketplaceOffersBannerOfferDisplayId(u11))

                    local v1 = catalogOffersBannerAppStorage.resolveVisibleOffer(u54)
                    u12(v1)

                    if v1 == nil then
                        catalogOffersBannerStore.setDismissed(true)
                    end
                end,
                offerModalTapAreaEnabled = v10,
                onOfferBannerActivated = if not v10 then nil else v8,
            },
            modals = v11,
        }
    end

    return {status = "hidden"}
end