-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule
-- Decompile time: 24.63 ms

local TouchThumbstick
local u0 = {}
u0.__index = u0
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Keyboard = require(script:WaitForChild("Keyboard"))
local Gamepad = require(script:WaitForChild("Gamepad"))
local DynamicThumbstick = require(script:WaitForChild("DynamicThumbstick"))
local success, err = pcall(function() -- Line: 15
    return UserSettings():IsUserFeatureEnabled("UserMakeThumbstickDynamic")
end)

if not success or not err then
    TouchThumbstick = require(script:WaitForChild("TouchThumbstick"))
else
    TouchThumbstick = DynamicThumbstick

    if not TouchThumbstick then
        TouchThumbstick = require(script:WaitForChild("TouchThumbstick"))
    end
end

local u69 = require(script:WaitForChild("ClickToMoveController"))
local TouchJump = require(script:WaitForChild("TouchJump"))
local VehicleController = require(script:WaitForChild("VehicleController"))
local Value = Enum.ContextActionPriority.Default.Value
local u86 = {
    [Enum.TouchMovementMode.DPad] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.DPad] = DynamicThumbstick,
    [Enum.TouchMovementMode.Thumbpad] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.Thumbpad] = DynamicThumbstick,
    [Enum.TouchMovementMode.Thumbstick] = TouchThumbstick,
    [Enum.DevTouchMovementMode.Thumbstick] = TouchThumbstick,
    [Enum.TouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
    [Enum.TouchMovementMode.ClickToMove] = u69,
    [Enum.DevTouchMovementMode.ClickToMove] = u69,
    [Enum.TouchMovementMode.Default] = DynamicThumbstick,
    [Enum.ComputerMovementMode.Default] = Keyboard,
    [Enum.ComputerMovementMode.KeyboardMouse] = Keyboard,
    [Enum.DevComputerMovementMode.KeyboardMouse] = Keyboard,
    [Enum.DevComputerMovementMode.Scriptable] = nil,
    [Enum.ComputerMovementMode.ClickToMove] = u69,
    [Enum.DevComputerMovementMode.ClickToMove] = u69,
}
local u110 = {
    [Enum.UserInputType.Keyboard] = Keyboard,
    [Enum.UserInputType.MouseButton1] = Keyboard,
    [Enum.UserInputType.MouseButton2] = Keyboard,
    [Enum.UserInputType.MouseButton3] = Keyboard,
    [Enum.UserInputType.MouseWheel] = Keyboard,
    [Enum.UserInputType.MouseMovement] = Keyboard,
    [Enum.UserInputType.Gamepad1] = Gamepad,
    [Enum.UserInputType.Gamepad2] = Gamepad,
    [Enum.UserInputType.Gamepad3] = Gamepad,
    [Enum.UserInputType.Gamepad4] = Gamepad,
}
local u123 = nil

