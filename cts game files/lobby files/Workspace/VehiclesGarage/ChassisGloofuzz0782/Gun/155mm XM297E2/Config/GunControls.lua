-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls
-- Decompile time: 119.57 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9
local u1305 = {}
local TweenService = game:GetService("TweenService")
u1305.gs = game:GetService("GuiService")
u1305.UserInputService = game:GetService("UserInputService")
u1305.PS = game:GetService("PhysicsService")
u1305.RS = game.ReplicatedStorage.VehicleModuleScripts.Particles
u1305.Debris = game:GetService("Debris")
u1305.chassis = script.Parent.Parent.Parent.Parent
u1305.plr = game.Players.LocalPlayer
u1305.mouse = u1305.plr:GetMouse()
u1305.runservice = game:GetService("RunService")
u1305.inputModule = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)
u1305.Trajectory = require(game.ReplicatedStorage.VehicleModuleScripts.Trajectory)
u1305.CasingTypes = game.ReplicatedStorage.VehicleModuleScripts.CasingTypes
u1305.shakeModule = require(game.ReplicatedStorage.VehicleModuleScripts.CamShakeGun)
u1305.recoilForce = script.Parent.RecoilForce.Value
u1305.hullModel = u1305.chassis.Hull[u1305.chassis.HullStr.Value]
u1305.turretModel = u1305.chassis.Turret[u1305.chassis.TurretStr.Value]
u1305.gunModel = u1305.chassis.Gun[u1305.chassis.GunStr.Value]
u1305.reloadMultRaw = u1305.turretModel:GetAttribute("ReloadMultiplier") or 1
u1305.reloadMultRaw2 = u1305.reloadMultRaw
u1305.gunCaliber = u1305.gunModel.Config.GunCaliber.Value
u1305.baseReloadTime = script.Parent.ReloadTime.Value
u1305.FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")

if u1305.reloadMultRaw < 1 then
    u1305.reloadMultRaw2 = 1
end

u1305.reloadMultActual = math.clamp(u1305.reloadMultRaw * 2 / math.max(u1305.gunCaliber ^ 0.3333333333333333 - 2.27, 0.001), 0, (math.clamp(u1305.reloadMultRaw2, 0, (math.clamp(math.sqrt(u1305.gunCaliber) - 5.91, 0, u1305.reloadMultRaw2)) + 1)))
u1305.gunBrickTbl = {}
u1305.gunBrickCtr = 0

debug.profilebegin("GunBrickSetup")

local _next = next
local Descendants, Descendants_2 = script.Parent.Parent:GetDescendants()

for k, v in _next, Descendants, Descendants_2 do
    if v:IsA("Part")
        and v.Name == "GunBrick"
        and v.Parent.Name ~= "Secondary"
        and v.Parent.Name ~= "Missile" then
        v7 = v.Attachment
        v8 = u1305.gunBrickTbl
        v9 = {
            v7:FindFirstChild("MuzzleFire"),
            v7:FindFirstChild("MuzzleSmoke"),
            v7:FindFirstChild("MuzzleLight"),
            v7:FindFirstChild("MuzzleSparks"),
            v7:FindFirstChild("AfterSmoke"),
            v7:FindFirstChild("MuzzleFlash"),
            (v7:FindFirstChild("BarrelSparks")),
        }
        v8[v] = v9
        u1305.gunBrickCtr = u1305.gunBrickCtr + 1
    end
end

debug.profileend()

local Value = script.Parent:FindFirstChild("Clip") and script.Parent.Clip.Value
    or u1305.turretModel.Config:FindFirstChild("Clip")
        and math.max(math.floor(u1305.turretModel.Config.Clip.Value * 75 / u1305.gunCaliber ^ 2), 1)
u1305.clip = Value

if u1305.clip then
    u1305.clip = u1305.clip - u1305.clip % u1305.gunBrickCtr
end

local Value_2 = script.Parent:FindFirstChild("ClipReload")
    and script.Parent:FindFirstChild("ClipReload").Value
    or u1305.turretModel.Config:FindFirstChild("Clip")
        and script.Parent.ReloadTime.Value / u1305.reloadMultRaw / 1.5
u1305.clipReload = Value_2

if not script.Parent:FindFirstChild("Clip") and u1305.turretModel.Config:FindFirstChild("Clip") then
    local clipReload = u1305.clipReload < 1 and u1305.clipReload ^ 0.6 or u1305.clipReload
    u1305.clipReload = clipReload
end

if u1305.clipReload and not script.Parent:FindFirstChild("ClipReload") then
    u1305.clipReload = math.max(u1305.clipReload, script.Parent.ReloadTime.Value / u1305.reloadMultActual / ((math.max(math.sqrt(u1305.gunCaliber) - 5.91, 0)) + 1))
end

u1305.currentClip = u1305.clip
local v10 = script.Parent.ReloadTime.Value * (u1305.clip or 1)
u1305.origReloadTime = v10 + (if not u1305.clip then 0 else if not (1 < u1305.clip) then 0 else 3)
u1305.ReloadTime = u1305.origReloadTime / u1305.reloadMultActual
u1305.gunBrick = u1305.gunModel:FindFirstChild("GunBrick", true)
u1305.gunMount = u1305.gunModel:FindFirstChild("GunMount", true)
u1305.recoilMount = u1305.gunModel:FindFirstChild("RecoilMount", true)

if u1305.gunModel:GetAttribute("GravityGun") then
    u1305.gravityGun = require(game.ReplicatedStorage.VehicleModuleScripts.GravityGun).init(u1305)
end

u1305.mouseDown = false
u1305.isSpacePressed = false
u1305.isRKeyPressed = false
local _shared = shared
local mobileWire = shared.mobileWire or {}
_shared.mobileWire = mobileWire
local TweenService_2 = game:GetService("TweenService")

