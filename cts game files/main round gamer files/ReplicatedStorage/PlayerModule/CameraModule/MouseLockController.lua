-- Script path: game:GetService("ReplicatedStorage").PlayerModule.CameraModule.MouseLockController
-- Decompile time: 10.32 ms

local Value = Enum.ContextActionPriority.Default.Value
local Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local GameSettings = UserSettings().GameSettings
local u19 = Players.LocalPlayer:GetMouse()
local u20 = {}
u20.__index = u20

function u20.new() -- Line: 15; upvalues: u20 (val), GameSettings (val), Players (val)
    local u3 = setmetatable(
        {},
        u20
    )
    u3.isMouseLocked = false
    u3.savedMouseCursor = nil
    u3.boundKeys = {Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift}
    u3.mouseLockToggledEvent = Instance.new("BindableEvent")
    local BoundKeys = script:FindFirstChild("BoundKeys")

    if not BoundKeys or not BoundKeys:IsA("StringValue") then
        if BoundKeys then
            BoundKeys:Destroy()
        end

        BoundKeys = Instance.new("StringValue")
        BoundKeys.Name = "BoundKeys"
        BoundKeys.Value = "LeftShift,RightShift"
        BoundKeys.Parent = script
    end

    if BoundKeys then
        BoundKeys.Changed:Connect(function(a1) -- Line: 38; upvalues: u3 (val)
            u3:OnBoundKeysObjectChanged(a1)
        end)

        u3:OnBoundKeysObjectChanged(BoundKeys.Value)
    end

    GameSettings.Changed:Connect(function(a1) -- Line: 44; upvalues: u3 (val)
        if a1 == "ControlMode" or a1 == "ComputerMovementMode" then
            u3:UpdateMouseLockAvailability()
        end
    end)

    ;(Players.LocalPlayer:GetPropertyChangedSignal("DevEnableMouseLock")):Connect(function()
        -- Line: 50
        -- upvalues: u3 (val)
        u3:UpdateMouseLockAvailability()
    end)

    ;(Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode")):Connect(function()
        -- Line: 54
        -- upvalues: u3 (val)
        u3:UpdateMouseLockAvailability()
    end)

    u3:UpdateMouseLockAvailability()

    return u3
end

function u20.GetIsMouseLocked(a1) -- Line: 63
    return a1.isMouseLocked
end

function u20.GetBindableToggleEvent(a1) -- Line: 67
    return a1.mouseLockToggledEvent.Event
end

function u20.GetMouseLockOffset(a1) -- Line: 71
    local CameraOffset = script:FindFirstChild("CameraOffset")

    if CameraOffset and CameraOffset:IsA("Vector3Value") then
        return CameraOffset.Value
    end

    if CameraOffset then
        CameraOffset:Destroy()
    end

    local v1 = Instance.new("Vector3Value")
    v1.Name = "CameraOffset"
    v1.Value = Vector3.new(1.75, 0, 0)
    v1.Parent = script

    if v1 and v1.Value then
        return v1.Value
    end

    return (Vector3.new(1.75, 0, 0))
end

function u20:UpdateMouseLockAvailability() -- Line: 93; upvalues: Players (val), GameSettings (val)
    local DevEnableMouseLock = Players.LocalPlayer.DevEnableMouseLock
    local v1 = Players.LocalPlayer.DevComputerMovementMode
        == Enum.DevComputerMovementMode.Scriptable
    local v2 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
    local v3 = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
    local v4 = DevEnableMouseLock and v2 and not v3 and not v1

    if v4 ~= self.enabled then
        self:EnableMouseLock(v4)
    end
end

function u20:OnBoundKeysObjectChanged(a2) -- Line: 105; types: self: table, a2: string
    self.boundKeys = {}
    local v1 = self

    for i in string.gmatch(a2, "[^%s,]+") do
        for k, v in pairs(Enum.KeyCode:GetEnumItems()) do
            if i == v.Name then
                v1.boundKeys[#v1.boundKeys + 1] = v
                break
            end
        end
    end

    v1:UnbindContextActions()
    v1:BindContextActions()
end

function u20:OnMouseLockToggled() -- Line: 119; upvalues: u19 (val)
    self.isMouseLocked = not self.isMouseLocked

    if self.isMouseLocked then
        local CursorImage = script:FindFirstChild("CursorImage")

        if not CursorImage or not CursorImage:IsA("StringValue") or not CursorImage.Value then
            if CursorImage then
                CursorImage:Destroy()
            end

            local v1 = Instance.new("StringValue")
            v1.Name = "CursorImage"
            v1.Value = "rbxasset://textures/MouseLockedCursor.png"
            v1.Parent = script
            self.savedMouseCursor = u19.Icon
            u19.Icon = "rbxasset://textures/MouseLockedCursor.png"
        else
            self.savedMouseCursor = u19.Icon
            u19.Icon = CursorImage.Value
        end
    elseif self.savedMouseCursor then
        u19.Icon = self.savedMouseCursor
        self.savedMouseCursor = nil
    end

    self.mouseLockToggledEvent:Fire()
end

function u20:DoMouseLockSwitch(a2, a3, a4) -- Line: 148
    if a3 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end

    self:OnMouseLockToggled()

    return Enum.ContextActionResult.Sink
end

function u20:BindContextActions() -- Line: 156; upvalues: ContextActionService (val), Value (val)
    local boundKeys = self.boundKeys
    local v1 = unpack(boundKeys)

    ContextActionService:BindActionAtPriority(
        "MouseLockSwitchAction",
        function(a1, a2, a3) -- Line: 157; upvalues: self (val)
            return self:DoMouseLockSwitch(a1, a2, a3)
        end,
        false,
        Value,
        v1
    )
end

function u20.UnbindContextActions(a1) -- Line: 162; upvalues: ContextActionService (val)
    ContextActionService:UnbindAction("MouseLockSwitchAction")
end

function u20.IsMouseLocked(a1) -- Line: 166
    return a1.enabled and a1.isMouseLocked
end

function u20:EnableMouseLock(a2) -- Line: 170; upvalues: u19 (val); types: self: table, a2: boolean
    if a2 ~= self.enabled then
        self.enabled = a2

        if self.enabled then
            self:BindContextActions()
            return
        end

        if u19.Icon ~= "" then
            u19.Icon = ""
        end

        self:UnbindContextActions()

        if self.isMouseLocked then
            self.mouseLockToggledEvent:Fire()
        end

        self.isMouseLocked = false
    end
end

return u20