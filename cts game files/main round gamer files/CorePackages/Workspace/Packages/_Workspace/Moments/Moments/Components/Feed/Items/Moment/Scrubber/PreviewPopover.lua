-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.PreviewPopover
-- Decompile time: 8.42 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)
local previewPopoverMath = require(script.Parent.previewPopoverMath)

require(script.Parent.Parent.Hooks.useMomentProgress)

local useVideoScrubPreview = require(script.Parent.useVideoScrubPreview)
local MomentContext = require(script.Parent.Parent.MomentContext)
local TimeLabel = require(script.Parent.TimeLabel)
local VideoPreview = require(script.Parent.VideoPreview)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useScreenSize = MomentsCommon.Hooks.useScreenSize
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useSignalState = SignalsReact.useSignalState
local SCRUB_FADE_SECONDS = MomentContext.SCRUB_FADE_SECONDS

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: useTokens (val), MomentContext (val), useScreenSize (val), useDeviceInsets (val), ReactUtils (val)
    -- upvalues: useSignalState (val), React (val), useVideoScrubPreview (val), SCRUB_FADE_SECONDS (val)
    -- upvalues: previewPopoverMath (val), View (val), VideoPreview (val), TimeLabel (val)
    -- types: a1: table
    local u34, u53, v1
    local u2 = useTokens()
    local v2 = MomentContext.useMoment()
    local u7 = useScreenSize()
    local u9 = useDeviceInsets()
    local v3 = ReactUtils.createNextOrder()
    local controller = v2.controller
    local u17 = useSignalState(v2.store.getIsScrubbing)
    local v4 = {controller}
    local v5 = useVideoScrubPreview(
        React.useMemo(
            function() -- Line: 47; upvalues: controller (val)
                if controller ~= nil then
                    return (controller.getVideoPreviewSource())
                end

                return nil
            end,
            v4
        ),
        u17,
        v2.store.getScrubPosition
    )
    v4, u34 = React.useState(false)
    local v6 = {u17}

    React.useEffect(
        function() -- Line: 55; upvalues: u17 (val), u34 (val), SCRUB_FADE_SECONDS (upval)
            if u17 then
                u34(true)
                return
            end

            local u4 = false
            task.delay(
                SCRUB_FADE_SECONDS,
                function() -- Line: 61; upvalues: u4 (ref), u34 (upval)
                    if not u4 then
                        u34(false)
                    end
                end
            )

            return function() -- Line: 66; upvalues: u4 (ref)
                u4 = true
            end
        end,
        v6
    )

    local u44 = React.useRef(nil)
    local u48 = React.useRef(nil)
    v6, u53 = React.useBinding({position = 0, width = 0})
    local v7, u58 = React.useBinding(0)

    React.useEffect(
        function() -- Line: 80; upvalues: u44 (val), u53 (val)
            local current = u44.current

            if current == nil then
                return
            end

            local function update() -- Line: 86; upvalues: u53 (upval), current (val)
                u53({
                    position = current.AbsolutePosition.X,
                    width = current.AbsoluteSize.X,
                })
            end

            u53({
                position = current.AbsolutePosition.X,
                width = current.AbsoluteSize.X,
            })

            local u17 = (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(update)
            local u25 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(update)

            return function() -- Line: 96; upvalues: u17 (val), u25 (val)
                u17:Disconnect()
                u25:Disconnect()
            end
        end,
        {}
    )

    local v8 = {v4}
    React.useEffect(
        function() -- Line: 104; upvalues: u48 (val), u58 (val)
            local current = u48.current

            if current == nil then
                return
            end

            u58(current.AbsoluteSize.X)

            local u14 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 110
                -- upvalues: u58 (upval), current (val)
                u58(current.AbsoluteSize.X)
            end)

            return function() -- Line: 116; upvalues: u14 (val)
                u14:Disconnect()
            end
        end,
        v8
    )

    local Size_100 = u2.Size.Size_100
    v8 = (React.joinBindings({a1.progressRatio, v6, v7})):map(function(a1)
        -- Line: 124
        -- upvalues: previewPopoverMath (upval), u7 (val), u9 (val), Size_100 (val), u2 (val)
        -- types: a1: table
        local v1 = a1[1]
        local v2 = a1[2]

        return UDim2.new(
            0,
            previewPopoverMath.getCenterOffsetX({
                ratio = v1,
                containerPosition = v2.position,
                containerWidth = v2.width,
                popoverWidth = a1[3],
                screenWidth = u7.X,
                insetLeft = u9.left,
                insetRight = u9.right,
                margin = Size_100,
            }),
            0,
            -u2.Size.Size_600
        )
    end)
    local createElement = React.createElement
    local v9 = {}

    if not v4 then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                tag = "col align-x-center gap-medium anchor-bottom-center auto-xy",
                ref = u48,
                Position = v8,
            },
            {
                VideoPreview = if controller == nil or not controller.getHasVideoPreview() then
                    nil
                else
                    React.createElement(
                        VideoPreview,
                        {
                            preview = v5,
                            animationRatio = v2.animationRatio,
                            LayoutOrder = v3(),
                        }
                    ),
                TimeLabel = React.createElement(
                    TimeLabel,
                    {
                        progress = a1.progress,
                        animationRatio = v2.animationRatio,
                        LayoutOrder = v3(),
                    }
                ),
            }
        )
    end

    v9.MovingContainer = v1

    return createElement(
        View,
        {tag = "size-full", ref = u44},
        v9
    )
end)