local function wireGunFlag(a1, a2) -- Line: 74; upvalues: TweenService_2 (val)
    local THEME = game.ReplicatedStorage:FindFirstChild("THEME")

    local function release() -- Line: 80; upvalues: TweenService_2 (upval), a1 (val), a2 (val)
        TweenService_2:Create(
            a1,
            TweenInfo.new(0.1),
            {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
        ):Play()

        a2(false)
    end

    local v1 = a1.MouseButton1Down:Connect(function()
        -- Line: 76
        -- upvalues: THEME (val), TweenService_2 (upval), a1 (val), a2 (val)
        if THEME then
            TweenService_2:Create(
                a1,
                TweenInfo.new(0.1),
                {BackgroundColor3 = THEME.Value}
            ):Play()
        end

        a2(true)
    end)
    local v2 = a1.MouseButton1Up:Connect(release)
    local v3 = a1.MouseLeave:Connect(release)

    if shared.gunConns then
        table.insert(shared.gunConns, v1)
        table.insert(shared.gunConns, v2)
        table.insert(shared.gunConns, v3)
    end
end

local mobileWire_2 = shared.mobileWire

function mobileWire_2.fireMain(a1) -- Line: 93; upvalues: wireGunFlag (val), u1305 (val)
    wireGunFlag(
        a1,
        function(a1) -- Line: 93; upvalues: u1305 (upval)
            u1305.mouseDown = a1
        end
    )
end

local mobileWire_3 = shared.mobileWire

function mobileWire_3.fireSecondary(a1) -- Line: 94; upvalues: wireGunFlag (val), u1305 (val)
    wireGunFlag(
        a1,
        function(a1) -- Line: 94; upvalues: u1305 (upval)
            u1305.isSpacePressed = a1
        end
    )
end

local mobileWire_4 = shared.mobileWire

function mobileWire_4.fireMissile(a1) -- Line: 95; upvalues: wireGunFlag (val), u1305 (val)
    wireGunFlag(
        a1,
        function(a1) -- Line: 95; upvalues: u1305 (upval)
            u1305.isRKeyPressed = a1
        end
    )
end

u1305.ctrlDown = false
u1305.reloading = -1
u1305.shootanims = {}
u1305.animcontrollers = {}

for k2, i in pairs(u1305.turretModel:GetDescendants()) do
    if i:IsA("AnimationController") then
        table.insert(u1305.animcontrollers, i)
    end
end

if next(u1305.animcontrollers) then
    for k3, j in pairs(u1305.animcontrollers) do
        if j:FindFirstChild("shoot") then
            for k4, k5 in pairs(j.shoot:GetChildren()) do
                table.insert(
                    u1305.shootanims,
                    {j:LoadAnimation(k5), j}
                )
            end
        end
    end
end

u1305.clipTextLabel = nil
debug.profilebegin("UIInit")
require(script:WaitForChild("UI")).init(u1305)
debug.profileend()
debug.profilebegin("GlobalsInit")
require(script:WaitForChild("Globals"))(u1305)

local clips = shared.clips
local gunMount = shared.gunMount
local gunModel = shared.gunModel

u1305.chassis.Destroying:Once(function()
    -- Line: 133
    -- upvalues: u1305 (val), clips (val), gunMount (val), gunModel (val)
    local v1

    if u1305.irlm then
        pcall(function() -- Line: 135; upvalues: u1305 (upval)
            u1305.irlm:stop()
        end)

        u1305.irlm = nil
    end

    for k, v in pairs(u1305) do
        if typeof(v) == "Instance"
            and v ~= u1305.chassis
            and v ~= u1305.plr
            and v ~= u1305.mouse then
            u1305[k] = nil
        end
    end

    for i, i2 in ipairs({"gunBrickTbl", "secondaryGunBrickTbl", "overheatGuns", "reloadingGuns", "clipReloading"}) do
        v1 = u1305[i2]

        if type(v1) == "table" then
            table.clear(v1)
        end
    end

    if type(clips) == "table" then
        table.clear(clips)
    end

    if shared.gunMount == gunMount then
        shared.gunMount = nil
    end

    if shared.gunModel == gunModel then
        shared.gunModel = nil
    end

    u1305.segmentRay = nil
    u1305.chassis = nil
end)

debug.profileend()

u1305.ContentProvider = game:GetService("ContentProvider")
u1305.runservice = game:GetService("RunService")
u1305.cs = game:GetService("CollectionService")

local function makeTagCache(a1) -- Line: 169; upvalues: u1305 (val)
    local Tagged = u1305.cs:GetTagged(a1)
    local v1 = (u1305.cs:GetInstanceAddedSignal(a1)):Connect(function(a1) -- Line: 172; upvalues: Tagged (val)
        table.insert(Tagged, a1)
    end)
    local v2 = (u1305.cs:GetInstanceRemovedSignal(a1)):Connect(function(a1) -- Line: 175; upvalues: Tagged (val)
        local v1 = table.find(Tagged, a1)

        if v1 then
            local v2 = #Tagged
            Tagged[v1] = Tagged[v2]
            Tagged[v2] = nil
        end
    end)

    if shared.gunConns then
        table.insert(shared.gunConns, v1)
        table.insert(shared.gunConns, v2)
    end

    return Tagged
end

local SmokeObj = makeTagCache("SmokeObj")
local ray_ignore = makeTagCache("ray_ignore")
local u497 = RaycastParams.new()
local u1456 = RaycastParams.new()
local u500 = {}

function u1305.segmentRay(a1, a2, a3)
    -- Line: 199
    -- upvalues: u500 (val), u1305 (val), SmokeObj (val), ray_ignore (val), u497 (val)
    debug.profilebegin("segmentRay")

    local v1 = u500
    table.clear(v1)

    local v2 = 2
    v1[1] = u1305.chassis
    v1[2] = workspace.VehiclesSim

    for i, v in ipairs(SmokeObj) do
        v2 = v2 + 1
        v1[v2] = v
    end

    for i2, i3 in ipairs(ray_ignore) do
        v2 = v2 + 1
        v1[v2] = i3
    end

    if a3 then
        local Map = workspace:FindFirstChild("Map")

        if Map then
            v1[v2 + 1] = Map
        end
    end

    u497.ExcludeInstances = v1
    v2 = workspace:Raycast(a1, a2 - a1, u497)

    debug.profileend()

    if v2 then
        return v2.Instance, v2.Position
    end

    return nil, a2
end

v7 = shared.zoomed.Changed:Connect(function() -- Line: 234; upvalues: TweenService (val), u1305 (val)
    debug.profilebegin("zoomedChanged")

    if not shared.zoomed.Value then
        TweenService:Create(
            u1305.frame,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {
                Position = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X / 2, 0, workspace.CurrentCamera.ViewportSize.Y / 3),
            }
        ):Play()

        if u1305.reloading <= 0 then
            TweenService:Create(
                u1305.bgCircle,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = Color3.fromRGB(255, 255, 255)}
            ):Play()
        end

        TweenService:Create(
            u1305.leftImg,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {ImageColor3 = Color3.fromRGB(255, 255, 255)}
        ):Play()

        TweenService:Create(
            u1305.rightImg,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {ImageColor3 = Color3.fromRGB(255, 255, 255)}
        ):Play()

        TweenService:Create(
            u1305.uis,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Color = Color3.fromRGB(0, 0, 0)}
        ):Play()
    else
        TweenService:Create(
            u1305.frame,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Position = UDim2.new(0.5, 0, 0.5, 0)}
        ):Play()

        if not shared.BToggle then
            if u1305.reloading <= 0 then
                TweenService:Create(
                    u1305.bgCircle,
                    TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()
            end

            TweenService:Create(
                u1305.leftImg,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                u1305.rightImg,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                u1305.uis,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Color = Color3.fromRGB(255, 255, 255)}
            ):Play()
        end
    end

    debug.profileend()
