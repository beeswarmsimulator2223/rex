-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.DynamicThumbstick
-- Decompile time: 33.38 ms

local Value = Enum.ContextActionPriority.High.Value
shared.DTUsed = false
local u4 = {0.10999999999999999, 0.30000000000000004, 0.4, 0.5, 0.6, 0.7, 0.75}
local u12 = #u4
local u17 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local u65 = require(script.Parent:WaitForChild("BaseCharacterController"))
local u69 = setmetatable(
    {},
    u65
)
u69.__index = u69

function u69.new() -- Line: 42; upvalues: u65 (val), u69 (val)
    local v1 = u65.new()
    local v2 = setmetatable(v1, u69)
    v2.moveTouchObject = nil
    v2.moveTouchLockedIn = false
    v2.moveTouchFirstChanged = false
    v2.moveTouchStartPosition = nil
    v2.startImage = nil
    v2.endImage = nil
    v2.middleImages = {}
    v2.startImageFadeTween = nil
    v2.endImageFadeTween = nil
    v2.middleImageFadeTweens = {}
    v2.isFirstTouch = true
    v2.thumbstickFrame = nil
    v2.onRenderSteppedConn = nil
    v2.fadeInAndOutBalance = 0.5
    v2.fadeInAndOutHalfDuration = 0.3
    v2.hasFadedBackgroundInPortrait = false
    v2.hasFadedBackgroundInLandscape = false
    v2.tweenInAlphaStart = nil
    v2.tweenOutAlphaStart = nil

    return v2
end

function u69.GetIsJumping(a1) -- Line: 75
    local isJumping = a1.isJumping
    a1.isJumping = false

    return isJumping
end

function u69.Enable(a1, a2, a3)
    -- Line: 81
    -- upvalues: u69 (val), ContextActionService (val)
    -- types: a1: table, a2: boolean?
    local v1 = u69

    if not a2 then
        ContextActionService:UnbindAction("DynamicThumbstickAction")
        v1:OnInputEnded()
    else
        v1:Create(a3)
        v1:BindContextActions()
    end

    v1.enabled = a2
    v1.thumbstickFrame.Visible = a2
end

function u69:OnInputEnded() -- Line: 97
    self.moveTouchObject = nil
    self.moveVector = Vector3.new(0, 0, 0)

    self:FadeThumbstick(false)
end

function u69:FadeThumbstick(a2)
    -- Line: 103
    -- upvalues: TweenService (val), u17 (val), u4 (val)
    -- types: self: table, a2: boolean?
    local middleImageFadeTweens, v1, v2, v3

    if not a2 and self.moveTouchObject then
        return
    end

    if self.isFirstTouch then
        return
    end

    if self.startImageFadeTween then
        self.startImageFadeTween:Cancel()
    end

    if self.endImageFadeTween then
        self.endImageFadeTween:Cancel()
    end

    local v4 = #self.middleImages
    local v5 = self

    for i = 1, v4 do
        if v5.middleImageFadeTweens[i] then
            v5.middleImageFadeTweens[i]:Cancel()
        end
    end

    if not v1 then
        local middleImageFadeTweens_2
        shared.DTUsed = false
        v5.startImageFadeTween = TweenService:Create(
            v5.startImage,
            u17,
            {ImageTransparency = 1}
        )

        v5.startImageFadeTween:Play()

        v5.endImageFadeTween = TweenService:Create(
            v5.endImage,
            u17,
            {ImageTransparency = 1}
        )
        v5.endImageFadeTween:Play()

        v4 = #v5.middleImages

        for j = 1, v4 do
            middleImageFadeTweens_2 = v5.middleImageFadeTweens
            v3 = v5.middleImages[j]
            middleImageFadeTweens_2[j] = (TweenService:Create(
                v3,
                u17,
                {ImageTransparency = 1}
            ))

            v5.middleImageFadeTweens[j]:Play()
        end

        return
    end

    shared.DTUsed = true
    v5.startImageFadeTween = TweenService:Create(
        v5.startImage,
        u17,
        {ImageTransparency = 0}
    )

    v5.startImageFadeTween:Play()

    v5.endImageFadeTween = TweenService:Create(
        v5.endImage,
        u17,
        {ImageTransparency = 0.2}
    )
    v5.endImageFadeTween:Play()

    v4 = #v5.middleImages

    for k = 1, v4 do
        middleImageFadeTweens = v5.middleImageFadeTweens
        v3 = v5.middleImages[k]
        v2 = {ImageTransparency = u4[k]}
        middleImageFadeTweens[k] = (TweenService:Create(v3, u17, v2))

        v5.middleImageFadeTweens[k]:Play()
    end
