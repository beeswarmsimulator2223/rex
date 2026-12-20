-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Control.useGuiControlState
-- Decompile time: 4.58 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ControlState = require(Foundation.Enums.ControlState)

require(Foundation.Enums.ControlStateEvent)

local React = require(Parent.React)
require(Foundation.Components.Types)

local u21 = {}
u21[Enum.GuiState.Idle] = ControlState.Default
u21[Enum.GuiState.Hover] = ControlState.Hover
u21[Enum.GuiState.Press] = ControlState.Pressed
u21[Enum.GuiState.NonInteractable] = ControlState.Disabled

local function assignRef(a1, a2) -- Line: 27; types: a2: userdata?
    if typeof(a1) == "function" then
        a1(a2)
        return
    end

    if a1 ~= nil then
        a1.current = a2
    end
end

local function setControlState(a1, a2) -- Line: 35; upvalues: ControlState (val); types: a1: table
    if a1.isSelected then
        if a2 == ControlState.Default or a2 == ControlState.Hover then
            a2 = ControlState.Selected
        elseif a2 == ControlState.Pressed then
            a2 = ControlState.SelectedPressed
        end
    end

    if a1.controlState == a2 then
        return
    end

    a1.controlState = a2

    if a1.onStateChanged ~= nil then
        a1.onStateChanged(a2)
    end
end

return function(a1, a2) -- Line: 55; upvalues: React (val), ControlState (val), u21 (val)
    local u5 = React.useRef(nil)

    if u5.current == nil then
        u5.current = {isSelected = false, controlState = ControlState.Initialize, onStateChanged = a2}
    end

    u5.current.onStateChanged = a2

    return React.useCallback(
        function(a1_2)
            -- Line: 72
            -- upvalues: u5 (val), a1 (val), u21 (upval), ControlState (upval)
            -- types: a1_2: userdata?
            local current = u5.current

            if typeof(a1) == "function" then
                a1(a1_2)
            elseif a1 ~= nil then
                a1.current = a1_2
            end

            local connections = current.connections

            if connections ~= nil then
                for i, j in connections do
                    j:Disconnect()
                end

                current.connections = nil
            end

            if a1_2 == nil then
                return
            end

            local SelectedPressed = u21[a1_2.GuiState]

            if current.isSelected then
                if SelectedPressed == ControlState.Default or SelectedPressed == ControlState.Hover then
                    SelectedPressed = ControlState.Selected
                elseif SelectedPressed == ControlState.Pressed then
                    SelectedPressed = ControlState.SelectedPressed
                end
            end

            if current.controlState ~= SelectedPressed then
                current.controlState = SelectedPressed

                if current.onStateChanged ~= nil then
                    current.onStateChanged(SelectedPressed)
                end
            end

            current.connections = {
                (a1_2:GetPropertyChangedSignal("GuiState")):Connect(function()
                    -- Line: 92
                    -- upvalues: current (val), u21 (upval), a1_2 (val), ControlState (upval)
                    local v1 = current
                    local SelectedPressed = u21[a1_2.GuiState]

                    if v1.isSelected then
                        if SelectedPressed == ControlState.Default
                            or SelectedPressed == ControlState.Hover then
                            SelectedPressed = ControlState.Selected
                        elseif SelectedPressed == ControlState.Pressed then
                            SelectedPressed = ControlState.SelectedPressed
                        end
                    end

                    if v1.controlState == SelectedPressed then
                        return
                    end

                    v1.controlState = SelectedPressed

                    if v1.onStateChanged ~= nil then
                        v1.onStateChanged(SelectedPressed)
                    end
                end),
                a1_2.SelectionGained:Connect(function() -- Line: 96; upvalues: current (val), ControlState (upval)
                    current.isSelected = true
                    local v1 = current
                    local controlState = current.controlState

                    if v1.isSelected then
                        if controlState == ControlState.Default
                            or controlState == ControlState.Hover then
                            controlState = ControlState.Selected
                        elseif controlState == ControlState.Pressed then
                            controlState = ControlState.SelectedPressed
                        end
                    end

                    if v1.controlState == controlState then
                        return
                    end

                    v1.controlState = controlState

                    if v1.onStateChanged ~= nil then
                        v1.onStateChanged(controlState)
                    end
                end),
                (a1_2.SelectionLost:Connect(function() -- Line: 100; upvalues: current (val), ControlState (upval)
                    current.isSelected = false
                    local v1 = current
                    local controlState = current.controlState

                    if v1.isSelected then
                        if controlState == ControlState.Default
                            or controlState == ControlState.Hover then
                            controlState = ControlState.Selected
                        elseif controlState == ControlState.Pressed then
                            controlState = ControlState.SelectedPressed
                        end
                    end

                    if v1.controlState == controlState then
                        return
                    end

                    v1.controlState = controlState

                    if v1.onStateChanged ~= nil then
                        v1.onStateChanged(controlState)
                    end
                end)),
            }
        end,
        {a1}
    )
end