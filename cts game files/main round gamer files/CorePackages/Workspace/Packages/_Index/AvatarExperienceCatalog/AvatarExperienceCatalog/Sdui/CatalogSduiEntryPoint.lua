-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.CatalogSduiEntryPoint
-- Decompile time: 6.28 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

require(Parent.Foundation)

local fetchCatalogPage = require(script.Parent.fetchCatalogPage)
local useComponentBreakpointSize = require(script.Parent.Hooks.useComponentBreakpointSize)
local getCatalogConfigKey = require(script.Parent.Utils.getCatalogConfigKey)
local CatalogSduiPageContext = require(script.Parent.CatalogSduiPageContext)
local GetCatalogPageRequestIdStore = require(AvatarExperienceCatalog.Stores.GetCatalogPageRequestIdStore)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXSduiFeedPublishesBreakpoint = AvatarExperienceFlags.FFlagAXSduiFeedPublishesBreakpoint
local FFlagAXMarketplaceBreakpointMismatchCounter = AvatarExperienceFlags.FFlagAXMarketplaceBreakpointMismatchCounter
local FFlagAXSduiFeedMaintainScrollOnSeeAll = AvatarExperienceFlags.FFlagAXSduiFeedMaintainScrollOnSeeAll
local FFlagAXSduiPageVariantRequestId = AvatarExperienceFlags.FFlagAXSduiPageVariantRequestId
local FFlagAXSduiPublishRequestIdWithResponse = AvatarExperienceFlags.FFlagAXSduiPublishRequestIdWithResponse
local FFlagAXScrollTelemetryIntegration2 = (require(Parent.SharedFlags)).FFlagAXScrollTelemetryIntegration2

return React.forwardRef(function(a1, a2)
    -- Line: 51
    -- upvalues: useComponentBreakpointSize (val), FFlagAXSduiFeedPublishesBreakpoint (val)
    -- upvalues: FFlagAXMarketplaceBreakpointMismatchCounter (val), React (val), SduiLoadTimer (val), AvatarScreen (val)
    -- upvalues: GetCatalogPageRequestIdStore (val), useSignalState (val), FFlagAXScrollTelemetryIntegration2 (val)
    -- upvalues: FFlagAXSduiFeedMaintainScrollOnSeeAll (val), FFlagAXSduiPublishRequestIdWithResponse (val)
    -- upvalues: FFlagAXSduiPageVariantRequestId (val), fetchCatalogPage (val), CatalogSduiPageContext (val)
    -- upvalues: SduiFeatureEntryPoint (val), getCatalogConfigKey (val)
    -- types: a1: table
    local u14, v1 = useComponentBreakpointSize(nil, if FFlagAXSduiFeedPublishesBreakpoint then a1.breakpointOptions else if not FFlagAXMarketplaceBreakpointMismatchCounter then nil else a1.breakpointOptions)
    local v2 = React.useMemo(
        function() -- Line: 70; upvalues: SduiLoadTimer (upval), AvatarScreen (upval)
            return SduiLoadTimer.createLoadTimer(AvatarScreen.Catalog)
        end,
        {}
    )
    local loadTimer = if not a1.loadTimer then v2 else a1.loadTimer
    local appPage = if not a1.appPage then AvatarScreen.Catalog else a1.appPage
    local u32 = GetCatalogPageRequestIdStore(false)
    local v3 = (useSignalState(u32.getPageRequestIdMap))[a1.identifier]
    local useMemo_2 = React.useMemo
    local v4 = {
        a1.identifier,
        if not FFlagAXScrollTelemetryIntegration2 then nil else a1.scrollPerformanceIntervalName,
        a1.onScroll,
        a1.requestImpressionsSignal,
        if not FFlagAXSduiFeedMaintainScrollOnSeeAll then nil else a1.scrollPositionRef,
        if not FFlagAXSduiFeedMaintainScrollOnSeeAll then nil else a1.scrollRestoreRef,
    }
    local v5 = useMemo_2(
        function()
            -- Line: 82
            -- upvalues: a1 (val), FFlagAXScrollTelemetryIntegration2 (upval)
            -- upvalues: FFlagAXSduiFeedMaintainScrollOnSeeAll (upval)
            return {
                identifier = a1.identifier,
                scrollPerformanceIntervalName = if not FFlagAXScrollTelemetryIntegration2 then nil else a1.scrollPerformanceIntervalName,
                onScroll = a1.onScroll,
                requestImpressionsSignal = a1.requestImpressionsSignal,
                scrollPositionRef = if not FFlagAXSduiFeedMaintainScrollOnSeeAll then nil else a1.scrollPositionRef,
                scrollRestoreRef = if not FFlagAXSduiFeedMaintainScrollOnSeeAll then nil else a1.scrollRestoreRef,
            }
        end,
        v4
    )
    local useEffect = React.useEffect
    local v6 = {loadTimer, u14, a1.context, a1.identifier, v3, u32}

    useEffect(
        function()
            -- Line: 106
            -- upvalues: FFlagAXSduiPublishRequestIdWithResponse (upval), u32 (val), a1 (val), u14 (val)
            -- upvalues: FFlagAXSduiPageVariantRequestId (upval), fetchCatalogPage (upval), loadTimer (val)
            if FFlagAXSduiPublishRequestIdWithResponse then
                u32.activatePageVariant(a1.identifier, u14)
            end

            local v1 = if not FFlagAXSduiPublishRequestIdWithResponse then
                if not FFlagAXSduiPageVariantRequestId then
                    u32.getOrCreatePageRequestId(a1.identifier)
                else
                    u32.activatePageVariant(a1.identifier, u14)
            else
                u32.getPageVariantRequestIdToSend(a1.identifier, u14)
            fetchCatalogPage(
                {requestId = v1, context = a1.context, screenSize = u14},
                loadTimer
            )
        end,
        v6
    )

    return React.createElement(
        CatalogSduiPageContext.Provider,
        {value = v5},
        React.createElement(
            SduiFeatureEntryPoint,
            {
                configKey = getCatalogConfigKey(a1.context, u14),
                identifier = a1.identifier,
                appPage = appPage,
                loadTimer = loadTimer,
                Size = a1.Size,
                AutomaticSize = a1.AutomaticSize,
                Position = a1.Position,
                onAbsoluteSizeChange = v1,
                onRetry = React.useCallback(
                    function()
                        -- Line: 128
                        -- upvalues: FFlagAXSduiPageVariantRequestId (upval), u32 (val), a1 (val), u14 (val)
                        -- upvalues: fetchCatalogPage (upval), loadTimer (val)
                        if not FFlagAXSduiPageVariantRequestId then
                            u32.resetPageRequestId(a1.identifier)
                        else
                            u32.resetPageVariantRequestId(a1.identifier, u14)
                        end

                        local v1 = if not FFlagAXSduiPageVariantRequestId then
                            u32.getOrCreatePageRequestId(a1.identifier)
                        else
                            u32.activatePageVariant(a1.identifier, u14)
                        fetchCatalogPage(
                            {requestId = v1, context = a1.context, screenSize = u14},
                            loadTimer,
                            {forceRefresh = true}
                        )
                    end,
                    {loadTimer, u14, a1.context, a1.identifier, u32}
                ),
                shouldDisplayLoading = a1.shouldDisplayLoading,
                shouldDisplayError = a1.shouldDisplayError,
                loadingSlot = a1.loadingSlot,
                errorSlot = a1.errorSlot,
                ref = a2,
            }
        )
    )
end)