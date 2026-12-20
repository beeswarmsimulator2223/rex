-- Script path: game:GetService("ReplicatedStorage").Freecam.FreecamScriptOld
-- Decompile time: 169.11 ms

local abs = math.abs
local clamp = math.clamp
local exp = math.exp
local rad = math.rad
local sign = math.sign
local sqrt = math.sqrt
local tan = math.tan

Vector3.new()

local u9 = false
local u10 = false
local u11 = true
local u17 = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local GameSettings = UserSettings().GameSettings
local ReplicatedStorage = game.ReplicatedStorage
local TweenService = game:GetService("TweenService")
local fct = ReplicatedStorage:WaitForChild("fct")
local u57 = nil
local u58 = nil
local u59 = false
local CameraShaker = require(script.Parent.CameraShaker)

require(script.Parent.CameraShaker.CameraShakePresets)

local u75 = CameraShaker.new(
    Enum.RenderPriority.Camera.Value,
    function(a1) -- Line: 34
    end
)
local u80 = ReplicatedStorage:WaitForChild("FreeCamShake")
local u81 = false
local u82 = false
local u83 = false
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local CurrentCamera = Workspace.CurrentCamera
;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 52
    -- upvalues: Workspace (val), CurrentCamera (ref)
    local CurrentCamera_2 = Workspace.CurrentCamera

    if CurrentCamera_2 then
        CurrentCamera = CurrentCamera_2
    end
end)

local success, err = pcall(function() -- Line: 63
    return UserSettings():IsUserFeatureEnabled("UserExitFreecamBreaksWithShiftlock")
end)
local u109 = success and err
local Value_2 = Enum.ContextActionPriority.Low.Value
local Value = Enum.ContextActionPriority.High.Value
local u114 = {Enum.KeyCode.LeftAlt, Enum.KeyCode.P}
local u121 = Vector2.new(0.75, 1) * 8
local u122 = 1.5
local u123 = 4
local u124 = {}
u124.__index = u124

function u124.new(a1, a2) -- Line: 93; upvalues: u124 (val)
    local v1 = setmetatable(
        {},
        u124
    )
    v1.f = a1
    v1.p = a2
    v1.v = a2 * 0

    return v1
end

function u124:Update(a2, a3) -- Line: 101; upvalues: exp (val)
    local v1 = self.f * 2 * 3.141592653589793
    local p = self.p
    local v = self.v
    local v2 = a3 - p
    local v3 = exp(-v1 * a2)
    local v4 = a3 + (v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - v) + v) * v3
    self.p = v4
    self.v = v5

    return v4
end

function u124:Reset(a2) -- Line: 118
    self.p = a2
    self.v = a2 * 0
end

local Tournament = script.Parent:WaitForChild("Tournament")
local u138 = Tournament:WaitForChild("Team 1")
local u142 = Tournament:WaitForChild("Team 2")
local CollectionService = game:GetService("CollectionService")
local v1 = CollectionService:GetTagged("cameracontrol")[1]
v1 = CollectionService:GetTagged("top")[1]

v1:WaitForChild("Timer")
v1:WaitForChild("Team 1")
v1:WaitForChild("Team 2")

local Template = u138:WaitForChild("Template")
local u181 = u142:WaitForChild("Template")
local u186 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
local u191 = TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
local Base = Tournament:WaitForChild("Camera"):WaitForChild("Base")

Base:WaitForChild("Left")
Base:WaitForChild("Right")

local u214 = Base:WaitForChild("Spectating")
local u215 = {}
local v2 = {["Team 1"] = Color3.fromRGB(), ["Team 2"] = Color3.fromRGB()}

function makekillfeed() -- Line: 156; upvalues: Tournament (val), LocalPlayer (ref), TweenService (val), u215 (ref)
    local Debris = game:GetService("Debris")
    game:GetService("RunService")

    local Parent = script.Parent
    local Killfeed = Tournament:WaitForChild("Killfeed")
    shared.guiFeedIndex = 1
    local v1 = game.ReplicatedStorage.KillRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
        -- Line: 166
        -- upvalues: LocalPlayer (upval), Parent (val), Killfeed (val), TweenService (upval), Debris (val)
        local v1

        if a5[2] == "Main" then
            v1 = a4
        elseif a5[2] ~= "Missile" then
            v1 = a5[2] .. " " .. a5[3] .. "mm"
        else
            v1 = a5[3] .. "mm"
            a5[1] = "Missile"
        end

        local _shared = shared
        _shared.guiFeedIndex = _shared.guiFeedIndex + 1
        local v2 = nil
        local v3 = nil
        local v4 = nil

        if a1.Name == LocalPlayer.Name then
            v2 = " <font color=\"rgb(220, 140, 0)\">"
        elseif a1.Team == LocalPlayer.Team then
            v2 = " <font color=\"rgb(0, 128, 240)\">"
        elseif a1.Team ~= LocalPlayer.Team then
            v2 = " <font color=\"rgb(240, 70, 70)\">"
        end

        if a2.Name == LocalPlayer.Name then
            v3 = " <font color=\"rgb(220, 140, 0)\">"
        elseif a2.Team == LocalPlayer.Team then
            v3 = " <font color=\"rgb(0, 128, 240)\">"
        elseif a2.Team ~= LocalPlayer.Team then
            v3 = " <font color=\"rgb(240, 70, 70)\">"
        end

        if a3 == "crew" then
            v4 = " 👤 "
        elseif a3 == "ammo" then
            v4 = " 💥 "
        end

        local u61 = game.ReplicatedStorage.KillFeed2:Clone()
        u61.ZIndex = shared.guiFeedIndex
        u61.TextSize = Parent.AbsoluteSize.Y / 70
        u61.Text = v2
            .. a1.DisplayName
                .. "</font>"
                    .. " <font color=\"rgb(200, 200, 200)\">"
                        .. v4
                            .. "</font>"
                                .. v3
                                    .. a2.DisplayName
                                        .. " </font><br /> <font color=\"rgb(200, 200, 200)\">"
                                            .. v1
                                                .. "</font><font color=\"rgb(150, 255, 150)\"> "
                                                    .. a5[1] .. "</font> "

        task.spawn(function() -- Line: 205; upvalues: Killfeed (upval), TweenService (upval)
            local v1, v2, v3
            local _next = next
            local Children, Children_2 = Killfeed:GetChildren()

            for k, v in _next, Children, Children_2 do
                v1 = #Killfeed:GetChildren() - k

                if not (v1 >= 4) then
                    v1 = TweenService
                    v2 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0)
                    v3 = {
                        Position = UDim2.new(0.5, 0, 0.5 + (#Killfeed:GetChildren() + 1 - k) * 1.2, 0),
                    }

                    v1:Create(v, v2, v3):Play()
                else
                    v1 = TweenService
                    v2 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)

                    v1:Create(
                        v,
                        v2,
                        {BackgroundTransparency = 1}
                    ):Play()

                    v1 = TweenService
                    v2 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)

                    v1:Create(
                        v,
                        v2,
                        {TextTransparency = 1}
                    ):Play()

                    task.delay(
                        0.1,
                        function() -- Line: 210; upvalues: v (val)
                            v:Destroy()
                        end
                    )
                end
            end
        end)

        TweenService:Create(
            u61,
            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {BackgroundTransparency = 0.5}
        ):Play()

        TweenService:Create(
            u61,
            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
            {TextTransparency = 0}
        ):Play()

        u61.Parent = Killfeed
        task.delay(
            9.9,
            function() -- Line: 223; upvalues: TweenService (upval), u61 (val)
                TweenService:Create(
                    u61,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                    {BackgroundTransparency = 1}
                ):Play()

                TweenService:Create(
                    u61,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()
            end
        )

        Debris:AddItem(u61, 10)
    end)

    table.insert(u215, v1)
end

function clearconns() -- Line: 233; upvalues: u215 (ref)
    for k, v in pairs(u215) do
        pcall(function() -- Line: 236; upvalues: v (val)
            v:Disconnect()
        end)
    end

    u215 = {}
end

function clearboard() -- Line: 244; upvalues: u138 (val), Template (val), u215 (ref), u142 (val), u181 (val)
    for k, v in pairs(u138:GetChildren()) do
        if v ~= Template and v:IsA("TextButton") then
            if u215[v] then
                u215[v]:Disconnect()

                u215[v] = nil
            end

            v:Destroy()
        end
    end

    for k2, i in pairs(u142:GetChildren()) do
        if i ~= u181 and i:IsA("TextButton") then
            if u215[i] then
                u215[i]:Disconnect()

                u215[i] = nil
            end

            i:Destroy()
        end
    end