end)

table.insert(shared.gunConns, v7)

if u1305.turretModel.Config.HzLimits.Value == "-180,180" then
    debug.profilebegin("CollisionGroupSetup")

    local _next_2 = next
    local Descendants_3, Descendants_4 = u1305.gunModel:GetDescendants()

    for k6, n in _next_2, Descendants_3, Descendants_4 do
        if n:IsA("BasePart") and n.CollisionGroup == "3TURRET" then
            n.CollisionGroup = "8GUN"
        end
    end

    debug.profileend()
end

local function getPlayerFromChassis(a1) -- Line: 269
    debug.profilebegin("getPlayerFromChassis")

    local Owner = game.Players:FindFirstChild(a1:FindFirstChild("HullNode") and a1.HullNode:GetAttribute("Owner") or "")
        or game.Players:FindFirstChild((a1.Name:sub(8)))
            or a1:FindFirstChild("Owner") and a1.Owner.Value
    debug.profileend()

    return Owner
end

function u1305.isDifferentTeamOrStudio(a1) -- Line: 279; upvalues: getPlayerFromChassis (val)
    local Team
    debug.profilebegin("isDifferentTeamOrStudio")

    if not a1 then
        debug.profileend()
        return false
    end

    if not a1:GetAttribute("Server") and not a1:FindFirstChild("HullNode") then
        debug.profileend()
        return false
    end

    local v1 = getPlayerFromChassis(a1)

    if not v1 and not a1:GetAttribute("Server") then
        warn("FAILED TO FIND PLAYER, PLEASE INCLUDE THIS WITH BUG REPORTS")
    end

    local u23 = nil
    local success = pcall(function() -- Line: 290; upvalues: u23 (ref)
        u23 = game.Players.LocalPlayer.Team
    end)

    if not u23 or not success then
        warn("FAILED TO GET LOCALPLAYER TEAM, PLEASE INCLUDE THIS WITH BUG REPORTS")
    end

    if a1:GetAttribute("Server") and a1:GetAttribute("team") and u23 then
        return (a1:GetAttribute("team")) ~= u23.Name
    end

    debug.profileend()

    if not a1:GetAttribute("Server") then
        Team = v1 and v1.Team and v1.Team ~= game.Players.LocalPlayer.Team
    else
        Team = not a1:GetAttribute("team")

        if not Team then
            Team = not u23

            if not Team then
                Team = true

                if (a1:GetAttribute("team")) == u23.Name then
                    Team = v1
                        and v1.Team and v1.Team ~= game.Players.LocalPlayer.Team
                end
            end
        end
    end

    return Team
end

u1305.attachCrosshairTbl = {}

function u1305.makeCrosshair(a1, a2) -- Line: 311; upvalues: u1305 (val)
    debug.profilebegin("makeCrosshair")

    local v1 = Instance.new("Attachment", u1305.chassis.HullNode)
    v1.Name = "AttachCrosshair"
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Size = UDim2.new(1, 30, 1, 30)
    BillboardGui.Parent = v1
    BillboardGui.Adornee = v1
    local v2 = Instance.new("Frame", BillboardGui)
    v2.Size = UDim2.new(0.5 * (a2 / u1305.gunCaliber) ^ 0.5, 0, 0.5 * (a2 / u1305.gunCaliber) ^ 0.5, 0)
    v2.Position = UDim2.new(0.5, 0, 0.5, 0)
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.BackgroundTransparency = 1
    local v3 = Instance.new("UICorner", v2)
    v3.CornerRadius = UDim.new(1, 0)
    v3 = Instance.new("UIStroke", v2)
    v3.Transparency = 0.3
    v3.Color = a1
    v3.Thickness = 1

    if u1305.turretModel and u1305.turretModel:GetAttribute("noturret") then
        BillboardGui.Enabled = false
        v2.Visible = false
    end

    debug.profileend()

    return v1, BillboardGui
end

v9, v1 = u1305.makeCrosshair(Color3.fromRGB(255, 255, 255), u1305.gunCaliber)
u1305.attachCrosshair = v9
u1305.billGui = v1

table.insert(
    u1305.attachCrosshairTbl,
    {u1305.attachCrosshair, u1305.billGui, u1305.gunMount}
)

u1305.secondaryCtr = 0
u1305.secondaryGunBrickTbl = {}
u1305.overheatGuns = {}
u1305.ejectTbl = {}
u1305.secondaryEjectTbl = {}

debug.profilebegin("SecondaryGunSetup")

local _next_3 = next
local Descendants_5, Descendants_6 = u1305.chassis:GetDescendants()

for k7, m in _next_3, Descendants_5, Descendants_6 do
    if not m:IsA("BasePart") then
        if m:IsA("Attachment") and m.Name == "Eject" then
            if not m:FindFirstChild("SecondaryGunBrick") then
                table.insert(u1305.ejectTbl, m)
            else
                table.insert(u1305.secondaryEjectTbl, m)
            end
        end
    elseif m.Name == "Secondary" then
        u1305.secondaryCtr = u1305.secondaryCtr + 1
        v4 = m.GunBrick.Attachment
        u1305.secondaryGunBrickTbl[m.GunBrick] = {v4.MuzzleFire, v4.MuzzleSmoke, v4.MuzzleLight, v4.MuzzleSparks}
        u1305.overheatGuns[m] = {0, false}
        v5, v6 = u1305.makeCrosshair(Color3.fromRGB(255, 255, 255), m.Config.GunCaliber.Value)

        table.insert(
            u1305.attachCrosshairTbl,
            {v5, v6, m}
        )
    elseif m:IsA("Attachment") and m.Name == "Eject" then
        if not m:FindFirstChild("SecondaryGunBrick") then
            table.insert(u1305.ejectTbl, m)
        else
            table.insert(u1305.secondaryEjectTbl, m)
        end
    end
end

debug.profileend()

u1305.hzFrame = nil
u1305.vtFrame = nil
u1305.shellsTable = {}
u1305.pendingsel = nil
u1305.keyNum = 1
u1305.keyName = "One"
u1305.guiCreatorMS = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
u1305.shellsGuiTable = {}

