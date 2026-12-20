-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.SpringAnimatedItem
-- Decompile time: 4.37 ms

local Parent = script.Parent.Parent.Parent
local Otter = require(Parent.Otter)
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local intersection = t.intersection
local strictInterface = t.strictInterface
local v1 = {
    animatedValues = t.table,
    mapValuesToProps = t.callback,
    springOptions = t.optional(t.table),
    onComplete = t.optional(t.callback),
    regularProps = t.table,
}
v1[Roact.Children] = (t.optional(t.table))
local u34 = intersection(
    strictInterface(v1),
    function(a1) -- Line: 53; upvalues: Roact (val)
        if a1[Roact.Children] ~= nil and a1.regularProps[Roact.Children] ~= nil then
            return false,
                "Children must be specified in one place, but the [Roact.Children] key was found in both props and props.regularProps on SpringAnimatedItem."
        end

        return true
    end
)
local v2 = {
    wrap = function(a1) -- Line: 66; upvalues: Roact (val), Otter (val), u34 (val), Cryo (val)
        local v1 = Roact.PureComponent:extend((string.format("SpringAnimatedItem(%s)", (tostring(a1)))))
        v1.defaultProps = {regularProps = {}}

        function v1.init(a1) -- Line: 73; upvalues: Roact (upval)
            local v1 = a1.props.regularProps[Roact.Ref] or Roact.createRef()
            a1.ref = v1

            function a1.applyAnimatedValues(a1_2) -- Line: 76; upvalues: a1 (val)
                local current = a1.ref.current

                if current == nil then
                    return
                end

                for k, v in pairs((a1.props.mapValuesToProps(a1_2))) do
                    current[k] = v
                end
            end

            function a1.onComplete() -- Line: 90; upvalues: a1 (val)
                if a1.props.onComplete then
                    a1.props.onComplete()
                end
            end

            a1.motor = nil
        end

        function v1.didMount(a1) -- Line: 99; upvalues: Otter (upval)
            local animatedValues = a1.props.animatedValues
            a1.applyAnimatedValues(animatedValues)

            a1.motor = Otter.createGroupMotor(animatedValues)
            a1.motor:onStep(function(a1_2) -- Line: 107; upvalues: a1 (val)
                a1.applyAnimatedValues(a1_2)
            end)

            a1.motor:onComplete(a1.onComplete)
            a1.motor:start()
        end

        function v1.willUpdate(a1, a2) -- Line: 114; upvalues: Roact (upval)
            if a1.props.regularProps[Roact.Ref] ~= a2.regularProps[Roact.Ref]
                and a2.regularProps[Roact.Ref] ~= nil then
                a1.ref = a2.regularProps[Roact.Ref]
            end
        end

        function v1.render(a1_2) -- Line: 123; upvalues: u34 (upval), Cryo (upval), Roact (upval), a1 (val)
            assert((u34(a1_2.props)))

            local regularProps = a1_2.props.regularProps
            local join = Cryo.Dictionary.join
            local v1 = {}
            v1[Roact.Ref] = a1_2.ref
            v1[Roact.Children] = a1_2.props[Roact.Children]

            return Roact.createElement(a1, (join(regularProps, v1)))
        end

        function v1.didUpdate(a1, a2) -- Line: 135; upvalues: Otter (upval)
            if a1.props.animatedValues ~= a2.animatedValues then
                local v1 = {}
                local v2 = false

                for k, v in pairs(a1.props.animatedValues) do
                    v1[k] = (Otter.spring(v, a1.props.springOptions))

                    if v ~= a2.animatedValues[k] then
                        v2 = true
                    end
                end

                if v2 then
                    a1.motor:setGoal(v1)
                end
            end
        end

        function v1.willUnmount(a1) -- Line: 153
            if a1.motor then
                a1.motor:destroy()

                a1.motor = nil
            end
        end

        return v1
    end,
}
v2.AnimatedFrame = v2.wrap("Frame")
v2.AnimatedScrollingFrame = v2.wrap("ScrollingFrame")
v2.AnimatedImageLabel = v2.wrap("ImageLabel")
v2.AnimatedTextButton = v2.wrap("TextButton")
v2.AnimatedUIScale = v2.wrap("UIScale")

return v2