end

function makeboard()
    -- Line: 268
    -- upvalues: Players (val), u215 (ref), LocalPlayer (ref), Template (val), u181 (val), fct (val), u214 (val)
    -- upvalues: u57 (ref), TweenService (val), u191 (val), u58 (ref), u186 (val)
    local BackgroundColor3, ClanInfo, Parent, v1, v2, v3, v4

    for k, v in pairs(Players:GetPlayers()) do
        v1 = (v:GetAttributeChangedSignal("ref")):Connect(function() -- Line: 272
            clearconns()
            clearboard()
            makeboard()
        end)
        table.insert(u215, v1)

        if not v:GetAttribute("ref") and v.Team then
            if v.Team ~= LocalPlayer.Team then
                u60 = u181:Clone()
            else
                local u60 = Template:Clone()

                if not u60 then
                    u60 = u181:Clone()
                end
            end

            u60.Name = v.Name
            u60.Player.Text = v.DisplayName
            ClanInfo = u60.ClanInfo
            v2 = v:GetAttribute("tag") and ("[%*]"):format((v:GetAttribute("tag"))) or ""
            ClanInfo.Text = v2
            v1 = (v:GetPropertyChangedSignal("Team")):Connect(function() -- Line: 293
                clearconns()
                clearboard()
                makeboard()
            end)

            table.insert(u215, v1)

            if not v:GetAttribute("tag") then
                task.spawn(function() -- Line: 302; upvalues: v (val), u60 (val)
                    repeat
                        task.wait()
                    until v:GetAttribute("tag")

                    if v and u60 and u60:FindFirstChild("ClanInfo") then
                        u60.ClanInfo.Text = ("[%*]"):format((v:GetAttribute("tag")))
                    end
                end)
            end

            v1 = u60.MouseButton1Click:Connect(function()
                -- Line: 313
                -- upvalues: fct (upval), v (val), u214 (upval), u57 (upval), u60 (val), u215 (upval)
                -- upvalues: TweenService (upval), u191 (upval), u58 (upval)
                fct:Invoke((workspace.Vehicles:FindFirstChild((("Chassis%*"):format(v.Name)))))

                u214.Text = v.DisplayName

                if u57 ~= workspace.Vehicles:FindFirstChild((("Chassis%*"):format(v.Name))) then
                    u60.UIStroke.Color = Color3.fromRGB()
                    u60.UIStroke.Transparency = 0.79
                    u60.UIStroke.Thickness = 2

                    return
                end

                u60.UIStroke.Color = Color3.fromRGB(255, 255, 255)
                u60.UIStroke.Transparency = 0.1
                u60.UIStroke.Thickness = 3

                if u215.clicktween then
                    task.cancel(u215.clicktween)
                end

                u215.clicktween = task.spawn(function()
                    -- Line: 326
                    -- upvalues: TweenService (upval), u191 (upval), u60 (upval), u58 (upval), u57 (upval)
                    task.wait(1)

                    if workspace.CurrentCamera:FindFirstChild("refhighlight") then
                        TweenService:Create(
                            workspace.CurrentCamera.refhighlight,
                            u191,
                            {OutlineTransparency = 1}
                        ):Play()
                    end

                    local v1 = TweenService:Create(
                        u60.UIStroke,
                        u191,
                        {Transparency = 0.79, Thickness = 2, Color = Color3.fromRGB()}
                    )
                    v1:Play()
                    v1.Completed:Wait()

                    if workspace.CurrentCamera:FindFirstChild("refhighlight") then
                        workspace.CurrentCamera.refhighlight:Destroy()
                    end

                    u58 = nil
                    u57 = nil
                end)
            end)
            v2 = Players.PlayerRemoving:Connect(function(a1) -- Line: 351; upvalues: v (val)
                if a1 == v then
                    clearconns()
                    clearboard()
                    makeboard()
                end
            end)
            v3 = workspace.Vehicles.ChildAdded:Connect(function(a1)
                -- Line: 359
                -- upvalues: v (val), LocalPlayer (upval), Template (upval), u181 (upval), TweenService (upval)
                -- upvalues: u60 (val), u186 (upval)
                if a1.Name == ("Chassis%*"):format(v.Name) then
                    local BackgroundColor3 = not (v.Team ~= LocalPlayer.Team)
                        and Template.BackgroundColor3
                        or u181.BackgroundColor3
                    TweenService:Create(
                        u60,
                        u186,
                        {BackgroundColor3 = BackgroundColor3}
                    ):Play()
                end
            end)
            v4 = workspace.Vehicles.ChildRemoved:Connect(function(a1)
                -- Line: 367
                -- upvalues: v (val), TweenService (upval), u60 (val), u186 (upval)
                if a1.Name == ("Chassis%*"):format(v.Name) then
                    TweenService:Create(
                        u60,
                        u186,
                        {BackgroundColor3 = Color3.fromRGB(91, 91, 91)}
                    ):Play()
                end
            end)

            if not workspace.Vehicles:FindFirstChild((("Chassis%*"):format(v.Name))) then
                u60.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
            else
                BackgroundColor3 = not (v.Team ~= LocalPlayer.Team)
                    and Template.BackgroundColor3
                    or u181.BackgroundColor3
                u60.BackgroundColor3 = BackgroundColor3
            end

            Parent = not (v.Team ~= LocalPlayer.Team) and Template.Parent
                or u181.Parent
            u60.Parent = Parent
            u60.Visible = true

            table.insert(u215, v2)
            table.insert(u215, v1)
            table.insert(u215, v3)
            table.insert(u215, v4)
        end
    end

    u215.plradded = Players.PlayerAdded:Connect(function(a1)
        -- Line: 391
        -- upvalues: LocalPlayer (upval), Template (upval), u181 (upval), u215 (upval), fct (upval), u214 (upval)
        -- upvalues: u57 (upval), TweenService (upval), u191 (upval), u58 (upval), Players (upval), u186 (upval)
        task.spawn(function()
            -- Line: 392
            -- upvalues: a1 (val), LocalPlayer (upval), Template (upval), u181 (upval), u215 (upval), fct (upval)
            -- upvalues: u214 (upval), u57 (upval), TweenService (upval), u191 (upval), u58 (upval), Players (upval)
            -- upvalues: u186 (upval)
            local u15

            repeat
                task.wait()
            until a1.Team

            if a1.Team ~= LocalPlayer.Team then
                u15 = u181:Clone()
            else
                u15 = Template:Clone()

                if not u15 then
                    u15 = u181:Clone()
                end
            end

            u15.Name = a1.Name
            u15.Player.Text = a1.DisplayName
            local ClanInfo = u15.ClanInfo
            local v1 = a1:GetAttribute("tag") and ("[%*]"):format((a1:GetAttribute("tag"))) or ""
            ClanInfo.Text = v1
            local v2 = (a1:GetPropertyChangedSignal("Team")):Connect(function() -- Line: 401
                clearconns()
                clearboard()
                makeboard()
            end)

            table.insert(u215, v2)

            if not a1:GetAttribute("tag") then
                task.spawn(function() -- Line: 410; upvalues: a1 (upval), u15 (val)
                    repeat
                        task.wait()
                    until a1:GetAttribute("tag")

                    if a1 and u15 and u15:FindFirstChild("ClanInfo") then
                        u15.ClanInfo.Text = ("[%*]"):format((a1:GetAttribute("tag")))
                    end
                end)
            end

            v2 = u15.MouseButton1Click:Connect(function()
                -- Line: 421
                -- upvalues: fct (upval), a1 (upval), u214 (upval), u57 (upval), u15 (val), u215 (upval)
                -- upvalues: TweenService (upval), u191 (upval), u58 (upval)
                fct:Invoke((workspace.Vehicles:FindFirstChild((("Chassis%*"):format(a1.Name)))))

                u214.Text = a1.DisplayName

                if u57 ~= workspace.Vehicles:FindFirstChild((("Chassis%*"):format(a1.Name))) then
                    u15.UIStroke.Color = Color3.fromRGB()
                    u15.UIStroke.Transparency = 0.79
                    u15.UIStroke.Thickness = 2

                    return
                end

                u15.UIStroke.Color = Color3.fromRGB(255, 255, 255)
                u15.UIStroke.Transparency = 0.1
                u15.UIStroke.Thickness = 3

                if u215.clicktween then
                    task.cancel(u215.clicktween)
                end

                u215.clicktween = task.spawn(function()
                    -- Line: 434
                    -- upvalues: TweenService (upval), u191 (upval), u15 (upval), u58 (upval), u57 (upval)
                    task.wait(1)

                    if workspace.CurrentCamera:FindFirstChild("refhighlight") then
                        TweenService:Create(
                            workspace.CurrentCamera.refhighlight,
                            u191,
                            {OutlineTransparency = 1}
                        ):Play()
                    end

                    local v1 = TweenService:Create(
                        u15.UIStroke,
                        u191,
                        {Transparency = 0.79, Thickness = 2, Color = Color3.fromRGB()}
                    )
                    v1:Play()
                    v1.Completed:Wait()

                    if workspace.CurrentCamera:FindFirstChild("refhighlight") then
                        workspace.CurrentCamera.refhighlight:Destroy()
                    end

                    u58 = nil
                    u57 = nil
                end)
            end)
            v1 = Players.PlayerRemoving:Connect(function(a1_2) -- Line: 460; upvalues: a1 (upval)
                if a1_2 == a1 then
                    clearconns()
                    clearboard()
                    makeboard()
                end
            end)
            local v3 = workspace.Vehicles.ChildAdded:Connect(function(a1_2)
                -- Line: 468
                -- upvalues: a1 (upval), LocalPlayer (upval), Template (upval), u181 (upval), TweenService (upval)
                -- upvalues: u15 (val), u186 (upval)
                if a1_2.Name == ("Chassis%*"):format(a1.Name) then
                    local BackgroundColor3 = not (a1.Team ~= LocalPlayer.Team)
                        and Template.BackgroundColor3
                        or u181.BackgroundColor3
                    TweenService:Create(
                        u15,
                        u186,
                        {BackgroundColor3 = BackgroundColor3}
                    ):Play()
                end
            end)
            local v4 = workspace.Vehicles.ChildRemoved:Connect(function(a1_2)
                -- Line: 476
                -- upvalues: a1 (upval), TweenService (upval), u15 (val), u186 (upval)
                if a1_2.Name == ("Chassis%*"):format(a1.Name) then
                    TweenService:Create(
                        u15,
                        u186,
                        {BackgroundColor3 = Color3.fromRGB(91, 91, 91)}
                    ):Play()
                end
            end)

            if not workspace.Vehicles:FindFirstChild((("Chassis%*"):format(a1.Name))) then
                u15.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
            else
                local BackgroundColor3 = not (a1.Team ~= LocalPlayer.Team)
                    and Template.BackgroundColor3
                    or u181.BackgroundColor3
                u15.BackgroundColor3 = BackgroundColor3
            end

            local Parent = not (a1.Team ~= LocalPlayer.Team) and Template.Parent
                or u181.Parent
            u15.Parent = Parent
            u15.Visible = true

            table.insert(u215, v1)
            table.insert(u215, v2)
            table.insert(u215, v3)
            table.insert(u215, v4)
        end)
    end)
    u215.plrremoved = Players.PlayerRemoving:Connect(function(a1) -- Line: 500
        clearconns()
        clearboard()
        makeboard()
    end)
