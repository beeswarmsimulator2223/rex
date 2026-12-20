-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.TiltLoadingScreenContainer
-- Decompile time: 25.08 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local InExperienceLocales = require(Parent.InExperienceLocales)
local Responsive = require(Parent.Responsive)
local useDeviceInsets = Responsive.useDeviceInsets
local usePreferredInput = Responsive.usePreferredInput
local getBuilderIconForKeycode = Foundation.Utility.getBuilderIconForKeycode
local TiltLoadingScreenContent = require(script.Parent.TiltLoadingScreenContent)
local useExperienceLoadingLifecycle = require(script.Parent.Hooks.useExperienceLoadingLifecycle)
local useDeferredLoadingLifecycle = require(script.Parent.Hooks.useDeferredLoadingLifecycle)
local Constants = require(script.Parent.Constants)
local u52 = require(script.Parent.isTiltLoadingScreenEnabled)()
local FFlagIncreaseLoadingScreenOrder = require(Parent.SharedFlags).FFlagIncreaseLoadingScreenOrder
local FFlagTiltLoadingScreenConsoleHints = require(Parent.SharedFlags).FFlagTiltLoadingScreenConsoleHints
local FFlagTiltLoadingScreenEnterExitHold = require(Parent.SharedFlags).FFlagTiltLoadingScreenEnterExitHold
local FFlagTiltLoadingScreenDismissOnLoaded = require(Parent.SharedFlags).FFlagTiltLoadingScreenDismissOnLoaded
local FFlagTiltLoadingScreenDelayCancelButton = require(ProgressLoading.Flags.FFlagTiltLoadingScreenDelayCancelButton)
local FIntTiltLoadingScreenCancelButtonDelaySeconds = require(ProgressLoading.Flags.FIntTiltLoadingScreenCancelButtonDelaySeconds)
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local ContextActionService = game:GetService("ContextActionService")
local LocalizationService = game:GetService("LocalizationService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

require(script.Parent.Types)
require(ProgressLoading.RatingDisplay.RatingDisplayTypes)

local function abortRatingDisplay(a1) -- Line: 37; types: a1: table?
    local current = if not a1 then nil else a1.current

    if current then
        current.controller.abort()
    end
end

return function(a1)
    -- Line: 44
    -- upvalues: u52 (val), useExperienceLoadingLifecycle (val), FFlagLoadingScreenRatingBadge (val)
    -- upvalues: useDeferredLoadingLifecycle (val), UserGameSettings (val), React (val)
    -- upvalues: FFlagTiltLoadingScreenConsoleHints (val), usePreferredInput (val), Responsive (val)
    -- upvalues: getBuilderIconForKeycode (val), useDeviceInsets (val), InExperienceLocales (val)
    -- upvalues: LocalizationService (val), FFlagTiltLoadingScreenDismissOnLoaded (val), isPioneerLaunch (val)
    -- upvalues: ContextActionService (val), FFlagTiltLoadingScreenDelayCancelButton (val)
    -- upvalues: FIntTiltLoadingScreenCancelButtonDelaySeconds (val), FFlagIncreaseLoadingScreenOrder (val)
    -- upvalues: Constants (val), Foundation (val), Localization (val), TiltLoadingScreenContent (val)
    -- upvalues: FFlagTiltLoadingScreenEnterExitHold (val)
    local v1, v2

    if not u52 then
        return nil
    end

    local v3 = useExperienceLoadingLifecycle(not (a1.deferredJoin ~= nil), a1.milestones, a1.onDismissComplete, if not FFlagLoadingScreenRatingBadge then nil else a1.ratingDisplay)
    local v4, v5 = useDeferredLoadingLifecycle(v1, if not a1.deferredJoin then nil else a1.deferredJoin.assetService, a1.onCancel, if not a1.deferredJoin then nil else a1.deferredJoin.universeId)
    local ReducedMotion = UserGameSettings.ReducedMotion
    local u51 = React.useRef(a1.onCancel)
    u51.current = if not v1 then a1.onCancel else v5
    local u64 = if not FFlagLoadingScreenRatingBadge then nil else React.useRef(a1.ratingDisplay)

    if u64 then
        u64.current = a1.ratingDisplay
    end

    local v6 = if not FFlagTiltLoadingScreenConsoleHints then nil else usePreferredInput()
    local v7 = FFlagTiltLoadingScreenConsoleHints and v6 == Responsive.Input.Directional
    local v8 = if not v7 then nil else getBuilderIconForKeycode(Enum.KeyCode.ButtonB)
    local v9 = useDeviceInsets()
    local v10 = React.useMemo(
        function() -- Line: 73; upvalues: InExperienceLocales (upval), LocalizationService (upval)
            return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
        end,
        {}
    )
    local u102 = true

    if FFlagTiltLoadingScreenDismissOnLoaded and not v3.isVisible then
        u102 = false
    end

    local useEffect = React.useEffect
    local v11 = {a1.contextActionService, u102}

    useEffect(
        function()
            -- Line: 81
            -- upvalues: u102 (ref), isPioneerLaunch (upval), a1 (val), ContextActionService (upval)
            -- upvalues: FFlagLoadingScreenRatingBadge (upval), u64 (val), u51 (val)
            if not u102 or isPioneerLaunch() then
                return
            end

            local contextActionService = a1.contextActionService

            if not contextActionService then
                contextActionService = ContextActionService
            end

            local u6 = false
            local ButtonB = Enum.KeyCode.ButtonB

            contextActionService:BindCoreAction(
                "CancelGameLoad",
                function(a1, a2)
                    -- Line: 90
                    -- upvalues: u6 (ref), FFlagLoadingScreenRatingBadge (upval), u64 (upval), u51 (upval)
                    if a2 == Enum.UserInputState.Begin then
                        u6 = true
                        return
                    end

                    if a2 == Enum.UserInputState.End and u6 then
                        u6 = false

                        if FFlagLoadingScreenRatingBadge then
                            local v1 = u64
                            local current = if not v1 then nil else v1.current

                            if current then
                                current.controller.abort()
                            end
                        end

                        if u51.current then
                            u51.current(false, true)
                        end
                    end
                end,
                false,
                ButtonB
            )

            return function() -- Line: 104; upvalues: contextActionService (val)
                contextActionService:UnbindCoreAction("CancelGameLoad")
            end
        end,
        v11
    )

    local v12 = false

    if FFlagTiltLoadingScreenDelayCancelButton then
        v11, v2 = React.useState(false)
        v12 = v11
        local u136 = v2

        React.useEffect(
            function() -- Line: 112; upvalues: FIntTiltLoadingScreenCancelButtonDelaySeconds (upval), u136 (ref)
                local u4 = task.delay(FIntTiltLoadingScreenCancelButtonDelaySeconds, u136, true)
                return function() -- Line: 114; upvalues: u4 (val)
                    task.cancel(u4)
                end
            end,
            {}
        )
    end

    v2 = {ReducedMotion}
    local v13 = React.useMemo(
        function() -- Line: 119; upvalues: ReducedMotion (val)
            return {reducedMotion = ReducedMotion}
        end,
        v2
    )
    v11 = React.useCallback(
        function() -- Line: 122; upvalues: FFlagLoadingScreenRatingBadge (upval), u64 (val), u51 (val)
            if FFlagLoadingScreenRatingBadge then
                local current = if not u64 then nil else u64.current

                if current then
                    current.controller.abort()
                end
            end

            if u51.current then
                u51.current(true)
            end
        end,
        {}
    )

    if not v3.isVisible then
        return nil
    end

    local displayOrder = if not a1.deferredJoin then
        if not FFlagIncreaseLoadingScreenOrder then
            Constants.DISPLAY_ORDER
        else
            Constants.DISPLAY_ORDER + 1
    else
        a1.deferredJoin.displayOrder
    local createElement = React.createElement
    local v14 = {
        IgnoreGuiInset = true,
        ClipToDeviceSafeArea = false,
        DisplayOrder = displayOrder,
        OnTopOfCoreBlur = v1,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v15 = {}
    local createElement_2 = React.createElement
    local FoundationProvider = Foundation.FoundationProvider
    local v16 = {colorMode = Foundation.Enums.ColorMode.Dark, preferences = v13}
    local v17 = {}
    local createElement_3 = React.createElement
    local LocalizationProvider = Localization.LocalizationProvider
    local v18 = {}
    local createElement_4 = React.createElement
    local v19 = {placeId = a1.placeId}
    v19.destinationUniverseId = if not a1.deferredJoin then nil else a1.deferredJoin.universeId
    v19.getJoiningUniverseId = a1.getJoiningUniverseId
    v19.milestones = if not v1 then v3.milestones else v4
    v19.reducedMotion = ReducedMotion
    v19.isDismissing = v3.isDismissing
    v19.onEnterComplete = if v1 then
        nil
    else
        if not FFlagTiltLoadingScreenEnterExitHold then nil else v3.onEnterComplete
    v19.isDirectionalInput = v7
    v19.gamepadCancelIcon = v8
    v19.showCancelButton = if not FFlagTiltLoadingScreenDelayCancelButton then nil else v12
    v19.chromeReveal = v3.chromeReveal
    v19.onCancel = v11
    v19.safeAreaInsets = v9
    v19.ratingDisplay = if not FFlagLoadingScreenRatingBadge then nil else a1.ratingDisplay
    v18.View = createElement_4(TiltLoadingScreenContent, v19)
    v17.Localization = createElement_3(
        LocalizationProvider,
        {localization = v10},
        v18
    )
    v15.Foundation = createElement_2(FoundationProvider, v16, v17)

    return (createElement("ScreenGui", v14, v15))
end