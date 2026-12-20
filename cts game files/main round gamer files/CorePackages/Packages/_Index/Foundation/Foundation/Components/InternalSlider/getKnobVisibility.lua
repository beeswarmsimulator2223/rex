-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.getKnobVisibility
-- Decompile time: 0.98 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ControlState = require(Foundation.Enums.ControlState)
local Visibility = require(Foundation.Enums.Visibility)

return function(a1) -- Line: 17; upvalues: Visibility (val), ControlState (val); types: a1: table
    if a1.isDisabled then
        return false
    end

    if a1.knobVisibility == Visibility.None then
        return a1.isSelected
    end

    if a1.knobVisibility == Visibility.Always then
        return true
    end

    local isDragging = a1.isDragging

    if not isDragging then
        isDragging = a1.isSelected

        if not isDragging then
            isDragging = true

            if a1.controlState ~= ControlState.Hover then
                isDragging = a1.controlState == ControlState.Pressed
            end
        end
    end

    return isDragging
end