end

task.spawn(function() -- Line: 509; upvalues: LocalPlayer (ref), Tournament (val)
    repeat
        task.wait(0.5)
    until LocalPlayer:GetAttribute("ref")

    clearconns()
    clearboard()
    makeboard()
    makekillfeed()

    local u16 = nil

    if _G.capsrefresh then
        task.cancel(_G.capsrefresh)

        _G.capsrefresh = nil
    end

    local __G = _G
    __G.capsrefresh = task.spawn(function() -- Line: 524; upvalues: LocalPlayer (upval), u16 (ref), Tournament (upval)
        local Caps, GameGui

        while task.wait(0.5) do
            if _G.tournamentmode and LocalPlayer:GetAttribute("ref") then
                GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")

                if not GameGui then
                    warn("no gamegui")
                    return
                end

                Caps = GameGui:FindFirstChild("Caps")

                if not Caps then
                    warn("no caps frame")
                    return
                end

                if u16 then
                    u16:Destroy()

                    u16 = nil
                end

                u16 = Caps:Clone()
                u16.Parent = Tournament
                u16.Position = UDim2.new(0.5, 0, 0.055, 0)
                continue
            end

            if u16 then
                u16:Destroy()

                u16 = nil
            end
        end
    end)
end)

local u235 = Vector3.new()
local u237 = Vector2.new()
local u238 = 0
local u244 = u124.new(u122, (Vector3.new()))
local u249 = u124.new(1, Vector2.new())
local u253 = u124.new(u123, 0)
local u258 = u124.new(2, (Vector3.new()))
local u263 = u124.new(1, (Vector3.new()))
local u268 = u124.new(1, (Vector3.new()))
local u269 = 1
local u271 = Vector3.new()
local u272 = {}

local function fCurve(a1) -- Line: 578; upvalues: exp (val)
    return (exp(2 * a1) - 1) / 6.38905609893065
end

local function fDeadzone(a1) -- Line: 582; upvalues: exp (val)
    return (exp(2 * ((a1 - 0.15) / 0.85)) - 1) / 6.38905609893065
end

local function thumbstickCurve(a1) -- Line: 586; upvalues: sign (val), abs (val), exp (val), clamp (val)
    return (sign(a1)) * clamp((exp(2 * ((abs(a1) - 0.15) / 0.85)) - 1) / 6.38905609893065, 0, 1)
end

local u280 = {
    ButtonX = 0,
    ButtonY = 0,
    DPadDown = 0,
    DPadUp = 0,
    ButtonL2 = 0,
    ButtonR2 = 0,
}
u280.Thumbstick1 = Vector2.new()
u280.Thumbstick2 = Vector2.new()
local u285 = {
    W = 0,
    A = 0,
    S = 0,
    D = 0,
    E = 0,
    Q = 0,
    U = 0,
    H = 0,
    J = 0,
    K = 0,
    I = 0,
    Y = 0,
    Up = 0,
    Down = 0,
    LeftShift = 0,
    RightShift = 0,
    LeftBracket = 0,
    RightBracket = 0,
    LeftControl = 0,
}
local u286 = {MouseWheel = 0}
u286.Delta = Vector2.new()
local u293 = Vector2.new(1, 1) * 0.04908738521234052
local u298 = Vector2.new(1, 1) * 0.39269908169872414

function u272.Vel(a1)
    -- Line: 638
    -- upvalues: u269 (ref), u285 (val), clamp (val), thumbstickCurve (ref), u280 (val), UserInputService (val)
    u269 = clamp(u269 + a1 * (u285.Up - u285.Down) * 0.75, 0.01, 50)
    local v1 = (Vector3.new(thumbstickCurve(u280.Thumbstick1.X), (thumbstickCurve(u280.ButtonR2)) - thumbstickCurve(u280.ButtonL2), (thumbstickCurve(-u280.Thumbstick1.Y))))
        * Vector3.new(1, 1, 1)
    local v2 = (Vector3.new(u285.D - u285.A + u285.K - u285.H, u285.E - u285.Q + u285.I - u285.Y, u285.S - u285.W + u285.J - u285.U))
        * Vector3.new(1, 1, 1)
    local v3 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    local v4 = v1 + v2

    return v4 * (u269 * (if not v3 then 1 else 0.25))
end

function u272.Pan(a1) -- Line: 658; upvalues: thumbstickCurve (ref), u280 (val), u298 (val), u286 (val), u293 (val)
    local v1 = (Vector2.new(thumbstickCurve(u280.Thumbstick2.Y), thumbstickCurve(-u280.Thumbstick2.X)))
        * u298
    local v2 = u286.Delta * u293
    u286.Delta = Vector2.new()

    return v1 + v2
end

function u272.Fov(a1) -- Line: 668; upvalues: u280 (val), u286 (val)
    local v1 = (u280.ButtonX - u280.ButtonY) * 0.25
    local v2 = u286.MouseWheel * 0.25
    u286.MouseWheel = 0

    return v1 + v2
end