function u0.new()
    -- Line: 67
    -- upvalues: u0 (val), Players (val), VehicleController (val), Value (val), RunService (val), UserInputService (val)
    -- upvalues: UserGameSettings (val)
    local u3 = setmetatable(
        {},
        u0
    )
    u3.controllers = {}
    u3.activeControlModule = nil
    u3.activeController = nil
    u3.touchJumpController = nil
    u3.moveFunction = Players.LocalPlayer.Move
    u3.humanoid = nil
    u3.lastInputType = Enum.UserInputType.None
    u3.humanoidSeatedConn = nil
    u3.vehicleController = nil
    u3.touchControlFrame = nil
    u3.vehicleController = VehicleController.new(Value)

    Players.LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 86; upvalues: u3 (val)
        u3:OnCharacterAdded(a1)
    end)

    Players.LocalPlayer.CharacterRemoving:Connect(function(a1) -- Line: 87; upvalues: u3 (val)
        u3:OnCharacterRemoving(a1)
    end)

    if Players.LocalPlayer.Character then
        u3:OnCharacterAdded(Players.LocalPlayer.Character)
    end

    RunService:BindToRenderStep(
        "ControlScriptRenderstep",
        Enum.RenderPriority.Input.Value,
        function(a1) -- Line: 92; upvalues: u3 (val)
            u3:OnRenderStepped(a1)
        end
    )

    UserInputService.LastInputTypeChanged:Connect(function(a1) -- Line: 96; upvalues: u3 (val)
        u3:OnLastInputTypeChanged(a1)
    end)

    ;(UserGameSettings:GetPropertyChangedSignal("TouchMovementMode")):Connect(function()
        -- Line: 100
        -- upvalues: u3 (val)
        u3:OnTouchMovementModeChange()
    end)

    ;(Players.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode")):Connect(function()
        -- Line: 103
        -- upvalues: u3 (val)
        u3:OnTouchMovementModeChange()
    end)

    ;(UserGameSettings:GetPropertyChangedSignal("ComputerMovementMode")):Connect(function()
        -- Line: 107
        -- upvalues: u3 (val)
        u3:OnComputerMovementModeChange()
    end)

    ;(Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode")):Connect(function()
        -- Line: 110
        -- upvalues: u3 (val)
        u3:OnComputerMovementModeChange()
    end)

    u3.playerGui = nil
    u3.touchGui = nil
    u3.playerGuiAddedConn = nil

    ;(UserInputService:GetPropertyChangedSignal("ModalEnabled")):Connect(function() -- Line: 118; upvalues: u3 (val)
        u3:UpdateTouchGuiVisibility()
    end)

    if not UserInputService.TouchEnabled then
        u3:OnLastInputTypeChanged((UserInputService:GetLastInputType()))
        return u3
    end

    u3.playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not u3.playerGui then
        u3.playerGuiAddedConn = Players.LocalPlayer.ChildAdded:Connect(function(a1)
            -- Line: 128
            -- upvalues: u3 (val), UserInputService (upval)
            if a1:IsA("PlayerGui") then
                u3.playerGui = a1
                u3:CreateTouchGuiContainer()
                u3.playerGuiAddedConn:Disconnect()

                u3.playerGuiAddedConn = nil
                u3:OnLastInputTypeChanged((UserInputService:GetLastInputType()))
            end
        end)
        return u3
    end

    u3:CreateTouchGuiContainer()
    u3:OnLastInputTypeChanged((UserInputService:GetLastInputType()))

    return u3
end

function u0:GetMoveVector() -- Line: 145
    if self.activeController then
        return self.activeController:GetMoveVector()
    end

    return (Vector3.new(0, 0, 0))
end

function u0.GetActiveController(a1) -- Line: 152
    return a1.activeController
end

function u0:EnableActiveControlModule() -- Line: 156; upvalues: u69 (val), Players (val)
    if self.activeControlModule == u69 then
        self.activeController:Enable(true, Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, self.touchJumpController)
        return
    end

    if self.touchControlFrame then
        self.activeController:Enable(true, self.touchControlFrame)
        return
    end

    self.activeController:Enable(true)
end

function u0:Enable(a2) -- Line: 171; types: self: table, a2: boolean?
    if not self.activeController then
        return
    end

    if a2 == nil then
        a2 = true
    end

    if a2 then
        self:EnableActiveControlModule()
        return
    end

    self:Disable()
end

function u0:Disable() -- Line: 186; upvalues: Players (val)
    if self.activeController then
        self.activeController:Enable(false)

        if self.moveFunction then
            self.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true)
        end
    end
end

function u0.SelectComputerMovementModule(a1)
    -- Line: 196
    -- upvalues: UserInputService (val), Players (val), u110 (val), u123 (ref), UserGameSettings (val), Keyboard (val)
    -- upvalues: u69 (val), u86 (val)
    local v1

    if not UserInputService.KeyboardEnabled and not UserInputService.GamepadEnabled then
        return nil, false
    end

    local DevComputerMovementMode = Players.LocalPlayer.DevComputerMovementMode

    if DevComputerMovementMode ~= Enum.DevComputerMovementMode.UserChoice then
        v1 = u86[DevComputerMovementMode]

        if not v1 and DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
            warn("No character control module is associated with DevComputerMovementMode ", DevComputerMovementMode)
        end
    else
        v1 = u110[u123]

        if UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
            and v1 == Keyboard then
            v1 = u69
        end
    end

    if v1 then
        return v1, true
    end

    if DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
        return nil, true
    end

    return nil, false
