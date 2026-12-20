-- Script path: game:GetService("ReplicatedStorage").SliderModule
-- Decompile time: 33.46 ms

local u0 = {}
local UserInputService = game:GetService("UserInputService")

game:GetService("GamepadService")

local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local u24 = setmetatable(
    {},
    {__mode = "k"}
)

local function retire(a1) -- Line: 10; upvalues: u24 (val)
    local v1 = u24[a1]

    if v1 then
        for k, v in next, v1.conns do
            v:Disconnect()
        end

        for k2, i in next, v1.cleanup do
            pcall(i)
        end
    end

    v1 = {conns = {}, cleanup = {}}
    u24[a1] = v1

    return v1
end

local u29 = setmetatable(
    {},
    {__mode = "k"}
)
local u33 = setmetatable(
    {},
    {__mode = "k"}
)
local u37 = setmetatable(
    {},
    {__mode = "k"}
)
local u38 = nil

local function showbuttons() -- Line: 35; upvalues: GuiService (val), UserInputService (val)
    return GuiService:IsTenFootInterface()
        or UserInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse
end

local function refreshconsole() -- Line: 39; upvalues: GuiService (val), UserInputService (val), u37 (val)
    local v1 = GuiService:IsTenFootInterface()
        or UserInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse

    for k in next, u37 do
        if not k.Parent then
            u37[k] = nil
        elseif k.Visible ~= v1 then
            k.Visible = v1
        end
    end
end

local function watchconsole() -- Line: 51; upvalues: u38 (ref), UserInputService (val), refreshconsole (val)
    if u38 then
        return
    end

    u38 = true
    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refreshconsole)
end