local function Keypress(a1, a2, a3) -- Line: 676; upvalues: u285 (val)
    local Name = a3.KeyCode.Name
    u285[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1

    return Enum.ContextActionResult.Sink
end

local function GpButton(a1, a2, a3) -- Line: 681; upvalues: u280 (val)
    local Name = a3.KeyCode.Name
    u280[Name] = if a2 ~= Enum.UserInputState.Begin then 0 else 1

    return Enum.ContextActionResult.Sink
end

local function MousePan(a1, a2, a3) -- Line: 686; upvalues: u286 (val)
    local Delta = a3.Delta
    u286.Delta = Vector2.new(-Delta.y, -Delta.x)

    return Enum.ContextActionResult.Sink
end

local function Thumb(a1, a2, a3) -- Line: 692; upvalues: u280 (val)
    u280[a3.KeyCode.Name] = a3.Position
    return Enum.ContextActionResult.Sink
end

local function Trigger(a1, a2, a3) -- Line: 697; upvalues: u280 (val)
    u280[a3.KeyCode.Name] = a3.Position.z
    return Enum.ContextActionResult.Sink
end

local function MouseWheel(a1, a2, a3) -- Line: 702; upvalues: u286 (val)
    u286[a3.UserInputType.Name] = -a3.Position.z
    return Enum.ContextActionResult.Sink
end

local function Zero(a1) -- Line: 707
    for k, v in pairs(a1) do
        a1[k] = v * 0
    end
end

function u272.StartCapture()
    -- Line: 713
    -- upvalues: u17 (val), Keypress (val), Value (val), MousePan (val), MouseWheel (val), GpButton (val), Trigger (val)
    -- upvalues: Thumb (val)
    u17:BindActionAtPriority("FreecamKeyboard", Keypress, false, Value, Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.E, Enum.KeyCode.Q, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.X, Enum.KeyCode.Z)
    u17:BindActionAtPriority("FreecamMousePan", MousePan, false, Value, Enum.UserInputType.MouseMovement)
    u17:BindActionAtPriority("FreecamMouseWheel", MouseWheel, false, Value, Enum.UserInputType.MouseWheel)
    u17:BindActionAtPriority("FreecamGamepadButton", GpButton, false, Value, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonY)
    u17:BindActionAtPriority("FreecamGamepadTrigger", Trigger, false, Value, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2)
    u17:BindActionAtPriority("FreecamGamepadThumbstick", Thumb, false, Value, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2)
end

function u272.StopCapture() -- Line: 728; upvalues: u269 (ref), u280 (val), u285 (val), u286 (val), u17 (val)
    u269 = 1
    local v1 = u280

    for k, v in pairs(v1) do
        v1[k] = v * 0
    end

    v1 = u285

    for k2, i in pairs(v1) do
        v1[k2] = i * 0
    end

    v1 = u286

    for k3, j in pairs(v1) do
        v1[k3] = j * 0
    end

    u17:UnbindAction("FreecamKeyboard")
    u17:UnbindAction("FreecamMousePan")
    u17:UnbindAction("FreecamMouseWheel")
    u17:UnbindAction("FreecamGamepadButton")
    u17:UnbindAction("FreecamGamepadTrigger")
    u17:UnbindAction("FreecamGamepadThumbstick")
end

local function GetFocusDistance(a1)
    -- Line: 743
    -- upvalues: CurrentCamera (ref), u238 (ref), tan (val), Workspace (val)
    local magnitude, v1, v2, v3, v4
    local ViewportSize = CurrentCamera.ViewportSize
    local v5 = tan(u238 / 2) * 2
    local v6 = ViewportSize.x / ViewportSize.y * v5
    local rightVector = a1.rightVector
    local upVector = a1.upVector
    local lookVector = a1.lookVector
    local unit_2 = Vector3.new()
    local v7 = 512

    for i = 0, 1, 0.5 do
        for j = 0, 1, 0.5 do
            v1 = (i - 0.5) * v6
            v2 = (j - 0.5) * v5
            v3 = rightVector * v1 - upVector * v2 + lookVector
            v2 = a1.p + v3 * 0.1
            _, v4 = Workspace:FindPartOnRay((Ray.new(v2, v3.unit * v7)))
            magnitude = (v4 - v2).magnitude

            if magnitude < v7 then
                v7 = magnitude
                unit_2 = v3.unit
            end
        end
    end

    return lookVector:Dot(unit_2) * v7
end

local function segmentRay(a1, a2, a3) -- Line: 773
    local Unit, v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7, v8, v9 = a2, a1, a3

    for i = 1, 30 do
        Unit = (v7.Position - v8.Position).Unit
        v1 = if v4 then
            Ray.new(v4, Unit * v9)
        else
            Ray.new(v8.Position, Unit * v9)
        v2, v3 = workspace:FindPartOnRay(v1)
        v5 = v2
        v6 = v3

        if v5 then
            return v5, v6
        end

        v4 = v6
    end

    return v5, v6
end

local Attachment = Instance.new("Attachment")
local u320 = Vector3.new()
local u322 = Vector3.new()
local u324 = Vector3.new()

local function CreateNodePart() -- Line: 798
    local v1 = script.Parent:WaitForChild("Node"):Clone()
    v1.Anchored = true
    v1.CanCollide = false

    return v1
end

local u326 = false
local u327 = {}
local u328 = 1
local u329 = 0
local u331 = Vector3.new()
local u333 = tick()
local u334 = 0
local u335 = 0
lateralSpring = u124.new(0.4, (Vector3.new()))
local u341 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
    Enum.KeyCode.Six,
    Enum.KeyCode.Seven,
    Enum.KeyCode.Eight,
    Enum.KeyCode.Nine,
    Enum.KeyCode.Zero,
}
local u352 = {}
local u353 = false
local u354 = nil
local u355 = nil
local u356 = nil

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 831
    -- upvalues: segmentRay (val), u322 (ref), CurrentCamera (ref), u320 (ref), Attachment (val), u9 (ref), u10 (ref)
    -- upvalues: u353 (ref), LocalPlayer (ref), Tournament (val), u341 (val), UserInputService (val), u355 (ref)
    -- upvalues: u352 (val), u335 (ref), u269 (ref), u328 (ref), u329 (ref), u356 (ref), u354 (ref)
    local KeyCode, v1, v2

    if a2 then
        return
    end

    if a1.KeyCode ~= Enum.KeyCode.F and a1.KeyCode ~= Enum.KeyCode.H then
        if a1.KeyCode == Enum.KeyCode.R and u353 and LocalPlayer:GetAttribute("tps") then
            local BillboardGui, Value, yom

            if _G.tournamentmode == nil then
                _G.tournamentmode = false
            end

            _G.tournamentmode = not _G.tournamentmode
            game.StarterGui:SetCore(
                "SendNotification",
                {
                    Title = "Tournament Mode",
                    Icon = "",
                    Duration = 3,
                    Text = tostring(_G.tournamentmode),
                }
            )

            v1 = workspace.Vehicles:FindFirstChild((("Chassis%*"):format(LocalPlayer.Name)))

            if v1 then
                for k, v in pairs(v1.PrimaryPart:GetChildren()) do
                    if v.Name == "AttachCrosshair" then
                        for k2, i in pairs(v:GetChildren()) do
                            if i:IsA("BillboardGui") then
                                i.Enabled = not _G.tournamentmode
                            end
                        end
                    end
                end
            end

            if LocalPlayer:GetAttribute("ref") then
                Tournament.Visible = _G.tournamentmode
                script.Parent.Enabled = _G.tournamentmode

                if #workspace.CapPoints:GetChildren() - 1 ~= 0
                    and #workspace.CapPoints:GetChildren() - 1 ~= 1
                    and #workspace.CapPoints:GetChildren() - 1 ~= 2
                    and #workspace.CapPoints:GetChildren() - 1 ~= 3 then end

                if Tournament then
                    v1 = Tournament:WaitForChild("Top"):WaitForChild("Mode")
                    v1.Text = workspace:GetAttribute("gamemode")
                end
            end

            local _next = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k3, j in _next, Children, Children_2 do
                yom = j:FindFirstChild("yom", true)

                if yom then
                    Value = j:WaitForChild("Owner").Value

                    if Value then
                        yom.BillboardGui.Enabled = _G.tournamentmode
                        BillboardGui = yom.BillboardGui

                        if _G.tournamentmode ~= nil then
                            if Value:GetAttribute("ref") then
                                BillboardGui.Enabled = false
                            elseif _G.tournamentmode then
                                BillboardGui.AlwaysOnTop = true
                                BillboardGui.MaxDistance = (1 / 0)
                                BillboardGui.Size = UDim2.new(10, 80, 2, 16)
                            elseif Value.Team ~= LocalPlayer.Team then
                                BillboardGui.AlwaysOnTop = false
                                BillboardGui.Size = UDim2.new(5, 0, 1, 0)
                                BillboardGui.MaxDistance = 357
                            else
                                BillboardGui.AlwaysOnTop = true
                                BillboardGui.Size = UDim2.new(10, 80, 2, 16)
                                BillboardGui.MaxDistance = (1 / 0)
                            end
                        end
                    end
                end
            end
        end

        if u353 and table.find(u341, a1.KeyCode) then
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
                if not positionHistory or not positionHistory.offset then
                    u355 = CurrentCamera.CFrame.Position
                end

                v1 = Attachment.Parent
                    and Attachment.Parent.CFrame:PointToObjectSpace(CurrentCamera.CFrame.Position)
                    or u355
                KeyCode = a1.KeyCode
                u352[KeyCode] = {
                    CFrame = CurrentCamera.CFrame,
                    Focus = CurrentCamera.Focus,
                    FieldOfView = CurrentCamera.FieldOfView,
                    CameraRoll = u335,
                    NavSpeed = u269,
                    CurrentNodeIndex = u328,
                    PathProgress = u329,
                    Offset = v1,
                    waspresetpos = v1 == u355,
                }

                if u355 then
                    u355 = nil
                end

                warn((("saved [%*]"):format((tostring(a1.KeyCode):split("."))[3])))

                return
            end

            if u352[a1.KeyCode] then
                v1 = u352[a1.KeyCode]
                u356 = a1.KeyCode
                u354 = v1

                print((("loaded [%*]"):format((tostring(a1.KeyCode):split("."))[3])))

                return
            end

            warn("no saved point")
        end

        return
    end

    v1, v2 = segmentRay(workspace.CurrentCamera.CFrame, workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -6000), 200)

    if v1 then
        u322 = CurrentCamera.CFrame.Position - v2
        u320 = v2
        Attachment.Parent = v1
        Attachment.WorldPosition = v2
    end

    if Attachment and Attachment.Parent then
        positionHistory = {
            offset = Attachment.Parent.CFrame:PointToObjectSpace(CurrentCamera.CFrame.Position),
            velocity = Vector3.new(),
        }

        if a1.KeyCode == Enum.KeyCode.F then
            u9 = true
            u10 = false
        elseif a1.KeyCode == Enum.KeyCode.H then
            u9 = false
            u10 = true
        end

        if u353 and table.find(u341, a1.KeyCode) then
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
                if not positionHistory or not positionHistory.offset then
                    u355 = CurrentCamera.CFrame.Position
                end

                v1 = Attachment.Parent
                    and Attachment.Parent.CFrame:PointToObjectSpace(CurrentCamera.CFrame.Position)
                    or u355
                KeyCode = a1.KeyCode
                u352[KeyCode] = {
                    CFrame = CurrentCamera.CFrame,
                    Focus = CurrentCamera.Focus,
                    FieldOfView = CurrentCamera.FieldOfView,
                    CameraRoll = u335,
                    NavSpeed = u269,
                    CurrentNodeIndex = u328,
                    PathProgress = u329,
                    Offset = v1,
                    waspresetpos = v1 == u355,
                }

                if u355 then
                    u355 = nil
                end

                warn((("saved [%*]"):format((tostring(a1.KeyCode):split("."))[3])))

                return
            end

            if u352[a1.KeyCode] then
                v1 = u352[a1.KeyCode]
                u356 = a1.KeyCode
                u354 = v1

                print((("loaded [%*]"):format((tostring(a1.KeyCode):split("."))[3])))

                return
            end

            warn("no saved point")
        end
    end
