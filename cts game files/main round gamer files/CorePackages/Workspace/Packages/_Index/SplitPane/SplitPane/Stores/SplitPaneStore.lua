-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Stores.SplitPaneStore
-- Decompile time: 15.53 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local Signals = require(Parent.Signals)
local SignalsUtils = require(Parent.SignalsUtils)
local AppComposition = require(Parent.AppComposition)
local AppSplitView = require(Parent.AppSplitView)
local Display = require(Parent.Display)
local SharedFlags = require(Parent.SharedFlags)
local SplitPaneTelemetry = require(script.Parent.Parent.Telemetry.SplitPaneTelemetry)
local getTelemetrySnapshot = require(script.Parent.Parent.Telemetry.getTelemetrySnapshot)
local createSplitPanePreference = require(script.Parent.createSplitPanePreference)
local EnablePersistSplitPanePreferenceFeature = require(script.Parent.Parent.Flags.EnablePersistSplitPanePreferenceFeature)
local createCurrentScreenOrientationSignal = require(script.Parent.Parent.Utils.createCurrentScreenOrientationSignal)
local supportPaneWidthRules = require(script.Parent.Parent.Utils.supportPaneWidthRules)
local SplitPaneVariant = require(script.Parent.Parent.Utils.SplitPaneVariant)
local getRegionOverrides = AppComposition.getRegionOverrides
local RegionName = AppComposition.RegionName
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode
local FFlagSplitPaneFixClassicThemeHeader = SharedFlags.FFlagSplitPaneFixClassicThemeHeader
local FFlagEnableSplitPaneTelemetry = SharedFlags.FFlagEnableSplitPaneTelemetry
local FFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix
local FFlagAXPauseSceneWhenSplitPaneCollapsed = SharedFlags.FFlagAXPauseSceneWhenSplitPaneCollapsed
local FFlagSplitPaneKeepRootStackMounted = SharedFlags.FFlagSplitPaneKeepRootStackMounted

local function getSupportRegionSizing() -- Line: 37; upvalues: getRegionOverrides (val), RegionName (val)
    local v1 = if not getRegionOverrides then
        nil
    else
        if not RegionName then nil else getRegionOverrides(RegionName.SupportRegion)
    local widthScale = if not v1 then 0.33 else if not v1.widthScale then 0.33 else v1.widthScale
    local minWidth = if not v1 then 0 else if not v1.minWidth then 0 else v1.minWidth

    if v1 and v1.maxWidth then
        return widthScale, minWidth, v1.maxWidth
    end

    return widthScale, minWidth, (1 / 0)
end

local function evaluateShouldDefaultToCollapsed(a1)
    -- Line: 45
    -- upvalues: SplitPaneVariant (val), Display (val), supportPaneWidthRules (val)
    if SplitPaneVariant.isPaneCollapsedByDefault() then
        return true
    end

    return supportPaneWidthRules.shouldDefaultToCollapsed((Display.GetDisplayStore(a1).getDesignSpaceViewportWidth(a1)))
end

local u82 = nil
local u83 = nil
local u84 = nil

