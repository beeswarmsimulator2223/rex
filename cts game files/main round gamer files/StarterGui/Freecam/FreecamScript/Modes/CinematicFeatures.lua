-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.CinematicFeatures
-- Decompile time: 120.87 ms

local ContextActionService = game:GetService("ContextActionService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local u19 = Color3.fromRGB(255, 200, 60)
local u24 = Color3.fromRGB(110, 110, 120)
local u29 = Color3.fromRGB(230, 230, 235)
local u34 = Color3.fromRGB(40, 40, 48)
local u39 = Color3.fromRGB(30, 30, 38)
local u44 = Color3.fromRGB(60, 50, 10)
local u47 = Enum.ContextActionPriority.High.Value + 1
local u52 = Color3.fromRGB(255, 255, 255)

local function frm(a1, a2, a3, a4) -- Line: 28
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = a2 or Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = a3 or 0
    Frame.BorderSizePixel = 0
    Frame.ZIndex = a4 or 1
    Frame.Parent = a1

    return Frame
end

local u54 = {}
u54.__index = u54

function u54.new(a1, a2, a3)
    -- Line: 41
    -- upvalues: u54 (val), u52 (val), u34 (val), u39 (val), u24 (val), u19 (val), u44 (val), UserInputService (val)
    -- upvalues: Lighting (val), ContextActionService (val), u47 (val)
    local v1, v2, v3
    local u551 = setmetatable(
        {},
        u54
    )
    u551.cropEnabled = false
    u551.thirdsEnabled = false
    u551._cropPct = 4
    local v4 = Color3.new(0, 0, 0)
    local v5 = Instance.new("Frame")
    v5.BackgroundColor3 = v4 or Color3.new(0, 0, 0)
    v5.BackgroundTransparency = 0
    v5.BorderSizePixel = 0
    v5.ZIndex = 10
    v5.Parent = a1
    v5.Size = UDim2.new(1, 0, 0.04, 0)
    v5.Position = UDim2.new(0, 0, 0, 0)
    v5.Visible = false
    local v6 = Color3.new(0, 0, 0)
    v4 = Instance.new("Frame")
    v4.BackgroundColor3 = v6 or Color3.new(0, 0, 0)
    v4.BackgroundTransparency = 0
    v4.BorderSizePixel = 0
    v4.ZIndex = 10
    v4.Parent = a1
    v4.Size = UDim2.new(1, 0, 0.04, 0)
    v4.Position = UDim2.new(0, 0, 0.96, 0)
    v4.Visible = false
    u551._cropTop = v5
    u551._cropBot = v4

    local function applyCropSize() -- Line: 61; upvalues: u551 (val)
        local v1 = u551._cropPct / 100
        u551._cropTop.Size = UDim2.new(1, 0, v1, 0)
        u551._cropBot.Size = UDim2.new(1, 0, v1, 0)
        u551._cropBot.Position = UDim2.new(0, 0, 1 - v1, 0)
    end

    v6 = Color3.new(0, 0, 0)
    v5 = Instance.new("Frame")
    v5.BackgroundColor3 = v6 or Color3.new(0, 0, 0)
    v5.BackgroundTransparency = 1
    v5.BorderSizePixel = 0
    v5.ZIndex = 9
    v5.Parent = a1
    v5.Size = UDim2.new(1, 0, 1, -58)
    v5.Position = UDim2.new(0, 0, 0, 0)
    v5.Visible = false
    u551._grid = v5
    local _ipairs = ipairs
    local v7, v8 = a2, a3

    for i, v in _ipairs({0.3333333333333333, 0.6666666666666666}) do
        v1 = Instance.new("Frame")
        v1.BackgroundColor3 = u52 or Color3.new(0, 0, 0)
        v1.BackgroundTransparency = 0.65
        v1.BorderSizePixel = 0
        v1.ZIndex = 9
        v1.Parent = v5
        v1.Size = UDim2.new(0, 1, 1, 0)
        v1.Position = UDim2.new(v, 0, 0, 0)
    end

    for i2, i3 in ipairs({0.3333333333333333, 0.6666666666666666}) do
        v1 = Instance.new("Frame")
        v1.BackgroundColor3 = u52 or Color3.new(0, 0, 0)
        v1.BackgroundTransparency = 0.65
        v1.BorderSizePixel = 0
        v1.ZIndex = 9
        v1.Parent = v5
        v1.Size = UDim2.new(1, 0, 0, 1)
        v1.Position = UDim2.new(0, 0, i3, 0)
    end

    for i4, j in ipairs({0.3333333333333333, 0.6666666666666666}) do
        for i5, k in ipairs({0.3333333333333333, 0.6666666666666666}) do
            v2 = Instance.new("Frame")
            v2.BackgroundColor3 = u52 or Color3.new(0, 0, 0)
            v2.BackgroundTransparency = 0.45
            v2.BorderSizePixel = 0
            v2.ZIndex = 9
            v2.Parent = v5
            v2.Size = UDim2.new(0, 6, 0, 6)
            v2.Position = UDim2.new(j, -3, k, -3)
            v3 = Instance.new("UICorner", v2)
            v3.CornerRadius = UDim.new(1, 0)
        end
    end

    v5 = Instance.new("Frame")
    v5.BackgroundColor3 = u34 or Color3.new(0, 0, 0)
    v5.BackgroundTransparency = 0
    v5.BorderSizePixel = 0
    v5.ZIndex = 1
    v5.Parent = v7
    v5.Size = UDim2.new(0, 1, 0, 40)
    v5.LayoutOrder = v8
    v5.AnchorPoint = Vector2.new(0, 0.5)
    v5.Position = UDim2.new(0, 0, 0.5, 0)
    v6 = Color3.new()
    v5 = Instance.new("Frame")
    v5.BackgroundColor3 = v6 or Color3.new(0, 0, 0)
    v5.BackgroundTransparency = 1
    v5.BorderSizePixel = 0
    v5.ZIndex = 1
    v5.Parent = v7
    v5.LayoutOrder = v8 + 1
    u551._section = v5
    v6 = Instance.new("UIListLayout", v5)
    v6.FillDirection = Enum.FillDirection.Horizontal
    v6.SortOrder = Enum.SortOrder.LayoutOrder
    v6.VerticalAlignment = Enum.VerticalAlignment.Center
    v6.HorizontalAlignment = Enum.HorizontalAlignment.Left
    v6.Padding = UDim.new(0, 6)
    v6 = Instance.new("UISizeConstraint", v5)
    v6.MinSize = Vector2.new(0, 56)
    v5.Size = UDim2.new(0, 600, 1, 0)
    v5.AutomaticSize = Enum.AutomaticSize.X
    u551._cropBtn = u551:_makeBtn(
        v5,
        1,
        84,
        "CROP BARS",
        function() -- Line: 116; upvalues: u551 (val)
            u551.cropEnabled = not u551.cropEnabled
            u551._cropTop.Visible = u551.cropEnabled
            u551._cropBot.Visible = u551.cropEnabled
        end
    )
    local u257 = Instance.new("Frame")
    u257.BackgroundColor3 = u39 or Color3.new(0, 0, 0)
    u257.BackgroundTransparency = 0.4
    u257.BorderSizePixel = 0
    u257.ZIndex = 1
    u257.Parent = v5
    u257.Size = UDim2.new(0, 40, 0, 34)
    u257.LayoutOrder = 2
    local v9 = Instance.new("UICorner", u257)
    v9.CornerRadius = UDim.new(0, 4)
    local TextBox = Instance.new("TextBox")
    TextBox.BackgroundTransparency = 1
    TextBox.Size = UDim2.new(1, -4, 1, 0)
    TextBox.Position = UDim2.new(0, 2, 0, 0)
    TextBox.Text = 4 .. "%"
    TextBox.TextSize = 11
    TextBox.TextColor3 = u24
    TextBox.Font = Enum.Font.Code
    TextBox.TextXAlignment = Enum.TextXAlignment.Center
    TextBox.TextYAlignment = Enum.TextYAlignment.Center
    TextBox.ClearTextOnFocus = true
    TextBox.Parent = u257
    u551._pctBox = TextBox
    u551._pctBoxBg = u257

    TextBox.Focused:Connect(function() -- Line: 142; upvalues: TextBox (val), u19 (upval), u257 (val), u44 (upval)
        TextBox.TextColor3 = u19
        u257.BackgroundColor3 = u44
    end)

    TextBox.FocusLost:Connect(function() -- Line: 147; upvalues: TextBox (val), u551 (val), applyCropSize (val)
        local v1 = tonumber(((TextBox.Text:gsub("%%", "")):gsub("[^%d]", "")))

        if v1 then
            u551._cropPct = math.clamp(v1, 1, 40)
        end

        TextBox.Text = u551._cropPct .. "%"
        applyCropSize()
    end)

    UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 157; upvalues: u551 (val)
        if a2 then
            return
        end

        if a1.KeyCode == Enum.KeyCode.N then
            u551.cropEnabled = not u551.cropEnabled
            u551._cropTop.Visible = u551.cropEnabled
            u551._cropBot.Visible = u551.cropEnabled
        end
    end)

    u551._thirdsBtn = u551:_makeBtn(
        v5,
        3,
        86,
        "RULE OF 1/3",
        function() -- Line: 166; upvalues: u551 (val)
            u551:ToggleThirds()
        end
    )
    u551.nodesHidden = true
    u551._nodesBtn = u551:_makeBtn(
        v5,
        4,
        92,
        "HIDE NODES",
        function() -- Line: 171; upvalues: u551 (val)
            u551.nodesHidden = not u551.nodesHidden

            if u551._pathMode then
                u551._pathMode:SetNodesHidden(u551.nodesHidden)
            end
        end
    )
    local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect")
    DepthOfFieldEffect.FocusDistance = 50
    DepthOfFieldEffect.InFocusRadius = 10
    DepthOfFieldEffect.NearIntensity = 0
    DepthOfFieldEffect.FarIntensity = 1
    DepthOfFieldEffect.Enabled = false
    DepthOfFieldEffect.Parent = Lighting
    u551._dof = DepthOfFieldEffect
    u551.dofEnabled = false
    u551._dofBtn = u551:_makeBtn(
        v5,
        5,
        52,
        "DOF",
        function()
            -- Line: 188
            -- upvalues: u551 (val), DepthOfFieldEffect (val), ContextActionService (upval), UserInputService (upval)
            -- upvalues: u47 (upval)
            u551.dofEnabled = not u551.dofEnabled
            DepthOfFieldEffect.Enabled = u551.dofEnabled

            if not u551.dofEnabled then
                ContextActionService:UnbindAction("FC_DofScroll")
                return
            end

            local v1 = ContextActionService
            local v2 = u47
            local MouseWheel = Enum.UserInputType.MouseWheel

            v1:BindActionAtPriority(
                "FC_DofScroll",
                function(a1, a2, a3) -- Line: 193; upvalues: UserInputService (upval), DepthOfFieldEffect (upval)
                    local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                        or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

                    if not v1 then
                        return Enum.ContextActionResult.Pass
                    end

                    DepthOfFieldEffect.FocusDistance = math.clamp(DepthOfFieldEffect.FocusDistance - a3.Position.Z * 2, 0.1, 1000)

                    return Enum.ContextActionResult.Sink
                end,
                false,
                v2,
                MouseWheel
            )
        end
    )
    u551.broadcastEnabled = false
    u551._broadcastBtn = u551:_makeBtn(
        v5,
        6,
        84,
        "BROADCAST",
        function() -- Line: 211; upvalues: u551 (val)
            u551.broadcastEnabled = not u551.broadcastEnabled

            if u551._onBroadcastChanged then
                u551._onBroadcastChanged(u551.broadcastEnabled)
            end
        end
    )
    u551.shakeEnabled = true
    u551._shakeBtn = u551:_makeBtn(
        v5,
        7,
        62,
        "SHAKE",
        function() -- Line: 217; upvalues: u551 (val)
            u551.shakeEnabled = not u551.shakeEnabled

            if u551._onShakeChanged then
                u551._onShakeChanged(u551.shakeEnabled)
            end
        end
    )
    u551.swayEnabled = false
    u551._swayBtn = u551:_makeBtn(
        v5,
        8,
        56,
        "SWAY",
        function() -- Line: 223; upvalues: u551 (val)
            u551.swayEnabled = not u551.swayEnabled

            if u551._onSwayChanged then
                u551._onSwayChanged(u551.swayEnabled)
            end
        end
    )

    return u551
