-- Script path: game:GetService("StarterGui").Freecam.FreecamScript
-- Decompile time: 305.53 ms

local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

game:GetService("StarterGui")

local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Modes = script.Modes
local Free = require(Modes.Free)
local Trail = require(Modes.Trail)
local Follow = require(Modes.Follow)
local Path = require(Modes.Path)
local Projectile = require(Modes.Projectile)
local Chase = require(Modes.Chase)
local Flyby = require(Modes.Flyby)
local Walk = require(Modes.Walk)
local GoPro = require(Modes.GoPro)
local VehicleSwitcher = require(Modes.VehicleSwitcher)
local CinematicFeatures = require(Modes.CinematicFeatures)
local SavedPositions = require(Modes.SavedPositions)
local v1 = require(game.StarterGui.Freecam.CameraShaker)
local HudBuilder = require(script.HudBuilder)
local InputCapture = require(script.InputCapture)
local PlayerState = require(script.PlayerState)
local Tournament = require(script.Tournament)
local u106 = {Enum.KeyCode.LeftAlt, Enum.KeyCode.P}
local Value = Enum.ContextActionPriority.Low.Value
local u115 = Vector2.new(0.75, 1) * 8
local u116 = 1.5

local function newSpring(a1, a2) -- Line: 46
    return {f = a1, p = a2, v = a2 * 0}
end

local function stepSpring(a1, a2, a3) -- Line: 49
    local v1 = a1.f * 2 * 3.141592653589793
    local v2 = a3 - a1.p
    local v3 = math.exp(-v1 * a2)
    local v4 = a3 + (a1.v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - a1.v) + a1.v) * v3
    a1.p = v4
    a1.v = v5

    return v4
end

local function resetSpring(a1, a2) -- Line: 58
    local v1 = a2 * 0
    a1.p = a2
    a1.v = v1
end

local u120 = {
    cameraFov = 70,
    cameraRoll = 0,
    rollVelocity = 0,
    navSpeed = 1,
    currentNodeIndex = 1,
    pathProgress = 0,
    turntableMode = false,
    orbitDistance = 2,
    useLocalPanning = true,
    activeModeName = "Free",
    minHeight = 0,
    minHeightEnabled = false,
    panStiffness = 1,
    fovStiffness = 4,
    shakeIntensity = 1,
    swayEnabled = false,
    swayIntensity = 0.5,
}
u120.cameraPos = Vector3.new()
u120.cameraRot = Vector2.new()
local Attachment = Instance.new("Attachment")
local u128 = false
local u129 = false
local v2 = u116
local v3 = Vector3.new()
local u133 = {f = v2, p = v3}
u133.v = v3 * 0
local panStiffness = u120.panStiffness
local v4 = Vector2.new()
local u138 = {f = panStiffness, p = v4}
u138.v = v4 * 0
local u141 = {p = 0, v = 0, f = u120.fovStiffness}
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local CurrentCamera = Workspace.CurrentCamera
;(Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 98
    -- upvalues: CurrentCamera (ref), Workspace (val)
    CurrentCamera = Workspace.CurrentCamera or CurrentCamera
end)

local u161 = {}
local u162 = nil

for i, v in ipairs({Free, Trail, Follow, Path, Projectile, Chase, Flyby, Walk, GoPro}) do
    u161[v.Name] = v
end

local u176 = nil
local u177 = nil
local u178 = nil
local u179 = nil
local u180 = {}
local u181 = nil
local u182 = false
local u183 = true
local u184 = false
local u185 = true
local u186 = nil
local u187 = nil
local u188 = nil

local function notify(a1) -- Line: 116; upvalues: u187 (ref), u188 (ref)
    if not u187 then
        return
    end

    u187.Text = a1
    u187.TextTransparency = 0
    u187.Visible = true

    if u188 then
        task.cancel(u188)
    end

    u188 = task.delay(
        1.4,
        function() -- Line: 122; upvalues: u187 (upval), u188 (upval)
            if not u187 then
                return
            end

            for i = 1, 12 do
                u187.TextTransparency = i / 12
                task.wait(0.04)
            end

            u187.Visible = false
            u188 = nil
        end
    )
end

local u194 = setmetatable(
    {},
    {__mode = "k"}
)
local u198 = setmetatable(
    {},
    {__mode = "k"}
)
local u199 = nil
local u200 = nil

local function notifyHudHidden()
    -- Line: 137
    -- upvalues: u199 (ref), ReplicatedStorage (val), u200 (ref), LocalPlayer (ref), notify (val)
    if not pcall(function()
        -- Line: 138
        -- upvalues: u199 (upval), ReplicatedStorage (upval), u200 (upval), LocalPlayer (upval)
        if not u199 then
            u199 = require(ReplicatedStorage:WaitForChild("Notification", 5))
        end

        if not u200 or not u200.Parent then
            local Notifications = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Notifications", 5)
            local Notifications_2 = Notifications

            if Notifications_2 then
                Notifications_2 = Notifications:WaitForChild("Notifications", 5)
            end

            u200 = Notifications_2
        end

        if u199 then
            if u200 then
                u199.New(
                    u200,
                    "Freecam UI hidden. Press \\ or SHOW to bring it back",
                    false,
                    {TextColor3 = Color3.fromRGB(255, 200, 60)}
                )
            end
        end
    end) then
        notify("FREECAM UI HIDDEN")
    end
end

local function applyTeamLabel(a1)
    -- Line: 162
    -- upvalues: u185 (ref), Tournament (val), LocalPlayer (ref), u198 (val), u194 (val)
    local yom = a1:FindFirstChild("yom", true)

    if yom and yom:FindFirstChild("BillboardGui") then
        local BillboardGui = yom.BillboardGui
        local Owner = a1:FindFirstChild("Owner")
        local Value = Owner and Owner.Value
        local v1 = Value and Value:GetAttribute("ref") == true
        local v2 = u185 and not v1

        if Value then
            if Tournament.IsEnabled() then
                BillboardGui.AlwaysOnTop = true
                BillboardGui.MaxDistance = (1 / 0)
                BillboardGui.Size = UDim2.new(10, 80, 2, 16)
            elseif Value.Team ~= LocalPlayer.Team then
                BillboardGui.AlwaysOnTop = false
                BillboardGui.MaxDistance = 357
                BillboardGui.Size = UDim2.new(5, 0, 1, 0)
            else
                BillboardGui.AlwaysOnTop = true
                BillboardGui.MaxDistance = (1 / 0)
                BillboardGui.Size = UDim2.new(10, 80, 2, 16)
            end
        end

        u198[BillboardGui] = v2
        BillboardGui.Enabled = v2

        if not u194[BillboardGui] then
            u194[BillboardGui] = ((BillboardGui:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 189
                -- upvalues: u198 (upval), BillboardGui (val)
                local v1 = u198[BillboardGui]

                if v1 ~= nil and BillboardGui.Enabled ~= v1 then
                    BillboardGui.Enabled = v1
                end
            end))
        end
    end
