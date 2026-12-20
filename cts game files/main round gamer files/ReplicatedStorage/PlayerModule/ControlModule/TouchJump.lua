-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.TouchJump
-- Decompile time: 9.02 ms

local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local BaseCharacterController = require(script.Parent:WaitForChild("BaseCharacterController"))
local u21 = setmetatable(
    {},
    BaseCharacterController
)
u21.__index = u21

function u21.new() -- Line: 10; upvalues: BaseCharacterController (val), u21 (val)
    local v1 = BaseCharacterController.new()
    local v2 = setmetatable(v1, u21)
    v2.parentUIFrame = nil
    v2.jumpButton = nil
    v2.characterAddedConn = nil
    v2.humanoidStateEnabledChangedConn = nil
    v2.humanoidJumpPowerConn = nil
    v2.humanoidParentConn = nil
    v2.externallyEnabled = false
    v2.jumpPower = 0
    v2.jumpStateEnabled = true
    v2.isJumping = false
    v2.humanoid = nil

    return v2
end

function u21:EnableButton(a2) -- Line: 28; upvalues: Players (val)
    if not a2 then
        self.jumpButton.Visible = false
        self.isJumping = false
        self.jumpButton.ImageRectOffset = Vector2.new(1, 146)

        return
    end

    if not self.jumpButton then
        self:Create()
    end

    local Character = Players.LocalPlayer.Character
        and Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

    if Character
        and self.externallyEnabled
        and self.externallyEnabled
        and 0 < Character.JumpPower then
        self.jumpButton.Visible = true
    end
end

function u21:UpdateEnabled() -- Line: 48
    if 0 < self.jumpPower and self.jumpStateEnabled then
        self:EnableButton(true)
        return
    end

    self:EnableButton(false)
end

function u21.HumanoidChanged(a1, a2) -- Line: 56; upvalues: Players (val)
    local Character = Players.LocalPlayer.Character
        and Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

    if Character then
        if a2 == "JumpPower" then
            a1.jumpPower = Character.JumpPower
            a1:UpdateEnabled()

            return
        end

        if a2 == "Parent" and not Character.Parent then
            a1.humanoidChangeConn:Disconnect()
        end
    end
end

function u21:HumanoidStateEnabledChanged(a2, a3) -- Line: 70
    if a2 == Enum.HumanoidStateType.Jumping then
        self.jumpStateEnabled = a3
        self:UpdateEnabled()
    end
end

function u21:CharacterAdded(a2) -- Line: 77
    if self.humanoidChangeConn then
        self.humanoidChangeConn:Disconnect()

        self.humanoidChangeConn = nil
    end

    self.humanoid = a2:FindFirstChildOfClass("Humanoid")

    while not self.humanoid do
        a2.ChildAdded:wait()

        self.humanoid = a2:FindFirstChildOfClass("Humanoid")
    end

    self.humanoidJumpPowerConn = (self.humanoid:GetPropertyChangedSignal("JumpPower")):Connect(function()
        -- Line: 89
        -- upvalues: self (val)
        self.jumpPower = self.humanoid.JumpPower
        self:UpdateEnabled()
    end)
    self.humanoidParentConn = (self.humanoid:GetPropertyChangedSignal("Parent")):Connect(function()
        -- Line: 94
        -- upvalues: self (val)
        if not self.humanoid.Parent then
            self.humanoidJumpPowerConn:Disconnect()

            self.humanoidJumpPowerConn = nil
            self.humanoidParentConn:Disconnect()

            self.humanoidParentConn = nil
        end
    end)
    self.humanoidStateEnabledChangedConn = self.humanoid.StateEnabledChanged:Connect(function(a1, a2)
        -- Line: 103
        -- upvalues: self (val)
        self:HumanoidStateEnabledChanged(a1, a2)
    end)
    self.jumpPower = self.humanoid.JumpPower
    self.jumpStateEnabled = self.humanoid:GetStateEnabled(Enum.HumanoidStateType.Jumping)

    self:UpdateEnabled()
end

function u21:SetupCharacterAddedFunction() -- Line: 112; upvalues: Players (val)
    self.characterAddedConn = Players.LocalPlayer.CharacterAdded:Connect(function(a1)
        -- Line: 113
        -- upvalues: self (val)
        self:CharacterAdded(a1)
    end)

    if Players.LocalPlayer.Character then
        self:CharacterAdded(Players.LocalPlayer.Character)
    end
end

function u21.Enable(a1, a2, a3) -- Line: 121
    if a3 then
        a1.parentUIFrame = a3
    end

    a1.externallyEnabled = a2
    a1:EnableButton(a2)
end

function u21:Create() -- Line: 129; upvalues: GuiService (val)
    local v1

    if not self.parentUIFrame then
        return
    end

    if self.jumpButton then
        self.jumpButton:Destroy()

        self.jumpButton = nil
    end

    local v2 = if not ((math.min(self.parentUIFrame.AbsoluteSize.x, self.parentUIFrame.AbsoluteSize.y))
        <= 500) then
        120
    else
        70
    self.jumpButton = Instance.new("ImageButton")
    self.jumpButton.Name = "JumpButton"
    self.jumpButton.Visible = false
    self.jumpButton.BackgroundTransparency = 1
    self.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
    self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
    self.jumpButton.ImageRectSize = Vector2.new(144, 144)
    self.jumpButton.Size = UDim2.new(0, v2, 0, v2)
    local jumpButton_4 = self.jumpButton
    local v3 = v1 and UDim2.new(1, -(v2 * 1.5 - 10), 1, -v2 - 20)
        or UDim2.new(1, -(v2 * 1.5 - 10), 1, -v2 * 1.75)
    jumpButton_4.Position = v3
    local u78 = nil

    self.jumpButton.InputBegan:connect(function(a1) -- Line: 156; upvalues: u78 (ref), self (val)
        if not u78
            and a1.UserInputType == Enum.UserInputType.Touch
            and a1.UserInputState == Enum.UserInputState.Begin then
            u78 = a1
            self.jumpButton.ImageRectOffset = Vector2.new(146, 146)
            self.isJumping = true
        end
    end)

    function v1() -- Line: 168; upvalues: u78 (ref), self (val)
        u78 = nil
        self.isJumping = false
        self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
    end

    self.jumpButton.InputEnded:connect(function(a1)
        -- Line: 174
        -- upvalues: u78 (ref), self (val)
        -- types: a1: userdata
        if a1 == u78 then
            u78 = nil
            self.isJumping = false
            self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
        end
    end)

    GuiService.MenuOpened:connect(function() -- Line: 180; upvalues: u78 (ref), self (val)
        if u78 then
            u78 = nil
            self.isJumping = false
            self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
        end
    end)

    if not self.characterAddedConn then
        self:SetupCharacterAddedFunction()
    end

    self.jumpButton.Parent = self.parentUIFrame
end

return u21