debug.profilebegin("ShellGuiCreation")

local _next_4 = next
local Children, Children_2 = script.Parent.Shells:GetChildren()

for k8, i5 in _next_4, Children, Children_2 do
    v4 = u1305.guiCreatorMS.createShellGui(k8, i5, u1305.frameBox, u1305.shellsTable, u1305.shellsGuiTable)

    if u1305.gunModel.Name == "No gun" then
        v4.Visible = false
        v4:SetAttribute("hide", true)
    end
end

if u1305.gunModel.Name == "No gun" then
    local ShellDivider = u1305.frameBox:FindFirstChild("ShellDivider")

    if ShellDivider then
        ShellDivider.Visible = false
        ShellDivider:SetAttribute("hide", true)
    end
end

debug.profileend()

u1305.playown = true
u1305.playstep = {}
u1305.make = 4

debug.profilebegin("FunctionsInit")
require(script:WaitForChild("Functions")).init(u1305)
debug.profileend()

u1305.numberNames = {"One", "Two", "Three", "Four", "Five"}
debug.profilebegin("ShellGuiConnections")

local _next_5 = next
local v11 = nil

for k9, i6 in _next_5, u1305.shellsGuiTable, v11 do
    v4 = i6.MouseButton1Click:Connect(function() -- Line: 410; upvalues: u1305 (val), k9 (val)
        u1305.keyNum = k9
        u1305.keyName = u1305.numberNames[k9]
        u1305.pendingsel = u1305.keyName

        u1305.chooseShell()
    end)
    table.insert(shared.connTblShell, v4)
end

debug.profileend()

local _shared_10 = shared
_shared_10.ib3 = u1305.UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 420; upvalues: u1305 (val)
    debug.profilebegin("InputBegan")

    if shared.quickChatOpen or shared.crewRole == "driver" then
        debug.profileend()
        return
    end

    if not a2 then
        local GamepadCursorEnabled = true

        if shared.placingArmed ~= true then
            GamepadCursorEnabled = game:GetService("GamepadService").GamepadCursorEnabled
        end

        if a1.KeyCode ~= Enum.KeyCode.One
            and a1.KeyCode ~= Enum.KeyCode.Two
            and a1.KeyCode ~= Enum.KeyCode.Three
            and a1.KeyCode ~= Enum.KeyCode.Four
            and a1.KeyCode ~= Enum.KeyCode.Five then
            if not GamepadCursorEnabled then
                if a1.KeyCode == Enum.KeyCode.DPadLeft
                    and not u1305.UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
                    debug.profilebegin("NumberKeyHandling")

                    for i = 1, 5 do
                        if a1.KeyCode == Enum.KeyCode[u1305.numberNames[i]] then
                            u1305.keyNum = i
                            u1305.keyName = u1305.numberNames[i]
                            break
                        end
                    end

                    debug.profileend()

                    if a1.KeyCode == Enum.KeyCode.DPadLeft
                        and not u1305.UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
                        if u1305.keyNum == 1 then
                            return
                        end

                        u1305.keyNum = math.max(1, u1305.keyNum - 1)
                        u1305.keyName = u1305.numberNames[u1305.keyNum]

                        if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                            u1305.pendingsel = u1305.keyName
                            u1305.chooseShell()
                        end

                        debug.profileend()

                        return
                    end

                    if a1.KeyCode ~= Enum.KeyCode.DPadRight then
                        if a1.KeyCode == Enum.KeyCode.DPadUp then
                            u1305.chooseShell()
                        end

                        if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                            u1305.pendingsel = u1305.keyName
                            u1305.chooseShell()
                        end

                        debug.profileend()

                        return
                    end

                    if u1305.keyNum == #u1305.shellsTable then
                        return
                    end

                    u1305.keyNum = math.min(#u1305.shellsTable, u1305.keyNum + 1)
                    u1305.keyName = u1305.numberNames[u1305.keyNum]

                    if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                        u1305.pendingsel = u1305.keyName
                        u1305.chooseShell()
                    end

                    debug.profileend()

                    return
                end

                if a1.KeyCode ~= Enum.KeyCode.DPadRight
                    and a1.KeyCode ~= Enum.KeyCode.DPadUp then
                    debug.profileend()
                    return
                end

                debug.profilebegin("NumberKeyHandling")

                for j = 1, 5 do
                    if a1.KeyCode == Enum.KeyCode[u1305.numberNames[j]] then
                        u1305.keyNum = j
                        u1305.keyName = u1305.numberNames[j]
                        break
                    end
                end

                debug.profileend()

                if a1.KeyCode == Enum.KeyCode.DPadLeft
                    and not u1305.UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
                    if u1305.keyNum == 1 then
                        return
                    end

                    u1305.keyNum = math.max(1, u1305.keyNum - 1)
                    u1305.keyName = u1305.numberNames[u1305.keyNum]

                    if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                        u1305.pendingsel = u1305.keyName
                        u1305.chooseShell()
                    end

                    debug.profileend()

                    return
                end

                if a1.KeyCode ~= Enum.KeyCode.DPadRight then
                    if a1.KeyCode == Enum.KeyCode.DPadUp then
                        u1305.chooseShell()
                    end

                    if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                        u1305.pendingsel = u1305.keyName
                        u1305.chooseShell()
                    end
                elseif u1305.keyNum == #u1305.shellsTable then
                    return
                else
                    u1305.keyNum = math.min(#u1305.shellsTable, u1305.keyNum + 1)
                    u1305.keyName = u1305.numberNames[u1305.keyNum]

                    if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                        u1305.pendingsel = u1305.keyName
                        u1305.chooseShell()
                    end
                end
            end

            debug.profileend()

            return
        end

        debug.profilebegin("NumberKeyHandling")

        for k = 1, 5 do
            if a1.KeyCode == Enum.KeyCode[u1305.numberNames[k]] then
                u1305.keyNum = k
                u1305.keyName = u1305.numberNames[k]
                break
            end
        end

        debug.profileend()

        if a1.KeyCode == Enum.KeyCode.DPadLeft
            and not u1305.UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
            if u1305.keyNum == 1 then
                return
            end

            u1305.keyNum = math.max(1, u1305.keyNum - 1)
            u1305.keyName = u1305.numberNames[u1305.keyNum]

            if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                u1305.pendingsel = u1305.keyName
                u1305.chooseShell()
            end

            debug.profileend()

            return
        end

        if a1.KeyCode ~= Enum.KeyCode.DPadRight then
            if a1.KeyCode == Enum.KeyCode.DPadUp then
                u1305.chooseShell()
            end

            if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                u1305.pendingsel = u1305.keyName
                u1305.chooseShell()
            end
        elseif u1305.keyNum == #u1305.shellsTable then
            return
        else
            u1305.keyNum = math.min(#u1305.shellsTable, u1305.keyNum + 1)
            u1305.keyName = u1305.numberNames[u1305.keyNum]

            if u1305.keyName and u1305.keyNum <= #u1305.shellsTable then
                u1305.pendingsel = u1305.keyName
                u1305.chooseShell()
            end
        end
    end

    debug.profileend()
end)

function u1305.shellchange() -- Line: 473; upvalues: u1305 (val)
    if not shared.SelectedShell then
        if u1305.runservice:IsStudio() then
            warn("no selected shell")
        end

        return
    end

    shared.Penetration = script.Parent.Shells[shared.SelectedShell].Penetration.Value
    local _shared = shared
    local v1 = script.Parent.Shells[shared.SelectedShell].BulletGravity.Value
        * workspace.Gravity
        / 35
    _shared.BulletGravity = v1 * (shared.qtune and shared.qtune.gravity or 1)
    local _shared_2 = shared
    v1 = script.Parent.Shells[shared.SelectedShell].ShellSpeed.Value
        * (workspace:GetAttribute("shellspeedmult") or 1)
    _shared_2.ShellSpeed = v1 * (shared.qtune and shared.qtune.shellspeed or 1)
    local _shared_3 = shared
    local Value = script.Parent.Shells[shared.SelectedShell].RicochetAngle.Value
    _shared_3.RicochetAngle = Value * (shared.qtune and shared.qtune.ricochet or 1)
end

u1305.shellchange()

u1305.mslCtr = 0
u1305.secondaryMissileTbl = {}
u1305.secondaryMissileTblReload = {}

debug.profilebegin("MissileSetup")

local _next_6 = next
local Descendants_7, Descendants_8 = u1305.chassis:GetDescendants()

for k10, i7 in _next_6, Descendants_7, Descendants_8 do
    if i7:IsA("BasePart") then
        if i7.Name == "Missile" or i7.Name == "Bomb" then
            v4 = tonumber((i7:GetAttribute("Order")))

            if not v4 or not i7:FindFirstChild("GunBrick") then
                if v4 then
                    warn((("[GunControls] %* has Order %* but no GunBrick/Config -- not registered as a launcher"):format(i7:GetFullName(), v4)))
                end
            elseif i7:FindFirstChild("Config") then
                u1305.secondaryMissileTbl[v4] = i7
                u1305.secondaryMissileTblReload[v4] = false
            elseif v4 then
                warn((("[GunControls] %* has Order %* but no GunBrick/Config -- not registered as a launcher"):format(i7:GetFullName(), v4)))
            end
        end
    end
end

u1305.salvo = require(game.ReplicatedStorage.VehicleModuleScripts.SalvoReload).client(u1305, shared.gunConns)
debug.profileend()
debug.profilebegin("ShellEjectInit")
require(script:WaitForChild("ShellEject")).init(u1305)
debug.profileend()

function u1305.backblast(a1) -- Line: 508; upvalues: TweenService (val)
    local v1
    debug.profilebegin("backblast")

    if not a1:FindFirstChild("Backblast") then
        debug.profileend()
        return false
    end

    local _next = next
    local Children, Children_2 = a1.Backblast:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("ParticleEmitter") then
            v:Emit(5)
        end

        if v:IsA("PointLight") and shared.GunfireLights.Value then
            v.Brightness = 2
            v1 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)

            TweenService:Create(
                v,
                v1,
                {Brightness = 0}
            ):Play()
        end
    end

    debug.profileend()

    return a1.Backblast
end

u1305.hasCommander = u1305.turretModel:FindFirstChild("Commander", true)
u1305.camera = workspace.CurrentCamera
u1305.IRModule = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("IRModule"))

