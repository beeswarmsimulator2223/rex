-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.HorizontalNav.ArrowNav
-- Decompile time: 8.19 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent.Core
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Otter = require(Parent_2.Otter)
local Button = (require(Core.ImageSet.ImageSetComponent)).Button
local withStyle = require(Core.Style.withStyle)
local NavigationDirection = require(script.Parent.NavigationDirection)
local u35 = {dampingRatio = 1, frequency = 3.5}
local v1 = Roact.PureComponent:extend("ArrowNav")
v1.validateProps = t.intersection(
    t.strictInterface({
        AnchorPoint = t.optional(t.Vector2),
        Position = t.optional(t.UDim2),
        Image = t.table,
        Visible = t.optional(t.union(t.boolean, t.table)),
        navDirection = t.optional(t.userdata),
        onPressHoldInputBegan = t.optional(t.callback),
        onPressHoldInputEnded = t.optional(t.callback),
        defaultUseProps = t.optional(
            t.strictInterface({
                scrollingFrameRef = t.table,
                buttonRefs = t.optional(t.table),
                buttonWidth = t.optional(t.number),
                numButtons = t.optional(t.number),
                padOutsideEdges = t.optional(t.boolean),
                buttonPadding = t.number,
                updateCanvasPosition = t.callback,
            })
        ),
    }),
    function(a1) -- Line: 63
        if a1.defaultUseProps then
            if a1.defaultUseProps.buttonRefs ~= nil then
                if a1.defaultUseProps.buttonWidth ~= nil then
                    return false, "Cannot set both buttonWidth and buttonRefs"
                end

                if a1.defaultUseProps.numButtons ~= nil then
                    return false, "Cannot set both numButtons and buttonRefs"
                end
            end

            if a1.defaultUseProps.buttonWidth ~= nil and a1.defaultUseProps.numButtons == nil then
                return false, "If setting buttonWidth must also set numButtons"
            end

            if a1.defaultUseProps.buttonWidth == nil and a1.defaultUseProps.numButtons ~= nil then
                return false, "If setting numButtons must also set buttonWidth"
            end

            if a1.defaultUseProps.buttonRefs == nil
                and a1.defaultUseProps.buttonWidth == nil
                and a1.defaultUseProps.numButtons == nil then
                return false, "Must set either buttonRefs or (buttonWidth and numButtons)"
            end
        end

        return true
    end
)
v1.defaultProps = {Visible = true, AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 0, 0, 0)}

function v1.init(a1) -- Line: 97
    a1.holdConn = nil
    a1.timeOfInputBegan = 0

    function a1.handleInputBegan(a1_2, a2) -- Line: 101; upvalues: a1 (val)
        local navDirection = a1.props.navDirection

        if a1.props.onPressHoldInputBegan then
            a1.props.onPressHoldInputBegan(a2, navDirection)
            return
        end

        a1:onPressHoldInputBegan(a2, navDirection)
    end

    function a1.handleInputEnded(a1_2, a2) -- Line: 110; upvalues: a1 (val)
        local navDirection = a1.props.navDirection

        if a1.props.onPressHoldInputEnded then
            a1.props.onPressHoldInputEnded(a2, navDirection)
            return
        end

        a1:onPressHoldInputEnded(a2, navDirection)
    end
end

function v1:getGoal(a2) -- Line: 120; upvalues: Otter (val), u35 (val)
    return Otter.spring(self:getScrollToLocation(a2), u35)
end

function v1.didMount(a1) -- Line: 124
    a1:setMotor(0)
end

function v1:setMotor(a2) -- Line: 128; upvalues: Otter (val); types: self: table, a2: number
    self.motor = Otter.createSingleMotor(a2)
    self.motor:onStep(function(a1) -- Line: 130; upvalues: self (val)
        self.props.defaultUseProps.updateCanvasPosition(Vector2.new(a1, 0))
    end)

    self.motor:onComplete(function(a1) -- Line: 133; upvalues: self (val)
        self.props.defaultUseProps.updateCanvasPosition(Vector2.new(a1, 0))
    end)
end

