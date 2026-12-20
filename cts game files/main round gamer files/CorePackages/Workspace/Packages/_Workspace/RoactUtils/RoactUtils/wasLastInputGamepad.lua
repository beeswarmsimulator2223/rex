-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.wasLastInputGamepad
-- Decompile time: 0.85 ms

local UserInputService = game:GetService("UserInputService")
local isGamepadInput = require(script.Parent.isGamepadInput)

return function() -- Line: 5; upvalues: UserInputService (val), isGamepadInput (val)
    return isGamepadInput((UserInputService:GetLastInputType()))
end