end

local function applyTeamLabelsAll() -- Line: 199; upvalues: applyTeamLabel (val)
    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        applyTeamLabel(v)
    end
end

local u210 = setmetatable(
    {},
    {__mode = "k"}
)

for i2, i3 in ipairs(workspace.Vehicles:GetChildren()) do
    if not u210[i3] then
        u210[i3] = true
        applyTeamLabel(i3)

        i3.DescendantAdded:Connect(function(a1) -- Line: 211; upvalues: applyTeamLabel (val), i3 (val)
            if a1.Name == "yom"
                or a1:IsA("BillboardGui") and a1.Parent and a1.Parent.Name == "yom" then
                applyTeamLabel(i3)
            end
        end)
    end
end

workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 207; upvalues: u210 (val), applyTeamLabel (val)
    if u210[a1] then
        return
    end

    u210[a1] = true
    applyTeamLabel(a1)

    a1.DescendantAdded:Connect(function(a1_2) -- Line: 211; upvalues: applyTeamLabel (upval), a1 (val)
        if a1_2.Name == "yom"
            or a1_2:IsA("BillboardGui") and a1_2.Parent and a1_2.Parent.Name == "yom" then
            applyTeamLabel(a1)
        end
    end)
end)

local function setUIVisible(a1)
    -- Line: 221
    -- upvalues: u178 (ref), u179 (ref), u176 (ref), VehicleSwitcher (val), u181 (ref), HudBuilder (val)
    if not u178 then
        return
    end

    u178.Visible = a1

    if not a1 then
        u179.Visible = false
    end

    u176:SetVisible(a1)
    VehicleSwitcher.SetVisible(a1)

    if u181 and u181.hideBtn then
        local v1 = if not a1 then "SHOW" else "HIDE"
        u181.hideBtn.Text = v1
    end

    if a1 then
        HudBuilder.Fit(u181)
    end
end

local function setHudHidden(a1, a2)
    -- Line: 237
    -- upvalues: u178 (ref), u182 (ref), setUIVisible (val), u199 (ref), ReplicatedStorage (val), u200 (ref)
    -- upvalues: LocalPlayer (ref), notify (val)
    if not u178 then
        return
    end

    u182 = a1
    setUIVisible(not a1)

    if a1
        and a2
        and not pcall(function()
            -- Line: 138
            -- upvalues: u199 (upval), ReplicatedStorage (upval), u200 (upval), LocalPlayer (upval)
            if not u199 then
                u199 = require(ReplicatedStorage:WaitForChild("Notification", 5))
            end

            if not u200 or not u200.Parent then
                local Notifications = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Notifications", 5)
                local Notifications_2 = Notifications

                if Notifications_2 then
                    Notifications_2 = Notifications:WaitForChild("Notifications", 5)
                end

                u200 = Notifications_2
            end

            if u199 then
                if u200 then
                    u199.New(
                        u200,
                        "Freecam UI hidden. Press \\ or SHOW to bring it back",
                        false,
                        {TextColor3 = Color3.fromRGB(255, 200, 60)}
                    )
                end
            end
        end) then
        notify("FREECAM UI HIDDEN")
    end
end

local function hudUpdate()
    -- Line: 248
    -- upvalues: u178 (ref), HudBuilder (val), u180 (ref), u120 (val), u183 (ref), u176 (ref)
    if u178 and u178.Visible then
        HudBuilder.Update(u180, u120, u183, u176)
    end
end

local u259 = v1.new(
    Enum.RenderPriority.Camera.Value,
    function() -- Line: 253
    end
)

local function buildCtx(a1, a2)
    -- Line: 255
    -- upvalues: u120 (val), Attachment (val), u129 (ref), u176 (ref), u259 (val), u138 (val), InputCapture (val)
    local v1 = {
        NAV_GAIN = Vector3.new(64, 64, 64),
        state = u120,
        vel = a2 or Vector3.new(),
        dt = a1 or 0,
        followAttach = Attachment,
        argG = u129,
        scriptParent = script,
        cinematic = u176,
        cameraShaker = u259,
    }
    local v2 = InputCapture.GetPan()
    local v3 = u138.f * 2 * 3.141592653589793
    local v4 = v2 - u138.p
    local v5 = math.exp(-v3 * a1)
    local v6 = v2 + (u138.v * a1 - v4 * (v3 * a1 + 1)) * v5
    local v7 = (v3 * a1 * (v4 * v3 - u138.v) + u138.v) * v5
    u138.p = v6
    u138.v = v7
    v1.pan = v6
    v1.panFovScale = math.sqrt(0.7002075382097097 / (math.tan((math.rad(u120.cameraFov / 2)))))

    return v1
end

local function switchMode(a1, a2, a3)
    -- Line: 271
    -- upvalues: u162 (ref), buildCtx (val), u161 (val), u120 (val), notify (val)
    if u162 and u162.OnExit then
        u162:OnExit((buildCtx(a2, a3)))
    end

    local v1 = u161[a1]
    assert(v1, "Unknown mode: " .. (tostring(a1)))

    local v2 = u120.activeModeName ~= a1
    u162 = v1
    u120.activeModeName = a1

    if u162.OnEnter then
        u162:OnEnter((buildCtx(a2, a3)))
    end

    if v2 then
        notify("MODE: " .. string.upper(a1))
    end
end

local function attachTarget() -- Line: 282; upvalues: Attachment (val), u120 (val)
    local CurrentCamera = workspace.CurrentCamera
    local u12, v1 = workspace:FindPartOnRay((Ray.new(CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector * 6000)))

    if u12
        and u12 ~= workspace.Terrain
        and pcall(function() -- Line: 285; upvalues: Attachment (upval), u12 (val)
            Attachment.Parent = u12
        end) then
        Attachment.WorldPosition = v1
        u120.positionOffset = Attachment.WorldCFrame:PointToObjectSpace(CurrentCamera.CFrame.Position)
    end
end

