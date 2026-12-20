-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.Controllable
-- Decompile time: 6.61 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local ControlState = require(Parent_3.Enum.ControlState)
local StateTable = require(Parent.StateTable.StateTable)
local v1 = Roact.PureComponent:extend("Controllable")

function v1.init(a1) -- Line: 23; upvalues: ControlState (val), StateTable (val)
    a1.isMounted = false
    local Initialize = ControlState.Initialize
    a1.state = {currentState = Initialize}
    local v1 = string.format("Controllable(%s)", (tostring(a1)))

    function a1.setDisabled(a1_2) -- Line: 31; upvalues: a1 (val)
        if a1_2 then
            a1.stateTable.events.Disable()
            return
        end

        a1.stateTable.events.Enable()
    end

    local new = StateTable.new
    local v2 = {}
    v2[ControlState.Initialize] = {
        Enable = {nextState = ControlState.Default},
        Disable = {nextState = ControlState.Disabled},
    }
    v2[ControlState.Default] = {
        OnPressed = {nextState = ControlState.Pressed},
        StartHover = {nextState = ControlState.Hover},
        OnSelectionGained = {nextState = ControlState.Selected},
        Disable = {nextState = ControlState.Disabled},
    }
    v2[ControlState.Hover] = {
        OnSelectionGained = {nextState = ControlState.Selected},
        OnPressed = {nextState = ControlState.Pressed},
        EndHover = {nextState = ControlState.Default},
        Disable = {nextState = ControlState.Disabled},
    }
    v2[ControlState.Pressed] = {
        OnSelectionGained = {nextState = ControlState.SelectedPressed},
        OnReleased = {nextState = ControlState.Default},
        OnReleasedHover = {nextState = ControlState.Hover},
        Disable = {nextState = ControlState.Disabled},
    }
    v2[ControlState.Selected] = {
        OnSelectionLost = {nextState = ControlState.Default},
        OnPressed = {nextState = ControlState.SelectedPressed},
        Disable = {nextState = ControlState.Disabled},
    }
    v2[ControlState.SelectedPressed] = {
        OnSelectionLost = {nextState = ControlState.Default},
        OnReleased = {nextState = ControlState.Selected},
        Disable = {nextState = ControlState.Disabled},
    }
    v2[ControlState.Disabled] = {Enable = {nextState = ControlState.Default}}
    a1.stateTable = new(
        v1,
        Initialize,
        {},
        v2
    )

    a1.stateTable:onStateChange(function(a1_2, a2) -- Line: 77; upvalues: a1 (val)
        a1:setState({currentState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end)
end

v1.validateProps = t.strictInterface({
    controlComponent = t.strictInterface({
        component = t.union(t.callback, t.string, t.table),
        props = t.optional(t.table),
        children = t.optional(t.table),
    }),
    onStateChanged = t.callback,
    isDisabled = t.optional(t.boolean),
    userInteractionEnabled = t.optional(t.boolean),
})
v1.defaultProps = {userInteractionEnabled = true, isDisabled = false}

function v1.render(a1) -- Line: 115; upvalues: ControlState (val), Cryo (val), Roact (val)
    local controlComponent = a1.props.controlComponent
    local userInteractionEnabled = a1.props.userInteractionEnabled

    if a1.state.currentState == ControlState.Initialize then
        return nil
    end

    local props = controlComponent.props and controlComponent.props.Selectable

    if props == nil then
        props = true
    end

    local join = Cryo.Dictionary.join
    local props_2 = a1.props
    local props_3 = controlComponent.props or {}
    local v1 = {Selectable = props, Active = not a1.props.isDisabled}

    v1[Roact.Event.MouseEnter] = function(...)
        -- Line: 131
        -- upvalues: userInteractionEnabled (val), a1 (val), controlComponent (val), Roact (upval)
        if not userInteractionEnabled then
            return nil
        end

        a1.stateTable.events.StartHover()

        if controlComponent.props[Roact.Event.MouseEnter] ~= nil then
            return controlComponent.props[Roact.Event.MouseEnter](...)
        end

        return nil
    end

    v1[Roact.Event.MouseLeave] = function(...)
        -- Line: 141
        -- upvalues: userInteractionEnabled (val), a1 (val), controlComponent (val), Roact (upval)
        if not userInteractionEnabled then
            return nil
        end

        a1.stateTable.events.EndHover()

        if controlComponent.props[Roact.Event.MouseLeave] ~= nil then
            return controlComponent.props[Roact.Event.MouseLeave](...)
        end

        return nil
    end

    v1[Roact.Event.InputBegan] = function(...)
        -- Line: 151
        -- upvalues: userInteractionEnabled (val), a1 (val), controlComponent (val), Roact (upval)
        if not userInteractionEnabled then
            return nil
        end

        local v1 = select(2, ...)

        if v1.UserInputType == Enum.UserInputType.MouseButton1
            or v1.UserInputType == Enum.UserInputType.Touch
            or v1.KeyCode == Enum.KeyCode.ButtonA then
            a1.stateTable.events.OnPressed()
        end

        if controlComponent.props[Roact.Event.InputBegan] ~= nil then
            return controlComponent.props[Roact.Event.InputBegan](...)
        end

        return nil
    end

    v1[Roact.Event.InputEnded] = function(...)
        -- Line: 168
        -- upvalues: userInteractionEnabled (val), a1 (val), controlComponent (val), Roact (upval)
        if not userInteractionEnabled then
            return nil
        end

        local v1 = select(2, ...)

        if v1.UserInputType == Enum.UserInputType.MouseButton1 then
            a1.stateTable.events.OnReleasedHover()
        elseif v1.UserInputType == Enum.UserInputType.Touch
            or v1.KeyCode == Enum.KeyCode.ButtonA
            or v1.UserInputType == Enum.UserInputType.MouseMovement then
            a1.stateTable.events.OnReleased()
        end

        if controlComponent.props[Roact.Event.InputEnded] ~= nil then
            return controlComponent.props[Roact.Event.InputEnded](...)
        end

        return nil
    end

    v1[Roact.Event.SelectionGained] = function(...)
        -- Line: 187
        -- upvalues: userInteractionEnabled (val), a1 (val), controlComponent (val), Roact (upval)
        if not userInteractionEnabled then
            return nil
        end

        a1.stateTable.events.OnSelectionGained()

        if controlComponent.props[Roact.Event.SelectionGained] ~= nil then
            return controlComponent.props[Roact.Event.SelectionGained](...)
        end

        return nil
    end

    v1[Roact.Event.SelectionLost] = function(...)
        -- Line: 197
        -- upvalues: userInteractionEnabled (val), a1 (val), controlComponent (val), Roact (upval)
        if not userInteractionEnabled then
            return nil
        end

        a1.stateTable.events.OnSelectionLost()

        if controlComponent.props[Roact.Event.SelectionLost] ~= nil then
            return controlComponent.props[Roact.Event.SelectionLost](...)
        end

        return nil
    end

    v1[Roact.Event.Activated] = function(...)
        -- Line: 207
        -- upvalues: userInteractionEnabled (val), controlComponent (val), Roact (upval), a1 (val), ControlState (upval)
        if not userInteractionEnabled then
            return nil
        end

        if controlComponent.props[Roact.Event.Activated]
            and a1.state.currentState ~= ControlState.Disabled
            and a1.isMounted then
            return controlComponent.props[Roact.Event.Activated](...)
        end

        return nil
    end

    v1[Roact.Ref] = controlComponent.props.forwardedRef
    v1.forwardedRef = Cryo.None
    v1.userInteractionEnabled = Cryo.None
    v1.isDisabled = Cryo.None
    v1.onStateChanged = Cryo.None
    v1[Roact.Children] = Cryo.None
    v1.controlComponent = Cryo.None

    return Roact.createElement(controlComponent.component, join(props_2, props_3, v1), controlComponent.children)
end

function v1.didMount(a1) -- Line: 233
    a1.isMounted = true
    a1.setDisabled(a1.props.isDisabled)
end

function v1.didUpdate(a1, a2) -- Line: 238
    if a1.props.isDisabled ~= a2.isDisabled then
        a1.setDisabled(a1.props.isDisabled)
    end
end

function v1.willUnmount(a1) -- Line: 244
    a1.isMounted = false
end

return v1