end

function u69.FadeThumbstickFrame(a1, a2, a3) -- Line: 148; types: a1: table, a2: number, a3: number
    a1.fadeInAndOutHalfDuration = a2 * 0.5
    a1.fadeInAndOutBalance = a3
    a1.tweenInAlphaStart = tick()
end

function u69:InputInFrame(a2) -- Line: 154; types: self: table, a2: userdata
    local AbsolutePosition = self.thumbstickFrame.AbsolutePosition
    local v1 = AbsolutePosition + self.thumbstickFrame.AbsoluteSize
    local Position = a2.Position

    if AbsolutePosition.X <= Position.X
        and AbsolutePosition.Y <= Position.Y
        and Position.X <= v1.X
        and Position.Y <= v1.Y then
        return true
    end

    return false
end

function u69:DoFadeInBackground() -- Line: 166; upvalues: LocalPlayer (ref)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local hasFadedBackgroundInPortrait = false

    if PlayerGui then
        if PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft
            or PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then
            hasFadedBackgroundInPortrait = self.hasFadedBackgroundInLandscape
            self.hasFadedBackgroundInLandscape = true
        elseif PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
            hasFadedBackgroundInPortrait = self.hasFadedBackgroundInPortrait
            self.hasFadedBackgroundInPortrait = true
        end
    end

    if not hasFadedBackgroundInPortrait then
        self.fadeInAndOutHalfDuration = 0.3
        self.fadeInAndOutBalance = 0.5
        self.tweenInAlphaStart = tick()
    end
end

function u69:DoMove(a2) -- Line: 188; types: self: table, a2: vector
    local v1 = a2

    if not (v1.magnitude < self.radiusOfDeadZone) then
        v1 = v1.unit
            * (1
                - math.max(0, (self.radiusOfMaxSpeed - v1.magnitude) / self.radiusOfMaxSpeed))
        v1 = Vector3.new(v1.x, 0, v1.y)
    else
        v1 = Vector3.new(0, 0, 0)
    end

    self.moveVector = v1
    shared.xTh = v1.X
    shared.yTh = -v1.Z
    local _shared = shared
    _shared.dronethrottle = math.floor(shared.yTh + 0.5)
    local _shared_3 = shared
    _shared_3.dronesteer = math.floor(shared.xTh + 0.5)
end

function u69:LayoutMiddleImages(a2, a3)
    -- Line: 209
    -- upvalues: u12 (val)
    -- types: self: table, a2: vector, a3: vector
    local v1, v2, v3, v4
    local v5 = self.thumbstickSize / 2 + self.middleSize
    local v6 = a3 - a2
    local v7 = v6.magnitude - self.thumbstickRingSize / 2 - self.middleSize
    local unit = v6.unit
    v6 = self.middleSpacing * u12
    local middleSpacing = self.middleSpacing

    if v6 < v7 then
        middleSpacing = v7 / u12
    end

    local v8, v9 = self, a3

    for i = 1, u12 do
        v6 = v8.middleImages[i]
        v1 = v5 + middleSpacing * (i - 2)
        v2 = v5 + middleSpacing * (i - 1)

        if not (v1 < v7) then
            v6.Visible = false
        else
            v3 = v9 - unit * v2
            v4 = math.clamp(1 - (v2 - v7) / middleSpacing, 0, 1)
            v6.Visible = true
            v6.Position = UDim2.new(0, v3.X, 0, v3.Y)
            v6.Size = UDim2.new(0, v8.middleSize * v4, 0, v8.middleSize * v4)
        end
    end
end

function u69:MoveStick(a2) -- Line: 240
    local v1 = (Vector2.new(self.moveTouchStartPosition.X, self.moveTouchStartPosition.Y))
        - self.thumbstickFrame.AbsolutePosition
    local v2 = (Vector2.new(a2.X, a2.Y)) - self.thumbstickFrame.AbsolutePosition
    self.endImage.Position = UDim2.new(0, v2.X, 0, v2.Y)

    self:LayoutMiddleImages(v1, v2)
end