end

function u54._makeBtn(a1, a2, a3, a4, a5, a6) -- Line: 231; upvalues: u39 (val), u24 (val), u29 (val)
    local TextButton = Instance.new("TextButton")
    TextButton.BackgroundColor3 = u39
    TextButton.BackgroundTransparency = 0.4
    TextButton.BorderSizePixel = 0
    TextButton.Size = UDim2.new(0, a4, 0, 34)
    TextButton.LayoutOrder = a3
    TextButton.Text = a5
    TextButton.TextSize = 10
    TextButton.TextColor3 = u24
    TextButton.Font = Enum.Font.GothamBold
    TextButton.AutoButtonColor = false
    TextButton.Parent = a2
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 4)

    TextButton.MouseButton1Click:Connect(a6)

    TextButton.MouseEnter:Connect(function() -- Line: 247; upvalues: TextButton (val), u29 (upval)
        TextButton.BackgroundTransparency = 0.1
        TextButton.TextColor3 = u29
    end)

    TextButton.MouseLeave:Connect(function() -- Line: 251; upvalues: TextButton (val)
        TextButton.BackgroundTransparency = 0.4
    end)

    return TextButton
end

function u54.UpdateButtons(a1) -- Line: 258; upvalues: u19 (val), u24 (val), u44 (val), u39 (val)
    a1._cropBtn.TextColor3 = a1.cropEnabled and u19 or u24
    a1._cropBtn.BackgroundColor3 = a1.cropEnabled and u44 or u39
    a1._thirdsBtn.TextColor3 = a1.thirdsEnabled and u19 or u24
    a1._thirdsBtn.BackgroundColor3 = a1.thirdsEnabled and u44 or u39
    a1._nodesBtn.TextColor3 = a1.nodesHidden and u19 or u24
    a1._nodesBtn.BackgroundColor3 = a1.nodesHidden and u44 or u39
    a1._pctBox.TextColor3 = a1.cropEnabled and u19 or u24
    a1._pctBoxBg.BackgroundColor3 = a1.cropEnabled and u44 or u39
    a1._dofBtn.TextColor3 = a1.dofEnabled and u19 or u24
    a1._dofBtn.BackgroundColor3 = a1.dofEnabled and u44 or u39
    a1._broadcastBtn.TextColor3 = a1.broadcastEnabled and u19 or u24
    a1._broadcastBtn.BackgroundColor3 = a1.broadcastEnabled and u44 or u39
    a1._shakeBtn.TextColor3 = a1.shakeEnabled and u19 or u24
    a1._shakeBtn.BackgroundColor3 = a1.shakeEnabled and u44 or u39
    a1._swayBtn.TextColor3 = a1.swayEnabled and u19 or u24
    a1._swayBtn.BackgroundColor3 = a1.swayEnabled and u44 or u39
