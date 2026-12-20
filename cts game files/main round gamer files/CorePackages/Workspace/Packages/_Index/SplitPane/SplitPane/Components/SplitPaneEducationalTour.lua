-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTour
-- Decompile time: 44.57 ms

local v1
local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local AppSplitView = require(Parent.AppSplitView)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSignalState = require(Parent.SignalsReact).useSignalState
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local FFlagSplitPaneMicroGamepadPointerControls = require(Parent.SharedFlags).FFlagSplitPaneMicroGamepadPointerControls
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SplitPaneEducationalTourSteps = require(script.Parent.SplitPaneEducationalTourSteps)
local getSplitPaneEducationalTourPresentation = require(script.Parent.getSplitPaneEducationalTourPresentation)
local getSplitPaneEducationalTourInputLayout = require(script.Parent.getSplitPaneEducationalTourInputLayout)
local useTrackedRect = require(script.Parent.useTrackedRect)
local getSplitPaneEducationalTourTooltipModel = require(script.Parent.getSplitPaneEducationalTourTooltipModel)
local useSplitPaneEducationalTourLifecycle = require(script.Parent.useSplitPaneEducationalTourLifecycle)
local SplitPaneEducationalTourView = require(script.Parent.SplitPaneEducationalTourView)
local FFlagDebugSplitPaneEducationalTourAutoStart = require(script.Parent.Parent.Flags.FFlagDebugSplitPaneEducationalTourAutoStart)
local FIntSplitPaneEducationalTourStartDelayMs = require(script.Parent.Parent.Flags.FIntSplitPaneEducationalTourStartDelayMs)
local FFlagSplitPaneEducationalTourPreloadVideos = require(script.Parent.Parent.Flags.FFlagSplitPaneEducationalTourPreloadVideos)
local useSplitPaneEducationalTourVideoPreload = if not FFlagSplitPaneEducationalTourPreloadVideos then
    nil
else
    require(script.Parent.useSplitPaneEducationalTourVideoPreload)
local FFlagSplitPaneEducationalTourSkipOnDeepLink = require(script.Parent.Parent.Flags.FFlagSplitPaneEducationalTourSkipOnDeepLink)
local DeepLinkLuaReceiverStatusStore = if not FFlagSplitPaneEducationalTourSkipOnDeepLink then
    nil
else
    require(Parent.DeepLink).DeepLinkLuaReceiverStatusStore
local FStringSplitPaneEducationalTourKeepOnDeepLinkPatterns = require(script.Parent.Parent.Flags.FStringSplitPaneEducationalTourKeepOnDeepLinkPatterns)
local FFlagSplitPaneEducationalTourTelemetry = require(script.Parent.Parent.Flags.FFlagSplitPaneEducationalTourTelemetry)
local SplitPaneEducationalTourTelemetry = if not FFlagSplitPaneEducationalTourTelemetry then
    nil
else
    require(script.Parent.Parent.Telemetry.SplitPaneEducationalTourTelemetry)
local isSplitPaneEducationalTourGuiObjectVisible = require(script.Parent.isSplitPaneEducationalTourGuiObjectVisible)
local getSplitPaneEducationalTourStore = require(script.Parent.Parent.Stores.getSplitPaneEducationalTourStore)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local Flags = Foundation.Utility.Flags
local useOverlay = Foundation.Hooks.useOverlay
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local Input = Responsive.Input
local usePreferredInput = Responsive.usePreferredInput
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode
local u207 = #SplitPaneEducationalTourSteps
local u214 = math.min(FIntSplitPaneEducationalTourStartDelayMs, 3000)
local u217 = u214 > 0

local function selectStatusBarHeight(a1) -- Line: 84
    if a1.TopBar ~= nil then
        return a1.TopBar.statusBarHeight
    end

    return 0
end

local function selectIsCentralOverlayOpen(a1) -- Line: 88
    local v1 = false

    if a1.CentralOverlay ~= nil then
        v1 = a1.CentralOverlay.OverlayType ~= nil
    end

    return v1
end

local function useAnchorRef(a1) -- Line: 92; upvalues: React (val); types: a1: userdata?
    return React.useMemo(
        function() -- Line: 93; upvalues: a1 (val)
            if a1 ~= nil then
                return {current = a1}
            end

            return nil
        end,
        {a1}
    )
