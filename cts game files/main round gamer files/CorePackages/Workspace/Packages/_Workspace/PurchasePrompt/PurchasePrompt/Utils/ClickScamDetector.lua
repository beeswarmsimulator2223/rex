-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.ClickScamDetector
-- Decompile time: 7.41 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local Cryo = (require(Parent.PurchasePromptDeps)).Cryo
local u15 = {}
u15.__index = u15

function u15.new(a1) -- Line: 25; upvalues: Cryo (val), u15 (val), UserInputService (val)
    local v1 = Cryo.Dictionary.join(
        {clickSpeedThreshold = 3, clickTimeWindow = 1, initialDelay = 1},
        a1 or {}
    )
    local u12 = {_clickCount = 0}
    u12._startTime = tick()
    u12._options = v1

    setmetatable(u12, u15)

    u12._inputConnection = UserInputService.InputBegan:Connect(function(a1) -- Line: 50; upvalues: u12 (val)
        u12:_onInput(a1)
    end)

    return u12
end

function u15:_onInput(a2) -- Line: 63
    local UserInputType = a2.UserInputType
    local v1 = false

    if self._options.buttonInput ~= nil then
        v1 = a2.KeyCode == self._options.buttonInput
    end

    local v2 = true

    if UserInputType ~= Enum.UserInputType.MouseButton1 then
        v2 = UserInputType == Enum.UserInputType.Touch
    end

    if v1 or v2 then
        self._clickCount = self._clickCount + 1
        delay(
            self._options.clickTimeWindow,
            function() -- Line: 73; upvalues: self (val)
                self._clickCount = self._clickCount - 1
            end
        )
    end
end

function u15.isClickValid(a1) -- Line: 83; upvalues: UserInputService (val)
    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition
        or tick() - a1._startTime < a1._options.initialDelay then
        return false
    end

    return a1._clickCount / a1._options.clickTimeWindow
        < a1._options.clickSpeedThreshold
end

function u15.destroy(a1) -- Line: 105
    a1._inputConnection:Disconnect()
end

return u15