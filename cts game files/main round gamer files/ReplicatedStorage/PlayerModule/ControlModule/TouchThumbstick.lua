-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.TouchThumbstick
-- Decompile time: 12.26 ms

game:GetService("Players")

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local BaseCharacterController = require(script.Parent:WaitForChild("BaseCharacterController"))
local u26 = setmetatable(
    {},
    BaseCharacterController
)
u26.__index = u26

function u26.new() -- Line: 11; upvalues: BaseCharacterController (val), u26 (val)
    local v1 = BaseCharacterController.new()
    local v2 = setmetatable(v1, u26)
    v2.isFollowStick = false
    v2.thumbstickFrame = nil
    v2.moveTouchObject = nil
    v2.onTouchMovedConn = nil
    v2.onTouchEndedConn = nil
    v2.screenPos = nil
    v2.stickImage = nil
    v2.thumbstickSize = nil

    return v2
end

function u26.Enable(a1, a2, a3) -- Line: 26; types: a1: table, a2: boolean?
    if a2 == nil then
        return false
    end

    local v1 = not not a2

    if a1.enabled == v1 then
        return true
    end

    a1.moveVector = Vector3.new(0, 0, 0)
    a1.isJumping = false

    if not v1 then
        a1.thumbstickFrame.Visible = false
        a1:OnInputEnded()
    else
        if not a1.thumbstickFrame then
            a1:Create(a3)
        end

        a1.thumbstickFrame.Visible = true
    end

    a1.enabled = v1
end

function u26:OnInputEnded() -- Line: 47
    self.thumbstickFrame.Position = self.screenPos
    self.stickImage.Position = UDim2.new(0, self.thumbstickFrame.Size.X.Offset / 2 - self.thumbstickSize / 4, 0, self.thumbstickFrame.Size.Y.Offset / 2 - self.thumbstickSize / 4)
    self.moveVector = Vector3.new(0, 0, 0)
    self.isJumping = false
    self.thumbstickFrame.Position = self.screenPos
    self.moveTouchObject = nil
end

