-- Script path: game:GetService("ReplicatedStorage").SliderModule
-- Decompile time: 410.79 ms

local u0 = {}
local UserInputService = game:GetService("UserInputService")

game:GetService("GamepadService")

local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")

local function scaleOf(a1) -- Line: 8
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return (math.max(v1, 0.01))
end

local u25 = setmetatable(
    {},
    {__mode = "k"}
)

local function retire(a1) -- Line: 31; upvalues: u25 (val)
    local v1 = u25[a1]

    if v1 then
        for k, v in next, v1.conns do
            v:Disconnect()
        end

        for k2, i in next, v1.cleanup do
            pcall(i)
        end
    end

    v1 = {conns = {}, cleanup = {}}
    u25[a1] = v1

    return v1
end

local u30 = setmetatable(
    {},
    {__mode = "k"}
)
local u34 = setmetatable(
    {},
    {__mode = "k"}
)
local u38 = setmetatable(
    {},
    {__mode = "k"}
)
local u39 = nil

local function showbuttons() -- Line: 56; upvalues: GuiService (val), UserInputService (val)
    return GuiService:IsTenFootInterface()
        or UserInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse
end

local function refreshconsole() -- Line: 60; upvalues: GuiService (val), UserInputService (val), u38 (val)
    local v1 = GuiService:IsTenFootInterface()
        or UserInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse

    for k in next, u38 do
        if not k.Parent then
            u38[k] = nil
        elseif k.Visible ~= v1 then
            k.Visible = v1
        end
    end
end

local function watchconsole() -- Line: 72; upvalues: u39 (ref), UserInputService (val), refreshconsole (val)
    if u39 then
        return
    end

    u39 = true
    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refreshconsole)
end

local function connectactivated(a1, a2) -- Line: 82
    a1.Active = true
    a1.Selectable = true
    local u4 = 0

    local function fire() -- Line: 88; upvalues: u4 (ref), a2 (val)
        local v1 = os.clock()

        if v1 - u4 < 0.05 then
            return
        end

        u4 = v1
        a2()
    end

    a1.Activated:Connect(fire)
    a1.MouseButton1Click:Connect(fire)
end

local function wireconsole(a1)
    -- Line: 103
    -- upvalues: u38 (val), u39 (ref), UserInputService (val), refreshconsole (val), u34 (val), u30 (val)
    local console = a1:FindFirstChild("console")

    if not console then
        return
    end

    a1.Selectable = false
    u38[console] = true

    if not u39 then
        u39 = true
        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refreshconsole)
    end

    refreshconsole()

    if u34[a1] then
        return
    end

    u34[a1] = true
    local v1 = console:FindFirstChild("add")
    local subtract = console:FindFirstChild("subtract")

    if v1 then
        local function u36() -- Line: 125; upvalues: u30 (upval), a1 (val)
            local v1 = u30[a1]

            if v1 then
                v1.step(1)
            end
        end

        v1.Active = true
        v1.Selectable = true
        local u39_2 = 0

        local function fire() -- Line: 88; upvalues: u39_2 (ref), u36 (val)
            local v1 = os.clock()

            if v1 - u39_2 < 0.05 then
                return
            end

            u39_2 = v1
            u36()
        end

        v1.Activated:Connect(fire)
        v1.MouseButton1Click:Connect(fire)
    end

    if subtract then
        local function u52() -- Line: 135; upvalues: u30 (upval), a1 (val)
            local v1 = u30[a1]

            if v1 then
                v1.step(-1)
            end
        end

        subtract.Active = true
        subtract.Selectable = true
        local u56 = 0

        local function fire_2() -- Line: 88; upvalues: u56 (ref), u52 (val)
            local v1 = os.clock()

            if v1 - u56 < 0.05 then
                return
            end

            u56 = v1
            u52()
        end

        subtract.Activated:Connect(fire_2)
        subtract.MouseButton1Click:Connect(fire_2)
    end
end