function v1.render(a1) -- Line: 138; upvalues: withStyle (val), Roact (val), Button (val)
    return withStyle(function(a1_2) -- Line: 139; upvalues: Roact (upval), Button (upval), a1 (val)
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local v1 = Button
        local v2 = {
            AnchorPoint = a1.props.AnchorPoint,
            Position = a1.props.Position,
            Image = a1.props.Image,
            Visible = a1.props.Visible,
            BackgroundTransparency = 1,
            ImageColor3 = Theme.IconEmphasis.Color,
            Size = UDim2.fromOffset(36, 36),
        }
        v2[Roact.Event.InputBegan] = a1.handleInputBegan
        v2[Roact.Event.InputEnded] = a1.handleInputEnded

        return createElement(v1, v2)
    end)
end

function v1.willUnmount(a1) -- Line: 155
    a1:disconnectHoldConn()

    if a1.motor then
        a1.motor:destroy()

        a1.motor = nil
    end
end

function v1:getNewCanvasPosition(a2) -- Line: 163; types: self: table, a2: number
    return self.props.defaultUseProps.scrollingFrameRef.current.CanvasPosition
        + Vector2.new(a2, 0)
end

function v1:disconnectHoldConn() -- Line: 168
    if self.holdConn == nil then
        return
    end

    self.holdConn:Disconnect()

    self.holdConn = nil
end

function v1:onPressHoldInputBegan(a2, a3) -- Line: 176; upvalues: RunService (val), NavigationDirection (val)
    if a2.UserInputState ~= Enum.UserInputState.Begin then
        return
    end

    self.timeOfInputBegan = tick()
    self:disconnectHoldConn()

    self.holdConn = RunService.RenderStepped:connect(function(a1)
        -- Line: 182
        -- upvalues: self (val), NavigationDirection (upval), a3 (val)
        local v1 = tick() - self.timeOfInputBegan
        self.props.defaultUseProps.updateCanvasPosition((self:getNewCanvasPosition((if a3 ~= NavigationDirection.IsLeft then 1 else -1) * 500 * a1 * v1 ^ 2)))
    end)
end

function v1:onPressHoldInputEnded(a2, a3) -- Line: 191; upvalues: Otter (val)
    if a2.UserInputState ~= Enum.UserInputState.End then
        return
    end

    local current = self.props.defaultUseProps.scrollingFrameRef.current

    if not (tick() - self.timeOfInputBegan <= 0.5) then
        self.motor:setGoal((Otter.instant(current.CanvasPosition.X)))
    else
        if self.motor then
            self.motor:destroy()
        end

        self:setMotor(current.CanvasPosition.X)
        self.motor:setGoal((self:getGoal(a3)))
    end

    self:disconnectHoldConn()
end

function v1:getScrollToLocation(a2) -- Line: 209; upvalues: NavigationDirection (val)
    local v1 = self:getButtonSizes()

    if a2 == NavigationDirection.IsLeft then
        return self:getScrollToLeftLocation(v1)
    end

    return self:getScrollToRightLocation(v1)
end

function v1:getButtonSizes() -- Line: 219
    local buttonRefs = self.props.defaultUseProps.buttonRefs
    local buttonWidth = self.props.defaultUseProps.buttonWidth
    local numButtons = self.props.defaultUseProps.numButtons

    if buttonWidth and numButtons then
        return table.create(numButtons, buttonWidth)
    end

    local v1 = {}

    for i, v in ipairs(buttonRefs) do
        table.insert(v1, v.current and v.current.AbsoluteSize.X or 0)
    end

    return v1
end

function v1:getScrollToLeftLocation(a2) -- Line: 236
    local current = self.props.defaultUseProps.scrollingFrameRef.current
    local buttonPadding = self.props.defaultUseProps.buttonPadding
    local v1 = current.CanvasPosition.X - current.AbsoluteSize.X * 0.4
    local v2 = 0

    for i, v in ipairs(a2) do
        if v1 <= v2 + v + buttonPadding then
            return v2
        end

        v2 = v2 + (v + buttonPadding)
    end

    return v2
end

function v1:getScrollToRightLocation(a2) -- Line: 253
    local current = self.props.defaultUseProps.scrollingFrameRef.current
    local buttonPadding = self.props.defaultUseProps.buttonPadding
    local padOutsideEdges = self.props.defaultUseProps.padOutsideEdges
    local v1 = current.CanvasPosition.X + current.AbsoluteSize.X * 0.4
    local v2 = -current.AbsoluteSize.X

    if padOutsideEdges then
        v2 = v2 + buttonPadding
    end

    for i, v in ipairs(a2) do
        if v1 < v2 then
            return v2
        end

        v2 = v2 + (v + buttonPadding)
    end

    return v2
end

return v1