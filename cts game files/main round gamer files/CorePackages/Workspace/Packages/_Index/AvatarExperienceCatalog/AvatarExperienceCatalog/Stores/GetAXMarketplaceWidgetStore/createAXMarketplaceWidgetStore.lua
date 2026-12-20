-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.GetAXMarketplaceWidgetStore.createAXMarketplaceWidgetStore
-- Decompile time: 6.69 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local Constants_2 = AvatarExperienceCommon.Constants
local Constants = require(AvatarExperienceCatalog.Constants)
local sendAXCounterV2 = require(Parent.AvatarExperienceAnalytics).sendAXCounterV2
local Signals = require(Parent.Signals)
local debounce = AvatarExperienceCommon.Utils.debounce
local getBreakpointFromRowWidth = require(AvatarExperienceCatalog.Utils.getBreakpointFromRowWidth)
local getCameraViewportSize = require(AvatarExperienceCatalog.Utils.getCameraViewportSize)
local WidgetListBreakPointEnum = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMarketplaceBreakpointEstimateFix = AvatarExperienceFlags.FFlagAXMarketplaceBreakpointEstimateFix
local FFlagAXMarketplaceBreakpointMismatchCounter = AvatarExperienceFlags.FFlagAXMarketplaceBreakpointMismatchCounter
local LANDSCAPE_UI_WIDTH_PERCENTAGE = Constants_2.LANDSCAPE_UI_WIDTH_PERCENTAGE
local CATALOG_RESULTS_HORIZONTAL_MARGIN = Constants.CATALOG_RESULTS_HORIZONTAL_MARGIN

local function getInitialScreenSizeEstimate()
    -- Line: 71
    -- upvalues: AppCommonLib (val), WidgetListBreakPointEnum (val), LANDSCAPE_UI_WIDTH_PERCENTAGE (val)
    -- upvalues: CATALOG_RESULTS_HORIZONTAL_MARGIN (val), getBreakpointFromRowWidth (val)
    if AppCommonLib.isSpatial() then
        return WidgetListBreakPointEnum.XSmall
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and CurrentCamera.ViewportSize then
        local ViewportSize = CurrentCamera.ViewportSize
        return getBreakpointFromRowWidth(if not (ViewportSize.Y < ViewportSize.X) then ViewportSize.X else ViewportSize.X * LANDSCAPE_UI_WIDTH_PERCENTAGE - CATALOG_RESULTS_HORIZONTAL_MARGIN * 2 - 10)
    end

    return WidgetListBreakPointEnum.Medium
end

local function getSplitPaneCatalogWidthFraction() -- Line: 98; upvalues: FFlagEnableSplitPane (val), Parent (val)
    if not FFlagEnableSplitPane then
        return nil
    end

    local v1 = require(Parent.SplitPane).SplitPaneStore.getStore()

    if not v1.getIsBreakpointEnabled(false) then
        return nil
    end

    return 1 - v1.getSupportWidthFraction(false)
end

local function getScreenSizeEstimate()
    -- Line: 120
    -- upvalues: AppCommonLib (val), WidgetListBreakPointEnum (val), getCameraViewportSize (val), Parent (val)
    -- upvalues: FFlagEnableSplitPane (val), LANDSCAPE_UI_WIDTH_PERCENTAGE (val)
    -- upvalues: CATALOG_RESULTS_HORIZONTAL_MARGIN (val), getBreakpointFromRowWidth (val)
    local v1

    if AppCommonLib.isSpatial() then
        return WidgetListBreakPointEnum.XSmall
    end

    local v2 = getCameraViewportSize()

    if v2 == nil then
        return WidgetListBreakPointEnum.Medium
    end

    local v3 = require(Parent.Display).GetDisplayStore(false)
    local v4 = v3.getGuiInset(false)
    local v5 = v2.X - v4.left - v4.right

    if FFlagEnableSplitPane then
        local v6 = require(Parent.SplitPane).SplitPaneStore.getStore()
        v1 = if v6.getIsBreakpointEnabled(false) then
            1 - v6.getSupportWidthFraction(false)
        else
            nil
    else
        v1 = nil
    end

    return getBreakpointFromRowWidth(math.max((if v1 == nil then if not (v2.Y < v2.X) then v5 else v5 * LANDSCAPE_UI_WIDTH_PERCENTAGE else v5 * v1) - CATALOG_RESULTS_HORIZONTAL_MARGIN * 2, 0), v3.getPlatformScale(false))