end)

local u365 = Vector3.new()

local function StepFreecam()
    -- Line: 998
    -- upvalues: UserInputService (val), u326 (ref), u333 (ref), u334 (ref), u122 (ref), u123 (ref), u253 (val)
    -- upvalues: u244 (val), u335 (ref), u272 (val), u249 (val), u238 (ref), rad (val), tan (val), sqrt (val)
    -- upvalues: clamp (val), u237 (ref), u11 (ref), u121 (val), CurrentCamera (ref), Attachment (val), u354 (ref)
    -- upvalues: u352 (val), u356 (ref), u235 (ref), u327 (val), u10 (ref), u328 (ref), u329 (ref), u331 (ref)
    -- upvalues: u83 (ref), u324 (ref), u81 (ref), u271 (ref), u365 (ref), u75 (val), u269 (ref), GetFocusDistance (val)
    local v1, v2, v3, v4, v5

    if not _G.tournamentmode
        and UserInputService:IsKeyDown(Enum.KeyCode.F)
        and not lastTrailToggle then
        trailMode = not trailMode
        u326 = false

        if not trailMode then
            positionHistory = nil
        end
    end

    lastTrailToggle = UserInputService:IsKeyDown(Enum.KeyCode.F)
    local v6 = tick()
    local v7 = v6 - u333
    u333 = v6

    if UserInputService:IsKeyDown(Enum.KeyCode.X) then
        u334 = u334 - 0.008726646259971648 * v7 * (u122 * 2)
        u334 = math.max(u334, -0.05235987755982988)
    elseif not UserInputService:IsKeyDown(Enum.KeyCode.Z) then
        u334 = u334 * (1 - u122 * 0.01)
    else
        u334 = u334 + 0.008726646259971648 * v7 * (u122 * 2)
        u334 = math.min(u334, 0.05235987755982988)
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.Minus) then
        u123 = math.min(u123 + v7 * 0.5, 8)
        u253.f = u123
    elseif UserInputService:IsKeyDown(Enum.KeyCode.Equals)
        or UserInputService:IsKeyDown(Enum.KeyCode.Plus) then
        u123 = math.max(u123 - v7 * 0.5, 0.1)
        u253.f = u123
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.LeftBracket) then
        u122 = math.min(u122 + v7 * 0.5, 2.5)
        u244.f = u122
    elseif UserInputService:IsKeyDown(Enum.KeyCode.RightBracket) then
        u122 = math.max(u122 - v7 * 0.5, 0.1)
        u244.f = u122
    end

    u334 = u334 * (1 - u122 * 0.005)
    u335 = u335 + u334
    u335 = (u335 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
    v6 = u244:Update(v7, (u272.Vel(v7)))
    local v8 = u249:Update(v7, (u272.Pan(v7)))
    local v9 = u253:Update(v7, (u272.Fov(v7)))
    local v10 = sqrt(0.7002075382097097 / tan((rad(u238 / 2))))
    u238 = clamp(u238 + v9 * 300 * (v7 / v10), 1, 120)
    local v11 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)

    if not u11 then
        v2 = v8 * u121 * (v7 / v10)
        u237 = u237 + v2
    else
        v2 = (Vector2.new(v8.x, v8.y)) * u121 * (v7 / v10)
        v3 = CFrame.fromEulerAnglesYXZ(v2.x, 0, 0)
        v4 = CFrame.fromEulerAnglesYXZ(0, v2.y, 0)
        u237 = Vector2.new((CFrame.new((Vector3.new())) * v11 * v3 * v4):toEulerAnglesYXZ())
    end

    u237 = Vector2.new(clamp(u237.x, -1.5707963267948966, 1.5707963267948966), u237.y % 6.283185307179586)
    u238 = clamp(u238 + v9 * 300 * (v7 / v10), 1, 120)
    v2 = nil

    if trailMode then
        if UserInputService:IsKeyDown(Enum.KeyCode.Minus) then
            local _lateralSpring = lateralSpring
            _lateralSpring.f = math.min(lateralSpring.f + v7 * 0.5, 3)
        elseif UserInputService:IsKeyDown(Enum.KeyCode.Equals)
            or UserInputService:IsKeyDown(Enum.KeyCode.Plus) then
            local _lateralSpring_2 = lateralSpring
            _lateralSpring_2.f = math.max(lateralSpring.f - v7 * 0.5, 0.1)
        end

        v11 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
        v10 = v11:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)
        positionHistory.velocity = positionHistory.velocity + v10
        v10 = CurrentCamera.CFrame.Position + positionHistory.velocity
        v9 = Attachment.Parent.CFrame:PointToWorldSpace(positionHistory.offset)
        v8 = lateralSpring:Update(v7, v9 - v10)

        if not u354 or not u354.Offset then
            v2 = CFrame.new(v10 + v8) * v11
            u235 = v2.p
        elseif not u354.waspresetpos then
            positionHistory.offset = u354.Offset
        else
            v3 = u352[u356]
            v3.waspresetpos = false
            local _positionHistory_2 = positionHistory
            _positionHistory_2.offset = Attachment.WorldCFrame:PointToObjectSpace(u354.Offset)
            v3 = u352[u356]
            v3.Offset = Attachment.WorldCFrame:PointToObjectSpace(u354.Offset)
        end
    else
        local Magnitude_2, fromEulerAnglesYXZ

        if u326 then
            v3 = #u327

            if v3 >= 2 then
                if Attachment.Parent and u10 then
                    local WorldPosition = Attachment.WorldPosition

                    for i6, n in ipairs(u327) do
                        n.position = WorldPosition + n.relativePosition
                        n.part.Position = n.position
                    end
                end

                if not (u328 < #u327) then
                    v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                    v2 = CFrame.new(u235) * v3
                else
                    local position = u327[u328].position
                    local position_2 = u327[u328 + 1].position
                    local Magnitude = (position_2 - position).Magnitude
                    u329 = u329 + v6.Z * v7 * 64 / Magnitude

                    if not (u329 >= 1) then
                        if u329 < 0 and u328 > 1 then
                            u328 = u328 - 1
                            u329 = 1
                        end
                    elseif u328 < #u327 - 1 then
                        u328 = u328 + 1
                        u329 = 0
                    elseif u329 < 0 and u328 > 1 then
                        u328 = u328 - 1
                        u329 = 1
                    end

                    u329 = math.clamp(u329, 0, 1)
                    v5 = position:Lerp(position_2, u329)
                    v4 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                    local v12 = v4:vectorToWorldSpace((Vector3.new(v6.X, v6.Y, 0)) * Vector3.new(64, 64, 64) * v7)
                    u331 = u331 + v12
                    v2 = CFrame.new(v5 + u331) * v4
                    u235 = v2.p
                end
            elseif not Attachment.Parent then
                if u81 then
                    v4 = 17850
                    v5 = nil

                    for i4, j in ipairs((workspace.Projectiles:GetChildren())) do
                        if not j:HasTag("ObjSmoke") then
                            Magnitude_2 = (j.Position - CurrentCamera.CFrame.Position).Magnitude

                            if Magnitude_2 < v4 then
                                v4 = Magnitude_2
                                v5 = j
                            end
                        end
                    end

                    v4 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                    v3 = v4:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                    if not positionHistory then
                        positionHistory = {velocity = Vector3.new()}
                    end

                    if not orbitDistance then
                        orbitDistance = 2
                    end

                    positionHistory.velocity = positionHistory.velocity + v3

                    if u83 then
                        orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                    else
                        u271 = u271 + v3
                    end

                    if not v5 then
                        v2 = CFrame.new(CurrentCamera.CFrame.Position + positionHistory.velocity)
                            * v4
                        u235 = v2.p
                    else
                        if lastTrackedProjectile ~= v5 then
                            u271 = v5.CFrame.LookVector * 2
                            lastTrackedProjectile = v5
                            orbitDistance = 2
                        end

                        u235 = if not u83 then
                            v5.Position + u271
                        else
                            v5.Position + v4.LookVector * -orbitDistance
                        v2 = CFrame.new(u235) * v4
                    end
                elseif not Attachment.Parent or not u10 then
                    v3 = CFrame.new(u235)
                    fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
                    v1 = u335
                    v3 = (v3 * (fromEulerAnglesYXZ(u237.x, u237.y, v1))):vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)
                    u235 = u235 + v3
                    v2 = (CFrame.new(u235))
                        * CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                else
                    v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                    v4 = v3:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                    if not orbitDistance then
                        orbitDistance = 2
                    end

                    if u83 then
                        orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                        u235 = Attachment.WorldPosition + v3.LookVector * -orbitDistance
                        v2 = CFrame.new(u235) * v3
                    else
                        u324 = u324 + v4
                        v2 = CFrame.new(Attachment.WorldPosition + u324) * v3
                    end

                    u235 = v2.p
                end
            elseif u10 then
                v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                v4 = v3:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                if not orbitDistance then
                    orbitDistance = 2
                end

                if u83 then
                    orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                    u235 = Attachment.WorldPosition + v3.LookVector * -orbitDistance
                    v2 = CFrame.new(u235) * v3
                else
                    u324 = u324 + v4
                    v2 = CFrame.new(Attachment.WorldPosition + u324) * v3
                end

                u235 = v2.p
            elseif u81 then
                v4 = 17850
                v5 = nil

                for i5, k in ipairs((workspace.Projectiles:GetChildren())) do
                    if not k:HasTag("ObjSmoke") then
                        Magnitude_2 = (k.Position - CurrentCamera.CFrame.Position).Magnitude

                        if Magnitude_2 < v4 then
                            v4 = Magnitude_2
                            v5 = k
                        end
                    end
                end

                v4 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                v3 = v4:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                if not positionHistory then
                    positionHistory = {velocity = Vector3.new()}
                end

                if not orbitDistance then
                    orbitDistance = 2
                end

                positionHistory.velocity = positionHistory.velocity + v3

                if u83 then
                    orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                else
                    u271 = u271 + v3
                end

                if not v5 then
                    v2 = CFrame.new(CurrentCamera.CFrame.Position + positionHistory.velocity)
                        * v4
                    u235 = v2.p
                else
                    if lastTrackedProjectile ~= v5 then
                        u271 = v5.CFrame.LookVector * 2
                        lastTrackedProjectile = v5
                        orbitDistance = 2
                    end

                    u235 = if not u83 then
                        v5.Position + u271
                    else
                        v5.Position + v4.LookVector * -orbitDistance
                    v2 = CFrame.new(u235) * v4
                end
            elseif not Attachment.Parent or not u10 then
                v3 = CFrame.new(u235)
                fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
                v1 = u335
                v3 = (v3 * (fromEulerAnglesYXZ(u237.x, u237.y, v1))):vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)
                u235 = u235 + v3
                v2 = (CFrame.new(u235))
                    * CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
            else
                v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                v4 = v3:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                if not orbitDistance then
                    orbitDistance = 2
                end

                if u83 then
                    orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                    u235 = Attachment.WorldPosition + v3.LookVector * -orbitDistance
                    v2 = CFrame.new(u235) * v3
                else
                    u324 = u324 + v4
                    v2 = CFrame.new(Attachment.WorldPosition + u324) * v3
                end

                u235 = v2.p
            end
        elseif not Attachment.Parent then
            if u81 then
                v4 = 17850
                v5 = nil

                for i, v in ipairs((workspace.Projectiles:GetChildren())) do
                    if not v:HasTag("ObjSmoke") then
                        Magnitude_2 = (v.Position - CurrentCamera.CFrame.Position).Magnitude

                        if Magnitude_2 < v4 then
                            v4 = Magnitude_2
                            v5 = v
                        end
                    end
                end

                v4 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                v3 = v4:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                if not positionHistory then
                    positionHistory = {velocity = Vector3.new()}
                end

                if not orbitDistance then
                    orbitDistance = 2
                end

                positionHistory.velocity = positionHistory.velocity + v3

                if u83 then
                    orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                else
                    u271 = u271 + v3
                end

                if not v5 then
                    v2 = CFrame.new(CurrentCamera.CFrame.Position + positionHistory.velocity)
                        * v4
                    u235 = v2.p
                else
                    if lastTrackedProjectile ~= v5 then
                        u271 = v5.CFrame.LookVector * 2
                        lastTrackedProjectile = v5
                        orbitDistance = 2
                    end

                    u235 = if not u83 then
                        v5.Position + u271
                    else
                        v5.Position + v4.LookVector * -orbitDistance
                    v2 = CFrame.new(u235) * v4
                end
            elseif not Attachment.Parent or not u10 then
                v3 = CFrame.new(u235)
                fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
                v1 = u335
                v3 = (v3 * (fromEulerAnglesYXZ(u237.x, u237.y, v1))):vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)
                u235 = u235 + v3
                v2 = (CFrame.new(u235))
                    * CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
            else
                v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
                v4 = v3:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

                if not orbitDistance then
                    orbitDistance = 2
                end

                if u83 then
                    orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                    u235 = Attachment.WorldPosition + v3.LookVector * -orbitDistance
                    v2 = CFrame.new(u235) * v3
                else
                    u324 = u324 + v4
                    v2 = CFrame.new(Attachment.WorldPosition + u324) * v3
                end

                u235 = v2.p
            end
        elseif u10 then
            v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
            v4 = v3:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

            if not orbitDistance then
                orbitDistance = 2
            end

            if u83 then
                orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                u235 = Attachment.WorldPosition + v3.LookVector * -orbitDistance
                v2 = CFrame.new(u235) * v3
            else
                u324 = u324 + v4
                v2 = CFrame.new(Attachment.WorldPosition + u324) * v3
            end

            u235 = v2.p
        elseif u81 then
            v4 = 17850
            v5 = nil

            for i2, i3 in ipairs((workspace.Projectiles:GetChildren())) do
                if not i3:HasTag("ObjSmoke") then
                    Magnitude_2 = (i3.Position - CurrentCamera.CFrame.Position).Magnitude

                    if Magnitude_2 < v4 then
                        v4 = Magnitude_2
                        v5 = i3
                    end
                end
            end

            v4 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
            v3 = v4:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

            if not positionHistory then
                positionHistory = {velocity = Vector3.new()}
            end

            if not orbitDistance then
                orbitDistance = 2
            end

            positionHistory.velocity = positionHistory.velocity + v3

            if u83 then
                orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
            else
                u271 = u271 + v3
            end

            if not v5 then
                v2 = CFrame.new(CurrentCamera.CFrame.Position + positionHistory.velocity)
                    * v4
                u235 = v2.p
            else
                if lastTrackedProjectile ~= v5 then
                    u271 = v5.CFrame.LookVector * 2
                    lastTrackedProjectile = v5
                    orbitDistance = 2
                end

                u235 = if not u83 then
                    v5.Position + u271
                else
                    v5.Position + v4.LookVector * -orbitDistance
                v2 = CFrame.new(u235) * v4
            end
        elseif not Attachment.Parent or not u10 then
            v3 = CFrame.new(u235)
            fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
            v1 = u335
            v3 = (v3 * (fromEulerAnglesYXZ(u237.x, u237.y, v1))):vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)
            u235 = u235 + v3
            v2 = (CFrame.new(u235))
                * CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
        else
            v3 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
            v4 = v3:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

            if not orbitDistance then
                orbitDistance = 2
            end

            if u83 then
                orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
                u235 = Attachment.WorldPosition + v3.LookVector * -orbitDistance
                v2 = CFrame.new(u235) * v3
            else
                u324 = u324 + v4
                v2 = CFrame.new(Attachment.WorldPosition + u324) * v3
            end

            u235 = v2.p
        end
    end

    currentCameraVel = (u235 - u365) / v7
    u365 = u235

    if not u354 then
        v3 = u75:Update(v7)
        CurrentCamera.CFrame = v2 * v3
        CurrentCamera.Focus = CurrentCamera.CFrame
            * CFrame.new(0, 0, -GetFocusDistance(CurrentCamera.CFrame))
        CurrentCamera.FieldOfView = u238
    else
        v3 = u75:Update(v7)
        CurrentCamera.CFrame = u354.CFrame * v3
        u235 = u354.CFrame.Position
        u365 = u235
        u269 = u354.NavSpeed
        u328 = u354.CurrentNodeIndex
        u329 = u354.PathProgress
        u354 = nil
    end

    if not u81 then
        v3 = CFrame.new(u235)
        local fromEulerAnglesYXZ_2 = CFrame.fromEulerAnglesYXZ
        v1 = u335
        v3 = (v3 * (fromEulerAnglesYXZ_2(u237.x, u237.y, v1))):vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)
        u235 = u235 + v3
        v2 = (CFrame.new(u235)) * CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
    else
        local Magnitude_3
        v4 = 17850
        v5 = nil

        for i7, m in ipairs((workspace.Projectiles:GetChildren())) do
            if not m:HasTag("ObjSmoke") then
                Magnitude_3 = (m.Position - CurrentCamera.CFrame.Position).Magnitude

                if Magnitude_3 < v4 then
                    v4 = Magnitude_3
                    v5 = m
                end
            end
        end

        v4 = CFrame.fromEulerAnglesYXZ(u237.x, u237.y, u335)
        v3 = v4:vectorToWorldSpace(v6 * Vector3.new(64, 64, 64) * v7)

        if not positionHistory then
            positionHistory = {velocity = Vector3.new()}
        end

        if not orbitDistance then
            orbitDistance = 2
        end

        positionHistory.velocity = positionHistory.velocity + v3

        if u83 then
            orbitDistance = math.max(orbitDistance + v6.Z * v7 * 64 * 0.1, 0.1)
        else
            u271 = u271 + v3
        end

        if not v5 then
            v2 = CFrame.new(CurrentCamera.CFrame.Position + positionHistory.velocity)
                * v4
            u235 = v2.p
        else
            if lastTrackedProjectile ~= v5 then
                u271 = v5.CFrame.LookVector * 2
                lastTrackedProjectile = v5
                orbitDistance = 2
            end

            u235 = if not u83 then
                v5.Position + u271
            else
                v5.Position + v4.LookVector * -orbitDistance
            v2 = CFrame.new(u235) * v4
        end
    end

    currentCameraVel = (u235 - u365) / v7
    u365 = u235

    if not u354 then
        v3 = u75:Update(v7)
        CurrentCamera.CFrame = v2 * v3
        CurrentCamera.Focus = CurrentCamera.CFrame
            * CFrame.new(0, 0, -GetFocusDistance(CurrentCamera.CFrame))
        CurrentCamera.FieldOfView = u238

        return
    end

    v6 = u75:Update(v7)
    CurrentCamera.CFrame = u354.CFrame * v6
    u235 = u354.CFrame.Position
    u365 = u235
    u269 = u354.NavSpeed
    u328 = u354.CurrentNodeIndex
    u329 = u354.PathProgress
    u354 = nil
