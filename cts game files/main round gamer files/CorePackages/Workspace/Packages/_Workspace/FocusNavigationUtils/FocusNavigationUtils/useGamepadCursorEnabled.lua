-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useGamepadCursorEnabled
-- Decompile time: 0.65 ms

local GamepadService = game:GetService("GamepadService")
local Parent_2 = script.Parent.Parent
local useProperty = require(Parent_2.GuiObjectUtils).useProperty

return function() -- Line: 9; upvalues: useProperty (val), GamepadService (val)
    return (useProperty(GamepadService, "GamepadCursorEnabled"))
end