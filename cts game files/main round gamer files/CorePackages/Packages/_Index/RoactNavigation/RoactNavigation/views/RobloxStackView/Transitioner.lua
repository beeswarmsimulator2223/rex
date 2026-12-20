-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.Transitioner
-- Decompile time: 10.05 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local React = require(Parent.React)
local Otter = require(Parent.Otter)
local ScenesReducer = require(script.Parent.ScenesReducer)
local invariant = require(Parent_2.utils.invariant)
local u25 = {frequency = 4}

local function buildTransitionProps(a1, a2) -- Line: 17; upvalues: invariant (val)
    local navigation = a1.navigation
    local options = a1.options
    local layout = a2.layout
    local position = a2.position
    local scenes = a2.scenes
    local v1 = nil

    for i, j in scenes do
        if j.isActive then
            v1 = j
            break
        end
    end

    invariant(v1, "Could not find active scene")

    return {
        layout = layout,
        navigation = navigation,
        position = position,
        scenes = scenes,
        scene = v1,
        options = options,
        index = v1.index,
    }
end

local function filterStale(a1) -- Line: 46; upvalues: Array (val)
    local v1 = Array.filter(
        a1,
        function(a1) -- Line: 47
            return not a1.isStale
        end
    )

    if #v1 == #a1 then
        return a1
    end

    return v1
end

local v1 = React.Component:extend("Transitioner")

function v1.init(a1) -- Line: 60; upvalues: React (val), Otter (val), ScenesReducer (val), buildTransitionProps (val)
    local state = a1.props.navigation.state
    local descriptors = a1.props.descriptors
    a1._ref = React.createRef()
    a1.state = {
        layout = {initWidth = 0, initHeight = 0, isMeasured = false},
        position = Otter.createSingleMotor(state.index),
        scenes = ScenesReducer(
            {},
            state,
            nil,
            descriptors
        ),
    }

    function a1._doOnAbsoluteSizeChanged(...) -- Line: 78; upvalues: a1 (val)
        return a1:_onAbsoluteSizeChanged(...)
    end

    a1._positionLastValue = state.index
    a1._prevTransitionProps = nil
    a1._transitionProps = buildTransitionProps(a1.props, a1.state)
    a1._isMounted = false
    a1._isTransitionRunning = false
    a1._transitionQueue = {}
    a1._completeSignalDisconnector = a1.state.position:onComplete(function() -- Line: 91; upvalues: a1 (val)
        if a1._isMounted then
            a1:_onTransitionEnd()
        end
    end)
    a1._stepSignalDisconnector = a1.state.position:onStep(function(a1_2) -- Line: 97; upvalues: a1 (val)
        if a1._isMounted then
            a1:_onPositionStep(a1_2)
        end
    end)
end

function v1.didMount(a1) -- Line: 104
    a1._isMounted = true
end

function v1.willUnmount(a1) -- Line: 108
    a1._isMounted = false

    if a1._completeSignalDisconnector then
        a1._completeSignalDisconnector()

        a1._completeSignalDisconnector = nil
    end

    if a1._stepSignalDisconnector then
        a1._stepSignalDisconnector()

        a1._stepSignalDisconnector = nil
    end
end

function v1.didUpdate(a1, a2) -- Line: 122
    if not a1.state.layout.isMeasured and a1._ref.current then
        a1:_onAbsoluteSizeChanged(a1._ref.current)
    end

    if a1.props ~= a2 then
        if a1._isTransitionRunning then
            local v1 = a1._transitionQueue[#a1._transitionQueue] or {}

            if v1.prevProps ~= a2 then
                table.insert(
                    a1._transitionQueue,
                    {prevProps = a2}
                )
            end

            return
        end

        a1:_startTransition(a2, a1.props)
    end
end

function v1.render(a1) -- Line: 147; upvalues: React (val)
    local createElement = React.createElement
    local v1 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
    }
    v1[React.Change.AbsoluteSize] = a1._doOnAbsoluteSizeChanged
    v1.ref = a1._ref

    return createElement(
        "Frame",
        v1,
        {
            TransitionerScenes = a1.props.render(a1._transitionProps, a1._prevTransitionProps, a1),
        }
    )
end

function v1:_onAbsoluteSizeChanged(a2) -- Line: 165; upvalues: Object (val), buildTransitionProps (val)
    if not self._isMounted then
        return
    end

    local X = a2.AbsoluteSize.X
    local Y = a2.AbsoluteSize.Y

    if X == self.state.layout.initWidth and Y == self.state.layout.initHeight then
        return
    end

    local v1 = Object.assign(
        table.clone(self.state.layout),
        {isMeasured = true, initWidth = X, initHeight = Y}
    )
    self._transitionProps = buildTransitionProps(
        self.props,
        (Object.assign(
            table.clone(self.state),
            {layout = v1}
        ))
    )

    self:setState({layout = v1})