end

local u373 = nil

local function v3() -- Line: 1350; upvalues: Players (val), GameSettings (val)
    local DevEnableMouseLock = Players.LocalPlayer.DevEnableMouseLock
    local v1 = Players.LocalPlayer.DevComputerMovementMode
        == Enum.DevComputerMovementMode.Scriptable
    local v2 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
    local v3 = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove

    return DevEnableMouseLock and v2 and not v3 and not v1
end

local u376 = {}
local u377 = nil
local u378 = nil
local u379 = nil
local u380 = nil
local u381 = nil
local u382 = nil
local u383 = {}
local u384 = {Backpack = true, Chat = true, Health = true, PlayerList = true}
local u385 = {BadgesNotificationsActive = true, PointsNotificationsActive = true}

function u376.Push()
    -- Line: 1381
    -- upvalues: u384 (val), StarterGui (val), u385 (val), LocalPlayer (ref), u383 (val), Tournament (val), u382 (ref)
    -- upvalues: CurrentCamera (ref), u379 (ref), u381 (ref), u380 (ref), u378 (ref), UserInputService (val), u109 (ref)
    -- upvalues: Players (val), GameSettings (val), u377 (ref)
    local v1

    for k in pairs(u384) do
        v1 = Enum.CoreGuiType[k]
        u384[k] = (StarterGui:GetCoreGuiEnabled(v1))

        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k], false)
    end

    for k2 in pairs(u385) do
        u385[k2] = (StarterGui:GetCore(k2))
        StarterGui:SetCore(k2, false)
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for k3, v in pairs(PlayerGui:GetChildren()) do
            if v:IsA("ScreenGui") and v.Enabled then
                u383[#u383 + 1] = v
                v.Enabled = false
            end
        end
    end

    if LocalPlayer:GetAttribute("ref") then
        Tournament.Visible = _G.tournamentmode
    end

    u382 = CurrentCamera.FieldOfView
    CurrentCamera.FieldOfView = 70
    u379 = CurrentCamera.CameraType
    CurrentCamera.CameraType = Enum.CameraType.Custom
    u381 = CurrentCamera.CFrame
    u380 = CurrentCamera.Focus
    u378 = UserInputService.MouseIconEnabled
    UserInputService.MouseIconEnabled = false

    if not u109 then
        u377 = UserInputService.MouseBehavior
    else
        local DevEnableMouseLock = Players.LocalPlayer.DevEnableMouseLock
        local v2 = Players.LocalPlayer.DevComputerMovementMode
            == Enum.DevComputerMovementMode.Scriptable
        local v3 = GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
        local v4 = GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove
        u377 = if not DevEnableMouseLock or not v3 or v4 or v2 then
            UserInputService.MouseBehavior
        else
            Enum.MouseBehavior.Default
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end

function u376.Pop()
    -- Line: 1424
    -- upvalues: u384 (val), StarterGui (val), u385 (val), u383 (val), LocalPlayer (ref), Tournament (val)
    -- upvalues: CurrentCamera (ref), u382 (ref), u379 (ref), u381 (ref), u380 (ref), UserInputService (val), u378 (ref)
    -- upvalues: u377 (ref)
    for k, v in pairs(u384) do
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[k], v)
    end

    for k2, i in pairs(u385) do
        StarterGui:SetCore(k2, i)
    end

    for k3, j in pairs(u383) do
        if j.Parent then
            j.Enabled = true
        end
    end

    if LocalPlayer:GetAttribute("ref") then
        Tournament.Visible = false
    end

    CurrentCamera.FieldOfView = u382
    u382 = nil
    CurrentCamera.CameraType = u379
    u379 = nil
    CurrentCamera.CFrame = u381
    u381 = nil
    CurrentCamera.Focus = u380
    u380 = nil
    UserInputService.MouseIconEnabled = u378
    u378 = nil
    UserInputService.MouseBehavior = u377
    u377 = nil