function u69.BindContextActions(a1)
    -- Line: 248
    -- upvalues: TweenService (val), ContextActionService (val), Value (val)
    local function inputBegan(a1_2) -- Line: 249; upvalues: a1 (val), TweenService (upval)
        if a1.moveTouchObject or not a1:InputInFrame(a1_2) then
            return Enum.ContextActionResult.Pass
        end

        if a1.isFirstTouch then
            a1.isFirstTouch = false
            local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

            TweenService:Create(
                a1.startImage,
                v1,
                {Size = UDim2.new(0, 0, 0, 0)}
            ):Play()

            TweenService:Create(
                a1.endImage,
                v1,
                {
                    Size = UDim2.new(0, a1.thumbstickSize, 0, a1.thumbstickSize),
                    ImageColor3 = Color3.new(0, 0, 0),
                }
            ):Play()
        end

        a1.moveTouchLockedIn = false
        a1.moveTouchObject = a1_2
        a1.moveTouchStartPosition = a1_2.Position
        a1.moveTouchFirstChanged = true

        a1:DoFadeInBackground()

        return Enum.ContextActionResult.Pass
    end

    local function inputChanged(a1_2) -- Line: 281; upvalues: a1 (val); types: a1_2: userdata
        local v1

        if a1_2 ~= a1.moveTouchObject then
            return Enum.ContextActionResult.Pass
        end

        if a1.moveTouchFirstChanged then
            a1.moveTouchFirstChanged = false
            v1 = Vector2.new(a1_2.Position.X - a1.thumbstickFrame.AbsolutePosition.X, a1_2.Position.Y - a1.thumbstickFrame.AbsolutePosition.Y)
            a1.startImage.Visible = true
            a1.startImage.Position = UDim2.new(0, v1.X, 0, v1.Y)
            a1.endImage.Visible = true
            a1.endImage.Position = a1.startImage.Position

            a1:FadeThumbstick(true)
            a1:MoveStick(a1_2.Position)
        end

        a1.moveTouchLockedIn = true
        v1 = Vector2.new(a1_2.Position.x - a1.moveTouchStartPosition.x, a1_2.Position.y - a1.moveTouchStartPosition.y)

        if 0 < (math.abs(v1.x)) or 0 < (math.abs(v1.y)) then
            a1:DoMove(v1)
            a1:MoveStick(a1_2.Position)
        end

        return Enum.ContextActionResult.Sink
    end

    local function inputEnded(a1_2) -- Line: 314; upvalues: a1 (val)
        if a1_2 == a1.moveTouchObject then
            a1:OnInputEnded()

            shared.xTh = 0
            shared.yTh = 0
            shared.throttle = 0
            shared.steer = 0
            shared.dronethrottle = 0
            shared.dronesteer = 0

            if a1.moveTouchLockedIn then
                return Enum.ContextActionResult.Sink
            end
        end

        return Enum.ContextActionResult.Pass
    end

    local Touch = Enum.UserInputType.Touch

    ContextActionService:BindActionAtPriority(
        "DynamicThumbstickAction",
        function(a1_2, a2, a3) -- Line: 332; upvalues: inputBegan (val), inputChanged (val), a1 (val)
            if a2 == Enum.UserInputState.Begin then
                return (inputBegan(a3))
            end

            if a2 == Enum.UserInputState.Change then
                return (inputChanged(a3))
            end

            if a2 ~= Enum.UserInputState.End then
                if a2 == Enum.UserInputState.Cancel then
                    a1:OnInputEnded()
                end

                return
            end

            if a3 == a1.moveTouchObject then
                a1:OnInputEnded()

                shared.xTh = 0
                shared.yTh = 0
                shared.throttle = 0
                shared.steer = 0
                shared.dronethrottle = 0
                shared.dronesteer = 0

                if a1.moveTouchLockedIn then
                    return Enum.ContextActionResult.Sink
                end
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        Value,
        Touch
    )
end

