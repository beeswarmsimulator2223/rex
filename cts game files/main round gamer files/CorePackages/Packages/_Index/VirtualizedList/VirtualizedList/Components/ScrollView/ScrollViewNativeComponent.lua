-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.ScrollViewNativeComponent
-- Decompile time: 8.09 ms

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local console = LuauPolyfill.console
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local React = require(Parent.React)
local Change = React.Change
local Event = React.Event
local Otter = require(Parent.Otter)
local u19 = {restingPositionLimit = 1, restingVelocityLimit = 10}
local v1 = React.Component:extend("ScrollViewNativeComponent")

function v1.init(a1, a2) -- Line: 62; upvalues: React (val), u19 (val), Otter (val); types: a1: table, a2: table
    a1.props = a2
    a1._nativeRef = React.createRef()
    a1.lastScrollEventTime = 0
    a1.animationConfig = if not a1.props.animationConfig then
        u19
    else
        a1.props.animationConfig
    a1.motor = Otter.createGroupMotor({x = 0, y = 0})
    a1.motorStepDisconnect = a1.motor:onStep(function(a1_2) -- Line: 74; upvalues: a1 (val)
        a1._nativeRef.current.CanvasPosition = Vector2.new(a1_2.x, a1_2.y)
    end)

    function a1._nativeRef.animateScrollTo(a1_2, a2) -- Line: 78; upvalues: a1 (val)
        a1:_startAnimatedScroll(a1_2, a2)
    end
end

function v1:_validateAnimatedScrollInputs(a2, a3)
    -- Line: 83
    -- upvalues: console (val)
    -- types: self: table, a2: number, a3: number
    if not self._nativeRef.current then
        console.error("scrollTo animation failed: ScrollViewNativeComponent._nativeRef instance is undefined")
    end

    if self._nativeRef.current.ScrollingDirection ~= Enum.ScrollingDirection.X then
        if self._nativeRef.current.AbsoluteCanvasSize.Y < a3 then
            console.warn("scrollTo animation goal out of bounds, setting Y goal to: " .. tostring(self._nativeRef.current.AbsoluteCanvasSize.Y - self._nativeRef.current.AbsoluteWindowSize.Y))
            return
        end

        if a3 < 0 then
            console.warn("scrollTo animation goal out of bounds, setting Y goal to: 0")
        end

        return
    end

    if self._nativeRef.current.AbsoluteCanvasSize.X < a2 then
        console.warn("scrollTo animation goal out of bounds, setting X goal to: " .. tostring(self._nativeRef.current.AbsoluteCanvasSize.X - self._nativeRef.current.AbsoluteWindowSize.X))
        return
    end

    if not (a2 < 0) then
        return
    end

    console.warn("scrollTo animation goal out of bounds, setting X goal to: 0")
end

function v1:_startAnimatedScroll(a2, a3) -- Line: 113; upvalues: Otter (val)
    if _G.__DEV__ then
        self:_validateAnimatedScrollInputs(a2, a3)
    end

    local CanvasPosition = self._nativeRef.current.CanvasPosition
    self.motor:setGoal({
        x = Otter.instant(CanvasPosition.X),
        y = Otter.instant(CanvasPosition.Y),
    })

    self.motor:step(0)

    self.motor:setGoal({
        x = Otter.spring(a2, self.animationConfig),
        y = Otter.spring(a3, self.animationConfig),
    })
end

function v1.render(a1) -- Line: 136; upvalues: Array (val), Object (val), Change (val), Event (val), React (val)
    local style_2 = if not Array.isArray(a1.props.style) then
        a1.props.style
    else
        Array.reduce(
            a1.props.style,
            function(a1, a2) -- Line: 138; upvalues: Object (upval)
                return Object.assign(a1, a2)
            end,
            {}
        )
    local assign = Object.assign
    local v1 = {
        Name = "RCTScrollView",
        ScrollingEnabled = if a1.props.scrollEnabled == nil then true else a1.props.scrollEnabled,
        Size = UDim2.new(1, 0, 1, 0),
        CanvasPosition = a1.props.CanvasPosition,
    }
    local CanvasSize = a1.props.CanvasSize or UDim2.new(0, 0, 0, 0)
    v1.CanvasSize = CanvasSize
    local AutomaticCanvasSize = a1.props.AutomaticCanvasSize or Enum.AutomaticSize.XY
    v1.AutomaticCanvasSize = AutomaticCanvasSize
    v1.ScrollBarThickness = if not a1.props.horizontal then
        if a1.props.horizontal then
            nil
        else
            if a1.props.showsVerticalScrollIndicator ~= false then nil else 0
    else
        if a1.props.showsHorizontalScrollIndicator == false then
            0
        else
            if a1.props.horizontal then
                nil
            else
                if a1.props.showsVerticalScrollIndicator ~= false then nil else 0
    v1.ref = a1._nativeRef
    v1[Change.AbsoluteWindowSize] = a1.props.onLayout

    v1[Change.CanvasPosition] = function(a1_2) -- Line: 157; upvalues: a1 (val); types: a1_2: userdata
        local v1 = os.clock() * 1000

        if (a1.props.scrollEventThrottle or 0) < v1 - a1.lastScrollEventTime then
            a1.props.onScroll(a1_2)

            a1.lastScrollEventTime = v1
        end
    end

    v1[Event.InputBegan] = function(a1_2, a2) -- Line: 165; upvalues: a1 (val); types: a2: userdata
        if a2.UserInputType == Enum.UserInputType.MouseWheel then
            if a1.motor ~= nil then
                a1.motor:stop()
            end
        elseif a2.UserInputType == Enum.UserInputType.Touch and a1.motor ~= nil then
            a1.motor:stop()
        end

        if a2.UserInputType == Enum.UserInputType.Touch then
            a1.props.onTouchStart(a1_2, a2)
        end
    end

    v1[Event.InputEnded] = function(a1_2, a2) -- Line: 179; upvalues: a1 (val); types: a2: userdata
        if a2.UserInputType == Enum.UserInputType.Touch then
            a1.props.onTouchEnd(a1_2, a2)
        end
    end

    v1[Event.InputChanged] = function(a1_2, a2) -- Line: 184; upvalues: a1 (val); types: a2: userdata
        if a2.UserInputType == Enum.UserInputType.Touch then
            a1.props.onTouchMove(a1_2, a2)
        end
    end

    local SelectionChanged = Event.SelectionChanged
    v1[SelectionChanged] = if not a1.props.onSelectionChanged then
        nil
    else
        function(a1_2, a2, a3, a4) -- Line: 190; upvalues: a1 (val)
            a1.props.onSelectionChanged(a1_2, a2, a3, a4)
        end

    return React.createElement(
        "ScrollingFrame",
        assign(v1, style_2),
        {
            Layout = if not a1.props.inverted or a1.props.getItemLayout then
                nil
            else
                React.createElement(
                    "UIListLayout",
                    {
                        HorizontalAlignment = if not a1.props.horizontal then
                            Enum.HorizontalAlignment.Center
                        else
                            Enum.HorizontalAlignment.Right,
                        VerticalAlignment = if not a1.props.horizontal then
                            Enum.VerticalAlignment.Bottom
                        else
                            Enum.VerticalAlignment.Center,
                    }
                ),
            a1.props.children,
        }
    )
end

function v1.willUnmount(a1) -- Line: 212
    if a1.motor ~= nil then
        a1.motor:destroy()
    end

    if a1.motorStepDisconnect ~= nil then
        a1.motorStepDisconnect()
    end
end

return v1