function u0.Initialize(a1, a2, a3)
    -- Line: 145
    -- upvalues: scaleOf (val), retire (val), RunService (val), u30 (val), wireconsole (val), u0 (val)
    -- types: a1: userdata
    if a3 ~= a3 then
        a3 = 1
    end

    local Slider = a1:WaitForChild("Slider")

    local function width() -- Line: 152; upvalues: a1 (val), scaleOf (upval)
        return a1.AbsoluteSize.X / scaleOf(a1)
    end

    local function height() -- Line: 156; upvalues: a1 (val), scaleOf (upval)
        return a1.AbsoluteSize.Y / scaleOf(a1)
    end

    local function filled() -- Line: 160; upvalues: Slider (val), scaleOf (upval), a1 (val)
        return Slider.AbsoluteSize.X / scaleOf(a1)
    end

    local BackgroundColor3 = Slider.BackgroundColor3
    local UserInputService = game:GetService("UserInputService")
    Slider.Size = UDim2.new(0, a1.AbsoluteSize.Y / scaleOf(a1), 1, 0)
    local v1 = a1.AbsoluteSize.X / scaleOf(a1) / a2 * a3

    ;(game:GetService("TweenService")):Create(
        Slider,
        TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {
            Size = UDim2.new(0, math.clamp(v1, a1.AbsoluteSize.Y / scaleOf(a1), a1.AbsoluteSize.X / (scaleOf(a1))), 1, 0),
        }
    ):Play()

    Slider.Text = tostring(a3)
    local Mouse = game.Players.LocalPlayer:GetMouse()
    local u86 = false
    local u87 = nil
    local u88 = nil
    local u89 = nil
    local u90 = nil
    local u91 = nil
    local v2 = retire(a1)

    table.insert(
        v2.cleanup,
        function() -- Line: 184; upvalues: u86 (ref), u88 (ref)
            u86 = false

            if u88 then
                u88:Disconnect()

                u88 = nil
            end
        end
    )

    local function updateSliderPosition(a1_2)
        -- Line: 193
        -- upvalues: Slider (val), scaleOf (upval), a1 (val), a2 (ref)
        if _G.GARAGE_TUTORIAL_ACTIVE or _G.showing5 then
            return
        end

        local v1 = Slider.AbsoluteSize.X / scaleOf(a1)
        local v2 = a1.AbsoluteSize.X / scaleOf(a1) / a2
        local v3 = math.clamp(v1 + v2 * ((math.ceil(a2 / 100)) * a1_2), 0, a1.AbsoluteSize.X / (scaleOf(a1)))
        local v4 = not (a2 ~= 1) and a1.AbsoluteSize.X / scaleOf(a1)
            or math.round(v3 / v2) * v2
        Slider.Text = tostring((math.round(v4 / v2)))

        ;(game:GetService("TweenService")):Create(
            Slider,
            TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {
                Size = UDim2.new(0, math.clamp(v4, a1.AbsoluteSize.Y / scaleOf(a1), a1.AbsoluteSize.X / (scaleOf(a1))), 1, 0),
            }
        ):Play()

        game.ReplicatedStorage.AmmoCount:FireServer(shared.selectedslot.Value or a1.Parent.Name, Slider.Text)
    end

    local function onGamepadInput(a1_2) -- Line: 213; upvalues: a1 (val), updateSliderPosition (val)
        if a1_2.KeyCode == Enum.KeyCode.Thumbstick2
            and a1.GuiState == Enum.GuiState.Hover then
            local X = a1_2.Position.X

            if 0.1 < (math.abs(X)) then
                updateSliderPosition(X)
            end
        end
    end

    table.insert(
        v2.conns,
        (UserInputService.InputChanged:Connect(function(a1_2)
            -- Line: 222
            -- upvalues: a1 (val), updateSliderPosition (val)
            if a1_2.UserInputType == Enum.UserInputType.Gamepad1
                and a1_2.KeyCode == Enum.KeyCode.Thumbstick2
                and a1_2.KeyCode == Enum.KeyCode.Thumbstick2
                and a1.GuiState == Enum.GuiState.Hover then
                local X = a1_2.Position.X

                if 0.1 < (math.abs(X)) then
                    updateSliderPosition(X)
                end
            end
        end))
    )

    local function onMouseMove(a1_2)
        -- Line: 230
        -- upvalues: u86 (ref), u87 (ref), a1 (val), scaleOf (upval), u90 (ref), a2 (ref), Slider (val), u89 (ref)
        -- upvalues: Mouse (val), u91 (ref), BackgroundColor3 (val)
        if u86 and u87 then
            if _G.GARAGE_TUTORIAL_ACTIVE or _G.showing5 then
                return
            end

            local v1 = a1 and a1.AbsoluteSize.X / scaleOf(a1) or 1

            if v1 <= 0 then
                return
            end

            if not shared.selectedslot then end

            local v2 = math.clamp(u90 + a1_2, 0, v1)
            local v3 = v1 / a2

            if v3 <= 0 then
                return
            end

            local v4 = not (a2 ~= 1) and a1.AbsoluteSize.X / scaleOf(a1)
                or math.round(v2 / v3) * v3
            v2 = math.clamp(math.round(v4 / v3), 1, a2)
            Slider.Text = tostring(v2)

            if v4 ~= u89 then
                (game:GetService("TweenService")):Create(
                    Slider,
                    TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {
                        Size = UDim2.new(0, math.clamp(v4, a1.AbsoluteSize.Y / scaleOf(a1), v1), 1, 0),
                    }
                ):Play()

                u89 = v4
                local X = Mouse.X
                v3 = X < (u91 or Mouse.X)
                local X_3 = Mouse.X
                local v5 = (u91 or Mouse.X) < X_3

                if not (v2 <= 1) then
                    if a2 <= v2 and v5 then
                        Slider.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
                    end
                elseif v3 then
                    Slider.BackgroundColor3 = Color3.fromRGB(200, 100, 100)
                elseif a2 <= v2 and v5 then
                    Slider.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
                end

                ;(game:GetService("TweenService")):Create(
                    Slider,
                    TweenInfo.new(1, Enum.EasingStyle.Linear),
                    {BackgroundColor3 = BackgroundColor3}
                ):Play()
            end

            u91 = Mouse.X
        end
    end

    local function checkInput()
        -- Line: 292
        -- upvalues: u86 (ref), UserInputService (val), Mouse (val), u87 (ref), scaleOf (upval), a1 (val)
        -- upvalues: onMouseMove (val)
        if u86 then
            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
                onMouseMove((Mouse.X - u87) / scaleOf(a1))
            end
        end
    end

    local function onInputEnded(a1_2) -- Line: 316; upvalues: u86 (ref), u87 (ref), a1 (val), Slider (val), u88 (ref)
        if a1_2.UserInputType == Enum.UserInputType.MouseButton1
            or a1_2.UserInputType == Enum.UserInputType.Touch
            or a1_2.UserInputType == Enum.UserInputType.Gamepad1 then
            local v1 = u86
            u86 = false
            u87 = nil

            if v1 then
                game.ReplicatedStorage.AmmoCount:FireServer(shared.selectedslot.Value or a1.Parent.Name, Slider.Text)
            end

            if u88 then
                u88:Disconnect()

                u88 = nil
            end
        end
    end

    u30[a1] = {
        step = function(a1_2) -- Line: 334; upvalues: a2 (ref), a1 (val), scaleOf (upval), Slider (val)
            if _G.GARAGE_TUTORIAL_ACTIVE or _G.showing5 then
                return
            end

            local v1 = a2

            if v1 ~= v1 or v1 < 1 then
                v1 = 1
            end

            local v2 = a1.AbsoluteSize.X / scaleOf(a1) / v1
            local v3 = tonumber(Slider.Text) or 0
            local v4 = math.clamp(v3 + a1_2, 0, v1)

            if v4 == v3 then
                return
            end

            Slider.Text = tostring(v4)
            ;(game:GetService("TweenService")):Create(
                Slider,
                TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                {
                    Size = UDim2.new(0, math.clamp(v4 * v2, a1.AbsoluteSize.Y / scaleOf(a1), a1.AbsoluteSize.X / (scaleOf(a1))), 1, 0),
                }
            ):Play()

            game.ReplicatedStorage.AmmoCount:FireServer(shared.selectedslot and shared.selectedslot.Value or a1.Parent.Name, Slider.Text)
        end,
    }

    wireconsole(a1)

    table.insert(
        v2.conns,
        (a1.InputBegan:Connect(function(a1_2, a2)
            -- Line: 301
            -- upvalues: u86 (ref), u87 (ref), u90 (ref), Slider (val), scaleOf (upval), a1 (val), u88 (ref)
            -- upvalues: RunService (upval), checkInput (val)
            if not a2 then
                if a1_2.UserInputType == Enum.UserInputType.MouseButton1
                    or a1_2.UserInputType == Enum.UserInputType.Touch then
                    u86 = true
                    u87 = a1_2.Position.X
                    u90 = Slider.AbsoluteSize.X / scaleOf(a1)

                    if u88 then
                        u88:Disconnect()
                    end

                    u88 = RunService.Heartbeat:Connect(checkInput)
                end
            end
        end))
    )

    table.insert(v2.conns, (UserInputService.TouchEnded:Connect(onInputEnded)))
    table.insert(v2.conns, (UserInputService.InputEnded:Connect(onInputEnded)))

    function u0.UpdateSlider(a1_2, a2_2)
        -- Line: 383
        -- upvalues: a2 (ref), a3 (ref), a1 (val), scaleOf (upval), Slider (val)
        a3 = a2_2

        if a3 ~= a3 then
            a3 = 1
        end

        local v1 = math.clamp(a1.AbsoluteSize.X / scaleOf(a1) / a1_2 * a3, a1.AbsoluteSize.Y / scaleOf(a1), a1.AbsoluteSize.X / (scaleOf(a1)))

        if v1 ~= v1 or v1 < 1 then
            v1 = a1.AbsoluteSize.Y / scaleOf(a1)
        end

        ;(game:GetService("TweenService")):Create(
            Slider,
            TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Size = UDim2.new(0, v1, 1, 0)}
        ):Play()

        Slider.Text = tostring(a3)
    end
end

return u0