local function attachAndChase(a1) -- Line: 291; upvalues: Attachment (val), u120 (val), switchMode (val)
    local Hull = a1:FindFirstChild("Hull")
    local Position_2 = nil
    local PrimaryPart = nil

    if Hull then
        local Position, v1, v2, v3
        local v4 = nil
        local v5 = nil

        for i, v in ipairs(Hull:GetDescendants()) do
            if v:IsA("BasePart") then
                PrimaryPart = PrimaryPart or v
                Position = v.Position
                v1 = v.Size * 0.5
                v2 = Position - v1
                v3 = Position + v1

                if v4 then
                    v4 = Vector3.new(math.min(v4.X, v2.X), math.min(v4.Y, v2.Y), (math.min(v4.Z, v2.Z)))
                    v5 = Vector3.new(math.max(v5.X, v3.X), math.max(v5.Y, v3.Y), (math.max(v5.Z, v3.Z)))
                else
                    v4 = v2
                    v5 = v3
                end
            end
        end

        if v4 then
            Position_2 = (v4 + v5) * 0.5
        end
    end

    if not PrimaryPart then
        PrimaryPart = a1.PrimaryPart

        if not PrimaryPart then
            for i2, i3 in ipairs(a1:GetDescendants()) do
                if i3:IsA("BasePart") then
                    PrimaryPart = i3
                    break
                end
            end
        end

        if PrimaryPart then
            Position_2 = a1:GetBoundingBox().Position
        end
    end

    if not PrimaryPart
        or not pcall(function() -- Line: 321; upvalues: Attachment (upval), PrimaryPart (ref)
            Attachment.Parent = PrimaryPart
        end) then
        return
    end

    Attachment.WorldPosition = Position_2
    u120.positionOffset = Attachment.WorldCFrame:PointToObjectSpace(workspace.CurrentCamera.CFrame.Position)

    switchMode("Chase", 0, (Vector3.new()))
end

local function getFocusDist(a1) -- Line: 327; upvalues: CurrentCamera (ref), u120 (val)
    local Magnitude, v1, v2, v3, v4
    local ViewportSize = CurrentCamera.ViewportSize
    local v5 = math.tan((math.rad(u120.cameraFov / 2))) * 2
    local v6 = ViewportSize.X / ViewportSize.Y * v5
    local RightVector = a1.RightVector
    local UpVector = a1.UpVector
    local LookVector = a1.LookVector
    local v7 = 512
    local Unit_2 = Vector3.new()

    for i = 0, 1, 0.5 do
        for j = 0, 1, 0.5 do
            v2 = (i - 0.5) * v6
            v3 = (j - 0.5) * v5
            v1 = RightVector * v2 - UpVector * v3 + LookVector
            v3 = a1.Position + v1 * 0.1
            _, v4 = workspace:FindPartOnRay((Ray.new(v3, v1.Unit * v7)))
            Magnitude = (v4 - v3).Magnitude

            if Magnitude < v7 then
                v7 = Magnitude
                Unit_2 = v1.Unit
            end
        end
    end

    return LookVector:Dot(Unit_2) * v7
end

local u272 = nil

local function connectShakeListener()
    -- Line: 347
    -- upvalues: u272 (ref), ReplicatedStorage (val), u184 (ref), u259 (val), u120 (val)
    if u272 then
        return
    end

    local FreeCamShake = ReplicatedStorage:FindFirstChild("FreeCamShake")

    if not FreeCamShake then
        return
    end

    u272 = FreeCamShake.Event:Connect(function(a1, a2, a3, a4)
        -- Line: 351
        -- upvalues: u184 (upval), u259 (upval), u120 (upval)
        if not u184 then
            return
        end

        u259:ShakeOnce(a1 * u120.shakeIntensity, a2, a3, a4)
    end)
end

local function disconnectShakeListener() -- Line: 358; upvalues: u272 (ref)
    if u272 then
        u272:Disconnect()

        u272 = nil
    end
end

local function toggleShake()
    -- Line: 362
    -- upvalues: u183 (ref), u272 (ref), ReplicatedStorage (val), u184 (ref), u259 (val), u120 (val), u176 (ref)
    -- upvalues: notify (val)
    u183 = not u183

    if not u183 then
        if u272 then
            u272:Disconnect()

            u272 = nil
        end

        if u259._camShakeInstances then
            table.clear(u259._camShakeInstances)
        end

        u259:Stop()
    else
        if not u272 then
            local FreeCamShake = ReplicatedStorage:FindFirstChild("FreeCamShake")

            if FreeCamShake then
                u272 = FreeCamShake.Event:Connect(function(a1, a2, a3, a4)
                    -- Line: 351
                    -- upvalues: u184 (upval), u259 (upval), u120 (upval)
                    if not u184 then
                        return
                    end

                    u259:ShakeOnce(a1 * u120.shakeIntensity, a2, a3, a4)
                end)
            end
        end

        u259:Start()
    end

    if u176 then
        u176:SetShakeState(u183)
    end

    notify(if not u183 then "SHAKE: OFF" else "SHAKE: ON")
end

local u277 = nil
local u278 = nil
local u280 = tick()
local u282 = Vector3.new()
local u283 = nil
local FreecamRemote = ReplicatedStorage:WaitForChild("FreecamRemote")
local u288 = 0