function u1305.aimedObj(a1) -- Line: 535; upvalues: u1305 (val), u1456 (val)
    if shared.isTracking
        and shared.trackedTarget
        and shared.trackedTarget.Parent
        and a1:GetAttribute("RadarCue") then
        local trackedTarget = shared.trackedTarget
        local WorldPosition = trackedTarget:IsA("Attachment") and trackedTarget.WorldPosition
            or trackedTarget:IsA("BasePart") and trackedTarget.Position
                or trackedTarget.PrimaryPart and trackedTarget.PrimaryPart.Position
        local WorldCFrame = trackedTarget:IsA("Attachment") and trackedTarget.WorldCFrame
            or trackedTarget:IsA("BasePart") and trackedTarget.CFrame
                or trackedTarget.PrimaryPart and trackedTarget.PrimaryPart.CFrame

        if WorldPosition and WorldCFrame then
            return trackedTarget, WorldPosition, WorldCFrame:ToObjectSpace((CFrame.new(WorldPosition)))
        end
    end

    local Instance_2 = nil
    local Position_4 = nil

    if a1:GetAttribute("Homing") then
        local v1 = u1305.IRModule.getLockedTarget()

        if v1 then
            return v1, v1.Position, v1.CFrame:ToObjectSpace((CFrame.new(v1.Position)))
        end

        v1 = u1305.camera:ViewportPointToRay(u1305.camera.ViewportSize.X / 2, u1305.camera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)
        u1456.ExcludeInstances = {
            u1305.chassis,
            workspace.VehiclesSim,
            workspace.Projectiles,
            (unpack((u1305.cs:GetTagged("SmokeObj")))),
        }
        local v2 = workspace:Raycast(u1305.camera.CFrame.Position, v1.Direction * a1.MaxRange.Value * 3570, u1456)

        if v2 then
            Instance_2 = v2.Instance
            Position_4 = v2.Position
        end
    end

    return Instance_2, Position_4,
        Instance_2 and Instance_2.CFrame:ToObjectSpace((CFrame.new(Position_4)))
end

u1305.secondaryATGMReloaded = true
local Attribute = u1305.secondaryMissileTbl[1]
    and u1305.secondaryMissileTbl[1]:GetAttribute("ReplenishTime")
u1305.reloadTime = Attribute
local Attribute_2 = u1305.secondaryMissileTbl[1]
    and u1305.secondaryMissileTbl[1]:GetAttribute("MaxVehicleSpeed")
u1305.maxSpeed = Attribute_2
local Deploy = u1305.secondaryMissileTbl[1]
    and u1305.secondaryMissileTbl[1]:FindFirstAncestor("Deploy")
u1305.deployFolder = Deploy