end

local function SplitPaneEducationalTourBody(a1)
    -- Line: 109
    -- upvalues: SupportPaneMode (val), SplitPaneStore (val), useSignalState (val), React (val), useSelector (val)
    -- upvalues: selectStatusBarHeight (val), useTrackedRect (val), useOverlay (val), useTokens (val)
    -- upvalues: useLocalization (val), useScaledValue (val), Flags (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), useDefaultFocusBehavior (val), ReactFocusNavigation (val)
    -- upvalues: usePreferredInput (val), Input (val), FFlagSplitPaneMicroGamepadPointerControls (val)
    -- upvalues: useIsTvRemoteDevice (val), getSplitPaneEducationalTourInputLayout (val), useFocusOnMount (val)
    -- upvalues: isSplitPaneEducationalTourGuiObjectVisible (val), getSplitPaneEducationalTourPresentation (val)
    -- upvalues: useSplitPaneEducationalTourLifecycle (val), u207 (val), u217 (val), u214 (val)
    -- upvalues: FFlagSplitPaneEducationalTourTelemetry (val), SplitPaneEducationalTourTelemetry (val), GuiService (val)
    -- upvalues: SplitPaneEducationalTourSteps (val), getSplitPaneEducationalTourTooltipModel (val)
    -- upvalues: SplitPaneEducationalTourView (val)
    local u391, u91
    local supportPaneRef = a1.supportPaneRef
    local supportPaneMode = a1.supportPaneMode
    local u6 = supportPaneMode == SupportPaneMode.Collapsed
    local isSupportSurfaceEligible = a1.isSupportSurfaceEligible
    local tourStore = a1.tourStore
    local u12 = SplitPaneStore.getStore()
    local stepIndex = a1.stepIndex
    local v1 = useSignalState(u12.getShouldDefaultToCollapsed)
    local v2 = useSignalState(tourStore.getCollapsedExpandButtonRect)
    local u22 = useSignalState(tourStore.getCollapsedExpandButtonInstance)
    local v3 = {u22}
    local v4 = React.useMemo(
        function() -- Line: 93; upvalues: u22 (val)
            if u22 ~= nil then
                return {current = u22}
            end

            return nil
        end,
        v3
    )
    local v5 = useSelector(selectStatusBarHeight)
    local u35, v6 = React.useState(nil)
    local u40, v7 = React.useState(nil)
    local u45, v8 = React.useState(nil)
    local u50, v9 = React.useState(nil)
    local u55, v10 = React.useState(nil)
    local v11 = {u35}
    local v12 = React.useMemo(
        function() -- Line: 93; upvalues: u35 (val)
            if u35 ~= nil then
                return {current = u35}
            end

            return nil
        end,
        v11
    )
    local v13 = {u40}
    local v14 = React.useMemo(
        function() -- Line: 93; upvalues: u40 (val)
            if u40 ~= nil then
                return {current = u40}
            end

            return nil
        end,
        v13
    )
    local v15 = {u45}
    v11 = React.useMemo(
        function() -- Line: 93; upvalues: u45 (val)
            if u45 ~= nil then
                return {current = u45}
            end

            return nil
        end,
        v15
    )
    local v16 = {u50}
    v13 = React.useMemo(
        function() -- Line: 93; upvalues: u50 (val)
            if u50 ~= nil then
                return {current = u50}
            end

            return nil
        end,
        v16
    )
    local v17 = {u55}
    v15 = React.useMemo(
        function() -- Line: 93; upvalues: u55 (val)
            if u55 ~= nil then
                return {current = u55}
            end

            return nil
        end,
        v17
    )
    v16, u91 = React.useState(nil)
    local v18 = {supportPaneRef}

    React.useLayoutEffect(
        function() -- Line: 140; upvalues: u91 (val), supportPaneRef (val)
            u91(if supportPaneRef == nil then nil else supportPaneRef.current)
        end,
        v18
    )

    local v19 = useTrackedRect(v16)
    local v20 = useOverlay()
    v18 = useTrackedRect(if not v20 then nil else if not v20:IsA("GuiObject") then nil else v20)
    local Min = if v18 == nil then nil else v18.Min
    local v21 = useTokens()
    local v22 = useLocalization({
        continueButton = "Feature.SplitPane.Tour.Button.Continue",
        finishTourButton = "Feature.SplitPane.Tour.Button.FinishTour",
        skipTourButton = "Feature.SplitPane.Tour.Button.SkipTour",
        stepOneCollapsedDescription = "Feature.SplitPane.Tour.Step1.Description.Collapsed",
        stepOneExpandedDescription = "Feature.SplitPane.Tour.Step1.Description.Expanded",
        stepOneTitle = "Feature.SplitPane.Tour.Step1.Title",
        stepTwoDescription = "Feature.SplitPane.Tour.Step2.Description",
        stepTwoTitle = "Feature.SplitPane.Tour.Step2.Title",
        stepThreeDescription = "Feature.SplitPane.Tour.Step3.Description",
        stepThreeTitle = "Feature.SplitPane.Tour.Step3.Title",
    })
    local v23 = useScaledValue(if not Flags.FoundationEducationalTooltipRefresh then 320 else 280)
    local v24, u138 = useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        }))
    )
    local v25 = {u138}
    local u144 = React.useCallback(
        function(a1) -- Line: 171; upvalues: u138 (val); types: a1: userdata?
            if typeof(u138) == "function" then
                u138(a1)
                return
            end

            if u138 ~= nil then
                u138.current = a1
            end
        end,
        v25
    )
    local u147 = ReactFocusNavigation.useFocusGuiObject()
    local u149 = usePreferredInput()
    local v26 = getSplitPaneEducationalTourInputLayout(u149 == Input.Directional, if not FFlagSplitPaneMicroGamepadPointerControls then false else useIsTvRemoteDevice(), stepIndex)
    local u175 = React.useRef(nil)
    local u179, u180 = React.useState(nil)
    local u184, u185 = React.useState(false)
    local u190 = useFocusOnMount(v24)
    local v27 = {u190}
    local v28 = React.useCallback(
        function(a1) -- Line: 187; upvalues: u175 (val), u190 (val); types: a1: userdata?
            u175.current = a1
            u190(a1)
        end,
        v27
    )
    local v29 = {u144}
    local v30 = React.useCallback(
        function(a1) -- Line: 191; upvalues: u180 (val), u144 (val); types: a1: userdata?
            u180(a1)
            u144(a1)
        end,
        v29
    )
    local v31 = {u179}

    React.useLayoutEffect(
        function() -- Line: 195; upvalues: u179 (val), u185 (val), isSplitPaneEducationalTourGuiObjectVisible (upval)
            if u179 == nil then
                u185(false)
                return
            end

            local function updateVisibility()
                -- Line: 200
                -- upvalues: u185 (upval), isSplitPaneEducationalTourGuiObjectVisible (upval), u179 (upval)
                u185(isSplitPaneEducationalTourGuiObjectVisible(u179))
            end

            u185(isSplitPaneEducationalTourGuiObjectVisible(u179))

            local u10 = {}

            local function observeVisibleAncestors()
                -- Line: 205
                -- upvalues: u10 (ref), u179 (upval), updateVisibility (val), u185 (upval)
                -- upvalues: isSplitPaneEducationalTourGuiObjectVisible (upval)
                for i, j in u10 do
                    j:Disconnect()
                end

                u10 = {}
                local Parent = u179

                while Parent ~= nil do
                    if Parent:IsA("GuiObject") then
                        table.insert(u10, ((Parent:GetPropertyChangedSignal("Visible")):Connect(updateVisibility)))
                    end

                    Parent = Parent.Parent
                end

                u185(isSplitPaneEducationalTourGuiObjectVisible(u179))
            end

            observeVisibleAncestors()

            local u19 = u179.AncestryChanged:Connect(observeVisibleAncestors)

            return function() -- Line: 221; upvalues: u19 (val), u10 (ref)
                u19:Disconnect()

                for i, j in u10 do
                    j:Disconnect()
                end
            end
        end,
        v31
    )

    local zero = Min or Vector2.zero
    v29 = getSplitPaneEducationalTourPresentation({
        collapsedSpotlightPadding = 4,
        stepIndex = stepIndex,
        isSupportPaneCollapsed = u6,
        isDirectionalInput = v26.isGamepadPlacement,
        collapsedExpandButtonRect = v2,
        supportPaneRect = v19,
        anchors = {
            gamepadCollapsedStepOne = v14,
            collapsedExpandButton = v4,
            gamepadStepTwo = v11,
            bottomPane = v12,
            gamepadFinal = v13,
            topRightControl = v15,
            supportPane = supportPaneRef,
        },
    })
    local u334 = useSplitPaneEducationalTourLifecycle({
        isSupportSurfaceEligible = isSupportSurfaceEligible,
        stepIndex = stepIndex,
        totalSteps = u207,
        supportPaneMode = supportPaneMode,
        shouldDefaultToCollapsed = v1,
        isSupportPaneCollapsed = u6,
        tourStore = tourStore,
        splitPaneStore = u12,
    })
    local u339, u340 = React.useState(not u217)

    React.useEffect(
        function() -- Line: 260; upvalues: u217 (upval), u214 (upval), u340 (val)
            if not u217 then
                return
            end

            local u1 = false
            task.delay(
                u214 / 1000,
                function() -- Line: 265; upvalues: u1 (ref), u340 (upval)
                    if not u1 then
                        u340(true)
                    end
                end
            )

            return function() -- Line: 270; upvalues: u1 (ref)
                u1 = true
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v32 = {u184, u339, u334.endTour, tourStore, u12}

    useEffect_2(
        function()
            -- Line: 276
            -- upvalues: u184 (val), u339 (val), FFlagSplitPaneEducationalTourTelemetry (upval)
            -- upvalues: SplitPaneEducationalTourTelemetry (upval), tourStore (val), u207 (upval), u12 (val)
            -- upvalues: SupportPaneMode (upval), u334 (val)
            if not u184 and u339 then
                local u2 = false
                task.delay(
                    5,
                    function()
                        -- Line: 281
                        -- upvalues: u2 (ref), FFlagSplitPaneEducationalTourTelemetry (upval)
                        -- upvalues: SplitPaneEducationalTourTelemetry (upval), tourStore (upval), u207 (upval)
                        -- upvalues: u12 (upval), SupportPaneMode (upval), u334 (upval)
                        if not u2 then
                            if FFlagSplitPaneEducationalTourTelemetry then
                                local logAbandoned = SplitPaneEducationalTourTelemetry.logAbandoned
                                local TooltipHiddenTimeout = SplitPaneEducationalTourTelemetry.EndReason.TooltipHiddenTimeout
                                local v1 = tourStore.getStepIndex(false)
                                local v2 = (u12.getSupportPaneMode(false)) == SupportPaneMode.Collapsed

                                logAbandoned(TooltipHiddenTimeout, v1, u207, v2)
                            end

                            u334.endTour()
                        end
                    end
                )

                return function() -- Line: 294; upvalues: u2 (ref)
                    u2 = true
                end
            end
        end,
        v32
    )

    v32 = {stepIndex, u149, u147, u339}
    React.useEffect(
        function() -- Line: 298; upvalues: u175 (val), u149 (val), Input (upval), GuiService (upval), u147 (val)
            if u175.current ~= nil then
                if u149 == Input.Directional or GuiService.SelectedCoreObject ~= nil then
                    u147(u175.current)
                end
            end
        end,
        v32
    )

    local u374 = SplitPaneEducationalTourSteps[stepIndex]
    local v33 = if not u339 then
        nil
    else
        getSplitPaneEducationalTourTooltipModel({
            stepIndex = stepIndex,
            totalSteps = u207,
            step = u374,
            isCollapsedStepOne = v29.isCollapsedStepOne,
            isDirectionalInput = v26.isGamepadPlacement,
            isGamepadVideo = v26.isGamepadVideo,
            localized = v22,
        })
    v32, u391 = React.useState(false)
    local v34 = {u184}

    React.useEffect(
        function() -- Line: 323; upvalues: u184 (val), u391 (val)
            if u184 then
                u391(true)
            end
        end,
        v34
    )

    local u402 = React.useRef(false)
    local useEffect_5 = React.useEffect
    local v35 = {u374, u179, u184, tourStore.notifyTourVisible}

    useEffect_5(
        function() -- Line: 330; upvalues: u402 (val), u374 (val), u179 (val), u184 (val), tourStore (val)
            if not u402.current and u374 ~= nil and u179 ~= nil and u184 then
                u402.current = true
                tourStore.notifyTourVisible()
            end
        end,
        v35
    )

    local u419 = React.useRef(0)
    local v36 = {u184, u179, stepIndex, u6}

    React.useEffect(
        function()
            -- Line: 343
            -- upvalues: FFlagSplitPaneEducationalTourTelemetry (upval), u419 (val), stepIndex (val), u184 (val)
            -- upvalues: u179 (val), isSplitPaneEducationalTourGuiObjectVisible (upval)
            -- upvalues: SplitPaneEducationalTourTelemetry (upval), u207 (upval), u6 (val)
            if FFlagSplitPaneEducationalTourTelemetry
                and u419.current ~= stepIndex
                and u184
                and u179 ~= nil
                and isSplitPaneEducationalTourGuiObjectVisible(u179) then
                u419.current = stepIndex
                SplitPaneEducationalTourTelemetry.logStepShown(stepIndex, u207, u6)
            end
        end,
        v36
    )

    local useCallback_4 = React.useCallback
    v36 = {u334.handleNext, stepIndex, u6}
    v34 = useCallback_4(
        function()
            -- Line: 357
            -- upvalues: FFlagSplitPaneEducationalTourTelemetry (upval), SplitPaneEducationalTourTelemetry (upval)
            -- upvalues: stepIndex (val), u207 (upval), u6 (val), u334 (val)
            if FFlagSplitPaneEducationalTourTelemetry then
                local logStepAdvanced = SplitPaneEducationalTourTelemetry.logStepAdvanced
                local v1 = false

                if stepIndex == 1 then
                    v1 = u6
                end

                logStepAdvanced(stepIndex, u207, v1)
            end

            u334.handleNext()
        end,
        v36
    )
    local isFinal = false

    if v33 ~= nil then
        isFinal = v33.isFinal
    end

    return React.createElement(
        SplitPaneEducationalTourView,
        {
            videoAspectRatio = 1.5,
            isTooltipContentVisible = u184,
            hasPresentedTooltip = v32,
            holdsInputBeforeTooltip = u217,
            supportPaneRect = v19,
            overlayOrigin = zero,
            overlayInstance = v20,
            supportOverlayTopInset = v5,
            presentation = v29,
            tooltipModel = v33,
            tokens = v21,
            mediaWidth = v23,
            setPrimaryActionRef = v28,
            setTooltipContentRef = v30,
            setFocusSurfaceRef = u144,
            setGamepadCollapsedTooltipAnchorInstance = v7,
            setBottomPaneTooltipAnchorInstance = v6,
            setGamepadStepTwoTooltipAnchorInstance = v8,
            setGamepadFinalTooltipAnchorInstance = v9,
            setTopRightControlInstance = v10,
            onNext = if not FFlagSplitPaneEducationalTourTelemetry then u334.handleNext else v34,
            onEnd = if not FFlagSplitPaneEducationalTourTelemetry then
                u334.endTour
            else
                (React.useCallback(
                    function()
                        -- Line: 368
                        -- upvalues: FFlagSplitPaneEducationalTourTelemetry (upval)
                        -- upvalues: SplitPaneEducationalTourTelemetry (upval), isFinal (val), stepIndex (val)
                        -- upvalues: u207 (upval), u12 (val), SupportPaneMode (upval), u334 (val)
                        if FFlagSplitPaneEducationalTourTelemetry then
                            local logUserEnded = SplitPaneEducationalTourTelemetry.logUserEnded
                            local v1 = (u12.getSupportPaneMode(false)) == SupportPaneMode.Collapsed

                            logUserEnded(isFinal, stepIndex, u207, v1)
                        end

                        u334.endTour()
                    end,
                    {u334.endTour, isFinal, stepIndex, u12}
                )),
        }
    )
end

local u296 = {}

for i, j in string.split(FStringSplitPaneEducationalTourKeepOnDeepLinkPatterns, ",") do
    v1 = string.match(j, "^%s*(.-)%s*$")

    if v1 ~= nil and v1 ~= "" then
        table.insert(u296, v1)
    end
end

local function isKeepOnDeepLink(a1) -- Line: 413; upvalues: u296 (val); types: a1: string
    local err, success
    local v1 = string.split(string.lower(a1), "?")[1]

    for i, j in u296 do
        success, err = pcall(string.find, v1, j)

        if success and err ~= nil then
            return true
        end
    end

    return false
end

return function(a1)
    -- Line: 425
    -- upvalues: getSplitPaneEducationalTourStore (val), useSignalState (val), LocalUserIdStore (val), useSelector (val)
    -- upvalues: selectIsCentralOverlayOpen (val), FFlagSplitPaneEducationalTourPreloadVideos (val)
    -- upvalues: useSplitPaneEducationalTourVideoPreload (val), FFlagDebugSplitPaneEducationalTourAutoStart (val)
    -- upvalues: FFlagSplitPaneEducationalTourSkipOnDeepLink (val), DeepLinkLuaReceiverStatusStore (val)
    -- upvalues: isKeepOnDeepLink (val), React (val), FFlagSplitPaneEducationalTourTelemetry (val)
    -- upvalues: SplitPaneEducationalTourTelemetry (val), u207 (val), SplitPaneStore (val), SupportPaneMode (val)
    -- upvalues: SplitPaneEducationalTourBody (val)
    -- types: a1: table
    local u3 = getSplitPaneEducationalTourStore(false)
    local u6 = useSignalState(u3.getStepIndex)
    local u9 = useSignalState(u3.getIsOpen)
    local u12 = useSignalState(u3.getPendingUserId)
    local u16 = useSignalState(LocalUserIdStore.getCurrentUserId)
    local v1 = useSelector(selectIsCentralOverlayOpen)
    local isSupportSurfaceEligible = a1.isSupportSurfaceEligible

    if isSupportSurfaceEligible then
        isSupportSurfaceEligible = not v1
    end

    if FFlagSplitPaneEducationalTourPreloadVideos then
        useSplitPaneEducationalTourVideoPreload(u9 or FFlagDebugSplitPaneEducationalTourAutoStart)
    end

    local v2 = if not FFlagSplitPaneEducationalTourSkipOnDeepLink then
        nil
    else
        useSignalState(DeepLinkLuaReceiverStatusStore(false).getLastDetectedPostAuthUrl)
    local u44 = false

    if v2 ~= nil then
        u44 = false

        if v2 ~= "" then
            u44 = not isKeepOnDeepLink(v2)
        end
    end

    local v3 = {u9, u12, u16}
    React.useEffect(
        function()
            -- Line: 446
            -- upvalues: FFlagSplitPaneEducationalTourTelemetry (upval), u9 (val), u12 (val), u16 (val)
            -- upvalues: SplitPaneEducationalTourTelemetry (upval), u207 (upval)
            if FFlagSplitPaneEducationalTourTelemetry and u9 and u12 == u16 then
                SplitPaneEducationalTourTelemetry.logDelivered(u207)
            end
        end,
        v3
    )

    local u70 = React.useRef(false)
    local useEffect_2 = React.useEffect
    local v4 = {
        u9,
        u12,
        u16,
        u6,
        isSupportSurfaceEligible,
        u44,
        u3.getHasShownTour,
        u3.setStepIndex,
        u3.discardPendingTour,
    }

    useEffect_2(
        function()
            -- Line: 455
            -- upvalues: u9 (val), u12 (val), u16 (val), FFlagSplitPaneEducationalTourTelemetry (upval)
            -- upvalues: SplitPaneEducationalTourTelemetry (upval), u6 (val), u207 (upval), SplitPaneStore (upval)
            -- upvalues: SupportPaneMode (upval), u3 (val), u44 (val), u70 (val), isSupportSurfaceEligible (val)
            local v1

            if u9 and u12 ~= u16 then
                if FFlagSplitPaneEducationalTourTelemetry then
                    local logAbandoned = SplitPaneEducationalTourTelemetry.logAbandoned
                    local HostUnmounted = if u16 ~= "" then
                        SplitPaneEducationalTourTelemetry.EndReason.UserChanged
                    else
                        SplitPaneEducationalTourTelemetry.EndReason.HostUnmounted
                    v1 = (SplitPaneStore.getStore().getSupportPaneMode(false))
                        == SupportPaneMode.Collapsed

                    logAbandoned(HostUnmounted, u6, u207, v1)
                end

                u3.discardPendingTour()

                return
            end

            if u44 and not u3.getHasShownTour(false) then
                if not u9 and not (u6 > 0) then
                    if u9 and u6 == 0 then
                        u70.current = false
                    end

                    if u9 and isSupportSurfaceEligible and not u70.current then
                        u70.current = true
                        u3.setStepIndex(1)
                    end

                    if not u9 then
                        u70.current = false
                    end

                    return
                end

                if FFlagSplitPaneEducationalTourTelemetry then
                    local logAbandoned_2 = SplitPaneEducationalTourTelemetry.logAbandoned
                    local DeepLink = SplitPaneEducationalTourTelemetry.EndReason.DeepLink
                    v1 = (SplitPaneStore.getStore().getSupportPaneMode(false))
                        == SupportPaneMode.Collapsed

                    logAbandoned_2(DeepLink, u6, u207, v1)
                end

                u3.discardPendingTour()

                return
            end

            if u9 and u6 == 0 then
                u70.current = false
            end

            if u9 and isSupportSurfaceEligible and not u70.current then
                u70.current = true
                u3.setStepIndex(1)
            end

            if not u9 then
                u70.current = false
            end
        end,
        v4
    )

    local u104 = React.useRef(false)
    local useEffect_3 = React.useEffect
    local v5 = {isSupportSurfaceEligible, u44, u3.setStepIndex}

    useEffect_3(
        function()
            -- Line: 509
            -- upvalues: FFlagDebugSplitPaneEducationalTourAutoStart (upval), isSupportSurfaceEligible (val), u44 (val)
            -- upvalues: u104 (val), u3 (val)
            if FFlagDebugSplitPaneEducationalTourAutoStart
                and isSupportSurfaceEligible
                and not u44
                and not u104.current then
                u104.current = true
                u3.setStepIndex(1)
            end
        end,
        v5
    )

    local useEffect_4 = React.useEffect
    v5 = {u3.discardPendingTour, u3.getStepIndex}

    useEffect_4(
        function()
            -- Line: 524
            -- upvalues: FFlagSplitPaneEducationalTourTelemetry (upval), SplitPaneStore (upval)
            -- upvalues: SplitPaneEducationalTourTelemetry (upval), u3 (val), u207 (upval), SupportPaneMode (upval)
            return function()
                -- Line: 525
                -- upvalues: FFlagSplitPaneEducationalTourTelemetry (upval), SplitPaneStore (upval)
                -- upvalues: SplitPaneEducationalTourTelemetry (upval), u3 (upval), u207 (upval)
                -- upvalues: SupportPaneMode (upval)
                if FFlagSplitPaneEducationalTourTelemetry then
                    local v1 = SplitPaneStore.getStore()
                    local logAbandoned = SplitPaneEducationalTourTelemetry.logAbandoned
                    local HostUnmounted = if not v1.getIsBreakpointEnabled(false) then
                        SplitPaneEducationalTourTelemetry.EndReason.BreakpointLost
                    else
                        SplitPaneEducationalTourTelemetry.EndReason.HostUnmounted
                    local v2 = u3.getStepIndex(false)
                    local v3 = (v1.getSupportPaneMode(false)) == SupportPaneMode.Collapsed

                    logAbandoned(HostUnmounted, v2, u207, v3)
                end

                u3.discardPendingTour()
            end
        end,
        v5
    )

    if u6 == 0 then
        return nil
    end

    return React.createElement(
        SplitPaneEducationalTourBody,
        {
            supportPaneRef = a1.supportPaneRef,
            supportPaneMode = a1.supportPaneMode,
            isSupportSurfaceEligible = isSupportSurfaceEligible,
            tourStore = u3,
            stepIndex = u6,
        }
    )
end