function u69:Create(a2)
    -- Line: 352
    -- upvalues: u12 (val), u4 (val), RunService (val), UserInputService (val), GuiService (val), LocalPlayer (ref)
    -- types: self: table, a2: userdata
    local v1
    self.middleImages = {}

    if self.thumbstickFrame then
        self.thumbstickFrame:Destroy()

        self.thumbstickFrame = nil

        if self.onRenderSteppedConn then
            self.onRenderSteppedConn:Disconnect()

            self.onRenderSteppedConn = nil
        end
    end

    self.thumbstickSize = 33
    self.thumbstickRingSize = 15
    self.middleSize = 8
    self.middleSpacing = self.middleSize + 3
    self.radiusOfDeadZone = 2
    self.radiusOfMaxSpeed = 20
    local AbsoluteSize = a2.AbsoluteSize

    if 500 < (math.min(AbsoluteSize.x, AbsoluteSize.y)) then
        self.thumbstickSize = self.thumbstickSize * 2
        self.thumbstickRingSize = self.thumbstickRingSize * 2
        self.middleSize = self.middleSize * 2
        self.middleSpacing = self.middleSpacing * 2
        self.radiusOfDeadZone = self.radiusOfDeadZone * 2
        self.radiusOfMaxSpeed = self.radiusOfMaxSpeed * 2
    end

    local function layoutThumbstickFrame(a1) -- Line: 381; upvalues: self (val)
        if a1 then
            self.thumbstickFrame.SizeConstraint = Enum.SizeConstraint.RelativeXY
            self.thumbstickFrame.Size = UDim2.new(1, 0, 0.4, 0)
            self.thumbstickFrame.Position = UDim2.new(0, 0, 0.6, 0)

            return
        end

        self.thumbstickFrame.SizeConstraint = Enum.SizeConstraint.RelativeYY
        self.thumbstickFrame.Size = UDim2.new(0.35, 0, 0.35, 0)
        self.thumbstickFrame.Position = UDim2.new(0, 0, 0.65, 0)
    end

    self.thumbstickFrame = Instance.new("Frame")
    self.thumbstickFrame.BorderSizePixel = 0
    self.thumbstickFrame.Name = "DynamicThumbstickFrame"
    self.thumbstickFrame.Visible = false
    self.thumbstickFrame.BackgroundTransparency = 1
    self.thumbstickFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    self.thumbstickFrame.Active = false
    self.thumbstickFrame.SizeConstraint = Enum.SizeConstraint.RelativeYY
    self.thumbstickFrame.Size = UDim2.new(0.35, 0, 0.35, 0)
    self.thumbstickFrame.Position = UDim2.new(0, 0, 0.65, 0)
    self.startImage = Instance.new("ImageLabel")
    self.startImage.Name = "ThumbstickStart"
    self.startImage.Visible = true
    self.startImage.BackgroundTransparency = 1
    self.startImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
    self.startImage.ImageRectOffset = Vector2.new(1, 1)
    self.startImage.ImageRectSize = Vector2.new(144, 144)
    self.startImage.ImageColor3 = Color3.new(0, 0, 0)
    self.startImage.AnchorPoint = Vector2.new(0.5, 0.5)
    self.startImage.Position = UDim2.new(0, self.thumbstickRingSize * 3.3, 1, -self.thumbstickRingSize * 2.8)
    self.startImage.Size = UDim2.new(0, self.thumbstickRingSize * 3.7, 0, self.thumbstickRingSize * 3.7)
    self.startImage.ZIndex = 10
    self.startImage.Parent = self.thumbstickFrame
    self.endImage = Instance.new("ImageLabel")
    self.endImage.Name = "ThumbstickEnd"
    self.endImage.Visible = true
    self.endImage.BackgroundTransparency = 1
    self.endImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
    self.endImage.ImageRectOffset = Vector2.new(1, 1)
    self.endImage.ImageRectSize = Vector2.new(144, 144)
    self.endImage.AnchorPoint = Vector2.new(0.5, 0.5)
    self.endImage.Position = self.startImage.Position
    self.endImage.Size = UDim2.new(0, self.thumbstickSize * 0.8, 0, self.thumbstickSize * 0.8)
    self.endImage.ZIndex = 10
    self.endImage.Parent = self.thumbstickFrame

    for i = 1, u12 do
        self.middleImages[i] = (Instance.new("ImageLabel"))
        v1 = self.middleImages[i]
        v1.Name = "ThumbstickMiddle"
        v1 = self.middleImages[i]
        v1.Visible = false
        v1 = self.middleImages[i]
        v1.BackgroundTransparency = 1
        v1 = self.middleImages[i]
        v1.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
        v1 = self.middleImages[i]
        v1.ImageRectOffset = Vector2.new(1, 1)
        v1 = self.middleImages[i]
        v1.ImageRectSize = Vector2.new(144, 144)
        v1 = self.middleImages[i]
        v1.ImageTransparency = u4[i]
        v1 = self.middleImages[i]
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1 = self.middleImages[i]
        v1.ZIndex = 9
        v1 = self.middleImages[i]
        v1.Parent = self.thumbstickFrame
    end

    local u235 = nil

    local function onCurrentCameraChanged() -- Line: 444; upvalues: u235 (ref), layoutThumbstickFrame (val)
        if u235 then
            u235:Disconnect()

            u235 = nil
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            u235 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 451
                -- upvalues: CurrentCamera (val), layoutThumbstickFrame (upval)
                local ViewportSize = CurrentCamera.ViewportSize
                local v1 = ViewportSize.X < ViewportSize.Y

                layoutThumbstickFrame(v1)
            end)
            local ViewportSize = CurrentCamera.ViewportSize
            local v1 = ViewportSize.X < ViewportSize.Y

            layoutThumbstickFrame(v1)
        end
    end

    ;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(onCurrentCameraChanged)

    if workspace.CurrentCamera then
        onCurrentCameraChanged()
    end

    self.moveTouchStartPosition = nil
    self.startImageFadeTween = nil
    self.endImageFadeTween = nil
    self.middleImageFadeTweens = {}
    self.onRenderSteppedConn = RunService.RenderStepped:Connect(function() -- Line: 471; upvalues: self (val)
        local v1, v2

        if self.tweenInAlphaStart == nil then
            if self.tweenOutAlphaStart ~= nil then
                v1 = tick() - self.tweenOutAlphaStart
                v2 = self.fadeInAndOutHalfDuration * 2
                    - self.fadeInAndOutHalfDuration * 2 * self.fadeInAndOutBalance
                self.thumbstickFrame.BackgroundTransparency = math.min(v1 / v2, 1) * 0.35 + 0.65

                if v2 < v1 then
                    self.tweenOutAlphaStart = nil
                end
            end

            return
        end

        v1 = tick() - self.tweenInAlphaStart
        v2 = self.fadeInAndOutHalfDuration * 2 * self.fadeInAndOutBalance
        self.thumbstickFrame.BackgroundTransparency = 1 - math.min(v1 / v2, 1) * 0.35

        if not (v2 < v1) then
            return
        end

        self.tweenOutAlphaStart = tick()
        self.tweenInAlphaStart = nil
    end)
    self.onTouchEndedConn = UserInputService.TouchEnded:connect(function(a1)
        -- Line: 490
        -- upvalues: self (val)
        -- types: a1: userdata
        if a1 == self.moveTouchObject then
            self:OnInputEnded()
        end
    end)

    GuiService.MenuOpened:connect(function() -- Line: 496; upvalues: self (val)
        if self.moveTouchObject then
            self:OnInputEnded()
        end
    end)

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    while not PlayerGui do
        LocalPlayer.ChildAdded:wait()

        PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    end

    local u293 = nil
    local u300 = true

    if PlayerGui.CurrentScreenOrientation ~= Enum.ScreenOrientation.LandscapeLeft then
        u300 = PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight
    end

    local function longShowBackground() -- Line: 512; upvalues: self (val)
        self.fadeInAndOutHalfDuration = 2.5
        self.fadeInAndOutBalance = 0.05
        self.tweenInAlphaStart = tick()
    end

    u293 = ((PlayerGui:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(function()
        -- Line: 518
        -- upvalues: u300 (val), PlayerGui (ref), u293 (ref), self (val)
        if u300 and PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
            u293:disconnect()

            self.fadeInAndOutHalfDuration = 2.5
            self.fadeInAndOutBalance = 0.05
            self.tweenInAlphaStart = tick()

            if u300 then
                self.hasFadedBackgroundInPortrait = true
                return
            end

            self.hasFadedBackgroundInLandscape = true

            return
        end

        if not u300 and PlayerGui.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait then
            u293:disconnect()

            self.fadeInAndOutHalfDuration = 2.5
            self.fadeInAndOutBalance = 0.05
            self.tweenInAlphaStart = tick()

            if u300 then
                self.hasFadedBackgroundInPortrait = true
                return
            end

            self.hasFadedBackgroundInLandscape = true
        end
    end))
    self.thumbstickFrame.Parent = a2

    if not game:IsLoaded() then
        coroutine.wrap(function() -- Line: 538; upvalues: self (val)
            game.Loaded:Wait()

            self.fadeInAndOutHalfDuration = 2.5
            self.fadeInAndOutBalance = 0.05
            self.tweenInAlphaStart = tick()
        end)()
    else
        self.fadeInAndOutHalfDuration = 2.5
        self.fadeInAndOutBalance = 0.05
        self.tweenInAlphaStart = tick()
    end
end

return u69