local function step()
    -- Line: 390
    -- upvalues: u280 (ref), InputCapture (val), u186 (ref), UserInputService (val), u120 (val), u116 (ref), u141 (val)
    -- upvalues: u133 (val), u138 (val), u115 (val), buildCtx (val), u162 (ref), u259 (val), CurrentCamera (ref)
    -- upvalues: u282 (ref), getFocusDist (val), u178 (ref), HudBuilder (val), u180 (ref), u183 (ref), u176 (ref)
    -- upvalues: u184 (ref), u288 (ref), FreecamRemote (val)
    local v1 = tick()
    local v2 = v1 - u280
    u280 = v1
    local v3 = InputCapture.IsDown(Enum.KeyCode.LeftAlt)
        or InputCapture.IsDown(Enum.KeyCode.RightAlt)

    if u186 then
        if v3 then
            local MouseLocation = UserInputService:GetMouseLocation()
            u186.Position = UDim2.fromOffset(MouseLocation.X, MouseLocation.Y)
            u186.Visible = true
        elseif u186.Visible then
            u186.Visible = false
        end
    end

    if InputCapture.IsDown(Enum.KeyCode.X) then
        u120.rollVelocity = math.max(u120.rollVelocity - 0.008726646259971648 * v2 * u116 * 2, -0.05235987755982988)
    elseif InputCapture.IsDown(Enum.KeyCode.Z) then
        u120.rollVelocity = math.min(u120.rollVelocity + 0.008726646259971648 * v2 * u116 * 2, 0.05235987755982988)
    end

    u120.rollVelocity = u120.rollVelocity * (1 - u116 * 0.005)
    u120.cameraRoll = (u120.cameraRoll + u120.rollVelocity + 3.141592653589793) % 6.283185307179586
        - 3.141592653589793

    if InputCapture.IsDown(Enum.KeyCode.Equals)
        or InputCapture.IsDown(Enum.KeyCode.Plus) then
        u120.fovStiffness = math.min(u120.fovStiffness + v2 * 0.5, 20)
        u141.f = u120.fovStiffness
    elseif InputCapture.IsDown(Enum.KeyCode.Minus) then
        u120.fovStiffness = math.max(u120.fovStiffness - v2 * 0.5, 0.1)
        u141.f = u120.fovStiffness
    end

    if InputCapture.IsDown(Enum.KeyCode.LeftBracket) then
        u116 = math.min(u116 + v2 * 0.5, 2.5)
        u133.f = u116
    elseif InputCapture.IsDown(Enum.KeyCode.RightBracket) then
        u116 = math.max(u116 - v2 * 0.5, 0.1)
        u133.f = u116
    end

    local v4, v5 = InputCapture.GetVel(v2, u120.navSpeed, (Vector3.new(64, 64, 64)))
    u120.navSpeed = v5
    v3 = u133.f * 2 * 3.141592653589793
    local v6 = v4 - u133.p
    local v7 = math.exp(-v3 * v2)
    v5 = v4 + (u133.v * v2 - v6 * (v3 * v2 + 1)) * v7
    local v8 = (v3 * v2 * (v6 * v3 - u133.v) + u133.v) * v7
    u133.p = v5
    u133.v = v8
    v6 = InputCapture.GetPan()
    v7 = u138.f * 2 * 3.141592653589793
    v8 = v6 - u138.p
    local v9 = math.exp(-v7 * v2)
    v4 = v6 + (u138.v * v2 - v8 * (v7 * v2 + 1)) * v9
    local v10 = (v7 * v2 * (v8 * v7 - u138.v) + u138.v) * v9
    u138.p = v4
    u138.v = v10
    v7 = InputCapture.GetFov()
    v8 = u141.f * 2 * 3.141592653589793
    v9 = v7 - u141.p
    v10 = math.exp(-v8 * v2)
    local v11 = v7 + (u141.v * v2 - v9 * (v8 * v2 + 1)) * v10
    local v12 = (v8 * v2 * (v9 * v8 - u141.v) + u141.v) * v10
    u141.p = v11
    u141.v = v12
    v6 = math.sqrt(0.7002075382097097 / (math.tan((math.rad(u120.cameraFov / 2)))))
    u120.cameraFov = math.clamp(u120.cameraFov + v11 * 300 * (v2 / v6), 1, 120)

    if not u120.useLocalPanning then
        u120.cameraRot = u120.cameraRot + v4 * u115 * (v2 / v6)
    else
        v11 = (Vector2.new(v4.X, v4.Y)) * u115 * (v2 / v6)
        u120.cameraRot = Vector2.new(((CFrame.new((Vector3.new()))) * CFrame.fromEulerAnglesYXZ(u120.cameraRot.X, u120.cameraRot.Y, u120.cameraRoll) * CFrame.fromEulerAnglesYXZ(v11.X, 0, 0) * CFrame.fromEulerAnglesYXZ(0, v11.Y, 0)):ToEulerAnglesYXZ())
    end

    u120.cameraRot = Vector2.new(math.clamp(u120.cameraRot.X, -1.5707963267948966, 1.5707963267948966), u120.cameraRot.Y % 6.283185307179586)
    v6 = buildCtx(v2, v5)
    v4 = u162 and u162:Step(v6)

    if not v4 then
        u120.cameraPos = u120.cameraPos
            + ((CFrame.new(u120.cameraPos)) * CFrame.fromEulerAnglesYXZ(u120.cameraRot.X, u120.cameraRot.Y, u120.cameraRoll)):vectorToWorldSpace(v5 * Vector3.new(64, 64, 64) * v2)
        v4 = (CFrame.new(u120.cameraPos))
            * CFrame.fromEulerAnglesYXZ(u120.cameraRot.X, u120.cameraRot.Y, u120.cameraRoll)
    end

    v6 = u259:Update(v2)

    if u120.swayEnabled and 0 < u120.swayIntensity then
        v5 = tick()
        local swayIntensity = u120.swayIntensity
        v7 = ((math.sin(v5 * 0.31)) + math.sin(v5 * 0.47) * 0.5) * 0.12 * swayIntensity
        v8 = ((math.sin(v5 * 0.23)) + math.sin(v5 * 0.59) * 0.4) * 0.1 * swayIntensity
        v9 = ((math.sin(v5 * 0.27)) + math.sin(v5 * 0.41) * 0.5) * 0.024434609527920613
            * swayIntensity
        v10 = ((math.sin(v5 * 0.19)) + math.sin(v5 * 0.53) * 0.6) * 0.031415926535897934
            * swayIntensity
        v12 = ((math.sin(v5 * 0.21)) + math.sin(v5 * 0.37) * 0.4) * 0.015707963267948967
            * swayIntensity
        v6 = v6 * CFrame.new(v7, v8, 0) * CFrame.fromEulerAnglesYXZ(v9, v10, v12)
    end

    if not u120.pendingLoad then
        v7 = v4 * v6

        if u120.minHeightEnabled
            and u120.activeModeName ~= "Walk"
            and v7.Y < u120.minHeight then
            v7 = v7 - Vector3.new(0, v7.Position.Y - u120.minHeight, 0)
            u120.cameraPos = Vector3.new(u120.cameraPos.X, u120.minHeight, u120.cameraPos.Z)
        end

        CurrentCamera.CFrame = v7
        CurrentCamera.Focus = CurrentCamera.CFrame
            * CFrame.new(0, 0, -getFocusDist(CurrentCamera.CFrame))
        CurrentCamera.FieldOfView = u120.cameraFov
    else
        local pendingLoad = u120.pendingLoad
        v8 = CurrentCamera
        v10 = pendingLoad.CFrame * v6
        local Position = pendingLoad.CFrame.Position
        local Position_2 = pendingLoad.CFrame.Position
        v8.CFrame = v10
        u120.cameraPos = Position
        u282 = Position_2
        local NavSpeed = pendingLoad.NavSpeed
        local CurrentNodeIndex = pendingLoad.CurrentNodeIndex
        local PathProgress = pendingLoad.PathProgress
        u120.navSpeed = NavSpeed
        u120.currentNodeIndex = CurrentNodeIndex
        u120.pathProgress = PathProgress
        u120.pendingLoad = nil
    end

    if u178 and u178.Visible then
        HudBuilder.Update(u180, u120, u183, u176)
    end

    u282 = u120.cameraPos

    if u184 and u176 and u176.broadcastEnabled and 0.1 <= v1 - u288 then
        u288 = v1
        FreecamRemote:FireServer(CurrentCamera.CFrame)
    end
end