end

local function getOrientationDimension() -- Line: 151; upvalues: getCameraViewportSize (val)
    local v1 = getCameraViewportSize()

    if v1 == nil then
        return "Unknown"
    end

    if v1.Y < v1.X then
        return "Landscape"
    end

    return "Portrait"
end

return function()
    -- Line: 159
    -- upvalues: FFlagAXMarketplaceBreakpointMismatchCounter (val), getCameraViewportSize (val)
    -- upvalues: FFlagAXMarketplaceBreakpointEstimateFix (val), getScreenSizeEstimate (val)
    -- upvalues: getInitialScreenSizeEstimate (val), Signals (val), debounce (val), sendAXCounterV2 (val)
    -- upvalues: Constants (val)
    local v1
    local u4 = if not FFlagAXMarketplaceBreakpointMismatchCounter then
        nil
    else
        getCameraViewportSize() ~= nil
    local v2, u16 = Signals.createSignal(if not FFlagAXMarketplaceBreakpointEstimateFix then getInitialScreenSizeEstimate() else getScreenSizeEstimate())
    local u20, u21 = Signals.createSignal(v1)
    local u22 = false
    local u23 = 0
    local u24 = nil
    local u28 = debounce(
        function(a1) -- Line: 176; upvalues: u21 (val)
            u21(a1)
        end,
        0.8
    )

    return {
        getScreenSize = v2,
        setScreenSize = function(a1)
            -- Line: 182
            -- upvalues: FFlagAXMarketplaceBreakpointEstimateFix (upval), u22 (ref), u16 (val), u28 (val)
            if FFlagAXMarketplaceBreakpointEstimateFix then
                u22 = true
            end

            u16(a1)
            u28(a1)
        end,
        getDebouncedScreenSize = u20,
        reportMeasuredBreakpoint = function(a1, a2)
            -- Line: 190
            -- upvalues: u20 (val), sendAXCounterV2 (upval), Constants (upval), getCameraViewportSize (upval), u4 (val)
            -- upvalues: FFlagAXMarketplaceBreakpointEstimateFix (upval)
            -- types: a2: string
            local v1 = u20(false)
            local v2 = sendAXCounterV2
            local MarketplaceBreakpointMeasured = Constants.COUNTERS.MarketplaceBreakpointMeasured
            local v3 = {match = tostring(a1 == v1), fetched = v1, measured = a1, source = a2}
            local v4 = getCameraViewportSize()
            v3.orientation = if v4 ~= nil then
                if not (v4.Y < v4.X) then "Portrait" else "Landscape"
            else
                "Unknown"
            v3.hadCameraAtCreation = tostring(u4)
            v3.estimateFix = tostring(FFlagAXMarketplaceBreakpointEstimateFix)

            v2(MarketplaceBreakpointMeasured, v3)
        end,
        refreshEstimate = function()
            -- Line: 208
            -- upvalues: u22 (ref), getScreenSizeEstimate (upval), FFlagAXMarketplaceBreakpointEstimateFix (upval)
            -- upvalues: u20 (val), u23 (ref), u24 (ref), u16 (val), u21 (val)
            if u22 then
                return
            end

            local v1 = getScreenSizeEstimate()

            if FFlagAXMarketplaceBreakpointEstimateFix and u20(false) ~= v1 then
                u23 = u23 + 1
                u24 = v1
            end

            u16(v1)
            u21(v1)
        end,
        getEstimateWriteId = function() -- Line: 234; upvalues: u23 (ref)
            return u23
        end,
        getEstimateWriteBreakpoint = function() -- Line: 237; upvalues: u24 (ref)
            return u24
        end,
        wasScreenSizePublishedByEstimateWrite = function(a1, a2) -- Line: 221; upvalues: u23 (ref), u24 (ref); types: a1: number
            local v1 = false

            if u23 ~= a1 then
                v1 = u24 == a2
            end

            return v1
        end,
    }
end