debug.profilebegin("FireInit")
require(script:WaitForChild("Fire")).init(u1305)
debug.profileend()

u1305.rocketReloading = false
u1305.allowedSpeed = true

if #u1305.secondaryMissileTbl > 0 then
    require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout).markSupported(u1305.chassis, "fireMissile")

    local u837 = u1305.guiCreatorMS.createMissileGui(u1305.frameBox, u1305.secondaryMissileTbl[1].Config.Shells:FindFirstChildWhichIsA("Folder"))
    local u838 = false

    if shared.isMobile then
        task.spawn(function() -- Line: 586; upvalues: u1305 (val), TweenService (val)
            local v1
            local MobileLayout = require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout)

            MobileLayout.ensureContainer(u1305.plr)

            local fireMissile = MobileLayout.instancesFor("fireMissile")

            if fireMissile == nil then
                fireMissile = {false}
            end

            local v2 = nil
            local v3 = nil

            for i, j in fireMissile, v2, v3 do
                local u32 = u1305.guiCreatorMS.createMobileRktButton(u1305.plr)

                if j then
                    MobileLayout.applyGeometry(u32, j, i)
                end

                v1 = u32.MouseButton1Down:Connect(function()
                    -- Line: 594
                    -- upvalues: TweenService (upval), u32 (val), u1305 (upval)
                    debug.profilebegin("MobileRktButtonDown")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {
                            BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                        }
                    ):Play()

                    u1305.isRKeyPressed = true
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseButton1Up:Connect(function()
                    -- Line: 602
                    -- upvalues: TweenService (upval), u32 (val), u1305 (upval)
                    debug.profilebegin("MobileRktButtonUp")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1305.isRKeyPressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseLeave:Connect(function()
                    -- Line: 610
                    -- upvalues: TweenService (upval), u32 (val), u1305 (upval)
                    debug.profilebegin("MobileRktButtonLeave")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1305.isRKeyPressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)
            end
        end)
    end

    v11 = u837.MouseButton1Down:Connect(function() -- Line: 621; upvalues: u838 (ref), u1305 (val)
        local v1
        u838 = true

        while u838 do
            if not u1305.chassis:IsDescendantOf(workspace) then
                return
            end

            if u1305.rocketReloading or not u1305.allowedSpeed then
                task.wait()
            else
                u1305.rocketReloading = true
                v1 = u1305.getSecondaryATGMSalvoDelay()

                u1305.fireSecondaryATGM("ATGM")
                task.wait(v1)

                u1305.rocketReloading = false
            end
        end
    end)
    v2 = u1305.runservice.Heartbeat:Connect(function(a1) -- Line: 637; upvalues: u1305 (val), u837 (val)
        debug.profilebegin("MissileHeartbeat")

        if u1305.chassis:GetAttribute("Dead") == true then
            return
        end

        local v1 = true

        if u1305.maxSpeed ~= nil then
            local Attribute = u1305.chassis.HullNode:GetAttribute("SyncVel")
                or u1305.chassis.HullNode.AssemblyLinearVelocity
            v1 = Attribute.Magnitude <= u1305.maxSpeed
        end

        local v2 = true

        if u1305.deployFolder ~= nil then
            v2 = u1305.deployFolder:GetAttribute("FullyDeployed") == true
        end

        if not v1 or not v2 then
            u1305.allowedSpeed = false
            u837.BackgroundTransparency = 0.5
            u837.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        else
            u1305.allowedSpeed = true
            u837.BackgroundTransparency = 0.7
            u837.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        end

        debug.profileend()
    end)

    table.insert(shared.gunConns, v2)

    v2 = u837.MouseButton1Up:Connect(function() -- Line: 659; upvalues: u838 (ref)
        debug.profilebegin("MissileButtonUp")

        u838 = false
        debug.profileend()
    end)
    table.insert(shared.gunConns, v11)
    table.insert(shared.gunConns, v2)

    local function satgmImg(a1) -- Line: 668; upvalues: u1305 (val)
        local frameSecondaryATGM = u1305.frameSecondaryATGM
        local v1 = frameSecondaryATGM and frameSecondaryATGM:FindFirstChild(a1)

        return v1 and v1:FindFirstChild("ImageLabel")
    end

    local function reloadGui(a1) -- Line: 674; upvalues: u1305 (val), TweenService (val)
        u1305.SATGMRight.Rotation = 0
        u1305.SATGMLeft.Rotation = 180
        local frameSecondaryATGM = u1305.frameSecondaryATGM
        local Left = frameSecondaryATGM and frameSecondaryATGM:FindFirstChild("Left")
        local v1 = Left and Left:FindFirstChild("ImageLabel")
        local frameSecondaryATGM_2 = u1305.frameSecondaryATGM
        local Right = frameSecondaryATGM_2 and frameSecondaryATGM_2:FindFirstChild("Right")
        local v2 = Right and Right:FindFirstChild("ImageLabel")

        if v1 then
            v1.ImageTransparency = 0
        end

        if v2 then
            v2.ImageTransparency = 0
        end

        TweenService:Create(
            u1305.SATGMRight,
            TweenInfo.new(a1 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Rotation = 180}
        ):Play()

        task.delay(
            a1 / 2,
            function() -- Line: 681; upvalues: TweenService (upval), u1305 (upval), a1 (val)
                TweenService:Create(
                    u1305.SATGMLeft,
                    TweenInfo.new(a1 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = 360}
                ):Play()
            end
        )

        task.delay(
            a1,
            function() -- Line: 684; upvalues: u1305 (upval), TweenService (upval)
                local frameSecondaryATGM = u1305.frameSecondaryATGM
                local Right = frameSecondaryATGM and frameSecondaryATGM:FindFirstChild("Right")
                local v1 = Right and Right:FindFirstChild("ImageLabel")
                local frameSecondaryATGM_2 = u1305.frameSecondaryATGM
                local Left = frameSecondaryATGM_2 and frameSecondaryATGM_2:FindFirstChild("Left")
                local v2 = Left and Left:FindFirstChild("ImageLabel")

                if v1 then
                    TweenService:Create(
                        v1,
                        TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageTransparency = 1}
                    ):Play()
                end

                if v2 then
                    TweenService:Create(
                        v2,
                        TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageTransparency = 1}
                    ):Play()
                end
            end
        )
    end

    u1305.salvo.onReload = reloadGui
    v3 = game.ReplicatedStorage.yonkshoo.OnClientEvent:Connect(function(a1)
        -- Line: 692
        -- upvalues: u1305 (val), reloadGui (val)
        debug.profilebegin("yonkshooEvent")

        if not a1 then
            reloadGui(u1305.reloadTime)

            task.delay(
                u1305.reloadTime,
                function() -- Line: 700; upvalues: u1305 (upval)
                    u1305.secondaryATGMReloaded = true
                end
            )

            debug.profilebegin("MissileReloadLoop")

            for k, v in next, u1305.secondaryMissileTbl do
                if not u1305.salvo.of(k) then
                    task.delay(
                        v:GetAttribute("ReplenishTime"),
                        function() -- Line: 706; upvalues: u1305 (upval), k (val)
                            u1305.secondaryMissileTblReload[k] = false
                        end
                    )
                end
            end

            debug.profileend()
        elseif not u1305.salvo.spent(a1) then
            u1305.secondaryMissileTblReload[a1] = false
        end

        debug.profileend()
    end)

    table.insert(shared.gunConns, v3)

    local __G = _G

    function __G.firerockets() -- Line: 717; upvalues: u1305 (val)
        u1305.isRKeyPressed = not u1305.isRKeyPressed
    end