local function startFreecam()
    -- Line: 492
    -- upvalues: u177 (ref), HudBuilder (val), u138 (val), u120 (val), u141 (val), u178 (ref), u179 (ref), u180 (ref)
    -- upvalues: u181 (ref), u186 (ref), u187 (ref), VehicleSwitcher (val), CurrentCamera (ref), attachAndChase (val)
    -- upvalues: u176 (ref), CinematicFeatures (val), Path (val), FreecamRemote (val), u183 (ref), toggleShake (val)
    -- upvalues: notify (val), u184 (ref), u133 (val), Tournament (val), LocalPlayer (ref), PlayerState (val)
    -- upvalues: InputCapture (val), u283 (ref), u128 (ref), u129 (ref), Attachment (val), u161 (val), switchMode (val)
    -- upvalues: u259 (val), u272 (ref), ReplicatedStorage (val), u277 (ref), RunService (val), step (val), u182 (ref)
    -- upvalues: setUIVisible (val), u199 (ref), u200 (ref), u278 (ref)
    if u177 then
        u177:Destroy()

        u177 = nil
    end

    local v1 = HudBuilder.Build(
        u138,
        u120,
        {min = 0.1, max = 20, spring = u141}
    )
    local hudGui = v1.hudGui
    local hudBar = v1.hudBar
    local hudOverlay = v1.hudOverlay
    local hudEls = v1.hudEls
    u177 = hudGui
    u178 = hudBar
    u179 = hudOverlay
    u180 = hudEls
    u181 = v1
    u186 = Instance.new("Frame")
    u186.Name = "AltCursor"
    u186.BackgroundTransparency = 1
    u186.BorderSizePixel = 0
    u186.Size = UDim2.new(0, 22, 0, 22)
    u186.AnchorPoint = Vector2.new(0.5, 0.5)
    u186.Visible = false
    u186.ZIndex = 10
    u186.Parent = u177
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = u186
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = u186
    u187 = Instance.new("TextLabel")
    u187.Name = "FreecamToast"
    u187.BackgroundTransparency = 1
    u187.Size = UDim2.new(0, 800, 0, 40)
    u187.AnchorPoint = Vector2.new(0.5, 0)
    u187.Position = UDim2.new(0.5, 0, 0, 16)
    u187.Font = Enum.Font.GothamBold
    u187.TextSize = 24
    u187.TextColor3 = Color3.fromRGB(255, 200, 60)
    u187.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    u187.TextStrokeTransparency = 0.4
    u187.Text = ""
    u187.Visible = false
    u187.ZIndex = 20
    u187.Parent = u177

    VehicleSwitcher.new(u180.flow, u120, CurrentCamera, 100)

    VehicleSwitcher.SetSelectCallback(function(a1) -- Line: 537; upvalues: attachAndChase (upval)
        attachAndChase(a1)
    end)

    u176 = CinematicFeatures.new(u177, u180.flow, 200)
    u176._pathMode = Path

    u176:OnBroadcastChanged(function(a1) -- Line: 543; upvalues: FreecamRemote (upval)
        if not a1 then
            FreecamRemote:FireServer(nil)
        end
    end)

    u176:OnShakeChanged(function(a1) -- Line: 546; upvalues: u183 (upval), toggleShake (upval)
        if a1 ~= u183 then
            toggleShake()
        end
    end)

    u176:OnSwayChanged(function(a1) -- Line: 549; upvalues: u120 (upval), notify (upval)
        u120.swayEnabled = a1
        notify(if not a1 then "SWAY: OFF" else "SWAY: ON")
    end)

    u184 = true
    local CFrame_2 = CurrentCamera.CFrame
    local v2 = u120
    local v3 = u120
    local v4 = u120
    local v5 = u120
    local v6 = Vector2.new(CFrame_2:ToEulerAnglesYXZ())
    local Position = CFrame_2.Position
    local FieldOfView = CurrentCamera.FieldOfView
    v2.cameraRot = v6
    v3.cameraRoll = 0
    v4.cameraPos = Position
    v5.cameraFov = FieldOfView
    v3 = Vector3.new()
    v4 = v3 * 0
    u133.p = v3
    u133.v = v4
    v3 = Vector2.new()
    v4 = v3 * 0
    u138.p = v3
    u138.v = v4
    u141.p = 0
    u141.v = 0
    CurrentCamera.FieldOfView = u120.cameraFov

    Tournament.Init({gui = script.Parent, focus = attachAndChase})

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    v1 = PlayerGui and PlayerGui:FindFirstChild("Notifications")

    PlayerState.Push(
        CurrentCamera,
        {script.Parent, v1}
    )

    u177.Enabled = true
    InputCapture.Start()

    local modeName = "Free"

    if u283 then
        v2 = u283
        u283 = nil
        local argF = v2.argF
        local argG = v2.argG
        u128 = argF
        u129 = argG

        if v2.attachParent and v2.attachParent.Parent then
            Attachment.Parent = v2.attachParent
            u120.positionOffset = v2.positionOffset

            if v2.camLocalOffset then
                u120.cameraPos = v2.attachParent.CFrame:PointToWorldSpace(v2.camLocalOffset)
            end
        end

        if v2.camRotation then
            u120.cameraRot = v2.camRotation
        end

        if v2.camRoll then
            u120.cameraRoll = v2.camRoll
        end

        if v2.camFov then
            u120.cameraFov = v2.camFov
        end

        CurrentCamera.CFrame = (CFrame.new(u120.cameraPos))
            * CFrame.fromEulerAnglesYXZ(u120.cameraRot.X, u120.cameraRot.Y, u120.cameraRoll)
        CurrentCamera.FieldOfView = u120.cameraFov

        if v2.modeData and u161[v2.modeName] and u161[v2.modeName].Deserialize then
            u161[v2.modeName]:Deserialize(v2.modeData)
        end

        if v2.broadcastEnabled ~= nil and u176 then
            u176.broadcastEnabled = v2.broadcastEnabled
        end

        if v2.shakeEnabled ~= nil then
            u183 = v2.shakeEnabled
        end

        modeName = v2.modeName
    end

    u176:SetShakeState(u183)
    u176:SetSwayState(u120.swayEnabled)
    switchMode(modeName, 0, (Vector3.new()))

    if u183 then
        u259:Start()

        if not u272 then
            local FreeCamShake = ReplicatedStorage:FindFirstChild("FreeCamShake")

            if FreeCamShake then
                u272 = FreeCamShake.Event:Connect(function(a1, a2, a3, a4)
                    -- Line: 351
                    -- upvalues: u184 (upval), u259 (upval), u120 (upval)
                    if not u184 then
                        return
                    end

                    u259:ShakeOnce(a1 * u120.shakeIntensity, a2, a3, a4)
                end)
            end
        end
    end

    u277 = RunService.RenderStepped:Connect(step)
    u182 = false

    if u178 then
        u178.Visible = true
        u176:SetVisible(true)
        VehicleSwitcher.SetVisible(true)

        if u181 and u181.hideBtn then
            u181.hideBtn.Text = "HIDE"
        end

        HudBuilder.Fit(u181)
    end

    task.defer(function() -- Line: 612; upvalues: HudBuilder (upval), u181 (upval)
        HudBuilder.Fit(u181)
    end)

    u181.hideBtn.MouseButton1Click:Connect(function()
        -- Line: 616
        -- upvalues: u182 (upval), u178 (upval), setUIVisible (upval), u199 (upval), ReplicatedStorage (upval)
        -- upvalues: u200 (upval), LocalPlayer (upval), notify (upval)
        local v1 = not u182

        if not u178 then
            return
        end

        u182 = v1
        setUIVisible(not v1)

        if v1
            and not pcall(function()
                -- Line: 138
                -- upvalues: u199 (upval), ReplicatedStorage (upval), u200 (upval), LocalPlayer (upval)
                if not u199 then
                    u199 = require(ReplicatedStorage:WaitForChild("Notification", 5))
                end

                if not u200 or not u200.Parent then
                    local Notifications = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Notifications", 5)
                    local Notifications_2 = Notifications

                    if Notifications_2 then
                        Notifications_2 = Notifications:WaitForChild("Notifications", 5)
                    end

                    u200 = Notifications_2
                end

                if u199 then
                    if u200 then
                        u199.New(
                            u200,
                            "Freecam UI hidden. Press \\ or SHOW to bring it back",
                            false,
                            {TextColor3 = Color3.fromRGB(255, 200, 60)}
                        )
                    end
                end
            end) then
            notify("FREECAM UI HIDDEN")
        end
    end)

    u278 = (u177:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 620
        -- upvalues: HudBuilder (upval), u181 (upval)
        HudBuilder.Fit(u181)
    end)
    _G.freecam = false