end

local function StartFreecam()
    -- Line: 1461
    -- upvalues: u353 (ref), CurrentCamera (ref), u237 (ref), u335 (ref), u235 (ref), u238 (ref), u244 (val), u249 (val)
    -- upvalues: u253 (val), u258 (val), u263 (val), u268 (val), u376 (val), u373 (ref), RunService (val)
    -- upvalues: StepFreecam (val), u272 (val), u75 (val), u59 (ref), u80 (val)
    u353 = true
    local CFrame_2 = CurrentCamera.CFrame
    u237 = Vector2.new(CFrame_2:toEulerAnglesYXZ())
    u335 = 0

    print("Setting initial cameraPos to:", CFrame_2.p)

    u235 = CFrame_2.p
    u238 = CurrentCamera.FieldOfView

    u244:Reset((Vector3.new()))
    u249:Reset((Vector2.new()))
    u253:Reset(0)
    u258:Reset((Vector3.new()))
    u263:Reset((Vector3.new()))
    u268:Reset(u235)
    u376.Push()

    u373 = RunService.RenderStepped:Connect(StepFreecam)
    u272.StartCapture()
    u75:Start()

    u59 = true
    u75:Start()

    shakeConnection = u80.Event:Connect(function(a1, a2, a3, a4) -- Line: 1484; upvalues: u59 (upval), u75 (upval)
        if u59 then
            u75:ShakeOnce(a1, a2, a3, a4)
        end
    end)