end

u1305.reloadingGuns = {}
u1305.clipReloading = {}

if 0 < u1305.secondaryCtr then
    local Parent, clips_2, v12, v13, v14, v15, v16, v17, v18, v19, v20
    require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout).markSupported(u1305.chassis, "fireSecondary")

    if shared.isMobile then
        task.spawn(function() -- Line: 730; upvalues: u1305 (val), TweenService (val)
            local v1
            local MobileLayout = require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout)

            MobileLayout.ensureContainer(u1305.plr)

            local fireSecondary = MobileLayout.instancesFor("fireSecondary")

            if fireSecondary == nil then
                fireSecondary = {false}
            end

            local v2 = nil
            local v3 = nil

            for i, j in fireSecondary, v2, v3 do
                local u32 = u1305.guiCreatorMS.createMobileMGButton(u1305.plr)

                if j then
                    MobileLayout.applyGeometry(u32, j, i)
                end

                v1 = u32.MouseButton1Down:Connect(function()
                    -- Line: 738
                    -- upvalues: TweenService (upval), u32 (val), u1305 (upval)
                    debug.profilebegin("MobileMGButtonDown")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {
                            BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                        }
                    ):Play()

                    u1305.isSpacePressed = true
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseButton1Up:Connect(function()
                    -- Line: 746
                    -- upvalues: TweenService (upval), u32 (val), u1305 (upval)
                    debug.profilebegin("MobileMGButtonUp")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1305.isSpacePressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseLeave:Connect(function()
                    -- Line: 754
                    -- upvalues: TweenService (upval), u32 (val), u1305 (upval)
                    debug.profilebegin("MobileMGButtonLeave")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1305.isSpacePressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)
            end
        end)
    end

    v9 = u1305.guiCreatorMS.createSecondaryGui(u1305.frameBox)
    local u1078 = false

    debug.profilebegin("SecondaryGunGuiSetup")

    local _next_7 = next
    v3 = nil

    for k11, i8 in _next_7, u1305.secondaryGunBrickTbl, v3 do
        Parent = k11.Parent
        v12 = ""
        v13 = u1305.chassis.Turret[u1305.chassis.TurretStr.Value]

        if Parent:IsDescendantOf(v13.Mantlet) or Parent:IsDescendantOf(u1305.chassis.Gun) then
            v12 = "Coax. "
        elseif not Parent:IsDescendantOf(v13.Turret) then
            if 2.5 < Parent.Position.Y - v13.PrimaryPart.Position.Y then
                v12 = "Roof "
            elseif Parent:IsDescendantOf(u1305.chassis.Hull) then
                v12 = "Hull "
            end
        elseif Parent.Position.Y - v13.PrimaryPart.Position.Y <= 2.5 then
            v12 = "Coax. "
        elseif 2.5 < Parent.Position.Y - v13.PrimaryPart.Position.Y then
            v12 = "Roof "
        elseif Parent:IsDescendantOf(u1305.chassis.Hull) then
            v12 = "Hull "
        end

        v12 = v12 .. k11.Parent.Config.GunCaliber.Value .. "mm"
        v14 = u1305.overheatGuns[Parent]
        v15 = u1305.overheatGuns[Parent]
        v16 = u1305.overheatGuns[Parent]
        v17, v18, v19, v20 = u1305.guiCreatorMS.createIndividualMGGui(u1305.frameBox.Parent.MGBar, k11.Parent, v12, u1305.clipReloading)
        v14[3] = v17
        v15[4] = v18
        v16[5] = v19
        cliplbl = v20
        clips_2 = shared.clips
        clips_2[Parent] = {Parent:GetAttribute("Clips") or 0, cliplbl, false}

        table.insert(shared.turretConns, v7)
    end

    debug.profileend()

    v11 = v9.MouseButton1Down:Connect(function() -- Line: 789; upvalues: u1078 (ref), u1305 (val)
        debug.profilebegin("SecondaryButtonDown")

        u1078 = true

        while u1078 do
            debug.profilebegin("SecondaryButtonLoop")

            if not u1305.chassis:IsDescendantOf(workspace) then
                return
            end

            for k, v in next, u1305.secondaryGunBrickTbl do
                task.spawn(u1305.fireSecondary, k.Parent, v)
            end

            task.wait()
            debug.profileend()
        end

        debug.profileend()
    end)
    v2 = v9.MouseButton1Up:Connect(function() -- Line: 804; upvalues: u1078 (ref)
        debug.profilebegin("SecondaryButtonUp")

        u1078 = false
        debug.profileend()
    end)

    table.insert(shared.gunConns, v11)
    table.insert(shared.gunConns, v2)

    local __G_2 = _G

    function __G_2.firesecondary() -- Line: 813; upvalues: u1305 (val)
        if _G.controllingdrone then
            u1305.isSpacePressed = false
            return
        end

        u1305.isSpacePressed = not u1305.isSpacePressed
    end
end

if not shared.isMobile then
    if (game:GetService("UserInputService"):GetLastInputType()) ~= Enum.UserInputType.Gamepad1 then
        if shared.canusedrone then
            u1305.guiCreatorMS.createDroneButtons(u1305.plr)
        end
    elseif shared.canusedrone then
        shared.dronethrottle = 0
        shared.dronesteer = 0
        shared.dronevertical = 0

        u1305.guiCreatorMS.createConsoleDroneButtons(u1305.plr)
    elseif shared.canusedrone then
        u1305.guiCreatorMS.createDroneButtons(u1305.plr)
    end
