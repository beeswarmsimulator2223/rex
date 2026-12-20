-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPageLayout.DetailsPageLayoutContent
-- Decompile time: 25.25 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ReactUtils = require(Parent.ReactUtils)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppMediaGalleryGamepadSupport = SharedFlags.FFlagLuaAppMediaGalleryGamepadSupport
local FFlagLuaAppEdpDirectionalGradientMidTransparency = SharedFlags.FFlagLuaAppEdpDirectionalGradientMidTransparency
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local DetailsPageLayoutContext = require(script.Parent.DetailsPageLayoutContext)
local DetailsPageLayoutUtils = require(script.Parent.DetailsPageLayoutUtils)
local FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll = require(AppBlox.Flags.FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll)
local u36 = {Selectable = false}
local u40 = React.createBinding(0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 39
        -- upvalues: React (val), DetailsPageLayoutContext (val)
        -- upvalues: FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll (val), ReactUtils (val), u40 (val)
        -- upvalues: DetailsPageLayoutUtils (val), View (val), FFlagLuaAppEdpDirectionalGradientMidTransparency (val)
        -- upvalues: ScrollView (val), u36 (val), FFlagLuaAppMediaGalleryGamepadSupport (val)
        -- types: a1: table
        local v1
        local v2 = React.useContext(DetailsPageLayoutContext)
        local contentTopOffset = v2.contentTopOffset
        local hasFullBleed = v2.hasFullBleed
        local isFullscreen = v2.isFullscreen
        local isFullscreenOverlay = v2.isFullscreenOverlay
        local headerBarHeight = v2.headerBarHeight
        local hasHeader = v2.hasHeader
        local onCanvasPositionChanged = v2.onCanvasPositionChanged
        local fullBleedOverlapOffset = v2.fullBleedOverlapOffset
        local initialScrollY = v2.initialScrollY
        local hasValidContainerSize = v2.hasValidContainerSize
        local containerHeight = v2.containerHeight
        local onCanvasSizeChanged = v2.onCanvasSizeChanged
        local hasActions = v2.hasActions
        local actionBarHeight = v2.actionBarHeight
        local testId = v2.testId
        local gradientTopBleedOffset = v2.gradientTopBleedOffset
        local gradientMidTransparency = v2.gradientMidTransparency

        assert(testId, "DetailsPageLayout.Content must be used within DetailsPageLayout.Root")

        local v3 = {
            initialScrollY,
            if not FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll then nil else hasFullBleed,
        }
        local v4 = ReactUtils.useComposedRef(
            a1.scrollingFrameRef,
            (React.useCallback(
                function(a1)
                    -- Line: 63
                    -- upvalues: FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll (upval), hasFullBleed (val)
                    -- upvalues: initialScrollY (val)
                    -- types: a1: userdata?
                    if a1 then
                        if not FFlagDetailsPageLayoutUseMeasuredSizeForInitialScroll then
                            if initialScrollY > 0 then
                                a1.CanvasPosition = Vector2.new(0, initialScrollY)
                            end
                        elseif hasFullBleed or initialScrollY > 0 then
                            a1.CanvasPosition = Vector2.new(0, initialScrollY)
                        end
                    end
                end,
                v3
            ))
        )
        local u51, u52 = React.useBinding(initialScrollY)
        local u56, u57 = React.useBinding(0)
        local v5 = {onCanvasPositionChanged}
        local v6 = React.useCallback(
            function(a1) -- Line: 84; upvalues: u52 (val), onCanvasPositionChanged (val); types: a1: userdata
                u52(a1.CanvasPosition.Y)

                if onCanvasPositionChanged then
                    onCanvasPositionChanged(a1)
                end
            end,
            v5
        )
        local v7 = {hasHeader, hasActions, actionBarHeight, headerBarHeight}
        local v8 = React.useMemo(
            function()
                -- Line: 94
                -- upvalues: hasHeader (val), hasActions (val), actionBarHeight (val), React (upval)
                -- upvalues: headerBarHeight (val)
                if hasHeader and hasActions and actionBarHeight then
                    return (React.joinBindings({hasHeader, hasActions, actionBarHeight})):map(function(a1)
                        -- Line: 98
                        -- upvalues: headerBarHeight (upval)
                        -- types: a1: table
                        return UDim2.new(1, 0, 1, -((if not a1[1] then 0 else headerBarHeight) + (if not a1[2] then 0 else a1[3])))
                    end)
                end

                return nil
            end,
            v7
        )
        local v9 = {hasHeader, headerBarHeight}
        v5 = React.useMemo(
            function() -- Line: 108; upvalues: hasHeader (val), headerBarHeight (val)
                if not hasHeader then
                    return nil
                end

                return hasHeader:map(function(a1)
                    -- Line: 112
                    -- upvalues: headerBarHeight (upval)
                    -- types: a1: boolean
                    return UDim2.new(0, 0, 0, if not a1 then 0 else headerBarHeight)
                end)
            end,
            v9
        )
        local v10 = {
            contentTopOffset,
            containerHeight,
            hasFullBleed,
            fullBleedOverlapOffset,
            headerBarHeight,
        }
        local u98 = React.useMemo(
            function()
                -- Line: 121
                -- upvalues: contentTopOffset (val), React (upval), containerHeight (val), u40 (upval)
                -- upvalues: DetailsPageLayoutUtils (upval), hasFullBleed (val), fullBleedOverlapOffset (val)
                -- upvalues: headerBarHeight (val)
                if not contentTopOffset then
                    return nil
                end

                local joinBindings = React.joinBindings

                return (joinBindings({contentTopOffset, containerHeight or u40})):map(function(a1)
                    -- Line: 126
                    -- upvalues: DetailsPageLayoutUtils (upval), hasFullBleed (upval), fullBleedOverlapOffset (upval)
                    -- upvalues: headerBarHeight (upval)
                    -- types: a1: table
                    local v1 = a1[1]
                    local v2 = a1[2]
                    local v3 = DetailsPageLayoutUtils.computeCanvasPaddingTop(v1, hasFullBleed, fullBleedOverlapOffset, headerBarHeight)

                    if v2 > 0 then
                        v3 = math.min(v3, v2 * 0.75)
                    end

                    return UDim.new(0, v3)
                end)
            end,
            v10
        )
        local v11 = {hasActions, actionBarHeight}
        v9 = React.useMemo(
            function() -- Line: 150; upvalues: hasActions (val), actionBarHeight (val), React (upval)
                if hasActions and actionBarHeight then
                    return React.joinBindings({hasActions, actionBarHeight}):map(function(a1)
                        -- Line: 154
                        -- types: a1: table
                        local v1 = a1[1]
                        local v2 = a1[2]

                        if v1 then
                            return (UDim.new(0, v2))
                        end

                        return (UDim.new(0, 0))
                    end)
                end

                return nil
            end,
            v11
        )
        local v12 = {u98, u51, gradientTopBleedOffset}
        v10 = React.useMemo(
            function() -- Line: 163; upvalues: u98 (val), React (upval), u51 (val), gradientTopBleedOffset (val)
                if not u98 then
                    return nil
                end

                return (React.joinBindings({u98, u51})):map(function(a1)
                    -- Line: 167
                    -- upvalues: gradientTopBleedOffset (upval)
                    -- types: a1: table
                    return UDim2.new(0, 0, 0, a1[1].Offset - a1[2] - gradientTopBleedOffset)
                end)
            end,
            v12
        )
        local v13 = {u56, containerHeight, gradientTopBleedOffset}
        v11 = React.useMemo(
            function()
                -- Line: 174
                -- upvalues: containerHeight (val), React (upval), u56 (val), gradientTopBleedOffset (val)
                if not containerHeight then
                    return nil
                end

                return (React.joinBindings({u56, containerHeight})):map(function(a1)
                    -- Line: 178
                    -- upvalues: gradientTopBleedOffset (upval)
                    -- types: a1: table
                    local v1 = a1[1]
                    return UDim2.new(1, 0, 0, (if not (v1 > 0) then math.max(a1[2], 1) else v1) + gradientTopBleedOffset)
                end)
            end,
            v13
        )

        if isFullscreen then
            assert(v8 and v5, "bindings required in fullscreen mode")
            return React.createElement(
                View,
                {
                    ZIndex = 1,
                    tag = "col bg-surface-0",
                    Size = v8,
                    Position = v5,
                    testId = ("%*--content"):format(testId),
                    ref = a2,
                },
                {
                    Children = React.createElement(React.Fragment, nil, a1.children),
                }
            )
        end

        assert(u98 and onCanvasPositionChanged and containerHeight and hasActions and actionBarHeight, "DetailsPageLayout.Content requires bindings in scroll mode")

        if hasFullBleed and not hasValidContainerSize then
            return React.createElement(
                View,
                {
                    tag = "size-full clip bg-surface-0",
                    ZIndex = 1,
                    testId = ("%*--content"):format(testId),
                    ref = a2,
                }
            )
        end

        local createElement_3 = React.createElement
        local v14 = {}

        if not hasFullBleed or not contentTopOffset then
            v1 = nil
        else
            v1 = React.createElement(
                View,
                {
                    tag = "bg-surface-0",
                    LayoutOrder = 0,
                    Size = contentTopOffset:map(function(a1)
                        -- Line: 228
                        -- upvalues: fullBleedOverlapOffset (val), gradientTopBleedOffset (val)
                        -- types: a1: number
                        return UDim2.new(1, 0, 0, (math.min(a1, fullBleedOverlapOffset)) + gradientTopBleedOffset)
                    end),
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = 270,
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0),
                                NumberSequenceKeypoint.new(0.5, FFlagLuaAppEdpDirectionalGradientMidTransparency and gradientMidTransparency or 0.25),
                                (NumberSequenceKeypoint.new(1, 1)),
                            }),
                        }
                    ),
                }
            )
        end

        v14.GradientBar = v1
        v14.SolidFill = React.createElement(
            View,
            {tag = "fill size-full-0 bg-surface-0", LayoutOrder = 1}
        )
        v12 = createElement_3(
            View,
            {tag = "col", ZIndex = 0, Position = v10, Size = v11},
            v14
        )
        local createElement_6 = React.createElement
        v14 = {tag = "size-full clip", ZIndex = 1, ref = a2, testId = ("%*--content"):format(testId)}
        v1 = {}
        v1.BackgroundLayers = v12
        local createElement_7 = React.createElement
        local v15 = {tag = "size-full clip", ZIndex = 1, scrollingFrameRef = v4, selection = u36}
        local v16 = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(1, 0, 0, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
        }
        v16.ScrollingEnabled = if not FFlagLuaAppMediaGalleryGamepadSupport then
            not isFullscreenOverlay
        else
            not isFullscreenOverlay and not (v2.disableFocusNavEngineScroll == true)
        v15.scroll = v16

        function v15.onAbsoluteCanvasSizeChanged(a1)
            -- Line: 277
            -- upvalues: u57 (val), onCanvasSizeChanged (val)
            -- types: a1: userdata
            u57(a1.AbsoluteCanvasSize.Y)

            if onCanvasSizeChanged then
                onCanvasSizeChanged(a1.AbsoluteCanvasSize.Y - a1.AbsoluteSize.Y)
            end
        end

        v15.onCanvasPositionChanged = v6
        v1.ScrollContent = createElement_7(
            ScrollView,
            v15,
            React.createElement(
                View,
                {tag = "col size-full-0 auto-y"},
                {
                    CanvasPadding = React.createElement(
                        "UIPadding",
                        {PaddingTop = u98, PaddingBottom = v9}
                    ),
                    ContentSection = React.createElement(
                        View,
                        {
                            tag = "auto-y",
                            LayoutOrder = 1,
                            Size = containerHeight:map(function(a1) -- Line: 297; types: a1: number
                                return UDim2.new(1, 0, 0, a1)
                            end),
                        },
                        {
                            ContentBackground = React.createElement(
                                View,
                                {tag = "col align-x-center size-full-0 auto-y"},
                                {
                                    Children = React.createElement(React.Fragment, nil, a1.children),
                                }
                            ),
                        }
                    ),
                }
            )
        )

        return createElement_6(View, v14, v1)
    end)
)