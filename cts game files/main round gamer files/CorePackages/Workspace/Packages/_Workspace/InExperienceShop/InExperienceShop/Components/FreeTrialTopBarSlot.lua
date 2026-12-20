-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.FreeTrialTopBarSlot
-- Decompile time: 47.49 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local View = Foundation.View
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local TopBarChip = require(InExperienceShop.Components.TopBarChip)
local submitFreeTrialTopBarChip = require(InExperienceShop.submitFreeTrialTopBarChip)
local FFlagEnableFreeTrialChipReveal = require(InExperienceShop.Flags.FFlagEnableFreeTrialChipReveal)
local FFlagFreeTrialChipBuyAnimation = require(InExperienceShop.Flags.FFlagFreeTrialChipBuyAnimation)
local getCloseButtonPosition = require(script.Parent.getCloseButtonPosition)
local useFreeTrialChipDismiss = require(script.Parent.useFreeTrialChipDismiss)
local useFreeTrialChipReveal = if not FFlagEnableFreeTrialChipReveal then
    nil
else
    require(script.Parent.useFreeTrialChipReveal)

game:DefineFastInt("FreeTrialChipTopBarRightPadding", 100)

local function readHostShown(a1) -- Line: 50
    if typeof(a1) == "boolean" then
        return a1
    end

    if a1 == nil then
        return true
    end

    return a1:getValue()
end

local function assignRef(a1, a2) -- Line: 79; types: a2: userdata?
    if type(a1) == "function" then
        a1(a2)
        return
    end

    if a1 ~= nil then
        a1.current = a2
    end
end

local function FreeTrialChipRevealFrame(a1)
    -- Line: 90
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), React (val)
    -- types: a1: table
    local u5 = useFocusRoot({isAutoFocusRoot = false, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp})
    local useCallback = React.useCallback
    local v1 = {a1.revealRef, u5}
    local v2 = useCallback(
        function(a1_2) -- Line: 95; upvalues: a1 (val), u5 (val); types: a1_2: userdata?
            a1.revealRef.current = a1_2

            if type(u5) == "function" then
                u5(a1_2)
                return
            end

            if u5 ~= nil then
                u5.current = a1_2
            end
        end,
        v1
    )
    local maxWidth = a1.maxWidth
    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        ZIndex = 100,
        AutomaticSize = if maxWidth == nil then Enum.AutomaticSize.XY else Enum.AutomaticSize.Y,
        ClipsDescendants = maxWidth ~= nil,
        Position = UDim2.fromScale(1, 0),
        ref = v2,
    }
    local v4 = if maxWidth == nil then UDim2.fromScale(0, 0) else UDim2.fromOffset(maxWidth, 0)
    v3.Size = v4
    v3.Visible = a1.hostShown

    return createElement(
        "Frame",
        v3,
        {Chip = a1.chip}
    )
end

