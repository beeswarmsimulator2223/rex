-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationMobile.DropDownButtonAnimator
-- Decompile time: 9.86 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local Otter = require(CorePackages.Packages.Otter)
local useLayoutValues = require(CorePackages.Workspace.Packages.PlayerList).Common.useLayoutValues
local Connection = script.Parent.Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local DropDownButton = require(script.Parent.DropDownButton)
local u41 = {dampingRatio = 1, frequency = 4}
local u42 = {dampingRatio = 1, frequency = 4}
local u47 = Roact.PureComponent:extend("DropDownAnimator")
u47.validateProps = t.strictInterface({
    text = t.string,
    icon = t.union(t.string, t.table),
    lastButton = t.boolean,
    layoutOrder = t.integer,
    onActivated = t.callback,
    forceShowOptions = t.boolean,
    selectedPlayer = t.optional(t.instanceIsA("Player")),
    onDecline = t.optional(t.callback),
    onDismiss = t.optional(t.callback),
    contentVisible = t.boolean,
    layoutValues = t.optional(t.table),
    onAnimationComplete = t.optional(t.callback),
    forwardRef = t.optional(t.callback),
})

function u47.init(a1) -- Line: 46; upvalues: Roact (val), Otter (val), u41 (val)
    a1.state = {overlayPercentage = 0}
    local v1, v2 = Roact.createBinding(UDim2.new(0, 0, 0, 0))
    a1.currentButtonPosition = v1
    a1.updateCurrentButtonPosition = v2
    v1, v2 = Roact.createBinding(UDim2.new(0, 0, 0, 0))
    a1.lastButtonPosition = v1
    a1.updateLastButtonPosition = v2
    a1.positionMotor = Otter.createSingleMotor(0)

    a1.positionMotor:onStep(function(a1_2) -- Line: 58; upvalues: a1 (val)
        a1.updateCurrentButtonPosition(UDim2.new(a1_2, 0, 0, 0))

        if a1.animatingRight then
            a1.updateLastButtonPosition(UDim2.new(a1_2 + 1, 0, 0, 0))
            return
        end

        a1.updateLastButtonPosition(UDim2.new(a1_2 - 1, 0, 0, 0))
    end)

    a1.positionMotor:onComplete(function(a1_2) -- Line: 66; upvalues: a1 (val), Roact (upval)
        if a1_2 == 0 then
            a1:setState({
                lastButtonProps = Roact.None,
                onDeclineCalled = Roact.None,
                onActivatedCalled = Roact.None,
            })
        end
    end)

    a1.overlayMotor = Otter.createSingleMotor(0)
    a1.overlayMotor:onStep(function(a1_2) -- Line: 77; upvalues: a1 (val)
        a1:setState({overlayPercentage = a1_2})
    end)

    a1.overlayMotor:onComplete(function(a1_2) -- Line: 82; upvalues: a1 (val), Otter (upval), u41 (upval)
        if a1_2 == 1 then
            local v1 = u41
            a1.positionMotor:setGoal((Otter.spring(0, v1)))
        end
    end)
end

function u47:getButtonProps(a2, a3) -- Line: 89
    local v1 = {
        text = a2.text,
        icon = a2.icon,
        lastButton = a2.lastButton,
        forceShowOptions = a2.forceShowOptions,
        onDismiss = a2.onDismiss,
    }

    if self.state.lastButtonProps ~= nil then
        if not a3 then
            return v1
        end

        v1.animatingAccept = self.state.onActivatedCalled
        v1.animatingDecline = self.state.onDeclineCalled
        v1.animatingPercentage = self.state.overlayPercentage

        return v1
    end

    if not a2.onActivated then
        if a2.onActivated then
            v1.onActivated = a2.onActivated
        end
    elseif a2.onDecline or self.props.forceShowOptions then
        function v1.onActivated() -- Line: 106; upvalues: self (val), a2 (val)
            self:setState({onActivatedCalled = true, onDeclineCalled = false})
            a2.onActivated()
        end
    elseif a2.onActivated then
        v1.onActivated = a2.onActivated
    end

    if a2.onDecline then
        function v1.onDecline() -- Line: 117; upvalues: self (val), a2 (val)
            self:setState({onActivatedCalled = false, onDeclineCalled = true})
            a2.onDecline()
        end
    end

    return v1
end

function u47.render(a1) -- Line: 130; upvalues: WithLayoutValues (val), Roact (val), DropDownButton (val)
    return WithLayoutValues(function(a1_2) -- Line: 131; upvalues: a1 (val), Roact (upval), DropDownButton (upval)
        local layoutValues = a1.props.layoutValues
        local v1 = {
            CurrentButtonContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = a1.currentButtonPosition,
                },
                {
                    DropDownButton = Roact.createElement(DropDownButton, a1:getButtonProps(a1.props)),
                }
            ),
        }

        if a1.state.lastButtonProps then
            v1.LastButtonContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = a1.lastButtonPosition,
                },
                {
                    DropDownButton = Roact.createElement(DropDownButton, a1:getButtonProps(a1.state.lastButtonProps, true)),
                }
            )
        end

        local createElement_5 = Roact.createElement
        local v2 = {
            Visible = a1.props.contentVisible,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, layoutValues.DropDownButtonSizeY),
            BackgroundTransparency = 1,
            LayoutOrder = a1.props.layoutOrder,
        }
        v2[Roact.Ref] = a1.props.forwardRef

        return createElement_5("Frame", v2, v1)
    end)
end

function u47.didUpdate(a1, a2, a3) -- Line: 167; upvalues: Otter (val), u42 (val), Roact (val)
    local v1 = a1.props.text ~= a2.text
    local forceShowOptions = true

    if a2.onDecline == nil then
        forceShowOptions = a1.props.forceShowOptions
    end

    local onDeclineCalled = a1.state.onDeclineCalled or a1.state.onActivatedCalled
    local v2 = false

    if a1.state.lastButtonProps == nil then
        v2 = a3.lastButtonProps ~= nil
    end

    if v1 and forceShowOptions and onDeclineCalled then
        if not a1.state.onActivatedCalled or a1.props.forceShowOptions then
            a1.animatingRight = false
            a1.positionMotor:setGoal((Otter.instant(1)))
        else
            a1.animatingRight = true
            a1.positionMotor:setGoal((Otter.instant(-1)))
        end

        a1.overlayMotor:setGoal((Otter.instant(0)))
        a1.positionMotor:step(0)
        a1.overlayMotor:step(0)
        a1:setState({lastButtonProps = a2})
        a1.overlayMotor:setGoal((Otter.spring(1, u42)))
    end

    if v2 and a1.props.onAnimationComplete then
        a1.props.onAnimationComplete()
    end

    if a1.props.selectedPlayer ~= a2.selectedPlayer then
        a1.positionMotor:setGoal((Otter.instant(0)))
        a1.overlayMotor:setGoal((Otter.instant(0)))
        a1.positionMotor:step(0)
        a1.overlayMotor:step(0)
        a1:setState({lastButtonProps = Roact.None})
    end
end

function u47.willUnmount(a1) -- Line: 209
    a1.positionMotor:destroy()

    a1.positionMotor = nil
    a1.overlayMotor:destroy()

    a1.overlayMotor = nil
end

return function(a1) -- Line: 216; upvalues: useLayoutValues (val), Roact (val), u47 (val), Cryo (val)
    return Roact.createElement(
        u47,
        Cryo.Dictionary.join(
            a1,
            {layoutValues = useLayoutValues()}
        )
    )
end