end

function v1:_computeScenes(a2, a3) -- Line: 194; upvalues: ScenesReducer (val), Array (val)
    local v1 = ScenesReducer(self.state.scenes, a3.navigation.state, a2.navigation.state, a3.descriptors)

    if not a3.navigation.state.isTransitioning then
        local v2 = v1
        local v3 = Array.filter(
            v2,
            function(a1) -- Line: 47
                return not a1.isStale
            end
        )
        v1 = if #v3 ~= #v2 then v3 else v2
    end

    if a3.screenProps ~= self.props.screenProps then
        self:setState({scenes = v1})
    end

    if v1 == self.state.scenes then
        return nil
    end

    return v1
end

function v1:_startTransition(a2, a3)
    -- Line: 213
    -- upvalues: Object (val), buildTransitionProps (val), u25 (val), Otter (val)
    local u10 = a2.navigation.state.index ~= a3.navigation.state.index
    local v1 = self:_computeScenes(a2, a3)

    if not v1 then
        self._prevTransitionProps = self._transitionProps

        if self._isTransitionRunning then
            self:_onTransitionEnd()
        end

        return
    end

    local v2 = Object.assign(
        table.clone(self.state),
        {scenes = v1}
    )
    local position = v2.position
    local index = a3.navigation.state.index
    self._prevTransitionProps = self._transitionProps
    self._transitionProps = buildTransitionProps(a3, v2)
    local isTransitioning = self._transitionProps.navigation.state.isTransitioning

    if isTransitioning and u10 then
        self._isTransitionRunning = true
    end

    self:setState(
        v2,
        function()
            -- Line: 245
            -- upvalues: isTransitioning (val), u10 (val), a3 (val), self (val), index (val), Object (upval)
            -- upvalues: u25 (upval), position (val), Otter (upval)
            if isTransitioning and u10 then
                if a3.onTransitionStart then
                    a3.onTransitionStart(self._transitionProps, self._prevTransitionProps)
                end

                if not (self._positionLastValue ~= index) then
                    position:setGoal((Otter.instant(a3.navigation.state.index)))
                    return
                end

                local v1 = {}

                if a3.configureTransition then
                    v1 = a3.configureTransition(self._transitionProps, self._prevTransitionProps)
                        or {}
                end

                local v2 = Object.assign(table.clone(u25), v1)
                position:setGoal((Otter.spring(a3.navigation.state.index, v2)))

                return
            end

            if a3.onTransitionStart then
                a3.onTransitionStart(self._transitionProps, self._prevTransitionProps)
            end

            position:setGoal((Otter.instant(index)))
        end
    )
end

function v1:_onTransitionEnd() -- Line: 284; upvalues: Array (val), Object (val), buildTransitionProps (val)
    local _prevTransitionProps = self._prevTransitionProps
    self._prevTransitionProps = nil
    local scenes = self.state.scenes
    local v1 = Array.filter(
        scenes,
        function(a1) -- Line: 47
            return not a1.isStale
        end
    )
    local v2 = if #v1 ~= #scenes then v1 else scenes
    local v3 = Object.assign(
        table.clone(self.state),
        {scenes = v2}
    )
    self._transitionProps = buildTransitionProps(self.props, v3)

    self:setState(
        v3,
        function() -- Line: 296; upvalues: self (val), _prevTransitionProps (val)
            if self.props.onTransitionEnd then
                self.props.onTransitionEnd(self._transitionProps, _prevTransitionProps)
            end

            local v1 = self._transitionQueue[1]

            if not v1 then
                self._isTransitionRunning = false
                return
            end

            local prevProps = v1.prevProps
            self._transitionQueue = table.clone(self._transitionQueue)

            table.remove(self._transitionQueue, 1)
            self:_startTransition(prevProps, self.props)
        end
    )
end

function v1:_onPositionStep(a2) -- Line: 315
    self._positionLastValue = a2
    local index = self._transitionProps.index
    local index_2 = index

    if self._prevTransitionProps then
        index_2 = self._prevTransitionProps.index
    end

    if self.props.onTransitionStep and index_2 ~= index then
        self.props.onTransitionStep(self._transitionProps, self._prevTransitionProps, (a2 - index_2) / (index - index_2))
    end
end

return v1