local function FreeTrialChipRevealPortal(a1)
    -- Line: 117
    -- upvalues: React (val), ReactFocusNavigation (val), Provider (val), ReactRoblox (val)
    -- upvalues: FreeTrialChipRevealFrame (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 118; upvalues: ReactFocusNavigation (upval)
            return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 122; upvalues: u5 (val)
            return function() -- Line: 123; upvalues: u5 (upval)
                u5:teardown()
            end
        end,
        v1
    )

    return React.createElement(
        ReactFocusNavigation.FocusNavigationContext.Provider,
        {value = u5},
        {
            Registry = React.createElement(
                Provider,
                nil,
                {
                    Reveal = ReactRoblox.createPortal(
                        {
                            FreeTrialChipReveal = React.createElement(
                                FreeTrialChipRevealFrame,
                                {
                                    revealRef = a1.revealRef,
                                    chip = a1.chip,
                                    maxWidth = a1.maxWidth,
                                    hostShown = a1.hostShown,
                                }
                            ),
                        },
                        a1.revealLayer
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 146
    -- upvalues: SignalsReact (val), FFlagFreeTrialChipBuyAnimation (val), submitFreeTrialTopBarChip (val)
    -- upvalues: useLocalization (val), React (val), readHostShown (val), FFlagEnableFreeTrialChipReveal (val)
    -- upvalues: useFreeTrialChipReveal (val), useFreeTrialChipDismiss (val), TopBarChip (val), View (val)
    -- upvalues: getCloseButtonPosition (val), Icon (val), IconSize (val), FreeTrialChipRevealPortal (val)
    -- types: a1: table
    local v1
    local u10 = SignalsReact.useSignalState(if not FFlagFreeTrialChipBuyAnimation then submitFreeTrialTopBarChip.isShowing else submitFreeTrialTopBarChip.isPresented)
    local v2 = SignalsReact.useSignalState(submitFreeTrialTopBarChip.image)
    local v3 = SignalsReact.useSignalState(submitFreeTrialTopBarChip.textKey)
    local v4 = SignalsReact.useSignalState(submitFreeTrialTopBarChip.isEmphasis)
    local isEmphasis = if a1.isEmphasis == nil then v4 else a1.isEmphasis
    local v5 = useLocalization({label = v3})
    local hostVisible = a1.hostVisible
    local u41, u42 = React.useState(readHostShown(hostVisible))
    local u46 = React.useRef(hostVisible)
    u46.current = hostVisible
    local v6 = {hostVisible}

    React.useEffect(
        function() -- Line: 168; upvalues: hostVisible (val), u42 (val), readHostShown (upval), React (upval)
            if typeof(hostVisible) ~= "boolean" and hostVisible ~= nil then
                local v1 = hostVisible:getValue()
                u42(v1)

                return React.__subscribeToBinding(
                    hostVisible,
                    function(a1) -- Line: 173; upvalues: u42 (upval); types: a1: boolean
                        u42(a1)
                    end
                )
            end

            u42(readHostShown(hostVisible))

            return function() -- Line: 171
            end
        end,
        v6
    )

    local v7 = React.useRef(nil)
    local v8 = if not FFlagFreeTrialChipBuyAnimation then
        nil
    else
        SignalsReact.useSignalState(submitFreeTrialTopBarChip.handle)
    local u77 = if not FFlagEnableFreeTrialChipReveal then
        nil
    else
        useFreeTrialChipReveal(u10, if not FFlagFreeTrialChipBuyAnimation then nil else v8)
    local v9 = {isVisible = u10}
    v9.isSettled = if not FFlagEnableFreeTrialChipReveal then
        true
    else
        if u77 == nil then true else u77.isSettled
    v9.revealLayer = if not FFlagEnableFreeTrialChipReveal then
        nil
    else
        if u77 == nil then nil else u77.revealLayer
    v9.chipRef = v7
    local u108 = useFreeTrialChipDismiss(v9)
    local FastInt = game:GetFastInt("FreeTrialChipTopBarRightPadding")
    local maxWidth = a1.maxWidth
    local v10, u135 = React.useState(0)
    local u139 = React.useRef(0)
    local v11 = React.useRef(v3)
    local v12 = React.useRef(FastInt)

    if v11.current ~= v3 or v12.current ~= FastInt then
        v11.current = v3
        v12.current = FastInt

        if u139.current ~= 0 then
            u139.current = 0
            u135(0)
        end
    end

    local function onSlotAbsoluteSizeChanged(a1)
        -- Line: 210
        -- upvalues: maxWidth (val), u77 (val), FFlagFreeTrialChipBuyAnimation (upval), u139 (val), u135 (val)
        -- types: a1: userdata
        local X, current_2

        if maxWidth == nil then
            return
        end

        if u77 ~= nil then
            if FFlagFreeTrialChipBuyAnimation and not u77.revealSizeIsOwnRef.current then
                return
            end

            local current = u77.placeholderRef.current
            local AbsoluteSize = if current == nil then nil else current.AbsoluteSize

            if AbsoluteSize ~= nil then
                if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                    X = a1.AbsoluteSize.X
                    current_2 = u139.current

                    if not (X <= 0) and X ~= current_2 then
                        if current_2 > 0 and X < current_2 and X <= maxWidth then
                            return
                        end

                        u139.current = X
                        u135(X)

                        return
                    end

                    return
                end

                return
            end
        end

        X = a1.AbsoluteSize.X
        current_2 = u139.current

        if not (X <= 0) and X ~= current_2 then
            if current_2 > 0 and X < current_2 and X <= maxWidth then
                return
            end

            u139.current = X
            u135(X)
        end
    end

    local v13 = {submitFreeTrialTopBarChip}

    React.useEffect(
        function() -- Line: 242; upvalues: submitFreeTrialTopBarChip (upval)
            submitFreeTrialTopBarChip()
        end,
        v13
    )

    local function reportMountedAndViewed()
        -- Line: 245
        -- upvalues: u10 (val), submitFreeTrialTopBarChip (upval), u41 (val), u46 (val)
        if not u10 then
            return
        end

        submitFreeTrialTopBarChip.reportMounted()

        if u41 then
            local current = u46.current

            if if typeof(current) ~= "boolean" then
                if current ~= nil then current:getValue() else true
            else
                current then
                submitFreeTrialTopBarChip.reportViewed()
            end
        end
    end

    if not FFlagFreeTrialChipBuyAnimation then
        React.useEffect(
            reportMountedAndViewed,
            {u10, v3, u41}
        )
    else
        React.useEffect(
            reportMountedAndViewed,
            {u10, v3, v8, u41}
        )
    end

    if FFlagFreeTrialChipBuyAnimation then
        local isSettled = if not FFlagEnableFreeTrialChipReveal then
            false
        else
            if u77 == nil then false else u77.isSettled
        local sampleOnSettleRef = if u77 == nil then nil else u77.sampleOnSettleRef
        local slotRef = if u77 == nil then nil else u77.slotRef
        v1 = {isSettled, maxWidth, sampleOnSettleRef, slotRef}

        React.useLayoutEffect(
            function()
                -- Line: 267
                -- upvalues: isSettled (val), maxWidth (val), sampleOnSettleRef (val), u139 (val), slotRef (val)
                -- upvalues: onSlotAbsoluteSizeChanged (val)
                if isSettled
                    and maxWidth ~= nil
                    and sampleOnSettleRef ~= nil
                    and sampleOnSettleRef.current then
                    sampleOnSettleRef.current = false

                    if u139.current == 0 and slotRef ~= nil then
                        local current = slotRef.current

                        if current ~= nil then
                            onSlotAbsoluteSizeChanged(current)
                        end
                    end
                end
            end,
            v1
        )
    end

    if not u10 then
        return nil
    end

    v13 = false

    if maxWidth ~= nil then
        v13 = false

        if v10 > 0 then
            v13 = maxWidth < v10
        end
    end

    local v14 = if not v13 then FastInt else 0
    local v15 = if not v13 then v10 else math.max(0, v10 - FastInt)
    local v16 = false

    if maxWidth ~= nil then
        v16 = maxWidth < v15
    end

    local v17 = React.createElement(
        TopBarChip,
        {
            testId = "FreeTrialTopBarSlot",
            text = v5.label,
            image = v2 or "",
            chipRef = v7,
            onActivated = function() -- Line: 282; upvalues: u108 (val), submitFreeTrialTopBarChip (upval), a1 (val)
                if u108.consumeSuppressedActivation() then
                    return
                end

                if submitFreeTrialTopBarChip.promptsPurchase(false) then
                    submitFreeTrialTopBarChip.promptPurchase()
                    return
                end

                submitFreeTrialTopBarChip.reportActivated()

                if a1.onActivated ~= nil then
                    a1.onActivated()
                end
            end,
            onStateChanged = if not u108.pointerDismiss then nil else u108.onChipStateChanged,
            isEmphasis = isEmphasis,
            maxWidth = if not v16 then nil else maxWidth,
        }
    )
    local pointerDismiss = u108.pointerDismiss and u108.hovered

    if FFlagEnableFreeTrialChipReveal and u77 ~= nil then
        pointerDismiss = pointerDismiss and u77.isSettled
    end

    local v18 = if not pointerDismiss then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.new(1, -v14, 1, 0),
            },
            {
                Button = React.createElement(
                    View,
                    {
                        tag = "align-x-center align-y-center anchor-top-right size-500 radius-circle bg-surface-0",
                        testId = "FreeTrialTopBarSlot--close",
                        Position = getCloseButtonPosition(),
                        onActivated = u108.onCloseActivated,
                        onStateChanged = u108.onCloseStateChanged,
                    },
                    {
                        Icon = React.createElement(
                            Icon,
                            {name = "x", size = IconSize.XSmall}
                        ),
                    }
                ),
            }
        )
    local v19 = {
        ZIndex = 100,
        tag = {["auto-y clip"] = v16, ["auto-xy"] = not v16},
        LayoutOrder = a1.LayoutOrder,
        padding = if not (v14 > 0) then nil else {right = UDim.new(0, v14)},
        onAbsoluteSizeChanged = if maxWidth == nil then nil else onSlotAbsoluteSizeChanged,
        Size = if not v16 then nil else UDim2.fromOffset(maxWidth, 0),
        sizeConstraint = if not v16 then nil else {MaxSize = Vector2.new(maxWidth, (1 / 0))},
    }

    if FFlagEnableFreeTrialChipReveal and u77 ~= nil then
        local v20
        v19.ref = u77.slotRef
        v19.testId = "FreeTrialTopBarSlot--slot"
        local createElement_5 = React.createElement
        local v21 = {}

        if not u77.isSettled then
            local createElement_8 = React.createElement
            local v22 = {BackgroundTransparency = 1, ref = u77.placeholderRef}
            local v23 = if u77.revealChipSize == nil then
                UDim2.fromScale(0, 0)
            else
                UDim2.fromOffset(u77.revealChipSize.X, u77.revealChipSize.Y)
            v22.Size = v23
            v20 = createElement_8("Frame", v22)
        else
            v20 = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.fromScale(0, 0),
                },
                {
                    Slide = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Size = UDim2.fromScale(0, 0),
                        },
                        {Chip = v17}
                    ),
                }
            )
        end

        v21.SlideContainer = v20
        v21.Reveal = if u77.isSettled or u77.revealLayer == nil then
            nil
        else
            React.createElement(
                FreeTrialChipRevealPortal,
                {
                    revealLayer = u77.revealLayer,
                    revealRef = u77.revealRef,
                    chip = v17,
                    maxWidth = v1,
                    hostShown = if a1.hostVisible ~= nil then a1.hostVisible else true,
                }
            )
        v21.Close = v18

        return createElement_5(View, v19, v21)
    end

    return React.createElement(
        View,
        v19,
        {Chip = v17, Close = v18}
    )
end