function u26:Create(a2) -- Line: 56; upvalues: UserInputService (val), GuiService (val)
    local v1

    if self.thumbstickFrame then
        self.thumbstickFrame:Destroy()

        self.thumbstickFrame = nil

        if self.onTouchMovedConn then
            self.onTouchMovedConn:Disconnect()

            self.onTouchMovedConn = nil
        end

        if self.onTouchEndedConn then
            self.onTouchEndedConn:Disconnect()

            self.onTouchEndedConn = nil
        end
    end

    self.thumbstickSize = if not ((math.min(a2.AbsoluteSize.x, a2.AbsoluteSize.y))
        <= 500) then
        120
    else
        70
    local v2 = v1
        and UDim2.new(0, self.thumbstickSize / 2 - 10, 1, -self.thumbstickSize - 20)
        or UDim2.new(0, self.thumbstickSize / 2, 1, -self.thumbstickSize * 1.75)
    self.screenPos = v2
    self.thumbstickFrame = Instance.new("Frame")
    self.thumbstickFrame.Name = "ThumbstickFrame"
    self.thumbstickFrame.Active = true
    self.thumbstickFrame.Visible = false
    self.thumbstickFrame.Size = UDim2.new(0, self.thumbstickSize, 0, self.thumbstickSize)
    self.thumbstickFrame.Position = self.screenPos
    self.thumbstickFrame.BackgroundTransparency = 1
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "OuterImage"
    ImageLabel.Image = "rbxasset://textures/ui/TouchControlsSheet.png"
    ImageLabel.ImageRectOffset = Vector2.new()
    ImageLabel.ImageRectSize = Vector2.new(220, 220)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.new(0, self.thumbstickSize, 0, self.thumbstickSize)
    ImageLabel.Position = UDim2.new(0, 0, 0, 0)
    ImageLabel.Parent = self.thumbstickFrame
    self.stickImage = Instance.new("ImageLabel")
    self.stickImage.Name = "StickImage"
    self.stickImage.Image = "rbxasset://textures/ui/TouchControlsSheet.png"
    self.stickImage.ImageRectOffset = Vector2.new(220, 0)
    self.stickImage.ImageRectSize = Vector2.new(111, 111)
    self.stickImage.BackgroundTransparency = 1
    self.stickImage.Size = UDim2.new(0, self.thumbstickSize / 2, 0, self.thumbstickSize / 2)
    self.stickImage.Position = UDim2.new(0, self.thumbstickSize / 2 - self.thumbstickSize / 4, 0, self.thumbstickSize / 2 - self.thumbstickSize / 4)
    self.stickImage.ZIndex = 2
    self.stickImage.Parent = self.thumbstickFrame
    local u154 = nil

    local function DoMove(a1) -- Line: 109; upvalues: self (val); types: a1: userdata
        local v1 = a1 / (self.thumbstickSize / 2)
        local magnitude = v1.magnitude

        if not (magnitude < 0.05) then
            v1 = v1.unit * ((magnitude - 0.05) / 0.95)
            v1 = Vector3.new(v1.x, 0, v1.y)
        else
            v1 = Vector3.new()
        end

        self.moveVector = v1
    end

    local function MoveStick(a1) -- Line: 125; upvalues: u154 (ref), self (val); types: a1: vector
        local v1 = Vector2.new(a1.x - u154.x, a1.y - u154.y)
        local magnitude = v1.magnitude
        local v2 = self.thumbstickFrame.AbsoluteSize.x / 2

        if not self.isFollowStick or not (v2 < magnitude) then
            v1 = v1.unit * (math.min(magnitude, v2))
        else
            local v3 = v1.unit * v2
            self.thumbstickFrame.Position = UDim2.new(0, a1.x - self.thumbstickFrame.AbsoluteSize.x / 2 - v3.x, 0, a1.y - self.thumbstickFrame.AbsoluteSize.y / 2 - v3.y)
        end

        self.stickImage.Position = UDim2.new(0, v1.x + self.stickImage.AbsoluteSize.x / 2, 0, v1.y + self.stickImage.AbsoluteSize.y / 2)
    end

    self.thumbstickFrame.InputBegan:Connect(function(a1)
        -- Line: 141
        -- upvalues: self (val), u154 (ref)
        -- types: a1: userdata
        if not self.moveTouchObject
            and a1.UserInputType == Enum.UserInputType.Touch
            and a1.UserInputState == Enum.UserInputState.Begin then
            self.moveTouchObject = a1
            self.thumbstickFrame.Position = UDim2.new(0, a1.Position.x - self.thumbstickFrame.Size.X.Offset / 2, 0, a1.Position.y - self.thumbstickFrame.Size.Y.Offset / 2)
            u154 = Vector2.new(self.thumbstickFrame.AbsolutePosition.x + self.thumbstickFrame.AbsoluteSize.x / 2, self.thumbstickFrame.AbsolutePosition.y + self.thumbstickFrame.AbsoluteSize.y / 2)

            Vector2.new(a1.Position.x - u154.x, a1.Position.y - u154.y)
        end
    end)

    self.onTouchMovedConn = UserInputService.TouchMoved:Connect(function(a1, a2)
        -- Line: 155
        -- upvalues: self (val), u154 (ref), MoveStick (val)
        -- types: a1: userdata, a2: boolean
        if a1 == self.moveTouchObject then
            u154 = Vector2.new(self.thumbstickFrame.AbsolutePosition.x + self.thumbstickFrame.AbsoluteSize.x / 2, self.thumbstickFrame.AbsolutePosition.y + self.thumbstickFrame.AbsoluteSize.y / 2)
            local v1 = (Vector2.new(a1.Position.x - u154.x, a1.Position.y - u154.y))
                / (self.thumbstickSize / 2)
            local magnitude = v1.magnitude

            if not (magnitude < 0.05) then
                v1 = v1.unit * ((magnitude - 0.05) / 0.95)
                v1 = Vector3.new(v1.x, 0, v1.y)
            else
                v1 = Vector3.new()
            end

            self.moveVector = v1
            MoveStick(a1.Position)
        end
    end)
    self.onTouchEndedConn = UserInputService.TouchEnded:Connect(function(a1, a2) -- Line: 165; upvalues: self (val)
        if a1 == self.moveTouchObject then
            self:OnInputEnded()
        end
    end)

    GuiService.MenuOpened:Connect(function() -- Line: 171; upvalues: self (val)
        if self.moveTouchObject then
            self:OnInputEnded()
        end
    end)

    self.thumbstickFrame.Parent = a2
end

return u26