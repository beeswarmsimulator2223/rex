-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.ViewportGamepadSubscriptions
-- Decompile time: 1.25 ms

local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

return {
    isGamepadEnabled = function() -- Line: 13; upvalues: UserInputService (val)
        return UserInputService.GamepadEnabled
    end,
    connectGamepadEnabledChanged = function(a1) -- Line: 17; upvalues: UserInputService (val); types: a1: function
        return (UserInputService:GetPropertyChangedSignal("GamepadEnabled")):Connect(function()
            -- Line: 20
            -- upvalues: a1 (val), UserInputService (upval)
            a1(UserInputService.GamepadEnabled)
        end)
    end,
    bindCoreAction = function(a1, a2, a3)
        -- Line: 25
        -- upvalues: ContextActionService (val)
        -- types: a1: string, a2: function, a3: table
        ContextActionService:BindCoreAction(a1, a2, false, (table.unpack(a3)))
    end,
    unbindCoreAction = function(a1) -- Line: 33; upvalues: ContextActionService (val); types: a1: string
        ContextActionService:UnbindCoreAction(a1)
    end,
    connectRenderStepped = function(a1) -- Line: 37; upvalues: RunService (val); types: a1: function
        return RunService.RenderStepped:Connect(a1)
    end,
}