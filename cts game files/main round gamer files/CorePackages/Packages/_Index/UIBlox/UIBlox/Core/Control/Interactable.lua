-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.Interactable
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local Foundation = require(Parent_3.Foundation)
local ControlState = require(Parent.Control.Enum.ControlState)

require(Parent.Control.Hooks.useGuiControlState)

local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local u26 = {affordance = Foundation.Enums.StateLayerAffordance.None}

return (React.forwardRef(function(a1, a2)
    -- Line: 49
    -- upvalues: ImageSetComponent (val), u26 (val), React (val), ControlState (val), Foundation (val)
    -- types: a1: table
    local v1 = table.clone(a1)
    local isDisabled = v1.isDisabled or v1.userInteractionEnabled == false
    v1.isDisabled = isDisabled
    v1.userInteractionEnabled = nil
    v1.ref = a2
    local component = v1.component or ImageSetComponent.Button
    v1.component = component
    v1.stateLayer = u26
    local u23 = React.useRef(ControlState.Initialize)

    if a1.onStateChanged then
        function v1.onStateChanged(a1_2) -- Line: 59; upvalues: ControlState (upval), a1 (val), u23 (val)
            local v1 = ControlState[a1_2]
            a1.onStateChanged(u23.current, v1)

            u23.current = v1
        end
    end

    return React.createElement(Foundation.UNSTABLE.Interactable, v1)
end))