elseif shared.canusedrone then
    shared.dronethrottle = 0
    shared.dronesteer = 0
    shared.dronevertical = 0
    v9, v1 = u1305.guiCreatorMS.createMobileDroneButtons(u1305.plr)
    v7 = (v9.MouseButton1Down:Connect(function() -- Line: 832
        debug.profilebegin("DroneUpButtonDown")

        shared.dronevertical = 1
        debug.profileend()
    end))

    table.insert(shared.turretConns, v7)

    v7 = (v9.MouseButton1Up:Connect(function() -- Line: 840
        debug.profilebegin("DroneUpButtonUp")

        shared.dronevertical = 0
        debug.profileend()
    end))
    table.insert(shared.turretConns, v7)

    v9 = (v1.MouseButton1Down:Connect(function() -- Line: 848
        debug.profilebegin("DroneDownButtonDown")

        shared.dronevertical = -1
        debug.profileend()
    end))
    table.insert(shared.turretConns, v9)

    v9 = (v1.MouseButton1Up:Connect(function() -- Line: 856
        debug.profilebegin("DroneDownButtonUp")

        shared.dronevertical = 0
        debug.profileend()
    end))
    table.insert(shared.turretConns, v9)
elseif (game:GetService("UserInputService"):GetLastInputType()) ~= Enum.UserInputType.Gamepad1 then
    if shared.canusedrone then
        u1305.guiCreatorMS.createDroneButtons(u1305.plr)
    end
elseif shared.canusedrone then
    shared.dronethrottle = 0
    shared.dronesteer = 0
    shared.dronevertical = 0

    u1305.guiCreatorMS.createConsoleDroneButtons(u1305.plr)
elseif shared.canusedrone then
    u1305.guiCreatorMS.createDroneButtons(u1305.plr)
end

u1305.camHeight = shared.CamHeight.Value
local u1182 = false
local u1183 = 0
local u1184 = 0
v2 = shared.fovFollow.Changed:Connect(function() -- Line: 877; upvalues: u1182 (ref), u1183 (ref)
    u1182 = true
    u1183 = os.clock()
end)

table.insert(shared.gunConns, v2)

v2 = u1305.runservice.Heartbeat:Connect(function()
    -- Line: 884
    -- upvalues: u1182 (ref), u1305 (val), u1183 (ref), u1184 (ref)
    if u1182 and u1305.chassis.Parent then
        local v1 = os.clock()

        if v1 - u1183 < 0.05 and v1 - u1184 < 0.1 then
            return
        end

        u1182 = false
        u1184 = v1

        debug.profilebegin("fovFollowChanged")

        local v2, v3 = u1305.inputModule.loadSightLines(u1305.frameCont, u1305.hzFrame, u1305.vtFrame, u1305.Gui, u1305.chassis)
        u1305.hzFrame = v2
        u1305.vtFrame = v3

        debug.profileend()
    end
end)
table.insert(shared.gunConns, v2)

v2 = shared.zoomed.Changed:Connect(function() -- Line: 896; upvalues: u1305 (val)
    debug.profilebegin("zoomedChangedSightLines")

    local v1, v2 = u1305.inputModule.loadSightLines(u1305.frameCont, u1305.hzFrame, u1305.vtFrame, u1305.Gui, u1305.chassis)
    u1305.hzFrame = v1
    u1305.vtFrame = v2

    debug.profileend()
end)
table.insert(shared.gunConns, v2)

u1305.intVal = Instance.new("IntValue")
u1305.fctr = false
u1305.heatRot = 0
u1305.overHeated = false
u1305.overheatMult = script.Parent.OverheatMult.Value
u1305.heatLeft = u1305.frameHeat.Left.ImageLabel.UIGradient
u1305.heatRight = u1305.frameHeat.Right.ImageLabel.UIGradient
u1305.distanceBtn = shared.ui.DistanceLabelBtn

debug.profilebegin("VisualUpdateInit")
require(script:WaitForChild("VisualUpdate")).init(u1305)
debug.profileend()

u1305.yuhB = true
v3 = shared
v3.intc2 = u1305.intVal.Changed:Connect(function(a1) -- Line: 919; upvalues: u1305 (val), TweenService (val)
    debug.profilebegin("intValChanged")

    if a1 ~= 360 then
        if a1 < 360 and u1305.yuhB == false then
            u1305.yuhB = true
            TweenService:Create(
                u1305.bgCircle,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = Color3.new(1, 0.196078, 0.196078)}
            ):Play()
        end
    elseif u1305.yuhB == true then
        u1305.yuhB = false

        if u1305.clip and u1305.currentClip <= 0 then
            u1305.currentClip = math.min(shared.currentammo, u1305.clip)
        end

        TweenService:Create(
            u1305.bgCircle,
            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {ImageColor3 = Color3.new(0, 1, 0)}
        ):Play()

        if u1305.clip then
            u1305.clipTextLabel.Text = (math.min(u1305.currentClip, shared.currentammo))
                .. "/" .. u1305.clip
        end

        task.delay(
            0.2,
            function() -- Line: 927; upvalues: u1305 (upval), TweenService (upval)
                if u1305.reloading <= 0 then
                    local v1 = TweenService
                    local bgCircle = u1305.bgCircle
                    local v2 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                    local v3 = {}
                    local v4 = shared.zoomed.Value
                        and not shared.BToggle and Color3.new(0, 0, 0)
                        or Color3.new(1, 1, 1)
                    v3.ImageColor3 = v4

                    v1:Create(bgCircle, v2, v3):Play()
                end
            end
        )
    elseif a1 < 360 and u1305.yuhB == false then
        u1305.yuhB = true
        TweenService:Create(
            u1305.bgCircle,
            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {ImageColor3 = Color3.new(1, 0.196078, 0.196078)}
        ):Play()
    end

    debug.profileend()
end)
v2 = game.ReplicatedStorage.Resupply.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 939; upvalues: u1305 (val)
    if not a3 then
        return
    end

    debug.profilebegin("ResupplyEvent")

    if a1 == 2 and u1305.clip then
        if u1305.currentClip < u1305.clip then
            u1305.currentClip = math.min(u1305.currentClip + a3, u1305.clip)
        end

        u1305.clipTextLabel.Text = u1305.currentClip .. "/" .. u1305.clip
        local clipReload = u1305.clipReload < u1305.reloading and u1305.clipReload
            or u1305.reloading
        u1305.reloading = clipReload
    end

    debug.profileend()
end)

table.insert(shared.gunConns, v2)

if shared.gunConns then
    if shared.ib3 then
        table.insert(shared.gunConns, shared.ib3)
    end

    if shared.intc2 then
        table.insert(shared.gunConns, shared.intc2)
    end
end

return u1305