-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.doesGamepadSupportKeyCodes
-- Decompile time: 0.90 ms

local UserInputService = game:GetService("UserInputService")
return function(a1, a2) -- Line: 3; upvalues: UserInputService (val); types: a1: table
    for i, j in a1 do
        if not UserInputService:GamepadSupports(a2, j) then
            return false
        end
    end

    return true
end