end

function u0.SelectTouchModule(a1)
    -- Line: 230
    -- upvalues: UserInputService (val), Players (val), u86 (val), UserGameSettings (val)
    local v1

    if not UserInputService.TouchEnabled then
        return nil, false
    end

    local DevTouchMovementMode = Players.LocalPlayer.DevTouchMovementMode

    if DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        v1 = u86[UserGameSettings.TouchMovementMode]
        return v1, true
    end

    if DevTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
        return nil, true
    end

    v1 = u86[DevTouchMovementMode]

    return v1, true
end

local function calculateRawMoveVector(a1, a2)
    -- Line: 246
    -- upvalues: Workspace (val)
    -- types: a1: userdata, a2: vector
    local Components_12, Components_2, Components_3, Components_4, Components_7, v1, v2
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return a2
    end

    if (a1:GetState()) == Enum.HumanoidStateType.Swimming then
        return CurrentCamera.CFrame:VectorToWorldSpace(a2)
    end

    _, _, _, Components_2, Components_3, Components_4, _, _, Components_7, _, _, Components_12 = CurrentCamera.CFrame:GetComponents()

    if not (Components_7 < 1) or not (Components_7 > -1) then
        v1 = Components_2
        v2 = -Components_3 * math.sign(Components_7)
    else
        v1 = Components_12
        v2 = Components_4
    end

    local v3 = math.sqrt(v1 * v1 + v2 * v2)

    return (Vector3.new((v1 * a2.x + v2 * a2.z) / v3, 0, (v1 * a2.z - v2 * a2.x) / v3))
end

function u0:OnRenderStepped(a2) -- Line: 275; upvalues: Gamepad (val), calculateRawMoveVector (val), Players (val)
    if self.activeController and self.activeController.enabled and self.humanoid then
        self.activeController:OnRenderStepped(a2)

        local MoveVector = self.activeController:GetMoveVector()
        local v1 = self.activeController:IsMoveVectorCameraRelative()
        local ClickToMoveController = self:GetClickToMoveController()

        if self.activeController ~= ClickToMoveController then
            if not (0 < MoveVector.magnitude) then
                ClickToMoveController:OnRenderStepped(a2)

                MoveVector = ClickToMoveController:GetMoveVector()
                v1 = ClickToMoveController:IsMoveVectorCameraRelative()
            else
                ClickToMoveController:CleanupPath()
            end
        end

        if self.vehicleController then
            local v2, v3 = self.vehicleController:Update(MoveVector, v1, self.activeControlModule == Gamepad)
            MoveVector = v2
        end

        if v1 then
            MoveVector = calculateRawMoveVector(self.humanoid, MoveVector)
        end

        self.moveFunction(Players.LocalPlayer, MoveVector, false)

        local humanoid = self.humanoid
        local IsJumping = self.activeController:GetIsJumping()
            or self.touchJumpController and self.touchJumpController:GetIsJumping()
        humanoid.Jump = IsJumping
    end
end

function u0:OnHumanoidSeated(a2, a3)
    -- Line: 310
    -- upvalues: Value (val)
    -- types: self: table, a2: boolean, a3: userdata
    if not a2 then
        if self.vehicleController then
            self.vehicleController:Enable(false, a3)
        end

        return
    end

    if a3 and a3:IsA("VehicleSeat") then
        if not self.vehicleController then
            self.vehicleController = self.vehicleController.new(Value)
        end

        self.vehicleController:Enable(true, a3)
    end
end