end

function u54.OnBroadcastChanged(a1, a2) -- Line: 284
    a1._onBroadcastChanged = a2
end

function u54.OnShakeChanged(a1, a2) -- Line: 288
    a1._onShakeChanged = a2
end

function u54.SetShakeState(a1, a2) -- Line: 292
    a1.shakeEnabled = a2
end

function u54.OnSwayChanged(a1, a2) -- Line: 296
    a1._onSwayChanged = a2
end

function u54.SetSwayState(a1, a2) -- Line: 300
    a1.swayEnabled = a2
end

function u54:ToggleThirds() -- Line: 304
    self.thirdsEnabled = not self.thirdsEnabled
    self._grid.Visible = self.thirdsEnabled

    return self.thirdsEnabled
end

function u54.SetVisible(a1, a2) -- Line: 310
    a1._cropTop.Visible = a2 and a1.cropEnabled
    a1._cropBot.Visible = a2 and a1.cropEnabled
    a1._grid.Visible = a2 and a1.thirdsEnabled

    if a1._section then
        a1._section.Visible = a2
    end
end

function u54.SetOverlaysVisible(a1, a2) -- Line: 317
    a1._grid.Visible = a2 and a1.thirdsEnabled
end

function u54.Hide(a1) -- Line: 321; upvalues: ContextActionService (val)
    a1.cropEnabled = false
    a1.thirdsEnabled = false
    a1._cropTop.Visible = false
    a1._cropBot.Visible = false
    a1._grid.Visible = false
    a1.nodesHidden = false
    a1.dofEnabled = false

    if a1._dof then
        a1._dof.Enabled = false
        a1._dof:Destroy()

        a1._dof = nil
    end

    a1.broadcastEnabled = false
    a1.shakeEnabled = true
    a1.swayEnabled = false

    ContextActionService:UnbindAction("FC_DofScroll")
end

return u54