end

local function StopFreecam()
    -- Line: 1491
    -- upvalues: u353 (ref), u59 (ref), u75 (val), u272 (val), u373 (ref), u376 (val)
    u353 = false
    u59 = false

    u75:Stop()
    u272.StopCapture()

    if u373 then
        u373:Disconnect()

        u373 = nil
    end

    if shakeConnection then
        shakeConnection:Disconnect()

        shakeConnection = nil
    end

    u376.Pop()
end

local u394 = true
local u395 = false

local function v4() -- Line: 1513; upvalues: u395 (ref), StopFreecam (val), StartFreecam (val)
    if not u395 then
        _G.freecam = false
        StartFreecam()
    else
        _G.freecam = true
        StopFreecam()
    end

    u395 = not u395
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 1524
    -- upvalues: u9 (ref), u10 (ref), Attachment (val), u326 (ref), u327 (val), u331 (ref), u328 (ref), u329 (ref)
    -- upvalues: CurrentCamera (ref), u394 (ref), u11 (ref), u82 (ref), u81 (ref), UserInputService (val), u83 (ref)
    -- upvalues: u59 (ref), u75 (val)
    if not a2 then
        if a1.KeyCode == Enum.KeyCode.Comma then
            u9 = false
            u10 = false
            Attachment.Parent = nil

            warn("cleared")
        end

        if a1.KeyCode == Enum.KeyCode.F or a1.KeyCode == Enum.KeyCode.H then
            if a1.KeyCode == Enum.KeyCode.F then
                u9 = true
                u10 = false
            elseif a1.KeyCode == Enum.KeyCode.H then
                u9 = false
                u10 = true
            end
        end

        if a1.KeyCode == Enum.KeyCode.Y then
            local v1, v2, v3

            if u326 then
                local WorldPosition_2 = Attachment.Parent and Attachment.WorldPosition
                    or CurrentCamera.CFrame.Position
                v1 = script.Parent:WaitForChild("Node"):Clone()
                v1.Anchored = true
                v1.CanCollide = false
                v1.Position = CurrentCamera.CFrame.Position
                v1.Parent = workspace
                v2 = {position = CurrentCamera.CFrame.Position}
                v3 = Attachment.Parent and CurrentCamera.CFrame.Position - WorldPosition_2
                    or Vector3.new()
                v2.relativePosition = v3
                v2.part = v1

                table.insert(u327, v2)

                return
            end

            u326 = true
            table.clear(u327)

            u331 = Vector3.new()
            u328 = 1
            u329 = 0
            local WorldPosition = Attachment.Parent and Attachment.WorldPosition
                or CurrentCamera.CFrame.Position
            v1 = script.Parent:WaitForChild("Node"):Clone()
            v1.Anchored = true
            v1.CanCollide = false
            v1.Position = CurrentCamera.CFrame.Position
            v1.Parent = workspace
            v2 = {position = CurrentCamera.CFrame.Position}
            v3 = Attachment.Parent and CurrentCamera.CFrame.Position - WorldPosition
                or Vector3.new()
            v2.relativePosition = v3
            v2.part = v1

            table.insert(u327, v2)

            return
        end

        if a1.KeyCode == Enum.KeyCode.T then
            u326 = false

            for i, i2 in ipairs(u327) do
                if i2.part then
                    i2.part:Destroy()
                end
            end

            table.clear(u327)

            u331 = Vector3.new()
            u328 = 1
            u329 = 0

            return
        end

        if a1.KeyCode == Enum.KeyCode.M then
            local yom
            u394 = not (_G.tournamentmode == nil) and _G.tournamentmode or not u394
            local _next = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k, v in _next, Children, Children_2 do
                yom = v:FindFirstChild("yom", true)

                if yom then
                    yom.BillboardGui.Enabled = u394
                end
            end

            return
        end

        if a1.KeyCode == Enum.KeyCode.L then
            u11 = not u11
            return
        end

        if a1.KeyCode == Enum.KeyCode.End then
            if not u82 then
                u81 = not u81
                trailMode = false
                u326 = false

                if not u81 then
                    positionHistory = nil
                end
            end

            u82 = UserInputService:IsKeyDown(Enum.KeyCode.K)

            return
        end

        if a1.KeyCode == Enum.KeyCode.J then
            if not u81 and not u10 then
                return
            end

            u83 = not u83
            print("Turntable mode:", u83)

            if not orbitDistance then
                orbitDistance = 2
            end
        elseif a1.KeyCode == Enum.KeyCode.O then
            u59 = not u59

            if u59 then
                warn("Camera shake enabled")
                u75:Start()

                return
            end

            warn("Camera shake disabled")
            u75:Stop()
        end
    end
end)

local function CheckMacro(a1)
    -- Line: 1634
    -- upvalues: UserInputService (val), u395 (ref), StopFreecam (val), StartFreecam (val)
    local v1 = #a1 - 1

    for i = 1, v1 do
        if not UserInputService:IsKeyDown(a1[i]) then
            return
        end
    end

    if not u395 then
        _G.freecam = false
        StartFreecam()
    else
        _G.freecam = true
        StopFreecam()
    end

    u395 = not u395
end

local v5 = u114[#u114]

u17:BindActionAtPriority(
    "FreecamToggle",
    function(a1, a2, a3) -- Line: 1643; upvalues: u114 (val), CheckMacro (val)
        if a2 == Enum.UserInputState.Begin and a3.KeyCode == u114[#u114] then
            CheckMacro(u114)
        end

        return Enum.ContextActionResult.Pass
    end,
    false,
    Value_2,
    v5
)

function fct.OnInvoke(a1) -- Line: 1655; upvalues: u58 (ref), u57 (ref), u235 (ref), CurrentCamera (ref)
    if a1 == u58 then
        u57 = nil
        u58 = nil

        if workspace.CurrentCamera:FindFirstChild("refhighlght") then
            workspace.CurrentCamera.refhighlight:Destroy()
        end

        return
    end

    u58 = a1
    u57 = a1

    if workspace.CurrentCamera:FindFirstChild("refhighlight") then
        workspace.CurrentCamera.refhighlight:Destroy()
    end

    local v1 = Instance.new("Highlight", workspace.CurrentCamera)
    v1.Name = "refhighlight"
    v1.FillTransparency = 1
    v1.OutlineTransparency = 0.35
    v1.Adornee = a1
    u235 = a1.PrimaryPart.Position + Vector3.new(0, 5, 0)
        + CurrentCamera.CFrame.LookVector.Unit * -35
end

while task.wait() do
    if LocalPlayer:GetAttribute("ref") and Tournament and _G.tournamentmode ~= nil then
        Tournament.Visible = _G.tournamentmode
        script.Parent.Enabled = _G.tournamentmode
        UserInputService.MouseIconEnabled = true

        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
    end
end