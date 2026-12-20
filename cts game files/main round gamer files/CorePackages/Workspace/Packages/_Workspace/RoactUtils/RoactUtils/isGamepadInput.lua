-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.isGamepadInput
-- Decompile time: 2.31 ms

local Parent = script.Parent.Parent
local InputTypeConstants = require(Parent.InputType).InputTypeConstants
local getInputGroup = require(Parent.InputType).getInputGroup

return function(a1) -- Line: 5; upvalues: getInputGroup (val), InputTypeConstants (val)
    return (getInputGroup(a1)) == InputTypeConstants.Gamepad
end