-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Utility.VirtualKeyboardMonitor
-- Decompile time: 0.81 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {_initialized = false, _isKeyboardJustOff = false}

function u5:getInstance() -- Line: 8
    if not self._initialized then
        self:initialize()

        self._initialized = true
    end

    return self
end

function u5:initialize() -- Line: 16; upvalues: UserInputService (val)
    self._isKeyboardJustOff = false
    ;(UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
        -- Line: 18
        -- upvalues: UserInputService (upval), self (val)
        if not UserInputService.OnScreenKeyboardVisible then
            self._isKeyboardJustOff = true
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 23; upvalues: self (val)
        if self._isKeyboardJustOff then
            self._isKeyboardJustOff = false
        end
    end)
end

function u5.isKeyboardJustOff(a1) -- Line: 35
    return a1._isKeyboardJustOff
end

return {
    getInstance = function() -- Line: 40; upvalues: u5 (val)
        return u5:getInstance()
    end,
}