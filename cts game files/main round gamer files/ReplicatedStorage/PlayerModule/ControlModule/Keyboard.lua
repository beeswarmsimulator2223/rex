-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.Keyboard
-- Decompile time: 6.97 ms

local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local BaseCharacterController = require(script.Parent:WaitForChild("BaseCharacterController"))
local u21 = setmetatable(
    {},
    BaseCharacterController
)
u21.__index = u21

function u21.new(a1) -- Line: 10; upvalues: BaseCharacterController (val), u21 (val)
    local v1 = BaseCharacterController.new()
    local v2 = setmetatable(v1, u21)
    v2.CONTROL_ACTION_PRIORITY = a1
    v2.textFocusReleasedConn = nil
    v2.textFocusGainedConn = nil
    v2.windowFocusReleasedConn = nil
    v2.forwardValue = 0
    v2.backwardValue = 0
    v2.leftValue = 0
    v2.rightValue = 0
    v2.jumpEnabled = true

    return v2
end

function u21.Enable(a1, a2) -- Line: 29; upvalues: UserInputService (val); types: a1: table, a2: boolean
    if not UserInputService.KeyboardEnabled then
        return false
    end

    if a2 == a1.enabled then
        return true
    end

    a1.forwardValue = 0
    a1.backwardValue = 0
    a1.leftValue = 0
    a1.rightValue = 0
    a1.moveVector = Vector3.new(0, 0, 0)
    a1.jumpRequested = false

    a1:UpdateJump()

    if not a2 then
        a1:UnbindContextActions()
        a1:DisconnectFocusEventListeners()
    else
        a1:BindContextActions()
        a1:ConnectFocusEventListeners()
    end

    a1.enabled = a2

    return true
end

function u21:UpdateMovement(a2) -- Line: 59
    if a2 == Enum.UserInputState.Cancel then
        self.moveVector = Vector3.new(0, 0, 0)
        return
    end

    self.moveVector = Vector3.new(self.leftValue + self.rightValue, 0, self.forwardValue + self.backwardValue)
end

function u21:UpdateJump() -- Line: 67
    self.isJumping = self.jumpRequested
end

function u21:BindContextActions() -- Line: 71; upvalues: ContextActionService (val)
    local CONTROL_ACTION_PRIORITY = self.CONTROL_ACTION_PRIORITY
    local CharacterForward = Enum.PlayerActions.CharacterForward

    ContextActionService:BindActionAtPriority(
        "moveForwardAction",
        function(a1, a2, a3) -- Line: 73; upvalues: self (val)
            self.forwardValue = if a2 ~= Enum.UserInputState.Begin then 0 else -1
            self:UpdateMovement(a2)

            return Enum.ContextActionResult.Pass
        end,
        false,
        CONTROL_ACTION_PRIORITY,
        CharacterForward
    )

    local CONTROL_ACTION_PRIORITY_2 = self.CONTROL_ACTION_PRIORITY
    local CharacterBackward = Enum.PlayerActions.CharacterBackward

    ContextActionService:BindActionAtPriority(
        "moveBackwardAction",
        function(a1, a2, a3) -- Line: 79; upvalues: self (val)
            self.backwardValue = if a2 ~= Enum.UserInputState.Begin then 0 else 1
            self:UpdateMovement(a2)

            return Enum.ContextActionResult.Pass
        end,
        false,
        CONTROL_ACTION_PRIORITY_2,
        CharacterBackward
    )

    local CONTROL_ACTION_PRIORITY_3 = self.CONTROL_ACTION_PRIORITY
    local CharacterLeft = Enum.PlayerActions.CharacterLeft

    ContextActionService:BindActionAtPriority(
        "moveLeftAction",
        function(a1, a2, a3) -- Line: 85; upvalues: self (val)
            self.leftValue = if a2 ~= Enum.UserInputState.Begin then 0 else -1
            self:UpdateMovement(a2)

            return Enum.ContextActionResult.Pass
        end,
        false,
        CONTROL_ACTION_PRIORITY_3,
        CharacterLeft
    )

    local CONTROL_ACTION_PRIORITY_4 = self.CONTROL_ACTION_PRIORITY
    local CharacterRight = Enum.PlayerActions.CharacterRight

    ContextActionService:BindActionAtPriority(
        "moveRightAction",
        function(a1, a2, a3) -- Line: 91; upvalues: self (val)
            self.rightValue = if a2 ~= Enum.UserInputState.Begin then 0 else 1
            self:UpdateMovement(a2)

            return Enum.ContextActionResult.Pass
        end,
        false,
        CONTROL_ACTION_PRIORITY_4,
        CharacterRight
    )

    local CONTROL_ACTION_PRIORITY_5 = self.CONTROL_ACTION_PRIORITY
    local CharacterJump = Enum.PlayerActions.CharacterJump

    ContextActionService:BindActionAtPriority(
        "jumpAction",
        function(a1, a2, a3) -- Line: 97; upvalues: self (val)
            local jumpEnabled = self.jumpEnabled and a2 == Enum.UserInputState.Begin
            self.jumpRequested = jumpEnabled

            self:UpdateJump()

            return Enum.ContextActionResult.Pass
        end,
        false,
        CONTROL_ACTION_PRIORITY_5,
        CharacterJump
    )
end

function u21.UnbindContextActions(a1) -- Line: 115; upvalues: ContextActionService (val)
    ContextActionService:UnbindAction("moveForwardAction")
    ContextActionService:UnbindAction("moveBackwardAction")
    ContextActionService:UnbindAction("moveLeftAction")
    ContextActionService:UnbindAction("moveRightAction")
    ContextActionService:UnbindAction("jumpAction")
end

function u21:ConnectFocusEventListeners() -- Line: 123; upvalues: UserInputService (val)
    local function onFocusReleased() -- Line: 124; upvalues: self (val)
        self.moveVector = Vector3.new(0, 0, 0)
        self.forwardValue = 0
        self.backwardValue = 0
        self.leftValue = 0
        self.rightValue = 0
        self.jumpRequested = false

        self:UpdateJump()
    end

    self.textFocusReleasedConn = UserInputService.TextBoxFocusReleased:Connect(onFocusReleased)
    self.textFocusGainedConn = UserInputService.TextBoxFocused:Connect(function(a1) -- Line: 134; upvalues: self (val)
        self.jumpRequested = false
        self:UpdateJump()
    end)
    self.windowFocusReleasedConn = UserInputService.WindowFocused:Connect(onFocusReleased)
end

function u21:DisconnectFocusEventListeners() -- Line: 144
    if self.textFocusReleasedConn then
        self.textFocusReleasedConn:Disconnect()

        self.textFocusReleasedConn = nil
    end

    if self.textFocusGainedConn then
        self.textFocusGainedConn:Disconnect()

        self.textFocusGainedConn = nil
    end

    if self.windowFocusReleasedConn then
        self.windowFocusReleasedConn:Disconnect()

        self.windowFocusReleasedConn = nil
    end
end

return u21