local function createSplitPaneStore()
    -- Line: 103
    -- upvalues: getRegionOverrides (val), RegionName (val), u83 (ref), createCurrentScreenOrientationSignal (val)
    -- upvalues: Display (val), supportPaneWidthRules (val), Signals (val), evaluateShouldDefaultToCollapsed (val)
    -- upvalues: EnablePersistSplitPanePreferenceFeature (val), createSplitPanePreference (val), SupportPaneMode (val)
    -- upvalues: FFlagEnableSplitPaneTelemetry (val), u82 (ref), FFlagSplitPaneFixClassicThemeHeader (val)
    -- upvalues: FFlagSplitPaneKeepRootStackMounted (val), FFlagAXPauseSceneWhenSplitPaneCollapsed (val)
    -- upvalues: SignalsUtils (val), FFlagEnableSplitPaneStackFallbackFix (val), u84 (ref), SplitPaneTelemetry (val)
    -- upvalues: getTelemetrySnapshot (val)
    local u146, v1, v2, v3, v4, v5
    local v6 = if not getRegionOverrides then
        nil
    else
        if not RegionName then nil else getRegionOverrides(RegionName.SupportRegion)
    local widthScale = if not v6 then 0.33 else if not v6.widthScale then 0.33 else v6.widthScale
    local minWidth = if not v6 then 0 else if not v6.minWidth then 0 else v6.minWidth
    local maxWidth = if not v6 then (1 / 0) else if not v6.maxWidth then (1 / 0) else v6.maxWidth
    local u26 = widthScale
    local u30 = minWidth
    local u32 = maxWidth
    local v7, v8 = createCurrentScreenOrientationSignal()
    u83 = v8
    local u37 = v7

    local function evaluateBreakpointEnabled(a1)
        -- Line: 107
        -- upvalues: Display (upval), u37 (ref), supportPaneWidthRules (upval)
        local v1 = Display.GetDisplayStore(a1).getDesignSpaceViewportWidth(a1)
        local v2 = u37(a1)
        local v3 = true

        if v2 ~= Enum.ScreenOrientation.LandscapeLeft then
            v3 = v2 == Enum.ScreenOrientation.LandscapeRight
        end

        return v3 and supportPaneWidthRules.isSplitEnabledForWidth(v1)
    end

    local u42, u43 = Signals.createSignal(nil)
    local u47, u48 = Signals.createSignal(nil)
    local u52, u53 = Signals.createSignal(nil)
    local u57 = Signals.createComputed(evaluateShouldDefaultToCollapsed)
    local u64 = nil
    local u65 = nil

    if EnablePersistSplitPanePreferenceFeature then
        local v9, v10 = createSplitPanePreference()
        u64 = v9
        u65 = v10
    end

    local function computeSupportPaneMode(a1, a2)
        -- Line: 127
        -- upvalues: u52 (val), u47 (val), EnablePersistSplitPanePreferenceFeature (upval), u64 (ref)
        -- upvalues: SupportPaneMode (upval), u57 (val)
        -- types: a2: boolean?
        local v1 = u52(a1)

        if v1 ~= nil then
            return v1
        end

        local v2 = u47(a1)

        if v2 ~= nil then
            return v2
        end

        if EnablePersistSplitPanePreferenceFeature then
            local v3 = u64(a1)

            if v3 ~= nil then
                if v3 then
                    return SupportPaneMode.Collapsed
                end

                return SupportPaneMode.Normal
            end
        end

        if if a2 ~= nil then a2 else u57(a1) then
            return SupportPaneMode.Collapsed
        end

        return SupportPaneMode.Normal
    end

    local u74 = Signals.createComputed(function(a1)
        -- Line: 147
        -- upvalues: FFlagEnableSplitPaneTelemetry (upval), computeSupportPaneMode (val), u52 (val), u47 (val)
        -- upvalues: EnablePersistSplitPanePreferenceFeature (upval), u64 (ref), SupportPaneMode (upval), u57 (val)
        if FFlagEnableSplitPaneTelemetry then
            return (computeSupportPaneMode(a1))
        end

        local v1 = u52(a1)

        if v1 ~= nil then
            return v1
        end

        local v2 = u47(a1)

        if v2 ~= nil then
            return v2
        end

        if EnablePersistSplitPanePreferenceFeature then
            local v3 = u64(a1)

            if v3 ~= nil then
                if v3 then
                    return SupportPaneMode.Collapsed
                end

                return SupportPaneMode.Normal
            end
        end

        if u57(a1) then
            return SupportPaneMode.Collapsed
        end

        return SupportPaneMode.Normal
    end)

    local function getSupportPaneMode(a1) -- Line: 167; upvalues: u74 (val)
        return (u74(a1))
    end

    local v11, v12 = Signals.createSignal(nil)
    local v13, u85 = Signals.createSignal(nil)

    local function setSupportPaneTopRouteMatcher(a1) -- Line: 176; upvalues: u85 (val); types: a1: function?
        u85(function() -- Line: 177; upvalues: a1 (val)
            return a1
        end)
    end

    local v14, v15 = Signals.createSignal(nil)

    if not FFlagEnableSplitPaneTelemetry then
        local u95 = u57(false)
        u82 = Signals.createEffect(function(a1) -- Line: 185; upvalues: u57 (val), u95 (ref), u48 (val)
            local v1 = u57(a1)

            if v1 ~= u95 then
                u48(nil)
            end

            u95 = v1
        end)
    end

    local v16 = Signals.createComputed(function(a1)
        -- Line: 194
        -- upvalues: Display (upval), u26 (val), u42 (val), u30 (val), u32 (val)
        local v1 = Display.GetDisplayStore(a1).getDesignSpaceViewportWidth(a1)

        if v1 <= 0 then
            return u26
        end

        local v2 = u42(a1) or math.clamp(v1 * u26, u30, u32)

        return v2 / v1
    end)
    local v17 = nil
    local v18 = nil

    if FFlagSplitPaneFixClassicThemeHeader then
        v1, v2 = Signals.createSignal(nil)
        v17 = v1
        v18 = v2
    end

    v1 = nil
    v2 = nil

    if FFlagSplitPaneKeepRootStackMounted then
        v3, v4 = Signals.createSignal(nil)
        v1 = v3
        v2 = v4
    end

    v3 = nil
    v4 = nil

    if FFlagAXPauseSceneWhenSplitPaneCollapsed then
        local v19
        v19, v5 = Signals.createSignal(false)
        v3 = v19
        v4 = v5
    end

    u146, v5 = Signals.createSignal(false)
    local u156 = nil
    local v20 = nil

    if FFlagEnableSplitPaneTelemetry then
        local v21, v22 = SignalsUtils.createSessionScopedSignal(false)
        u156 = v21
        v20 = v22
    end

    local function setSupportWidth(a1)
        -- Line: 225
        -- upvalues: Display (upval), u43 (val), u30 (val), u32 (val)
        -- types: a1: number
        local v1 = Display.GetDisplayStore(false).getPlatformScale(false)
        u43((math.clamp(a1 / (if not v1 then 1 else if not (v1 > 0) then 1 else v1), u30, u32)))
    end

    local u184 = Signals.createComputed(function(a1)
        -- Line: 231
        -- upvalues: evaluateBreakpointEnabled (val), u146 (val)
        return evaluateBreakpointEnabled(a1) and u146(a1)
    end)
    local u193 = Signals.createComputed(function(a1) -- Line: 236; upvalues: u184 (val), u74 (val)
        if not u184(a1) then
            return nil
        end

        return (u74(a1))
    end)
    local u197 = Signals.createComputed(function(a1) -- Line: 242; upvalues: u193 (val), SupportPaneMode (upval)
        local v1 = u193(a1)
        local v2 = true

        if v1 ~= nil then
            v2 = v1 == SupportPaneMode.Collapsed
        end

        return v2
    end)

    local function v23() -- Line: 250
        return false
    end

    if FFlagEnableSplitPaneStackFallbackFix then
        local v24, u204 = Signals.createSignal(false)

        if evaluateBreakpointEnabled(false) then
            u204(true)
        end

        u84 = Signals.createEffect(function(a1) -- Line: 258; upvalues: evaluateBreakpointEnabled (val), u204 (val)
            if evaluateBreakpointEnabled(a1) then
                u204(true)
            end
        end)
        v23 = v24
    end

    local u235 = nil
    u235 = {
        getCurrentScreenOrientation = u37,
        getIsTelemetrySessionInitialized = u156,
        setIsTelemetrySessionInitialized = v20,
        getSupportWidth = u42,
        getSupportWidthFraction = v16,
        setSupportWidth = setSupportWidth,
        resetSupportWidth = function() -- Line: 279; upvalues: u43 (val)
            u43(nil)
        end,
        getMinSupportWidth = function() -- Line: 282; upvalues: u30 (val)
            return u30
        end,
        getMaxSupportWidth = function() -- Line: 285; upvalues: u32 (val)
            return u32
        end,
        getContentRegionRect = if not FFlagSplitPaneFixClassicThemeHeader then nil else v17,
        setContentRegionRect = if not FFlagSplitPaneFixClassicThemeHeader then nil else v18,
        getRootStackSize = if not FFlagSplitPaneKeepRootStackMounted then nil else v1,
        setRootStackSize = if not FFlagSplitPaneKeepRootStackMounted then nil else v2,
        getIsBreakpointEnabled = Signals.createComputed(evaluateBreakpointEnabled),
        getWasSplitPaneAvailable = v23,
        getIsSplitPaneActive = u184,
        getIsSplitEnabled = u184,
        getSupportPaneModeIfActive = u193,
        getIsSplitPaneCollapsedOrNotActive = u197,
        getHasSupportRoute = if not FFlagAXPauseSceneWhenSplitPaneCollapsed then nil else v3,
        setHasSupportRoute = if not FFlagAXPauseSceneWhenSplitPaneCollapsed then nil else v4,
        getIsSplitEligible = u146,
        setIsSplitEligible = v5,
        getSupportPaneMode = getSupportPaneMode,
        getTemporarySupportPaneMode = u52,
        getShouldDefaultToCollapsed = u57,
        setSupportPaneMode = function(a1) -- Line: 308; upvalues: u48 (val)
            u48(a1)
        end,
        setTemporarySupportPaneMode = function(a1) -- Line: 311; upvalues: u53 (val)
            u53(a1)
        end,
        resetSupportPaneMode = function() -- Line: 266; upvalues: u48 (val), u53 (val)
            u48(nil)
            u53(nil)
        end,
        toggleSupportPaneMode = function(a1)
            -- Line: 315
            -- upvalues: FFlagEnableSplitPaneTelemetry (upval), u197 (val), SplitPaneTelemetry (upval), u193 (val)
            -- upvalues: u74 (val), SupportPaneMode (upval), u52 (val), u53 (val), u48 (val)
            -- upvalues: EnablePersistSplitPanePreferenceFeature (upval), u65 (ref), u156 (ref)
            -- upvalues: getTelemetrySnapshot (upval), u235 (ref)
            local v1 = if not FFlagEnableSplitPaneTelemetry then nil else u197(false)
            local v2 = if not FFlagEnableSplitPaneTelemetry then
                nil
            else
                SplitPaneTelemetry.getTelemetryStateFromMode(u193(false))
            local Normal = if u74(false) ~= a1 then a1 else SupportPaneMode.Normal

            if u52(false) == nil then
                u48(Normal)
            else
                u53(Normal)
            end

            if EnablePersistSplitPanePreferenceFeature then
                if a1 == SupportPaneMode.Collapsed or a1 == SupportPaneMode.Normal then
                    u48(Normal)
                    u65(Normal == SupportPaneMode.Collapsed)
                end
            end

            if FFlagEnableSplitPaneTelemetry and u156(false) then
                local v3 = SplitPaneTelemetry.getTelemetryStateFromMode(u193(false))

                if v2 ~= v3 then
                    SplitPaneTelemetry.logStateChanged(v3, SplitPaneTelemetry.Action.Toggle)
                end

                if v1 ~= u197(false) then
                    SplitPaneTelemetry.logSplitPaneViewChange(getTelemetrySnapshot(u235, false), SplitPaneTelemetry.Action.Toggle)
                end
            end
        end,
        getSupportPaneEntryTarget = v11,
        setSupportPaneEntryTarget = v12,
        getSupportPaneTopRouteMatcher = v13,
        setSupportPaneTopRouteMatcher = setSupportPaneTopRouteMatcher,
        getSupportPaneTopRouteKey = v14,
        setSupportPaneTopRouteKey = v15,
    }

    if FFlagEnableSplitPaneTelemetry then
        local u578 = u57(false)
        local u583 = evaluateBreakpointEnabled(false)
        u82 = Signals.createEffect(function(a1)
            -- Line: 360
            -- upvalues: u57 (val), u578 (ref), evaluateBreakpointEnabled (val), u583 (ref)
            -- upvalues: computeSupportPaneMode (val), SplitPaneTelemetry (upval), u235 (ref), SupportPaneMode (upval)
            -- upvalues: u48 (val), u193 (val), getTelemetrySnapshot (upval)
            local v1 = u57(a1)
            local v2 = v1 ~= u578
            local v3 = evaluateBreakpointEnabled(a1)

            if v2 or v3 ~= u583 then
                local v4 = computeSupportPaneMode(false, u578)
                local v5 = SplitPaneTelemetry.getTelemetryStateFromMode(if not u583 then nil else if not u235.getIsSplitEligible(false) then nil else v4)
                local v6 = not u583
                    or not u235.getIsSplitEligible(false) or v4 == SupportPaneMode.Collapsed

                if v2 then
                    u48(nil)
                end

                if u235.getIsTelemetrySessionInitialized(false) then
                    local v7 = SplitPaneTelemetry.getTelemetryStateFromMode(u193(false))

                    if v5 ~= v7 then
                        SplitPaneTelemetry.logStateChanged(v7, SplitPaneTelemetry.Action.ViewportChanged)
                    end

                    if v6 ~= u235.getIsSplitPaneCollapsedOrNotActive(false) then
                        SplitPaneTelemetry.logSplitPaneViewChange(getTelemetrySnapshot(u235, false), SplitPaneTelemetry.Action.ViewportChanged)
                    end
                end
            end

            u578 = v1
            u583 = v3
        end)
    end

    return u235
end

local u86 = nil

return {
    getStore = function() -- Line: 398; upvalues: u86 (ref), createSplitPaneStore (val)
        if u86 == nil then
            u86 = createSplitPaneStore()
        end

        return u86
    end,
    isSplitEnabledNow = function() -- Line: 407; upvalues: u86 (ref), createSplitPaneStore (val)
        if u86 == nil then
            u86 = createSplitPaneStore()
        end

        local v1 = u86

        return v1.getIsBreakpointEnabled(false) and v1.getIsSplitEligible(false)
    end,
}