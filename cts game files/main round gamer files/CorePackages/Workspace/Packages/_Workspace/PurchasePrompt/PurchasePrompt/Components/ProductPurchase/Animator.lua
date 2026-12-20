-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.ProductPurchase.Animator
-- Decompile time: 6.75 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local Roact = PurchasePromptDeps.Roact
local Otter = PurchasePromptDeps.Otter
local t = PurchasePromptDeps.t
local v1 = Roact.Component:extend(script.Name)
local u18 = {dampingRatio = 1, frequency = 1.6}
v1.validateProps = t.interface({
    shouldShow = t.boolean,
    skipAnimation = t.optional(t.boolean),
    onShown = t.optional(t.callback),
    onHidden = t.optional(t.callback),
})

function v1.init(a1) -- Line: 24; upvalues: Roact (val), Otter (val), u18 (val)
    local v1, v2 = Roact.createBinding(1)
    a1.motor = Otter.createSingleMotor(1)

    a1.motor:start()
    a1.motor:onStep(v2)

    a1.animationProgress = v1
    a1.setProgress = v2

    function a1.onComplete() -- Line: 34; upvalues: a1 (val)
        if not a1.props.shouldShow then
            if a1.props.onHidden then
                a1.props.onHidden()
            end

            return
        end

        if not a1.props.onShown then
            return
        end

        a1.props.onShown()
    end

    a1.motor:onComplete(a1.onComplete)

    local v3 = if not a1.props.shouldShow then 1 else 0

    if not a1.props.skipAnimation then
        a1.motor:setGoal((Otter.spring(v3, u18)))
        return
    end

    a1.motor:stop()
    v2(v3)

    task.defer(function() -- Line: 52; upvalues: a1 (val)
        a1.onComplete()
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 60; upvalues: Otter (val), u18 (val)
    if a2.shouldShow == a1.props.shouldShow
        and a2.skipAnimation == a1.props.skipAnimation then
        return
    end

    local v1 = if not a1.props.shouldShow then 1 else 0

    if not a1.props.skipAnimation then
        a1.motor:setGoal((Otter.spring(v1, u18)))
        return
    end

    a1.motor:stop()
    a1.setProgress(v1)

    task.defer(function() -- Line: 67; upvalues: a1 (val)
        a1.onComplete()
    end)
end

function v1.render(a1) -- Line: 76; upvalues: Roact (val)
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Position = a1.animationProgress:map(function(a1) -- Line: 81
                return UDim2.new(0, 0, -1 * a1, 0)
            end),
        },
        a1.props[Roact.Children]
    )
end

return v1