end

local function stopFreecam()
    -- Line: 627
    -- upvalues: u184 (ref), Attachment (val), u283 (ref), u120 (val), u128 (ref), u129 (ref), u162 (ref), u176 (ref)
    -- upvalues: u183 (ref), FreecamRemote (val), u259 (val), Tournament (val), applyTeamLabel (val), u272 (ref)
    -- upvalues: InputCapture (val), u277 (ref), u278 (ref), Path (val), PlayerState (val), CurrentCamera (ref)
    -- upvalues: u182 (ref), u178 (ref), u179 (ref), VehicleSwitcher (val), u181 (ref), u177 (ref), u180 (ref)
    -- upvalues: u186 (ref), u188 (ref), u187 (ref)
    u184 = false
    local Parent = Attachment.Parent
    local v1 = {
        modeName = u120.activeModeName,
        attachParent = Parent,
        positionOffset = u120.positionOffset,
        argF = u128,
        argG = u129,
    }
    v1.modeData = u162 and u162.Serialize and u162:Serialize() or nil
    v1.camRotation = u120.cameraRot
    v1.camRoll = u120.cameraRoll
    v1.camFov = u120.cameraFov
    v1.broadcastEnabled = u176 and u176.broadcastEnabled
    v1.shakeEnabled = u183
    local v2 = Parent and Parent.CFrame:PointToObjectSpace(u120.cameraPos) or nil
    v1.camLocalOffset = v2
    u283 = v1

    FreecamRemote:FireServer(nil)
    u259:Stop()

    if u259._camShakeInstances then
        table.clear(u259._camShakeInstances)
    end

    Tournament.SetEnabled(false)

    _G.tournamentmode = false

    for i, v in ipairs(workspace.Vehicles:GetChildren()) do
        applyTeamLabel(v)
    end

    if u272 then
        u272:Disconnect()

        u272 = nil
    end

    InputCapture.Stop()

    if u277 then
        u277:Disconnect()

        u277 = nil
    end

    if u278 then
        u278:Disconnect()

        u278 = nil
    end

    Path:ClearPending()
    PlayerState.Pop(CurrentCamera)

    u182 = false

    if u178 then
        u178.Visible = false
        u179.Visible = false

        u176:SetVisible(false)
        VehicleSwitcher.SetVisible(false)

        if u181 and u181.hideBtn then
            u181.hideBtn.Text = "SHOW"
        end
    end

    u176:Hide()

    if u177 then
        u177:Destroy()

        u177 = nil
        u178 = nil
        u179 = nil
        u180 = {}
    end

    u186 = nil

    if u188 then
        task.cancel(u188)

        u188 = nil
    end

    u187 = nil
    _G.freecam = true
end

