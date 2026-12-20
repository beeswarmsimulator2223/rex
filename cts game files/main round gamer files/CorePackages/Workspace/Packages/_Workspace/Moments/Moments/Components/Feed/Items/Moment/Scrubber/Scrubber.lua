-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.Scrubber
-- Decompile time: 6.84 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ScrubberBar = require(script.Parent.ScrubberBar)
local MomentContext = require(script.Parent.Parent.MomentContext)
local useMomentProgress = require(script.Parent.Parent.Hooks.useMomentProgress)
local PreviewPopover = require(script.Parent.PreviewPopover)
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useSignalBinding = SignalsReact.useSignalBinding

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: MomentContext (val), React (val), useMomentProgress (val), useSignalBinding (val), View (val)
    -- upvalues: StateLayerAffordance (val), ControlState (val), ScrubberBar (val), PreviewPopover (val)
    -- types: a1: table
    local u3 = MomentContext.useMoment()
    local v1, u8 = React.useState(false)
    local v2, u13 = React.useState(false)
    local v3, u18 = React.useState(false)
    local u22 = React.useRef(nil)
    local useCallback = React.useCallback
    local v4 = {u3.store.setScrubPosition}
    local u29 = useCallback(
        function(a1) -- Line: 31; upvalues: u22 (val), u3 (val); types: a1: userdata
            local current = u22.current

            if current == nil then
                return 0
            end

            local v1 = math.clamp((a1.X - current.AbsolutePosition.X) / current.AbsoluteSize.X, 0, 1)
            u3.store.setScrubPosition(v1)

            return v1
        end,
        v4
    )
    v4 = useSignalBinding((useMomentProgress()))
    local v5 = React.joinBindings({useSignalBinding(u3.store.getScrubPosition), v4}):map(function(a1)
        -- Line: 51
        -- types: a1: table
        local v1 = a1[1]
        local v2 = a1[2]
        local ratio = if v1 == nil then v2.ratio else v1

        return {time = ratio * v2.duration, duration = v2.duration, ratio = ratio}
    end)
    local v6 = v5:map(function(a1) -- Line: 63
        return a1.ratio
    end)
    local createElement = React.createElement
    local v7 = {
        tag = "size-full-300",
        LayoutOrder = a1.LayoutOrder,
        stateLayer = {affordance = StateLayerAffordance.None},
        onStateChanged = function(a1) -- Line: 71; upvalues: ControlState (upval), u8 (val), u13 (val)
            local v1 = true

            if a1 ~= ControlState.Hover then
                v1 = a1 == ControlState.Selected
            end

            local v2 = true

            if a1 ~= ControlState.Pressed then
                v2 = a1 == ControlState.SelectedPressed
            end

            u8(v1)
            u13(v2)
        end,
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {}
    local createElement_3 = React.createElement
    local v10 = {
        CursorIcon = "",
        DragAxis = Vector2.new(1, 0),
        DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
        ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
    }

    v10[React.Event.DragStart] = function(a1, a2)
        -- Line: 89
        -- upvalues: u18 (val), u3 (val), u29 (val)
        -- types: a1: userdata, a2: userdata
        u18(true)

        if u3.controller then
            u3.controller.pause(0)
        end

        u29(a2)
    end

    v10[React.Event.DragContinue] = function(a1, a2)
        -- Line: 97
        -- upvalues: u29 (val)
        -- types: a1: userdata, a2: userdata
        u29(a2)
    end

    v10[React.Event.DragEnd] = function(a1, a2)
        -- Line: 100
        -- upvalues: u29 (val), u3 (val), u18 (val)
        -- types: a1: userdata, a2: userdata
        local v1 = u29(a2)
        u3.store.setScrubPosition(nil)
        u18(false)

        if u3.controller then
            u3.controller.play()
            u3.controller.seek(v1 * (u3.controller.getState(false)).duration)
        end
    end

    v9.DragDetector = createElement_3("UIDragDetector", v10)
    v8.DragContainer = createElement_2(
        View,
        {tag = "size-full", ZIndex = 2, ref = u22},
        v9
    )
    v8.ScrubberBar = React.createElement(
        ScrubberBar,
        {isHovering = v1, isPressed = v2 or v3, progressRatio = v6}
    )
    v8.PreviewPopover = React.createElement(
        PreviewPopover,
        {progress = v5, progressRatio = v6}
    )

    return createElement(View, v7, v8)
end)