-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.VirtualKeyboardMonitor
-- Decompile time: 1.04 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {}

function u5:getInstance() -- Line: 6
    if not self._initialized then
        self:initialize()

        self._initialized = true
    end

    return self
end

function u5:initialize() -- Line: 14; upvalues: UserInputService (val)
    self._isKeyboardJustOff = false
    ;(UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
        -- Line: 16
        -- upvalues: UserInputService (upval), self (val)
        if not UserInputService.OnScreenKeyboardVisible then
            self._isKeyboardJustOff = true
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 21; upvalues: self (val)
        if self._isKeyboardJustOff then
            self._isKeyboardJustOff = false
        end
    end)
end

function u5.isKeyboardJustOff(a1) -- Line: 32
    return a1._isKeyboardJustOff
end

return {
    getInstance = function() -- Line: 37; upvalues: u5 (val)
        return u5:getInstance()
    end,
}