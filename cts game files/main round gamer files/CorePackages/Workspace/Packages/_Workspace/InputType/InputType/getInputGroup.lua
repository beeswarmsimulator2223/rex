-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputType.InputType.getInputGroup
-- Decompile time: 1.19 ms

local Parent_2 = script.Parent.Parent
local InputTypeConstants = require(script.Parent.InputTypeConstants)
local InputTypeMap = require(script.Parent.InputTypeMap)
local getFFlagDebugLuaAppAlwaysUseGamepad = require(Parent_2.SharedFlags).getFFlagDebugLuaAppAlwaysUseGamepad

return function(a1)
    -- Line: 11
    -- upvalues: getFFlagDebugLuaAppAlwaysUseGamepad (val), InputTypeConstants (val), InputTypeMap (val)
    if getFFlagDebugLuaAppAlwaysUseGamepad() then
        return InputTypeConstants.Gamepad
    end

    return InputTypeMap[a1] or InputTypeConstants.None
end