local u308 = nil
local u309 = nil

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 686
    -- upvalues: UserInputService (val), u120 (val), switchMode (val), u128 (ref), u129 (ref), attachTarget (val)
    -- upvalues: u184 (ref), u309 (ref), GoPro (val), notify (val), u308 (ref), Path (val), VehicleSwitcher (val)
    -- upvalues: Attachment (val), Projectile (val), u176 (ref), u182 (ref), u178 (ref), setUIVisible (val), u199 (ref)
    -- upvalues: ReplicatedStorage (val), u200 (ref), LocalPlayer (ref), u185 (ref), Tournament (val)
    -- upvalues: applyTeamLabel (val), CurrentCamera (ref), SavedPositions (val)
    local KeyCode, v1, v2, v3, v4
    local dispatch = 0

    while true do
        if dispatch < 54 then
            if dispatch < 27 then
                if dispatch < 13 then
                    if dispatch < 6 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                dispatch = if not a2 then 2 else 1
                            elseif dispatch < 2 then
                                return
                            else
                                KeyCode = a1.KeyCode
                                v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                                dispatch = if v1 then 4 else 3
                            end
                        elseif dispatch < 4 then
                            v1 = UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
                            dispatch = 4
                        else
                            dispatch = if dispatch < 5 then
                                if KeyCode ~= Enum.KeyCode.F then 9 else 5
                            else
                                if u120.activeModeName ~= "Trail" then 7 else 6
                        end
                    elseif dispatch < 9 then
                        if dispatch < 7 then
                            switchMode("Free", 0, (Vector3.new()))

                            dispatch = 41
                        elseif dispatch < 8 then
                            u128 = true
                            u129 = false

                            attachTarget()

                            dispatch = if not u184 then 41 else 8
                        else
                            switchMode("Trail", 0, (Vector3.new()))

                            dispatch = 41
                        end
                    elseif dispatch < 11 then
                        dispatch = if dispatch < 10 then
                            if KeyCode ~= Enum.KeyCode.H then 14 else 10
                        else
                            if u120.activeModeName ~= "Follow" then 12 else 11
                    elseif dispatch < 12 then
                        switchMode("Free", 0, (Vector3.new()))

                        dispatch = 41
                    else
                        u128 = false
                        u129 = true

                        attachTarget()

                        dispatch = if not u184 then 41 else 13
                    end
                elseif dispatch < 20 then
                    if dispatch < 16 then
                        if dispatch < 14 then
                            switchMode("Follow", 0, (Vector3.new()))

                            dispatch = 41
                        else
                            dispatch = if dispatch < 15 then
                                if KeyCode ~= Enum.KeyCode.G then 18 else 15
                            else
                                if u120.activeModeName ~= "Chase" then 17 else 16
                        end
                    elseif not (dispatch < 18) then
                        dispatch = if dispatch < 19 then
                            if KeyCode ~= Enum.KeyCode.B then 23 else 19
                        else
                            if u120.activeModeName ~= "Flyby" then 21 else 20
                    else
                        if dispatch < 17 then
                            switchMode("Free", 0, (Vector3.new()))
                        else
                            attachTarget()
                            switchMode("Chase", 0, (Vector3.new()))
                        end

                        dispatch = 41
                    end
                elseif dispatch < 23 then
                    if dispatch < 21 then
                        switchMode("Free", 0, (Vector3.new()))

                        dispatch = 41
                    elseif dispatch < 22 then
                        attachTarget()

                        dispatch = if not u184 then 41 else 22
                    else
                        switchMode("Flyby", 0, (Vector3.new()))

                        dispatch = 41
                    end
                elseif dispatch < 25 then
                    dispatch = if dispatch < 24 then
                        if KeyCode ~= Enum.KeyCode.V then 29 else 24
                    else
                        if u184 then 26 else 25
                elseif dispatch < 26 then
                    return
                else
                    dispatch = if u120.activeModeName ~= "Walk" then 28 else 27
                end
            elseif dispatch < 40 then
                if dispatch < 33 then
                    if dispatch < 30 then
                        if dispatch < 28 then
                            switchMode("Free", 0, (Vector3.new()))

                            dispatch = 41
                        elseif dispatch < 29 then
                            switchMode("Walk", 0, (Vector3.new()))

                            dispatch = 41
                        else
                            dispatch = if KeyCode ~= Enum.KeyCode.K then 41 else 30
                        end
                    elseif dispatch < 31 then
                        dispatch = if u184 then 32 else 31
                    elseif dispatch < 32 then
                        return
                    else
                        v2 = tick()
                        dispatch = if u120.activeModeName ~= "GoPro" then 40 else 33
                    end
                elseif dispatch < 36 then
                    if dispatch < 34 then
                        dispatch = if not u309 then 39 else 34
                    elseif dispatch < 35 then
                        dispatch = if not (v2 - u309.t < 0.3) then 39 else 35
                    else
                        task.cancel(u309.thread)

                        u309 = nil
                        GoPro:ToggleLock()

                        v3 = notify
                        dispatch = if not GoPro._locked then 37 else 36
                    end
                elseif dispatch < 38 then
                    v4 = if dispatch < 37 then "GOPRO LOCK: ON" else "GOPRO LOCK: OFF"
                    dispatch = 38
                else
                    if dispatch < 39 then
                        v3(v4)
                    else
                        u309 = {
                            t = v2,
                            thread = task.delay(
                                0.3,
                                function() -- Line: 746; upvalues: u120 (upval), switchMode (upval), u309 (upval)
                                    if u120.activeModeName == "GoPro" then
                                        switchMode("Free", 0, (Vector3.new()))
                                    end

                                    u309 = nil
                                end
                            ),
                        }
                    end

                    dispatch = 41
                end
            elseif dispatch < 47 then
                if dispatch < 43 then
                    if dispatch < 41 then
                        attachTarget()
                        switchMode("GoPro", 0, (Vector3.new()))

                        dispatch = 41
                    else
                        if not (dispatch < 42) then
                            return
                        end

                        dispatch = if u184 then 43 else 42
                    end
                elseif dispatch < 45 then
                    if not (dispatch < 44) then
                        u308 = tick()
                        return
                    end

                    dispatch = if KeyCode ~= Enum.KeyCode.Y then 45 else 44
                elseif dispatch < 46 then
                    dispatch = if KeyCode ~= Enum.KeyCode.T then 48 else 46
                else
                    Path:ClearPending()

                    dispatch = if u120.activeModeName ~= "Path" then 111 else 47
                end
            elseif dispatch < 50 then
                if dispatch < 48 then
                    switchMode("Free", 0, (Vector3.new()))
                    return
                else
                    if not (dispatch < 49) then
                        VehicleSwitcher.Prev()
                        return
                    end

                    dispatch = if KeyCode ~= Enum.KeyCode.Comma then 50 else 49
                end
            elseif dispatch < 52 then
                if not (dispatch < 51) then
                    VehicleSwitcher.Next()
                    return
                end

                dispatch = if KeyCode ~= Enum.KeyCode.Period then 52 else 51
            else
                dispatch = if dispatch < 53 then
                    if KeyCode ~= Enum.KeyCode.Backspace then 55 else 53
                else
                    if not v1 then 55 else 54
            end
        elseif dispatch < 81 then
            if dispatch < 67 then
                if dispatch < 60 then
                    if dispatch < 57 then
                        if dispatch < 55 then
                            u128 = false
                            u129 = false
                            v3 = u120
                            Attachment.Parent = nil
                            v3.positionOffset = nil

                            switchMode("Free", 0, (Vector3.new()))

                            return
                        else
                            dispatch = if dispatch < 56 then
                                if KeyCode ~= Enum.KeyCode.End then 63 else 56
                            else
                                if u120.activeModeName ~= "Projectile" then 62 else 57
                        end
                    elseif dispatch < 58 then
                        dispatch = if not v1 then 59 else 58
                    elseif dispatch < 59 then
                        Projectile:Unlock()
                        return
                    else
                        dispatch = if not Projectile._lastTracked then 61 else 60
                    end
                elseif dispatch < 63 then
                    if dispatch < 61 then
                        Projectile:Lock()
                        return
                    end

                    if not (dispatch < 62) then
                        switchMode("Projectile", 0, (Vector3.new()))
                        return
                    end

                    switchMode("Free", 0, (Vector3.new()))

                    return
                elseif dispatch < 65 then
                    if dispatch < 64 then
                        dispatch = if KeyCode ~= Enum.KeyCode.J then 68 else 64
                    else
                        u120.turntableMode = not u120.turntableMode
                        v2 = notify
                        dispatch = if not u120.turntableMode then 66 else 65
                    end
                else
                    v3 = if dispatch < 66 then "TURNTABLE: ON" else "TURNTABLE: OFF"
                    dispatch = 67
                end
            elseif dispatch < 74 then
                if dispatch < 70 then
                    if dispatch < 68 then
                        v2(v3)
                        return
                    elseif dispatch < 69 then
                        dispatch = if KeyCode ~= Enum.KeyCode.L then 73 else 69
                    else
                        u120.useLocalPanning = not u120.useLocalPanning
                        v2 = notify
                        dispatch = if not u120.useLocalPanning then 71 else 70
                    end
                elseif dispatch < 72 then
                    v3 = if dispatch < 71 then "PAN: LOCAL" else "PAN: WORLD"
                    dispatch = 72
                elseif dispatch < 73 then
                    v2(v3)
                    return
                else
                    dispatch = if KeyCode ~= Enum.KeyCode.O then 79 else 74
                end
            elseif dispatch < 77 then
                if dispatch < 75 then
                    dispatch = if not u176 then 111 else 75
                elseif dispatch < 76 then
                    v3 = notify
                    dispatch = if not (u176:ToggleThirds()) then 77 else 76
                else
                    v4 = "RULE OF 1/3: ON"
                    dispatch = 78
                end
            elseif dispatch < 79 then
                if not (dispatch < 78) then
                    v3(v4)
                    return
                end

                v4 = "RULE OF 1/3: OFF"
                dispatch = 78
            elseif dispatch < 80 then
                dispatch = if KeyCode ~= Enum.KeyCode.BackSlash then 85 else 80
            else
                v2 = not u182
                dispatch = if u178 then 82 else 81
            end
        elseif dispatch < 96 then
            if dispatch < 87 then
                if dispatch < 84 then
                    if dispatch < 82 then
                        return
                    elseif dispatch < 83 then
                        u182 = v2
                        setUIVisible(not v2)

                        dispatch = if not v2 then 111 else 83
                    else
                        dispatch = if pcall(function()
                            -- Line: 138
                            -- upvalues: u199 (upval), ReplicatedStorage (upval), u200 (upval), LocalPlayer (upval)
                            if not u199 then
                                u199 = require(ReplicatedStorage:WaitForChild("Notification", 5))
                            end

                            if not u200 or not u200.Parent then
                                local Notifications = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Notifications", 5)
                                u200 = Notifications and Notifications:WaitForChild("Notifications", 5)
                            end

                            if u199 and u200 then
                                u199.New(
                                    u200,
                                    "Freecam UI hidden. Press \\ or SHOW to bring it back",
                                    false,
                                    {TextColor3 = Color3.fromRGB(255, 200, 60)}
                                )
                            end
                        end) then
                            111
                        else
                            84
                    end
                elseif dispatch < 85 then
                    notify("FREECAM UI HIDDEN")
                    return
                elseif dispatch < 86 then
                    dispatch = if KeyCode ~= Enum.KeyCode.M then 95 else 86
                else
                    v2 = Tournament.IsEnabled()
                    dispatch = if v2 then 88 else 87
                end
            elseif dispatch < 92 then
                if dispatch < 88 then
                    v2 = not u185
                    dispatch = 88
                elseif dispatch < 91 then
                    u185 = v2
                    local dispatchExit = nil

                    for i8, i52 in ipairs(workspace.Vehicles:GetChildren()) do
                        local dispatch2 = 89

                        while true do
                            applyTeamLabel(i52)
                            break
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 91
                else
                    v2 = notify
                    dispatch = if not u185 then 93 else 92
                end
            elseif dispatch < 94 then
                v3 = if dispatch < 93 then "TEAM LABELS: ON" else "TEAM LABELS: OFF"
                dispatch = 94
            elseif dispatch < 95 then
                v2(v3)
                return
            else
                dispatch = if KeyCode ~= Enum.KeyCode.R then 106 else 96
            end
        elseif dispatch < 105 then
            if dispatch < 99 then
                if dispatch < 97 then
                    dispatch = if not LocalPlayer:GetAttribute("tps") then 106 else 97
                else
                    if not (dispatch < 98) then
                        notify("TOURNAMENT: NOT A REFEREE")
                        return
                    end

                    dispatch = if Tournament.IsRef() then 99 else 98
                end
            elseif dispatch < 103 then
                if dispatch < 102 then
                    Tournament.SetEnabled(not Tournament.IsEnabled())

                    _G.tournamentmode = Tournament.IsEnabled()
                    local dispatchExit2 = nil

                    for i9, i62 in ipairs(workspace.Vehicles:GetChildren()) do
                        local dispatch3 = 100

                        while true do
                            applyTeamLabel(i62)
                            break
                        end

                        if dispatchExit2 then
                            break
                        end
                    end

                    dispatch = 102
                else
                    v3 = notify
                    dispatch = if not Tournament.IsEnabled() then 104 else 103
                end
            else
                v4 = if dispatch < 104 then "TOURNAMENT: ON" else "TOURNAMENT: OFF"
                dispatch = 105
            end
        elseif dispatch < 108 then
            if dispatch < 106 then
                v3(v4)
                return
            else
                dispatch = if dispatch < 107 then
                    if KeyCode ~= Enum.KeyCode.Semicolon then 110 else 107
                else
                    if not v1 then 109 else 108
            end
        elseif dispatch < 110 then
            if not (dispatch < 109) then
                u120.minHeightEnabled = true
                u120.minHeight = CurrentCamera.CFrame.Y

                notify(string.format("MIN-HEIGHT: %.2f", u120.minHeight))

                return
            end

            u120.minHeightEnabled = false
            u120.minHeight = 0

            notify("MIN-HEIGHT: OFF")

            return
        else
            if not (dispatch < 111) then
                return
            end

            SavedPositions.HandleInput(KeyCode, CurrentCamera, u120, Attachment)

            dispatch = 111
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 847
    -- upvalues: u184 (ref), u308 (ref), Path (val), Attachment (val), switchMode (val)
    if a1.KeyCode ~= Enum.KeyCode.Y then
        return
    end

    if u184 and u308 then
        local v1 = tick() - u308
        u308 = nil

        if not (v1 >= 0.4) then
            Path:TapNode()
            return
        end

        if not Path:CommitPath(Attachment) then
            return
        end

        switchMode("Path", 0, (Vector3.new()))

        return
    end

    u308 = nil
end)

local u324 = false

local function toggle() -- Line: 861; upvalues: u324 (ref), stopFreecam (val), startFreecam (val)
    if not u324 then
        startFreecam()
    else
        stopFreecam()
    end

    u324 = not u324
end

local function checkMacro()
    -- Line: 862
    -- upvalues: u106 (val), UserInputService (val), u324 (ref), stopFreecam (val), startFreecam (val)
    local v1 = #u106 - 1

    for i = 1, v1 do
        if not UserInputService:IsKeyDown(u106[i]) then
            return
        end
    end

    if not u324 then
        startFreecam()
    else
        stopFreecam()
    end

    u324 = not u324
end

local v5 = u106[#u106]

ContextActionService:BindActionAtPriority(
    "FreecamToggle",
    function(a1, a2, a3) -- Line: 867; upvalues: u106 (val), checkMacro (val)
        if a2 == Enum.UserInputState.Begin and a3.KeyCode == u106[#u106] then
            checkMacro()
        end

        return Enum.ContextActionResult.Pass
    end,
    false,
    Value,
    v5
)