function u0:OnCharacterAdded(a2) -- Line: 325
    self.humanoid = a2:FindFirstChildOfClass("Humanoid")

    while not self.humanoid do
        a2.ChildAdded:wait()

        self.humanoid = a2:FindFirstChildOfClass("Humanoid")
    end

    self:UpdateTouchGuiVisibility()

    if self.humanoidSeatedConn then
        self.humanoidSeatedConn:Disconnect()

        self.humanoidSeatedConn = nil
    end

    self.humanoidSeatedConn = self.humanoid.Seated:Connect(function(a1, a2) -- Line: 338; upvalues: self (val)
        self:OnHumanoidSeated(a1, a2)
    end)
end

function u0:OnCharacterRemoving(a2) -- Line: 343
    self.humanoid = nil
    self:UpdateTouchGuiVisibility()
end

function u0:UpdateTouchGuiVisibility() -- Line: 349; upvalues: UserInputService (val)
    if self.touchGui then
        local humanoid = self.humanoid and not UserInputService.ModalEnabled
        self.touchGui.Enabled = not not humanoid
    end
end

function u0:SwitchToController(a2)
    -- Line: 356
    -- upvalues: Value (val), u69 (val), TouchThumbstick (val), DynamicThumbstick (val), TouchJump (val)
    if not a2 then
        if self.activeController then
            self.activeController:Enable(false)
        end

        self.activeController = nil
        self.activeControlModule = nil

        return
    end

    if not self.controllers[a2] then
        self.controllers[a2] = (a2.new(Value))
    end

    if self.activeController ~= self.controllers[a2] then
        if self.activeController then
            self.activeController:Enable(false)
        end

        self.activeController = self.controllers[a2]
        self.activeControlModule = a2

        if not self.touchControlFrame then
            if self.touchJumpController then
                self.touchJumpController:Enable(false)
            end
        elseif self.activeControlModule == u69
            or self.activeControlModule == TouchThumbstick
            or self.activeControlModule == DynamicThumbstick then
            if not self.controllers[TouchJump] then
                self.controllers[TouchJump] = (TouchJump.new())
            end

            self.touchJumpController = self.controllers[TouchJump]
            self.touchJumpController:Enable(true, self.touchControlFrame)
        elseif self.touchJumpController then
            self.touchJumpController:Enable(false)
        end

        self:EnableActiveControlModule()
    end
end

function u0:OnLastInputTypeChanged(a2) -- Line: 394; upvalues: u123 (ref), u110 (val)
    local v1

    if u123 == a2 then
        warn("LastInputType Change listener called with current type.")
    end

    u123 = a2

    if u123 == Enum.UserInputType.Touch then
        local v2
        v1, v2 = self:SelectTouchModule()

        if v2 then
            while not self.touchControlFrame do
                wait()
            end

            self:SwitchToController(v1)
        end
    elseif u110[u123] ~= nil then
        v1 = self:SelectComputerMovementModule()

        if v1 then
            self:SwitchToController(v1)
        end
    end

    self:UpdateTouchGuiVisibility()
end

function u0:OnComputerMovementModeChange() -- Line: 419
    local v1, v2 = self:SelectComputerMovementModule()

    if v2 then
        self:SwitchToController(v1)
    end
end

function u0:OnTouchMovementModeChange() -- Line: 426
    local v1, v2 = self:SelectTouchModule()

    if v2 then
        while not self.touchControlFrame do
            wait()
        end

        self:SwitchToController(v1)
    end
end

function u0:CreateTouchGuiContainer() -- Line: 436
    if self.touchGui then
        self.touchGui:Destroy()
    end

    self.touchGui = Instance.new("ScreenGui")
    self.touchGui.Name = "TouchGui"
    self.touchGui.ResetOnSpawn = false
    self.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    self:UpdateTouchGuiVisibility()

    self.touchControlFrame = Instance.new("Frame")
    self.touchControlFrame.Name = "TouchControlFrame"
    self.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)
    self.touchControlFrame.BackgroundTransparency = 1
    self.touchControlFrame.Parent = self.touchGui
    self.touchGui.Parent = self.playerGui
end

function u0:GetClickToMoveController() -- Line: 454; upvalues: u69 (val), Value (val)
    if not self.controllers[u69] then
        self.controllers[u69] = (u69.new(Value))
    end

    return self.controllers[u69]
end

return (u0.new())