local function connectactivated(a1, a2) -- Line: 61
    a1.Active = true
    a1.Selectable = true
    local u4 = 0

    local function fire() -- Line: 67; upvalues: u4 (ref), a2 (val)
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
    -- Line: 82
    -- upvalues: u37 (val), u38 (ref), UserInputService (val), refreshconsole (val), u33 (val), u29 (val)
    local console = a1:FindFirstChild("console")

    if not console then
        return
    end

    a1.Selectable = false
    u37[console] = true

    if not u38 then
        u38 = true
        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refreshconsole)
    end

    refreshconsole()

    if u33[a1] then
        return
    end

    u33[a1] = true
    local v1 = console:FindFirstChild("add")
    local subtract = console:FindFirstChild("subtract")

    if v1 then
        local function u36() -- Line: 104; upvalues: u29 (upval), a1 (val)
            local v1 = u29[a1]

            if v1 then
                v1.step(1)
            end
        end

        v1.Active = true
        v1.Selectable = true
        local u39 = 0

        local function fire() -- Line: 67; upvalues: u39 (ref), u36 (val)
            local v1 = os.clock()

            if v1 - u39 < 0.05 then
                return
            end

            u39 = v1
            u36()
        end

        v1.Activated:Connect(fire)
        v1.MouseButton1Click:Connect(fire)
    end

    if subtract then
        local function u52() -- Line: 114; upvalues: u29 (upval), a1 (val)
            local v1 = u29[a1]

            if v1 then
                v1.step(-1)
            end
        end

        subtract.Active = true
        subtract.Selectable = true
        local u56 = 0

        local function fire_2() -- Line: 67; upvalues: u56 (ref), u52 (val)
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
    -- Line: 124
    -- upvalues: retire (val), RunService (val), u29 (val), wireconsole (val), u0 (val)
    -- types: a1: userdata
    local Slider = a1:WaitForChild("Slider")
    local BackgroundColor3 = Slider.BackgroundColor3
    local UserInputService = game:GetService("UserInputService")
    Slider.Size = UDim2.new(0, a1.AbsoluteSize.Y, 1, 0)
    local X = a1.AbsoluteSize.X / a2 * a3

    if X ~= X then
        X = a1.AbsoluteSize.X
    end

    ;(game:GetService("TweenService")):Create(
        Slider,
        TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {
            Size = UDim2.new(0, math.clamp(X, a1.AbsoluteSize.Y, a1.AbsoluteSize.X), 1, 0),
        }
    ):Play()

    if a3 == a3 then
        Slider.Text = tostring((math.clamp(a3, 1, (1 / 0))))
    else
        Slider.Text = "1"
    end

    local Mouse = game.Players.LocalPlayer:GetMouse()
    local u74 = false
    local u75 = nil
    local u76 = nil
    local u77 = nil
    local u78 = nil
    local u79 = nil
    local v1 = retire(a1)

    table.insert(
        v1.cleanup,
        function() -- Line: 158; upvalues: u74 (ref), u76 (ref)
            u74 = false

            if u76 then
                u76:Disconnect()

                u76 = nil
            end
        end
    )

    local function updateSliderPosition(a1_2) -- Line: 167; upvalues: Slider (val), a1 (val), a2 (ref)
        local X = Slider.AbsoluteSize.X
        local v1 = a1.AbsoluteSize.X / a2
        local v2 = math.clamp(X + v1 * ((math.max(1, (math.ceil(a2 / 100)))) * a1_2), a1.AbsoluteSize.Y, a1.AbsoluteSize.X)
        local v3 = math.max(not (a2 ~= 1) and a1.AbsoluteSize.X or math.round(v2 / v1) * v1, a1.AbsoluteSize.Y)
        Slider.Text = tostring((math.max(math.round(v3 / v1), 1)))

        game.ReplicatedStorage.AmmoCount:FireServer(not (a1.Parent.Name ~= "Stats") and shared.selectedslot.Value or a1.Parent.Name, Slider.Text)

        ;(game:GetService("TweenService")):Create(
            Slider,
            TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Size = UDim2.new(0, v3, 1, 0)}
        ):Play()
    end

    local function onGamepadInput(a1_2) -- Line: 193; upvalues: a1 (val), updateSliderPosition (val)
        if a1_2.KeyCode == Enum.KeyCode.Thumbstick2
            and a1.GuiState == Enum.GuiState.Hover then
            local X = a1_2.Position.X

            if 0.1 < (math.abs(X)) then
                updateSliderPosition(X)
            end
        end
    end

    table.insert(
        v1.conns,
        (UserInputService.InputChanged:Connect(function(a1_2)
            -- Line: 202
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
        -- Line: 210
        -- upvalues: u74 (ref), u75 (ref), u78 (ref), a1 (val), a2 (ref), Slider (val), u79 (ref), Mouse (val)
        -- upvalues: u77 (ref), BackgroundColor3 (val)
        if u74 and u75 then
            local v1 = math.clamp(u78 + a1_2, 0, a1.AbsoluteSize.X)
            local v2 = a1.AbsoluteSize.X / a2
            local X_2 = not (a2 ~= 1) and a1.AbsoluteSize.X
                or math.round(v1 / v2) * v2
            v1 = math.clamp(math.round(X_2 / v2), 1, (1 / 0))

            if v1 ~= v1 then
                Slider.Text = "1"
                u79 = Mouse.X

                ;(game:GetService("TweenService")):Create(
                    Slider,
                    TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {Size = UDim2.new(0, a1.AbsoluteSize.X, 1, 0)}
                ):Play()

                return
            end

            Slider.Text = tostring(v1)

            if X_2 ~= u77 then
                (game:GetService("TweenService")):Create(
                    Slider,
                    TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {
                        Size = UDim2.new(0, math.clamp(X_2, a1.AbsoluteSize.Y, a1.AbsoluteSize.X), 1, 0),
                    }
                ):Play()

                u77 = X_2
                local X_4 = Mouse.X
                v2 = X_4 < (u79 or Mouse.X)
                local X_6 = Mouse.X
                local v3 = (u79 or Mouse.X) < X_6

                if not (v1 <= 0) then
                    if a2 <= v1 and v3 then
                        Slider.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
                    end
                elseif v2 then
                    Slider.BackgroundColor3 = Color3.fromRGB(200, 100, 100)
                elseif a2 <= v1 and v3 then
                    Slider.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
                end

                ;(game:GetService("TweenService")):Create(
                    Slider,
                    TweenInfo.new(1, Enum.EasingStyle.Linear),
                    {BackgroundColor3 = BackgroundColor3}
                ):Play()
            end

            u79 = Mouse.X
        end
    end

    local function checkInput()
        -- Line: 251
        -- upvalues: u74 (ref), UserInputService (val), Mouse (val), u75 (ref), onMouseMove (val)
        if u74 then
            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
                onMouseMove(Mouse.X - u75)
            end
        end
    end

    local function onInputEnded(a1_2) -- Line: 275; upvalues: u74 (ref), u75 (ref), a1 (val), Slider (val), u76 (ref)
        if a1_2.UserInputType == Enum.UserInputType.MouseButton1
            or a1_2.UserInputType == Enum.UserInputType.Touch
            or a1_2.UserInputType == Enum.UserInputType.Gamepad1 then
            local v1 = u74
            u74 = false
            u75 = nil

            if v1 then
                game.ReplicatedStorage.AmmoCount:FireServer(not (a1.Parent.Name ~= "Stats") and shared.selectedslot.Value or a1.Parent.Name, Slider.Text)
            end

            if u76 then
                u76:Disconnect()

                u76 = nil
            end
        end
    end

    u29[a1] = {
        step = function(a1_2) -- Line: 294; upvalues: a2 (ref), a1 (val), Slider (val)
            local v1 = a2

            if v1 ~= v1 or v1 < 1 then
                v1 = 1
            end

            local v2 = a1.AbsoluteSize.X / v1
            local v3 = tonumber(Slider.Text) or 1
            local v4 = math.clamp(v3 + a1_2, 1, v1)

            if v4 == v3 then
                return
            end

            Slider.Text = tostring(v4)
            ;(game:GetService("TweenService")):Create(
                Slider,
                TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                {
                    Size = UDim2.new(0, math.clamp(v4 * v2, a1.AbsoluteSize.Y, a1.AbsoluteSize.X), 1, 0),
                }
            ):Play()

            game.ReplicatedStorage.AmmoCount:FireServer(not (a1.Parent.Name ~= "Stats") and shared.selectedslot.Value or a1.Parent.Name, Slider.Text)
        end,
    }

    wireconsole(a1)

    table.insert(
        v1.conns,
        (a1.InputBegan:Connect(function(a1, a2)
            -- Line: 260
            -- upvalues: u74 (ref), u75 (ref), u78 (ref), Slider (val), u76 (ref), RunService (upval), checkInput (val)
            if not a2 then
                if a1.UserInputType == Enum.UserInputType.MouseButton1
                    or a1.UserInputType == Enum.UserInputType.Touch then
                    u74 = true
                    u75 = a1.Position.X
                    u78 = Slider.AbsoluteSize.X

                    if u76 then
                        u76:Disconnect()
                    end

                    u76 = RunService.Heartbeat:Connect(checkInput)
                end
            end
        end))
    )

    table.insert(v1.conns, (UserInputService.TouchEnded:Connect(onInputEnded)))
    table.insert(v1.conns, (UserInputService.InputEnded:Connect(onInputEnded)))

    function u0.UpdateSlider(a1_2, a2_2) -- Line: 335; upvalues: a2 (ref), a3 (ref), a1 (val), Slider (val)
        print(a1_2, a2_2)

        a3 = a2_2

        if a3 ~= a3 then
            a3 = 0
        end

        local Y_2 = math.clamp(a1.AbsoluteSize.X / a1_2 * a3, a1.AbsoluteSize.Y, a1.AbsoluteSize.X)

        if Y_2 ~= Y_2 or Y_2 < 0 then
            Y_2 = a1.AbsoluteSize.Y
        end

        ;(game:GetService("TweenService")):Create(
            Slider,
            TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Size = UDim2.new(0, Y_2, 1, 0)}
        ):Play()

        Slider.Text = tostring(a3)
    end
end

return u0