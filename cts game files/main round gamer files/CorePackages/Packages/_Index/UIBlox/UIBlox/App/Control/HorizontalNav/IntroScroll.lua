-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.HorizontalNav.IntroScroll
-- Decompile time: 1.77 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Otter = require(Parent.Otter)
local u15 = {dampingRatio = 1, frequency = 3.5}
local v1 = Roact.PureComponent:extend("IntroScroll")
v1.validateProps = t.strictInterface({
    childWidgetIndex = t.number,
    scrollingFrameRef = t.table,
    updateCanvasPosition = t.callback,
})

function v1.init(a1) -- Line: 25; upvalues: Otter (val)
    a1.motor = Otter.createSingleMotor(0)
    a1.motor:onStep(function(a1_2) -- Line: 27; upvalues: a1 (val)
        a1.props.updateCanvasPosition(Vector2.new(a1_2, 0))
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 32; upvalues: Otter (val)
    if a1.props.childWidgetIndex and a1.props.childWidgetIndex ~= a2.childWidgetIndex then
        local current = a1.props.scrollingFrameRef.current
        a1.motor:setGoal((Otter.instant((math.clamp(current.AbsoluteCanvasSize.X - current.AbsoluteSize.X, 0, current.AbsoluteSize.X * 0.25)))))
        a1.motor:step(0)
        a1.motor:setGoal((a1:getGoal()))
    end
end

function v1.getGoal(a1, a2) -- Line: 48; upvalues: Otter (val), u15 (val)
    return Otter.spring(0, u15)
end

function v1.render(a1) -- Line: 52
    return nil
end

function v1.willUnmount(a1) -- Line: 56
    if a1.motor then
        a1.motor:destroy()

        a1.motor = nil
    end
end

return v1