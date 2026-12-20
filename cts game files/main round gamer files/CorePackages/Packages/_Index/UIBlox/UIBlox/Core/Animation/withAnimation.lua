-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Animation.withAnimation
-- Decompile time: 2.65 ms

local Parent = script.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local Otter = require(Parent.Otter)
local t = require(Parent.t)
local u18 = Roact.PureComponent:extend("AnimatedComponent")
u18.validateProps = t.strictInterface({values = t.table, render = t.callback, options = t.optional(t.table)})

function u18:update(a2) -- Line: 37; upvalues: Roact (val)
    local v1 = {}

    for k, v in pairs(a2) do
        if type(k) ~= "function" then
            v1[k] = v
        else
            k(v)
        end
    end

    for k2, i in pairs(self.state) do
        if not a2[k2] then
            v1[k2] = Roact.None
        end
    end

    if next(v1) ~= nil then
        self:setState(v1)
    end
end

function u18.init(a1) -- Line: 56; upvalues: Otter (val)
    a1:update(a1.props.values)

    a1.motor = Otter.createGroupMotor(a1.props.values)
    a1.motor:onStep(function(a1_2) -- Line: 59; upvalues: a1 (val)
        a1:update(a1_2)
    end)
end

function u18.didUpdate(a1, a2) -- Line: 64; upvalues: Otter (val)
    local v1
    local values = a1.props.values
    local options = a1.props.options
    local v2 = values ~= a2.values
    local v3 = options ~= a2.options

    if v2 then
        v1 = {}

        for k, v in pairs(values) do
            v1[k] = (Otter.spring(v, options))
        end

        a1.motor:setGoal(v1)
    elseif v3 then
        v1 = {}

        for k2, i in pairs(values) do
            v1[k2] = (Otter.spring(i, options))
        end

        a1.motor:setGoal(v1)
    end
end

function u18.render(a1) -- Line: 80
    return a1.props.render(a1.state)
end

function u18.willUnmount(a1) -- Line: 85
    if a1.motor then
        a1.motor:destroy()

        a1.motor = nil
    end
end

return function(a1, a2, a3) -- Line: 92; upvalues: Roact (val), u18 (val)
    return Roact.createElement(
        u18,
        {values = a1, options = a3, render = a2}
    )
end