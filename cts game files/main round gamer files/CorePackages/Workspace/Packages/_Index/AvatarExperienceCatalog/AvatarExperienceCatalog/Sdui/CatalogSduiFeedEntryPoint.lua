-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.CatalogSduiFeedEntryPoint
-- Decompile time: 2.85 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local CatalogSduiEntryPoint = require(script.Parent.CatalogSduiEntryPoint)
local getCatalogPageIdentifier = require(script.Parent.Utils.getCatalogPageIdentifier)
local MarketplaceFeedSkeleton = require(AvatarExperienceCatalog.Components.MarketplaceFeedSkeleton.MarketplaceFeedSkeleton)
local CATALOG_RESULTS_HORIZONTAL_MARGIN = require(AvatarExperienceCatalog.Constants).CATALOG_RESULTS_HORIZONTAL_MARGIN
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMarketplaceLoadingSkeleton = AvatarExperienceFlags.FFlagAXMarketplaceLoadingSkeleton
local FFlagAXSduiFeedPublishesBreakpoint = AvatarExperienceFlags.FFlagAXSduiFeedPublishesBreakpoint
local FFlagAXMarketplaceBreakpointMismatchCounter = AvatarExperienceFlags.FFlagAXMarketplaceBreakpointMismatchCounter
local FFlagAXSduiFeedMaintainScrollOnSeeAll = AvatarExperienceFlags.FFlagAXSduiFeedMaintainScrollOnSeeAll
local FFlagAXScrollTelemetryIntegration2 = (require(Parent.SharedFlags)).FFlagAXScrollTelemetryIntegration2

return React.forwardRef(function(a1, a2)
    -- Line: 38
    -- upvalues: FFlagAXMarketplaceLoadingSkeleton (val), React (val), MarketplaceFeedSkeleton (val)
    -- upvalues: CatalogSduiEntryPoint (val), getCatalogPageIdentifier (val), FFlagAXSduiFeedPublishesBreakpoint (val)
    -- upvalues: FFlagAXMarketplaceBreakpointMismatchCounter (val), CATALOG_RESULTS_HORIZONTAL_MARGIN (val)
    -- upvalues: FFlagAXSduiFeedMaintainScrollOnSeeAll (val), FFlagAXScrollTelemetryIntegration2 (val)
    -- types: a1: table
    local v1
    local v2 = if not FFlagAXMarketplaceLoadingSkeleton then
        nil
    else
        React.createElement(MarketplaceFeedSkeleton)
    local createElement = React.createElement
    local v3 = {
        context = a1.context,
        identifier = getCatalogPageIdentifier(a1.context),
        Size = a1.Size,
        AutomaticSize = a1.AutomaticSize,
        Position = a1.Position,
        loadingSlot = v2,
        onScroll = a1.onScroll,
        requestImpressionsSignal = a1.requestImpressionsSignal,
    }

    if FFlagAXSduiFeedPublishesBreakpoint then
        v1 = {
            horizontalInset = if not FFlagAXSduiFeedPublishesBreakpoint then nil else CATALOG_RESULTS_HORIZONTAL_MARGIN * 2,
        }
        v1.publishToStore = if not FFlagAXSduiFeedPublishesBreakpoint then nil else true
        v1.measurementSource = if not FFlagAXMarketplaceBreakpointMismatchCounter then nil else "SduiFeed"
    elseif not FFlagAXMarketplaceBreakpointMismatchCounter then
        v1 = nil
    else
        v1 = {
            horizontalInset = if not FFlagAXSduiFeedPublishesBreakpoint then nil else CATALOG_RESULTS_HORIZONTAL_MARGIN * 2,
        }
        v1.publishToStore = if not FFlagAXSduiFeedPublishesBreakpoint then nil else true
        v1.measurementSource = if not FFlagAXMarketplaceBreakpointMismatchCounter then nil else "SduiFeed"
    end

    v3.breakpointOptions = v1
    v3.scrollPositionRef = if not FFlagAXSduiFeedMaintainScrollOnSeeAll then nil else a1.scrollPositionRef
    v3.scrollRestoreRef = if not FFlagAXSduiFeedMaintainScrollOnSeeAll then nil else a1.scrollRestoreRef
    v3.scrollPerformanceIntervalName = if not FFlagAXScrollTelemetryIntegration2 then
        nil
    else
        a1.scrollPerformanceIntervalName
    v3.ref = a2

    return createElement(CatalogSduiEntryPoint, v3)
end)