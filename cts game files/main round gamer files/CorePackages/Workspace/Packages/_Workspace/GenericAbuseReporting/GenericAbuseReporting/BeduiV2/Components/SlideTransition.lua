-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.SlideTransition
-- Decompile time: 7.96 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local SlideTransitionContext = require(GenericAbuseReporting.BeduiV2.Components.SlideTransitionContext)
local View = Foundation.View
local u21 = {
    stiffness = 400,
    damping = 40,
    mass = 1,
    restingPositionLimit = 0.5,
    restingVelocityLimit = 0.1,
}
local u22 = {inExpChatSelection = true, inExpSceneSelection = true}

local function SlidePane(a1) -- Line: 49; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full",
            Position = a1.position,
            testId = if not a1.withInputSink then "SlideTransitionIncoming" else "SlideTransitionOutgoing",
        },
        {
            Content = React.createElement(
                View,
                {tag = "col size-full"},
                {Page = a1.content}
            ),
            InputSink = if not a1.withInputSink then
                nil
            else
                React.createElement(
                    "TextButton",
                    {
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromScale(0, 0),
                        BackgroundTransparency = 1,
                        Text = "",
                        AutoButtonColor = false,
                        Selectable = false,
                        Active = true,
                        ZIndex = 100,
                        [React.Tag] = "data-testid=SlideTransitionInputSink",
                    }
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 88
    -- upvalues: u22 (val), React (val), ReactOtter (val), u21 (val), SlidePane (val), SlideTransitionContext (val)
    -- upvalues: View (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = u22[a1.nodeType] or false
    local v5, u9 = React.useState(false)
    local v6, u14 = React.useBinding(false)
    local u18 = React.useRef({
        direction = "forward",
        needsAnimationStart = false,
        needsAnimationCancel = false,
        transitionId = 0,
        springId = 0,
    })
    local v7 = React.useCallback(
        function() -- Line: 110; upvalues: u18 (val), u9 (val), u14 (val)
            local current = u18.current

            if current.springId ~= current.transitionId then
                return
            end

            current.outgoing = nil
            u9(false)
            u14(false)
        end,
        {}
    )
    local v8, u29 = ReactOtter.useAnimatedBinding(1, v7)
    local current = u18.current

    if current.prevNodeId ~= nil and current.prevNodeId ~= a1.nodeId then
        v1 = a1.direction ~= nil

        if v4 or not current.prevContent then
            if not v1 then
                current.outgoing = nil
                current.needsAnimationStart = false
                current.transitionId = current.transitionId + 1
                current.springId = -1

                if v5 then
                    current.needsAnimationCancel = true
                end
            end
        elseif v1 then
            current.outgoing = {nodeId = current.prevNodeId, content = current.prevContent}
            current.direction = a1.direction or "forward"
            current.needsAnimationStart = true
            current.needsAnimationCancel = false
            current.transitionId = current.transitionId + 1
            current.springId = -1
        elseif not v1 then
            current.outgoing = nil
            current.needsAnimationStart = false
            current.transitionId = current.transitionId + 1
            current.springId = -1

            if v5 then
                current.needsAnimationCancel = true
            end
        end
    end

    if not v4 then
        current.prevNodeId = a1.nodeId
        current.prevContent = a1.nodeContent
    end

    local useLayoutEffect = React.useLayoutEffect
    local v9 = {a1.nodeId}

    useLayoutEffect(
        function() -- Line: 156; upvalues: u18 (val), u9 (val), u14 (val), u21 (upval), u29 (val), ReactOtter (upval)
            local current = u18.current

            if current.needsAnimationCancel then
                current.needsAnimationCancel = false
                u9(false)
                u14(false)
            end

            if current.needsAnimationStart then
                current.needsAnimationStart = false
                current.springId = current.transitionId

                u9(true)
                u14(true)

                local v1 = table.clone(u21)
                v1.startingValue = 0

                u29(ReactOtter.spring(1, v1))
            end
        end,
        v9
    )

    v1 = {}
    local needsAnimationStart = current.outgoing ~= nil
        and (current.needsAnimationStart or not v5)

    if current.outgoing then
        v3 = if not needsAnimationStart then
            v8:map(function(a1) -- Line: 187; upvalues: u18 (val); types: a1: number
                return UDim2.new(a1 * (if u18.current.direction ~= "forward" then 1 else -1), 0, 0, 0)
            end)
        else
            UDim2.new(0, 0, 0, 0)
        v1[current.outgoing.nodeId] = (React.createElement(
            SlidePane,
            {withInputSink = true, content = current.outgoing.content, position = v3}
        ))
    end

    v3 = if not needsAnimationStart then
        if not v2 then
            nil
        else
            v8:map(function(a1) -- Line: 204; upvalues: u18 (val); types: a1: number
                return UDim2.new((1 - a1) * (if u18.current.direction ~= "forward" then -1 else 1), 0, 0, 0)
            end)
    else
        UDim2.new(if current.direction ~= "forward" then -1 else 1, 0, 0, 0)
    v1[a1.nodeId] = (React.createElement(
        SlidePane,
        {withInputSink = false, content = a1.nodeContent, position = v3}
    ))

    return React.createElement(
        SlideTransitionContext.Provider,
        {value = v6},
        React.createElement(
            View,
            {tag = "fill size-full-0", ClipsDescendants = true},
            v1
        )
    )
end)