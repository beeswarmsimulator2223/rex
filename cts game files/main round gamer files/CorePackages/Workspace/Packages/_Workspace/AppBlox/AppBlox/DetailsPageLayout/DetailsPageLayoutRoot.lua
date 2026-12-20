-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPageLayout.DetailsPageLayoutRoot
-- Decompile time: 22.32 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local SharedFlags = require(Parent.SharedFlags)
local Display = require(Parent.Display)
local AppNavBar = require(Parent.AppNavBar)
local View = Foundation.View
local withDefaults = Foundation.Utility.withDefaults
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useDeviceInsets = Responsive.useDeviceInsets
local useNavBarSize = AppNavBar.useNavBarSize
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local CompositionTags = require(Parent.AppComposition).CompositionTags
local DetailsPageLayoutContext = require(script.Parent.DetailsPageLayoutContext)
local DetailsPageLayoutUtils = require(script.Parent.DetailsPageLayoutUtils)
local FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll = require(AppBlox.Flags.FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll)
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEdpDirectionalGradientMidTransparency = SharedFlags.FFlagLuaAppEdpDirectionalGradientMidTransparency
local u54 = {
    testId = "app-blox-details-page",
    fullBleedAspectRatio = 1.7777777777777777,
    fullBleedOverlapOffset = 180,
    reserveHeaderBarSpace = true,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 75
        -- upvalues: useDeviceInsets (val), useTokens (val), withDefaults (val), u54 (val), CompositionTags (val)
        -- upvalues: React (val), Responsive (val), FFlagLuaAppMediaGalleryGamepadSupport (val), useNavBarSize (val)
        -- upvalues: useNavBarPlacement (val), Display (val), AppNavBar (val), DetailsPageLayoutUtils (val)
        -- upvalues: FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll (val)
        -- upvalues: FFlagLuaAppEdpDirectionalGradientMidTransparency (val), DetailsPageLayoutContext (val), View (val)
        -- upvalues: StateLayerAffordance (val)
        -- types: a1: table
        local v1 = useDeviceInsets()
        local v2 = useTokens()
        local u9 = withDefaults(a1, u54)
        local compositionLayoutTag = u9.compositionLayoutTag or CompositionTags.Layout.Detail
        local fullBleedAspectRatio = u9.fullBleedAspectRatio
        local u18 = if fullBleedAspectRatio == nil then
            1.7777777777777777
        else
            if not (fullBleedAspectRatio > 0) then 1.7777777777777777 else fullBleedAspectRatio
        local u24 = false

        if u9.fullBleedContent ~= nil then
            u24 = not u9.isFullscreen
        end

        local u28, u29 = React.useBinding(false)
        local u33, u34 = React.useBinding(false)
        local u38, u39 = React.useBinding(0)
        local Scale = v2.Config.UI.Scale
        local u49 = u9.fullBleedOverlapOffset * Scale
        local Size_2000 = if not u9.gradientTopBleedOffset then
            v2.Size.Size_2000
        else
            u9.gradientTopBleedOffset * Scale
        local v3 = v2.Size.Size_1000 + v2.Padding.Large + v2.Padding.Medium
        local v4 = Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
        local u92 = if not FFlagLuaAppMediaGalleryGamepadSupport then
            (if not v4 then v2.Size.Size_2000 else v3) + v1.top
        else
            (if not u9.reserveHeaderBarSpace then
                0
            else
                if not v4 then v2.Size.Size_2000 else v3)
                + v1.top
        local v5, u97 = React.useState(nil)
        local u99 = v5 ~= nil
        local u103, u104 = React.useState(nil)
        local v6, u109 = React.useState(false)
        local u119 = not u24

        if not u119 then
            u119 = v6

            if not u119 then
                u119 = u99
            end
        end

        local u123 = useNavBarSize()
        local u125 = useNavBarPlacement()
        local v7 = React.useMemo(
            function()
                -- Line: 128
                -- upvalues: Display (upval), u125 (val), AppNavBar (upval), u123 (val), u24 (val)
                -- upvalues: DetailsPageLayoutUtils (upval), u18 (val), u92 (val), u49 (val), a1 (val)
                local v1 = Display.GetDisplayStore(false).getViewportSize(false)
                local v2 = Vector2.new(if u125 ~= AppNavBar.Placement.Left then v1.X else math.max(0, v1.X - u123), v1.Y)

                return {
                    containerSize = v2,
                    initialScrollY = if not u24 then
                        0
                    else
                        DetailsPageLayoutUtils.computeInitialScrollYForSize(
                            v2,
                            {
                                fullBleedAspectRatio = u18,
                                headerBarHeight = u92,
                                fullBleedOverlapOffset = u49,
                                hasFullBleed = u24,
                                bannerBottomVisiblePercent = a1.bannerBottomVisiblePercent,
                            }
                        ),
                }
            end,
            {}
        )
        local containerSize = v7.containerSize
        local initialScrollY = v7.initialScrollY
        local v8, u165 = React.useBinding(containerSize)
        local v9, u170 = React.useBinding(initialScrollY)
        local u174, u175 = React.useBinding(0)
        local u179, u180 = React.useState(initialScrollY)
        local u184, u185 = React.useState(true)
        local u193 = React.useRef(u24 and not FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll)
        local u198 = v8:map(function(a1) -- Line: 162; types: a1: userdata
            return a1.Y
        end)
        local v10 = v8:map(function(a1) -- Line: 166; upvalues: u18 (val); types: a1: userdata
            return UDim2.new(0, a1.X, 0, a1.X / u18)
        end)
        local u209 = v8:map(function(a1)
            -- Line: 172
            -- upvalues: u24 (val), DetailsPageLayoutUtils (upval), u18 (val), u92 (val)
            -- types: a1: userdata
            if not u24 then
                return 0
            end

            return DetailsPageLayoutUtils.computeContentTopOffset(a1.X, u18, u92)
        end)
        local v11 = (React.joinBindings({u209, v9})):map(function(a1) -- Line: 181; upvalues: u92 (val)
            return UDim2.new(0.5, 0, 0, math.max(0, a1[1] + u92 - a1[2]) / 2)
        end)
        local u233 = (React.joinBindings({v9, u209, u174})):map(function(a1)
            -- Line: 191
            -- upvalues: DetailsPageLayoutUtils (upval), u92 (val), u49 (val)
            local v1 = a1[1]
            local v2 = a1[2]
            local v3 = a1[3]

            if v2 == 0 then
                return (math.clamp(v1 / (DetailsPageLayoutUtils.getNoBannerFadeParams(u92)), 0, 1))
            end

            local v4, v5 = DetailsPageLayoutUtils.getHeaderFadeParams(v2, v3, u49)

            return (math.clamp((v1 - v4) / v5, 0, 1))
        end)
        local useCallback = React.useCallback
        local v12 = {u24, u18, u92, u49, a1.bannerBottomVisiblePercent, containerSize}
        local v13 = useCallback(
            function(a1_2)
                -- Line: 207
                -- upvalues: u165 (val), u185 (val), u24 (val), u193 (val), DetailsPageLayoutUtils (upval), u18 (val)
                -- upvalues: u92 (val), u49 (val), a1 (val), u180 (val), u170 (val)
                -- types: a1_2: userdata
                local AbsoluteSize = a1_2.AbsoluteSize
                u165(AbsoluteSize)

                if 0 < AbsoluteSize.X and 0 < AbsoluteSize.Y then
                    u185(true)

                    if u24 and not u193.current then
                        u193.current = true
                        local v1 = DetailsPageLayoutUtils.computeInitialScrollYForSize(
                            AbsoluteSize,
                            {
                                fullBleedAspectRatio = u18,
                                headerBarHeight = u92,
                                fullBleedOverlapOffset = u49,
                                hasFullBleed = u24,
                                bannerBottomVisiblePercent = a1.bannerBottomVisiblePercent,
                            }
                        )

                        u180(v1)
                        u170(v1)
                    end
                end
            end,
            v12
        )
        local u254 = React.useRef(0)
        local u260 = React.useCallback(
            function(a1) -- Line: 237; upvalues: u254 (val), u175 (val); types: a1: number
                if 0.5 < (math.abs(a1 - u254.current)) then
                    u254.current = a1
                    u175(a1)
                end
            end,
            {}
        )
        local v14 = {u24, u49}
        local u269 = React.useCallback(
            function(a1)
                -- Line: 244
                -- upvalues: u170 (val), u24 (val), u209 (val), u174 (val), DetailsPageLayoutUtils (upval), u49 (val)
                -- upvalues: u109 (val)
                -- types: a1: userdata
                local Y = a1.CanvasPosition.Y
                u170(Y)

                if u24 then
                    local v1 = u209:getValue()
                    local v2 = u174:getValue()
                    local v3, v4 = DetailsPageLayoutUtils.getHeaderFadeParams(v1, v2, u49)

                    u109(DetailsPageLayoutUtils.shouldShowStickyBar(Y, v1, v3, v4))
                end
            end,
            v14
        )
        local useMemo_2 = React.useMemo
        local v15 = {}
        local isFullscreen = u9.isFullscreen
        local gradientMidTransparency = if not FFlagLuaAppEdpDirectionalGradientMidTransparency then
            nil
        else
            u9.gradientMidTransparency
        v15[1] = u24
        v15[2] = isFullscreen
        v15[3] = u92
        v15[4] = u49
        v15[5] = Size_2000
        v15[6] = gradientMidTransparency
        v15[7] = u179
        v15[8] = u184
        v15[9] = u119
        v15[10] = u9.onClose
        v15[11] = u9.testId
        v15[12] = u198
        v15[13] = u233
        v15[14] = u269
        v15[15] = u260
        v15[16] = u99
        local disableFocusNavEngineScroll = if not FFlagLuaAppMediaGalleryGamepadSupport then
            nil
        else
            u9.disableFocusNavEngineScroll
        v15[17] = u103
        v15[18] = disableFocusNavEngineScroll

        return React.createElement(
            DetailsPageLayoutContext.Provider,
            {
                value = useMemo_2(
                    function()
                        -- Line: 266
                        -- upvalues: u24 (val), u28 (val), u29 (val), u33 (val), u34 (val), u9 (val), u92 (val)
                        -- upvalues: u38 (val), u39 (val), u269 (val), u209 (val), u49 (val), Size_2000 (val)
                        -- upvalues: FFlagLuaAppEdpDirectionalGradientMidTransparency (upval), u179 (val), u184 (val)
                        -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (upval), u198 (val), u233 (val), u119 (val)
                        -- upvalues: u260 (val), u99 (val), u97 (val), u103 (val), u104 (val)
                        return {
                            hasFullBleed = u24,
                            hasHeader = u28,
                            setHasHeader = u29,
                            hasActions = u33,
                            setHasActions = u34,
                            isFullscreen = u9.isFullscreen,
                            headerBarHeight = u92,
                            actionBarHeight = u38,
                            setActionBarHeight = u39,
                            onCanvasPositionChanged = u269,
                            contentTopOffset = u209,
                            fullBleedOverlapOffset = u49,
                            gradientTopBleedOffset = Size_2000,
                            gradientMidTransparency = if not FFlagLuaAppEdpDirectionalGradientMidTransparency then
                                nil
                            else
                                u9.gradientMidTransparency,
                            initialScrollY = u179,
                            hasValidContainerSize = u184,
                            disableFocusNavEngineScroll = if not FFlagLuaAppMediaGalleryGamepadSupport then
                                nil
                            else
                                u9.disableFocusNavEngineScroll,
                            containerHeight = u198,
                            headerOpacity = u233,
                            stickyHeaderActive = u119,
                            onClose = u9.onClose,
                            testId = u9.testId,
                            onCanvasSizeChanged = u260,
                            isFullscreenOverlay = u99,
                            setFullscreenContent = u97,
                            onExitFullscreenOverlay = u103,
                            setOnExitFullscreenOverlay = u104,
                        }
                    end,
                    v15
                ),
            },
            React.createElement(
                View,
                {
                    tag = ("size-full clip bg-surface-0 %*"):format(compositionLayoutTag),
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onAbsoluteSizeChanged = v13,
                    ref = a2,
                    selectionGroup = u9.selectionGroup,
                    testId = ("%*--root"):format(u9.testId),
                },
                {
                    FullBleed = if not u24 then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                tag = "position-top-center anchor-top-center size-full clip",
                                ZIndex = 0,
                                testId = ("%*--fullbleed"):format(u9.testId),
                            },
                            {
                                ParallaxFrame = React.createElement(
                                    View,
                                    {tag = "anchor-center-center clip", Position = v11, Size = v10},
                                    u9.fullBleedContent
                                ),
                            }
                        ),
                    Children = React.createElement(React.Fragment, nil, u9.children),
                    FullscreenOverlay = if not u99 then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                ZIndex = 10,
                                tag = "clip",
                                Size = u28:map(function(a1) -- Line: 351; upvalues: u92 (val); types: a1: boolean
                                    if a1 then
                                        return (UDim2.new(1, 0, 1, -u92))
                                    end

                                    return (UDim2.fromScale(1, 1))
                                end),
                                Position = u28:map(function(a1) -- Line: 354; upvalues: u92 (val); types: a1: boolean
                                    if a1 then
                                        return (UDim2.fromOffset(0, u92))
                                    end

                                    return (UDim2.fromOffset(0, 0))
                                end),
                                testId = ("%*--fullscreen-overlay"):format(u9.testId),
                            },
                            v5
                        ),
                }
            )
        )
    end)
)