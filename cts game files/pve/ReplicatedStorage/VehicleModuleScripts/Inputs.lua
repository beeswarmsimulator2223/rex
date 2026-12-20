-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Inputs
-- Decompile time: 367.87 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
local UserInputService = game:GetService("UserInputService")
local u20 = {}
local LocalPlayer = game.Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local function serverBotIsEnemy(a1) -- Line: 9; upvalues: LocalPlayer (val)
    if a1 and a1:GetAttribute("Server") then
        local Attribute = a1:GetAttribute("team")

        if not Attribute then
            local Attribute_2 = a1:GetAttribute("Owner")

            if Attribute_2 then
                local VehiclesSim = workspace.Vehicles:FindFirstChild("Chassis" .. (tostring(Attribute_2)))
                    or workspace:FindFirstChild("VehiclesSim")
                        and workspace.VehiclesSim:FindFirstChild("Chassis" .. (tostring(Attribute_2)))
                Attribute = VehiclesSim and VehiclesSim:GetAttribute("team")
            end
        end

        if not Attribute or not LocalPlayer.Team then
            return true
        end

        return Attribute ~= LocalPlayer.Team.Name
    end

    return false
end

game:GetService("GamepadService")

local u33 = nil
local u39 = game:GetService("GuiService")
local CurrentCamera = workspace.CurrentCamera

local function applyLookPitch(a1) -- Line: 29
    if shared.isPlane then
        return (a1 + 180) % 360 - 180
    end

    return (math.clamp(a1, -80, 80))
end

local Moo = require(script:WaitForChild("Moo"))
local Debris = game:GetService("Debris")

UserSettings():GetService("UserGameSettings")

local ToastNotifications = require(game.ReplicatedStorage.ToastNotifications)
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local baseFov = shared.baseFov
local u76 = 1728 / baseFov
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local SightLines = require(script.SightLines)
local u91 = nil
local u92 = false
local u93 = nil
local u94 = false
local u95 = nil
local u96 = false
local u97 = nil
local u98 = false
local u99 = nil
local u100 = false

local function isGamepadInput(a1) -- Line: 69
    return a1.Name:sub(1, 7) == "Gamepad"
end

local function map(a1, a2, a3, a4, a5, a6) -- Line: 73
    debug.profilebegin("map")

    local v1 = (a1 - a2) / (a3 - a2) * (a5 - a4) + a4

    if not a6 then
        debug.profileend()
        return v1
    end

    if a4 < a5 then
        debug.profileend()
        return (math.max(math.min(v1, a5), a4))
    end

    debug.profileend()

    return (math.max(math.min(v1, a4), a5))
end

function comma_value(a1) -- Line: 91
    local v1, v2
    debug.profilebegin("comma_value")

    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    debug.profileend()

    return v3
end

function visualiseRay(a1, a2) -- Line: 104; types: a1: Vector2, a2: number
    debug.profilebegin("visualiseRay")

    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
    ConeHandleAdornment.Adornee = workspace.Terrain
    ConeHandleAdornment.CFrame = a1
    ConeHandleAdornment.Height = a2
    ConeHandleAdornment.Color3 = Color3.new()
    ConeHandleAdornment.Radius = 0.5
    ConeHandleAdornment.Transparency = 0.5
    ConeHandleAdornment.Parent = workspace.Projectiles

    debug.profileend()

    return ConeHandleAdornment
end

function u20.toggleHullAimFX() -- Line: 118; upvalues: TweenService (val), u33 (ref)
    debug.profilebegin("toggleHullAimFX")

    if shared.isHullAim then
        if shared.hullAimFrozen then
            TweenService:Create(
                shared.barTile(u33, "HullAim"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(255, 100, 100)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "HullAim"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()

            TweenService:Create(
                (shared.barTile(u33, "HullAim")).AimImg,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Size = UDim2.new(1, 0, 1, 0)}
            ):Play()

            TweenService:Create(
                (shared.barTile(u33, "HullAim")).AimImg,
                TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {ImageTransparency = 0}
            ):Play()
        elseif not shared.BQToggle then
            TweenService:Create(
                shared.barTile(u33, "HullAim"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "HullAim"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.8}
            ):Play()

            TweenService:Create(
                (shared.barTile(u33, "HullAim")).img.AimImg,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Size = UDim2.new(2, 0, 2, 0)}
            ):Play()

            TweenService:Create(
                (shared.barTile(u33, "HullAim")).img.AimImg,
                TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {ImageTransparency = 1}
            ):Play()
        else
            TweenService:Create(
                shared.barTile(u33, "HullAim"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "HullAim"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()

            TweenService:Create(
                (shared.barTile(u33, "HullAim")).img.AimImg,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Size = UDim2.new(1, 0, 1, 0)}
            ):Play()

            TweenService:Create(
                (shared.barTile(u33, "HullAim")).img.AimImg,
                TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {ImageTransparency = 0}
            ):Play()
        end
    end

    debug.profileend()
end

function u20.toggleBinoFX() -- Line: 144; upvalues: u33 (ref), TweenService (val)
    debug.profilebegin("toggleBinoFX")

    if u33 and shared.barTile(u33, "Binos") then
        shared.BinoChange.Value = shared.BToggle

        if not shared.BToggle then
            TweenService:Create(
                shared.barTile(u33, "Binos"),
                TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Binos"),
                TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.8}
            ):Play()
        else
            TweenService:Create(
                shared.barTile(u33, "Binos"),
                TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Binos"),
                TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()
        end
    end

    debug.profileend()
end

local u107 = nil
local u108 = nil

function u20.toggleShift(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 161
    -- upvalues: u20 (val), u107 (ref), u108 (ref), SightLines (val)
    local Model = a1.Turret:FindFirstChildWhichIsA("Model")
    local __G = _G

    function __G.aim()
        -- Line: 165
        -- upvalues: Model (val), u20 (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val)
        -- upvalues: a8 (val), u107 (upval), u108 (upval), SightLines (upval)
        debug.profilebegin("toggleShift")

        if Model and Model:GetAttribute("noturret") then
            return
        end

        if _G.controllingdrone then
            shared.zoomed.Value = false
            u20.zoomTransp(a1, 0)
            debug.profileend()

            return
        end

        if not shared.sightReady and not shared.zoomed.Value then
            debug.profileend()
            return
        end

        shared.zoomed.Value = not shared.zoomed.Value
        local _shared = shared
        local _shared_2 = shared
        local v1, v2 = u20.zoomedDo(a1, a2, a3)
        _shared.storeZoom = v1
        _shared_2.storeFoV = v2

        if shared.zoomed.Value == false then
            u20.zoomTransp(a1, 0)
        elseif not shared.BToggle then
            u20.zoomTransp(a1, 1, a4, a5, a6, a7, a8)
        else
            u20.zoomTransp(a1, 0)
        end

        if shared._sightFovConn then
            shared._sightFovConn:Disconnect()

            shared._sightFovConn = nil
        end

        if shared.zoomed.Value and not shared.BToggle then
            local _shared_3 = shared
            _shared_3._sightFovConn = (game:GetService("RunService")).Heartbeat:Connect(function()
                -- Line: 199
                -- upvalues: u107 (upval), u108 (upval), SightLines (upval), a1 (upval)
                if shared.zoomed.Value and not shared.BToggle then
                    local v1 = math.abs(workspace.CurrentCamera.FieldOfView - shared.fov)

                    if v1 < 0.1 then
                        local v2
                        v1, v2 = SightLines.load(game.Players.LocalPlayer.PlayerGui.hi.FrameCont, u107, u108, game.Players.LocalPlayer.PlayerGui.hi, a1)
                        u107 = v1
                        u108 = v2

                        if shared._sightFovConn then
                            shared._sightFovConn:Disconnect()

                            shared._sightFovConn = nil
                        end
                    end

                    return
                end

                if shared._sightFovConn then
                    shared._sightFovConn:Disconnect()

                    shared._sightFovConn = nil
                end
            end)
        end

        debug.profileend()
    end
end

local u110 = nil
local u111 = false

function u20.droneSignal(a1, a2)
    -- Line: 227
    -- upvalues: u20 (val), u111 (ref), baseFov (val), UserInputService (val), TweenService (val), u110 (ref)
    -- upvalues: CollectionService (val), u33 (ref), LocalPlayer (val)
    debug.profilebegin("droneSignal")

    if not a1 or _G.droneexpended then
        _G.controllingdrone = false
        debug.profileend()

        return
    end

    if _G.controllingdrone == nil then
        _G.controllingdrone = false
    end

    local v1 = a1.Turret:FindFirstChildWhichIsA("Model")
    local Model = a1.Hull:FindFirstChildWhichIsA("Model")

    if v1 and Model and not v1:GetAttribute("Drone") and not Model:GetAttribute("Drone") then
        debug.profileend()
        return
    end

    _G.controllingdrone = not _G.controllingdrone

    if not _G.dronehideinitial then
        _G.dronehideinitial = {}
    end

    shared.zoomed.Value = false
    u20.zoomTransp(a1, 0)

    local v2 = {"Scout", "Drone"}

    if not _G.controllingdrone then
        local v3
        shared.FCS2 = false

        if _G.dronefcsclick then
            _G.dronefcsclick:Disconnect()

            _G.dronefcsclick = nil
        end

        local _next = next
        local Children, Children_2 = LocalPlayer.PlayerGui.hi.FrameCont:GetChildren()

        for k2, v in _next, Children, Children_2 do
            if v.Name == "FCS2" then
                v:Destroy()
            end
        end

        local __G = _G
        __G.droneholdvertical = if not _G.keybindSystem:isActionActive("dronedown") then
            if not _G.keybindSystem:isActionActive("droneup") then 0 else 1
        else
            -1
        local __G_2 = _G
        __G_2.droneholdsteer = if not UserInputService:IsKeyDown(Enum.KeyCode.A) then
            if not UserInputService:IsKeyDown(Enum.KeyCode.D) then 0 else 1
        else
            -1
        local __G_3 = _G
        __G_3.droneholdthrottle = if not UserInputService:IsKeyDown(Enum.KeyCode.S) then
            if not UserInputService:IsKeyDown(Enum.KeyCode.W) then 0 else 1
        else
            -1
        u110 = 0.01

        if _G.yfactor and u110 and u110 ~= 0.25 then
            u110 = 0.25
            task.spawn(function() -- Line: 413; upvalues: u110 (upval)
                local __G = _G
                __G.yfactortween = (game:GetService("TweenService")):Create(
                    _G.yfactor,
                    TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
                    {Value = u110}
                )

                _G.yfactortween:Play()
                _G.yfactortween.Completed:Wait()

                u110 = nil
            end)
        end

        for k3, i in pairs(CollectionService:GetTagged("dronehide")) do
            if _G.dronehideinitial[i] then
                v3 = nil

                if i:IsA("Frame")
                    or i.ClassName:match("Frame")
                    or i.ClassName:match("Label")
                    or i.ClassName:match("Button")
                    or i.ClassName:match("Image") then
                    v3 = "Visible"
                elseif i:IsA("ScreenGui") then
                    v3 = "Enabled"
                end

                if v3 then
                    i[v3] = _G.dronehideinitial[i]
                else
                    warn("NO v VALUE", i)
                end
            end
        end

        if u33 then
            for k4, j in pairs(shared.barTiles(u33)) do
                if j:IsA("ImageButton") then
                    if not table.find(v2, j.Name) then
                        if j:GetAttribute("hide") then
                            j.Visible = false
                        elseif j:HasTag("structure") then
                            v3 = _G.structuresshowing == true
                            j.Visible = v3
                        elseif _G.structuresshowing then
                            j.Visible = false
                        elseif j.Name ~= "MG" then
                            j.Visible = true
                        elseif not game:GetService("GuiService"):IsTenFootInterface() then
                            j.Visible = false
                        else
                            j.Visible = true
                        end
                    end
                elseif j.Name == "ShellDivider" and not table.find(v2, j.Name) then
                    if j:GetAttribute("hide") then
                        j.Visible = false
                    elseif j:HasTag("structure") then
                        v3 = _G.structuresshowing == true
                        j.Visible = v3
                    elseif _G.structuresshowing then
                        j.Visible = false
                    elseif j.Name ~= "MG" then
                        j.Visible = true
                    elseif not game:GetService("GuiService"):IsTenFootInterface() then
                        j.Visible = false
                    else
                        j.Visible = true
                    end
                end
            end
        end

        for k5, k6 in pairs(LocalPlayer.PlayerGui.Other:GetChildren()) do
            if k6.Name == "DroneUp" or k6.Name == "DroneDown" then
                k6.Visible = false
            end
        end

        if _G.wasThermalsEnabled then
            shared.Thermals = false
            _G.wasThermalsEnabled = false

            u20.toggleThermals(a1)
        end

        if _G.wasNightVisionEnabled then
            shared.NightVision = false
            _G.wasNightVisionEnabled = false

            u20.toggleNightVision(a1)
        end
    else
        local Visible, dronehideinitial
        shared.dronethrottle = nil
        shared.dronesteer = nil
        _G.droneholdvertical = nil
        _G.droneholdsteer = nil
        _G.droneholdthrottle = nil
        u111 = shared.zoomed.Value

        if _G.controllingdrone then
            local Value = true

            if workspace:GetAttribute("modifier") ~= "LARP" then
                Value = workspace:FindFirstChild("modifiers")
                    and workspace.modifiers:FindFirstChild("LARP")
                        and workspace.modifiers.LARP.Value
                    or false
            end

            local _shared = shared
            _shared.zoom = math.clamp(shared.zoom, 4, if not Value then 12 else 6)
            shared.fov = baseFov
            UserInputService.MouseDeltaSensitivity = 1 * shared.ThirdPersonSens
        end

        TweenService:Create(
            shared.zoomFollow,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Value = shared.zoom}
        ):Play()

        TweenService:Create(
            shared.fovFollow,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Value = shared.fov}
        ):Play()

        if not _G.yfactor then
            _G.yfactor = Instance.new("NumberValue")
            _G.yfactor.Value = 0.1
        end

        if not u110 then
            u110 = 0.01
            _G.yfactor.Value = 0.01
        end

        if _G.yfactortween then
            _G.yfactortween:Cancel()

            _G.yfactortween = nil
        end

        _G.wasFCSEnabled = shared.FCS
        _G.wasindrone = true

        for k7, n in pairs(CollectionService:GetTagged("dronehide")) do
            if not n:IsA("Folder") then
                if not _G.dronehideinitial[n] then
                    dronehideinitial = _G.dronehideinitial
                    Visible = n:IsA("Frame") and n.Visible
                        or n:IsA("ScreenGui") and n.Enabled
                    dronehideinitial[n] = Visible
                end

                n[if not n:IsA("Frame") then n:IsA("ScreenGui") and "Enabled" else "Visible"] = false
            end
        end

        if u33 then
            for k8, m in pairs(shared.barTiles(u33)) do
                if m:IsA("ImageButton") then
                    if not table.find(v2, m.Name) then
                        m.Visible = false
                    end
                elseif m.Name == "ShellDivider" and not table.find(v2, m.Name) then
                    m.Visible = false
                end
            end
        end

        if shared.zoomed.Value then
            shared.zoomed.Value = false
            u20.zoomedDo(a1, shared.binocFrame, shared.topPoint)
            u20.zoomTransp(a1, 0)
        end

        if shared.Thermals then
            _G.wasThermalsEnabled = true
            u20.toggleThermals(a1)
        end

        if shared.NightVision then
            _G.wasNightVisionEnabled = true
            u20.toggleNightVision(a1)
        end

        for k9, i5 in pairs(LocalPlayer.PlayerGui.Other:GetChildren()) do
            if i5.Name == "DroneUp" or i5.Name == "DroneDown" then
                i5.Visible = true
            end
        end

        game:GetService("UserInputService")
    end

    if u33 and shared.barTile(u33, "Drone") then
        if not _G.controllingdrone then
            TweenService:Create(
                shared.barTile(u33, "Drone"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Drone"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.85}
            ):Play()
        else
            TweenService:Create(
                shared.barTile(u33, "Drone"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(82, 236, 118)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Drone"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()
        end
    end

    if _G.controllingdrone then
        local v4 = a1.Turret:FindFirstChildWhichIsA("Model")
        local Model_2 = a1.Hull:FindFirstChildWhichIsA("Model")

        if v4 and Model_2 then
            if v4:GetAttribute("Drone") or Model_2:GetAttribute("Drone") then
                game.ReplicatedStorage.Drone:InvokeServer(1)
            end
        end
    end

    if shared.turretConns and not shared.turretConns.droneremovedsignal then
        local turretConns = shared.turretConns
        turretConns.droneremovedsignal = workspace.Drones.ChildRemoved:Connect(function(a1_2)
            -- Line: 508
            -- upvalues: LocalPlayer (upval), u20 (upval), a1 (val), TweenService (upval), u33 (upval)
            if a1_2 and a1_2.Name == ("Drone%*"):format(LocalPlayer.Name) then
                _G.controllingdrone = false
                _G.drone = nil

                if _G.wasThermalsEnabled then
                    shared.Thermals = true
                    u20.toggleThermals(a1)
                end

                if _G.wasNightVisionEnabled then
                    shared.NightVision = true
                    u20.toggleNightVision(a1)
                end

                _G.droneremove()

                TweenService:Create(
                    shared.barTile(u33, "Drone"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                TweenService:Create(
                    shared.barTile(u33, "Drone"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundTransparency = 0.45}
                ):Play()
            end
        end)
    end

    debug.profileend()
end

function u20.applyAmmoModuleXRay(a1) -- Line: 533
    if a1.Name ~= "Missile" then
        if 0 < (a1:GetAttribute("Ammo") or 0) then
            a1.Transparency = 0
            a1.Color = a1:GetAttribute("OriginalColor")

            if a1:IsA("MeshPart") and a1:GetAttribute("OriginalTexture") then
                a1.TextureID = a1:GetAttribute("OriginalTexture")
            end

            if a1:FindFirstChild("yok") then
                a1.yok.BillboardGui.Enabled = true
            end
        end
    elseif a1:GetAttribute("OrigTransp") == 1 then
        a1.Transparency = 0
        a1.Color = Color3.fromHSV(0, 0, 0)

        if a1:IsA("MeshPart") then
            a1.TextureID = ""
        end

        if a1:FindFirstChild("yok") then
            a1.yok.BillboardGui.Enabled = true
        end
    elseif 0 < (a1:GetAttribute("Ammo") or 0) then
        a1.Transparency = 0
        a1.Color = a1:GetAttribute("OriginalColor")

        if a1:IsA("MeshPart") and a1:GetAttribute("OriginalTexture") then
            a1.TextureID = a1:GetAttribute("OriginalTexture")
        end

        if a1:FindFirstChild("yok") then
            a1.yok.BillboardGui.Enabled = true
        end
    end

    if a1.Name ~= "Ammunition" then
        if (a1:GetAttribute("Health") or 1) <= 0 then
            a1.Transparency = 1

            if a1:FindFirstChild("yok") then
                a1.yok.BillboardGui.Enabled = false
            end
        end
    elseif (a1:GetAttribute("Ammo") or 0) <= 0 or (a1:GetAttribute("Health") or 1) <= 0 then
        a1.Transparency = 1

        if a1:FindFirstChild("yok") then
            a1.yok.BillboardGui.Enabled = false
        end
    end
end

local u117 = setmetatable(
    {},
    {__mode = "k"}
)
local u121 = setmetatable(
    {},
    {__mode = "k"}
)
local u125 = setmetatable(
    {},
    {__mode = "k"}
)
local u129 = setmetatable(
    {},
    {__mode = "k"}
)
local u130 = false

local function highlightModule(a1) -- Line: 569; upvalues: u130 (ref), u129 (val)
    if not u130 then
        return
    end

    if u129[a1] == nil then
        u129[a1] = a1.Material
    end

    a1.Material = Enum.Material.SmoothPlastic
end

local function unhighlightModule(a1) -- Line: 579; upvalues: u129 (val)
    local v1 = u129[a1]

    if v1 == nil then
        return
    end

    u129[a1] = nil

    if a1.Parent then
        a1.Material = v1
    end
end

local function ownChassisIsAir() -- Line: 590
    local Vehicles = workspace:FindFirstChild("Vehicles")
        and workspace.Vehicles:FindFirstChild("Chassis" .. game.Players.LocalPlayer.Name)
    local v1 = false

    if Vehicles ~= nil then
        v1 = true

        if Vehicles:GetAttribute("plane") ~= true then
            v1 = Vehicles:GetAttribute("heli") == true
        end
    end

    return v1
end

local function fadeSkin(a1) -- Line: 595; upvalues: u125 (val)
    if u125[a1] ~= nil then
        return
    end

    u125[a1] = a1.Transparency
    a1.Transparency = math.max(a1.Transparency, 0.85)
end

local function restoreSkin(a1) -- Line: 603; upvalues: u125 (val)
    local v1 = u125[a1]

    if v1 == nil then
        return
    end

    u125[a1] = nil

    if a1.Parent then
        a1.Transparency = v1
    end
end

local function stashSurfaceAppearances(a1) -- Line: 614; upvalues: u121 (val)
    if u121[a1] then
        return
    end

    local v1 = nil

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("SurfaceAppearance") then
            v1 = v1 or {}
            table.insert(v1, v)

            v.Parent = nil
        end
    end

    if v1 then
        u121[a1] = v1
    end
end

local function restoreSurfaceAppearances(a1) -- Line: 631; upvalues: u121 (val)
    local v1 = u121[a1]

    if not v1 then
        return
    end

    u121[a1] = nil

    if not a1.Parent then
        return
    end

    for i, v in ipairs(v1) do
        v.Parent = a1
    end
end

function u20.applyModuleXRayColor(a1) -- Line: 645; upvalues: u117 (val), u130 (ref), u129 (val)
    local v1 = a1:GetAttribute("Health")
    local Attribute = a1:GetAttribute("TotalHealth")

    if type(v1) == "number" and type(Attribute) == "number" and not (Attribute <= 0) then
        if v1 ~= Attribute then
            if not (v1 <= 0) then
                a1.Color = Color3.fromHSV(v1 / Attribute / 3, 1, 1)
            else
                a1.Color = Color3.fromHSV(0, 0, 0)
            end

            if a1:IsA("MeshPart") then
                a1.TextureID = ""
            end

            u117[a1] = true

            if not u130 then
                return
            end

            if u129[a1] == nil then
                u129[a1] = a1.Material
            end

            a1.Material = Enum.Material.SmoothPlastic

            return
        end

        if u117[a1] then
            u117[a1] = nil
            local v2 = u129[a1]

            if v2 ~= nil then
                u129[a1] = nil

                if a1.Parent then
                    a1.Material = v2
                end
            end

            local Attribute_2 = a1:GetAttribute("OriginalColor")

            if Attribute_2 then
                a1.Color = Attribute_2
            end

            if a1:IsA("MeshPart") and a1:GetAttribute("OriginalTexture") then
                a1.TextureID = a1:GetAttribute("OriginalTexture")
            end
        end
    end
end

function u20.xRayEnable(a1, a2, a3)
    -- Line: 674
    -- upvalues: ownChassisIsAir (val), u130 (ref), stashSurfaceAppearances (val), u125 (val), u20 (val)
    debug.profilebegin("xRayEnable")

    if not shared.zoomed.Value then
        local BillboardGui, Material, v1, v2, v3
        shared.xRayEnabled = true
        local v4 = ownChassisIsAir()
        u130 = v4

        for k2, v in next, a1 do
            Material = v.Material
            v:SetAttribute("OriginalMaterial", Material)

            v.Material = Enum.Material.ForceField
            stashSurfaceAppearances(v)

            if v4 and u125[v] == nil then
                u125[v] = v.Transparency
                v.Transparency = math.max(v.Transparency, 0.85)
            end
        end

        local _next_2 = next
        local v5 = nil

        for k3, i in _next_2, a2, v5 do
            if i.Name == "Ammunition" then
                u20.applyAmmoModuleXRay(i)
            elseif i.Name ~= "Missile" then
                i.Transparency = 0
            else
                u20.applyAmmoModuleXRay(i)
            end

            stashSurfaceAppearances(i)
            u20.applyModuleXRayColor(i)
        end

        for k4, j in next, a3 or {} do
            BillboardGui = (j:WaitForChild("yok")):WaitForChild("BillboardGui")
            BillboardGui.Enabled = true
        end

        local _pairs = pairs
        local aoeitems = shared.aoeitems or {}

        for k5, k6 in _pairs(aoeitems) do
            v3 = k6[1]
            v1 = k6[2]
            v2 = k6[3]
            v1.Enabled = true
        end
    end

    debug.profileend()
end

function u20.xRayDisable(a1, a2, a3, a4, a5) -- Line: 712; upvalues: u121 (val), u125 (val), u117 (val), u129 (val)
    debug.profilebegin("xRayDisable")

    if a1 and a2 and a3 and a4 then
        if shared.xRayEnabled then
            local Attribute, v1, v2, v3, v4, v5, v6, v7
            shared.xRayEnabled = false

            if not shared.AmmoKO then
                local Attribute_3, v8
                local _next_2 = next
                v7 = nil
                v4, v5, v6, v8 = a3, a4, a5, a2

                for k2, v in _next_2, a1, v7 do
                    Attribute_3 = v:GetAttribute("OriginalMaterial") or v8[k2]
                    v.Material = Attribute_3
                    v1 = u121[v]

                    if v1 then
                        u121[v] = nil

                        if v.Parent then
                            for i, i2 in ipairs(v1) do
                                i2.Parent = v
                            end
                        end
                    end

                    v1 = u125[v]

                    if v1 ~= nil then
                        u125[v] = nil

                        if v.Parent then
                            v.Transparency = v1
                        end
                    end
                end
            else
                local _next = next
                v7 = nil
                v4, v5, v6 = a3, a4, a5

                for k3, j in _next, a1, v7 do
                    j.Material = Enum.Material.Slate
                    v1 = u121[j]

                    if v1 then
                        u121[j] = nil

                        if j.Parent then
                            for i3, k4 in ipairs(v1) do
                                k4.Parent = j
                            end
                        end
                    end

                    v1 = u125[j]

                    if v1 ~= nil then
                        u125[j] = nil

                        if j.Parent then
                            j.Transparency = v1
                        end
                    end
                end
            end

            local _next_3 = next
            v7 = nil

            for k5, n in _next_3, v4, v7 do
                if n.Name == "Ammunition" or n.Name == "Missile" then
                    if n:FindFirstChild("yok") then
                        n.yok.BillboardGui.Enabled = false
                    end

                    if n.Name == "Missile" then
                        Attribute = n:GetAttribute("OrigTransp") or v5[k5]
                        n.Transparency = Attribute
                    end
                elseif not n:GetAttribute("Shed") then
                    n.Transparency = v5[k5]
                else
                    n.Transparency = 1
                end

                n.Color = n:GetAttribute("OriginalColor")
                u117[n] = nil
                v1 = u129[n]

                if v1 ~= nil then
                    u129[n] = nil

                    if n.Parent then
                        n.Material = v1
                    end
                end

                v1 = u121[n]

                if v1 then
                    u121[n] = nil

                    if n.Parent then
                        for i4, m in ipairs(v1) do
                            m.Parent = n
                        end
                    end
                end

                if n:GetAttribute("OriginalTexture") then
                    if not ((n:GetAttribute("Health")) <= 0) then
                        n.TextureID = n:GetAttribute("OriginalTexture")
                    else
                        n.Transparency = 1
                    end
                end
            end

            for k6, i5 in next, v6 or {} do
                i5.yok.BillboardGui.Enabled = false
            end

            local _pairs = pairs
            local aoeitems = shared.aoeitems or {}

            for k7, i6 in _pairs(aoeitems) do
                v1 = i6[1]
                v2 = i6[2]
                v3 = i6[3]
                v2.Enabled = false
            end
        end

        debug.profileend()

        return
    end

    debug.profileend()
end

local u142 = RaycastParams.new()

function u20.segmentRay(a1, a2, a3, a4) -- Line: 775; upvalues: CollectionService (val), u142 (val)
    if a3 and a4 then
        for k2, v in pairs(CollectionService:GetTagged("SmokeObj")) do
            table.insert(a3, v)
        end
    end

    u142.ExcludeInstances = a3 or {}
    local v1 = a2 - a1
    local v2 = workspace:Raycast(a1, v1, u142)

    if v2 then
        return v2.Instance, v2.Position, a1, v1
    end

    return nil, a2, a1, v1
end

function u20.aimStartAtTurret(a1, a2, a3) -- Line: 792
    local GunMount_2 = not (typeof(shared.GunMount) ~= "Instance")
        and a1 and shared.GunMount:IsDescendantOf(a1) and shared.GunMount
        or a1 and a1:FindFirstChild("HullNode") or a1 and a1.PrimaryPart

    if not GunMount_2 then
        return a2
    end

    local Unit = a3.Unit

    return a2 + Unit * math.max((GunMount_2.Position - a2):Dot(Unit), 0)
end

function u20.teamping() -- Line: 801; upvalues: LocalPlayer (val), u20 (val), CurrentCamera (val)
    local v1 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))

    if v1 and not v1:GetAttribute("Dead") then
        local v2 = tick() - (u20.lastping or 0)

        if v2 >= 2 then
            local v3
            u20.lastping = tick()
            v2 = CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / (if v1:GetAttribute("heli") then 2 else if not v1:GetAttribute("plane") then if not shared.zoomed.Value then 3 else 2 else 2))
            _, v3 = u20.segmentRay(
                v2.Origin,
                v2.Origin + v2.Direction * 5000,
                {v1, workspace.VehiclesSim},
                true
            )

            if v3 then
                game.ReplicatedStorage.teamping:FireServer(v2.Origin, v3)
            end
        end

        return
    end

    return false
end

function u20.holdXRay(a1, a2, a3, a4, a5)
    -- Line: 820
    -- upvalues: u20 (val), u33 (ref), u99 (ref), u100 (ref), TweenService (val)
    debug.profilebegin("holdXRay")

    u20._xRayPartsNormal = a1
    u20._xRayPartsNormalT = a4
    u20._xRayPartsModules = a2
    u20._xRayPartsModulesT = a5
    u20._xRayCrewAttr = a3
    u20.xrayenabled = false
    local _next = next
    local v1 = nil

    for k2, v in _next, a2, v1 do
        if v.Name == "Missile" then
            (v:GetAttributeChangedSignal("OrigTransp")):Connect(function()
                -- Line: 833
                -- upvalues: u20 (upval), v (val)
                task.defer(function() -- Line: 834; upvalues: u20 (upval), v (upval)
                    if shared.xRayEnabled then
                        u20.applyAmmoModuleXRay(v)
                    end
                end)
            end)
        end

        ;(v:GetAttributeChangedSignal("Health")):Connect(function() -- Line: 841; upvalues: v (val), u20 (upval)
            if shared.xRayEnabled and v.Parent then
                if v.Name == "Ammunition" or v.Name == "Missile" then
                    u20.applyAmmoModuleXRay(v)
                end

                u20.applyModuleXRayColor(v)
            end
        end)
    end

    u33 = (game.Players.LocalPlayer.PlayerGui:WaitForChild("SSG")):WaitForChild("FrameBox")

    function _G.rangereset() -- Line: 853
        if shared.sightVal then
            shared.sightVal.Value = 0
        end
    end

    local __G = _G

    function __G.xray()
        -- Line: 857
        -- upvalues: u99 (upval), u100 (upval), u20 (upval), a1 (val), a2 (val), a3 (val), u33 (upval)
        -- upvalues: TweenService (upval), a4 (val), a5 (val)
        if _G.keybindSystem:isActionActive("xray") then
            u99 = tick()
            u100 = u20.xrayenabled

            if not u20.xrayenabled then
                u20.xrayenabled = true
                u20.xRayEnable(a1, a2, a3)

                if u33 and shared.barTile(u33, "XRay") then
                    TweenService:Create(
                        shared.barTile(u33, "XRay"),
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {
                            BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                        }
                    ):Play()

                    TweenService:Create(
                        shared.barTile(u33, "XRay"),
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundTransparency = 0.5}
                    ):Play()

                    return
                end
            end

            return
        end

        if u99 and u33 and shared.barTile(u33, "XRay") then
            local v1

            if not (tick() - u99 < 0.3) then
                v1 = false
                u20.xRayDisable(a1, a4, a2, a5, a3)

                TweenService:Create(
                    shared.barTile(u33, "XRay"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                TweenService:Create(
                    shared.barTile(u33, "XRay"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundTransparency = 0.8}
                ):Play()
            elseif u100 then
                u20.xRayDisable(a1, a4, a2, a5, a3)

                TweenService:Create(
                    shared.barTile(u33, "XRay"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                TweenService:Create(
                    shared.barTile(u33, "XRay"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundTransparency = 0.8}
                ):Play()
            end

            u20.xrayenabled = v1
            u99 = nil
        end
    end

    debug.profileend()
end

function shared.stopRep() -- Line: 904
    local _shared
    debug.profilebegin("stopRep")

    local LocalPlayer = game.Players.LocalPlayer
    local ownNotif = LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

    if ownNotif then
        if ownNotif:FindFirstChild("UnRepairLabel") then
            ownNotif.UnRepairLabel:Destroy()
        end

        if ownNotif:FindFirstChild("RepairLabel") then
            ownNotif.RepairLabel:Destroy()
        end

        if ownNotif:FindFirstChild("UnOtherRepairLabel") then
            ownNotif.UnOtherRepairLabel:Destroy()
            game.ReplicatedStorage.ModuleHandler:FireServer("sr")
            game.ReplicatedStorage.yoomY:FireServer(false)
        end

        if ownNotif:FindFirstChild("OtherRepairLabel") then
            ownNotif.OtherRepairLabel:Destroy()
        end
    end

    shared.repairing = false
    shared.otherRepairing = 0

    if shared.crewAssisting then
        shared.crewAssisting = false
        local CrewEvent = game.ReplicatedStorage:FindFirstChild("CrewEvent")

        if CrewEvent then
            CrewEvent:FireServer("assist", false)
        end
    end

    if shared.repairConns then
        local _next = next
        local repairConns = shared.repairConns

        for k2, v in _next, repairConns do
            v:Disconnect()
        end
    end

    shared.EngineRepairing = false
    shared.BatteryRepairing = false
    shared.TransmissionRepairing = false
    shared.RadioRepairing = false
    shared.HzRepairing = false
    shared.VtRepairing = false
    shared.CannonRepairing = false
    shared.BreechRepairing = false
    shared.TireRepairing = false
    shared.AmmoRackRepairing = false
    shared.APSRadarRepairing = false
    shared.RadarRepairing = false
    local _next_2 = next
    local repairSpecialName = shared.repairSpecialName

    for k3, i in _next_2, repairSpecialName do
        shared[i] = false

        if shared[("%*Repairing"):format(i)] then
            _shared = shared
            _shared[(("%*Repairing"):format(i))] = false
        end
    end

    if LocalPlayer.PlayerGui.RepairGUIs:FindFirstChild("Frame") then
        local _next_3 = next
        local Children, Children_2 = LocalPlayer.PlayerGui.RepairGUIs.Frame:GetChildren()

        for k4, j in _next_3, Children, Children_2 do
            if not j:IsA("UIListLayout") and j.Name == "repairBG" then
                j:Destroy()
            end
        end
    end

    debug.profileend()
end

function u20.holdF() -- Line: 959; upvalues: LocalPlayer (val), TweenService (val)
    debug.profilebegin("holdF")

    if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("RepairLabel") then
        TweenService:Create(
            shared.ctr,
            TweenInfo.new(1 * (360 - shared.ctr.Value) / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 360}
        ):Play()
    elseif LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnRepairLabel") then
        TweenService:Create(
            shared.ctr2,
            TweenInfo.new(1 * (360 - shared.ctr2.Value) / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 360}
        ):Play()
    elseif LocalPlayer.PlayerGui.ownNotif:FindFirstChild("OtherRepairLabel") then
        TweenService:Create(
            shared.ctr4,
            TweenInfo.new(1 * (360 - shared.ctr4.Value) / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 360}
        ):Play()
    elseif LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel") then
        TweenService:Create(
            shared.ctr5,
            TweenInfo.new(1 * (360 - shared.ctr5.Value) / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 360}
        ):Play()
    end

    debug.profileend()
end

function u20.releaseF() -- Line: 974; upvalues: LocalPlayer (val), TweenService (val)
    debug.profilebegin("releaseF")

    if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("RepairLabel") then
        TweenService:Create(
            shared.ctr,
            TweenInfo.new(0.2 * shared.ctr.Value / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 0}
        ):Play()
    elseif LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnRepairLabel") then
        TweenService:Create(
            shared.ctr2,
            TweenInfo.new(0.2 * shared.ctr2.Value / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 0}
        ):Play()
    elseif LocalPlayer.PlayerGui.ownNotif:FindFirstChild("OtherRepairLabel") then
        TweenService:Create(
            shared.ctr4,
            TweenInfo.new(0.2 * shared.ctr.Value / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 0}
        ):Play()
    elseif LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel") then
        TweenService:Create(
            shared.ctr5,
            TweenInfo.new(0.2 * shared.ctr.Value / 360, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {Value = 0}
        ):Play()
    end

    debug.profileend()
end

local Smoke = require(game.ReplicatedStorage.VehicleModuleScripts.Smoke)

require(game.ReplicatedStorage.VehicleModuleScripts.Flare)

function u20.doTheThing(a1, a2, a3, a4, a5, a6, a7) -- Line: 991; upvalues: Smoke (val), TweenService (val)
    local Qty, Qty_2, _next, v1, v2, v3, v4, v5
    debug.profilebegin("doTheThing")

    if _G.controllingdrone then
        debug.profileend()
        return
    end

    local v6 = 0
    local v7 = false
    local v8 = 0

    if a6 == 1 then
        v5, v1, v4 = a4, a2, a3

        for i, v in ipairs(a2) do
            if v7 then
                break
            end

            if v5 then
                for k2, i2 in pairs(v) do
                    if i2:GetAttribute("Countermeasure") and i2:GetAttribute("Expended") == false then
                        v6 = i
                        v7 = true
                        break
                    end
                end
            elseif v[1]:GetAttribute("Expended") == false then
                v6 = i
                v8 = v8 + 1
                break
            end
        end

        if v7 then
            v8 = v8 + 1
        end

        _next = next
        v2 = nil

        for k3, j in _next, v1, v2 do
            v3 = 0

            for k4, k5 in pairs(j) do
                if k5:GetAttribute("Expended") == true then
                    v3 = 1
                end
            end

            v8 = v8 + v3
        end

        if v6 >= 1 then
            if v8 == #v1 then
                Qty = (shared.barTile(a1, "Smoke")).Qty
                Qty.Text = "<font color=\"rgb(240, 70, 70)\">"
                    .. #v1 - v8 .. "</font>" .. "/" .. #v1 .. " "

                Smoke.launchSmoke(v1[v6], v4, true, tick())
            elseif shared.canFireSmoke then
                shared.canFireSmoke = false
                TweenService:Create(
                    shared.barTile(a1, "Smoke"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {BackgroundTransparency = 0.5}
                ):Play()

                TweenService:Create(
                    shared.barTile(a1, "Smoke"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(255, 0, 0)}
                ):Play()

                task.delay(
                    3,
                    function() -- Line: 1046; upvalues: TweenService (upval), a1 (val)
                        TweenService:Create(
                            shared.barTile(a1, "Smoke"),
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundTransparency = 0.85}
                        ):Play()

                        TweenService:Create(
                            shared.barTile(a1, "Smoke"),
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                        ):Play()

                        shared.canFireSmoke = true
                    end
                )

                Smoke.launchSmoke(v1[v6], v4, true, tick())

                Qty_2 = (shared.barTile(a1, "Smoke")).Qty
                Qty_2.Text = #v1 - v8 .. "/" .. #v1 .. " "
            end
        end
    elseif not a6 then
        v5, v1, v4 = a4, a2, a3

        for i3, n in ipairs(a2) do
            if v7 then
                break
            end

            if v5 then
                for k6, m in pairs(n) do
                    if m:GetAttribute("Countermeasure") and m:GetAttribute("Expended") == false then
                        v6 = i3
                        v7 = true
                        break
                    end
                end
            elseif n[1]:GetAttribute("Expended") == false then
                v6 = i3
                v8 = v8 + 1
                break
            end
        end

        if v7 then
            v8 = v8 + 1
        end

        _next = next
        v2 = nil

        for k7, i5 in _next, v1, v2 do
            v3 = 0

            for k8, i6 in pairs(i5) do
                if i6:GetAttribute("Expended") == true then
                    v3 = 1
                end
            end

            v8 = v8 + v3
        end

        if v6 >= 1 then
            if v8 == #v1 then
                Qty = (shared.barTile(a1, "Smoke")).Qty
                Qty.Text = "<font color=\"rgb(240, 70, 70)\">"
                    .. #v1 - v8 .. "</font>" .. "/" .. #v1 .. " "

                Smoke.launchSmoke(v1[v6], v4, true, tick())
            elseif shared.canFireSmoke then
                shared.canFireSmoke = false
                TweenService:Create(
                    shared.barTile(a1, "Smoke"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {BackgroundTransparency = 0.5}
                ):Play()

                TweenService:Create(
                    shared.barTile(a1, "Smoke"),
                    TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(255, 0, 0)}
                ):Play()

                task.delay(
                    3,
                    function() -- Line: 1046; upvalues: TweenService (upval), a1 (val)
                        TweenService:Create(
                            shared.barTile(a1, "Smoke"),
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundTransparency = 0.85}
                        ):Play()

                        TweenService:Create(
                            shared.barTile(a1, "Smoke"),
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                        ):Play()

                        shared.canFireSmoke = true
                    end
                )

                Smoke.launchSmoke(v1[v6], v4, true, tick())

                Qty_2 = (shared.barTile(a1, "Smoke")).Qty
                Qty_2.Text = #v1 - v8 .. "/" .. #v1 .. " "
            end
        end
    end

    debug.profileend()
end

function u20.launchSmoke(a1, a2, a3, a4) -- Line: 1062
    debug.profilebegin("launchSmoke")
    debug.profileend()
end

function u20.launchFlare(a1, a2, a3, a4) -- Line: 1068
    debug.profilebegin("launchFlare")
    debug.profileend()
end

function u20.holdToRepair(a1, a2)
    -- Line: 1074
    -- upvalues: LocalPlayer (val), TweenService (val), UserInputService (val), u20 (val)
    debug.profilebegin("holdToRepair")

    local v1 = {}
    local v2 = false

    for k2, v in next, a1 do
        if typeof(v) == "Instance" then
            table.insert(v1, v)
        elseif type(v) == "string" then
            v2 = true
        end
    end

    if v2 and a2 then
        local _next_2 = next
        local Descendants, Descendants_2 = a2:GetDescendants()

        for k3, i in _next_2, Descendants, Descendants_2 do
            if i:IsA("BasePart")
                and table.find(a1, i.Name)
                and not table.find(v1, i) then
                table.insert(v1, i)
            end
        end
    end

    local u52 = v1
    local u53 = true
    shared.ctr = Instance.new("NumberValue")
    shared.ctr2 = Instance.new("NumberValue")
    shared.ctr3 = Instance.new("NumberValue")
    shared.ctr4 = Instance.new("NumberValue")
    shared.ctr5 = Instance.new("NumberValue")
    shared.ctr.Value = 0
    shared.ctr2.Value = 0
    shared.ctr3.Value = 0
    shared.ctr4.Value = 0
    shared.ctr5.Value = 0
    local ModuleHandler = game.ReplicatedStorage.ModuleHandler

    game.ReplicatedStorage:WaitForChild("XDFire", 5)

    function u20.tap6()
        -- Line: 1109
        -- upvalues: u53 (ref), LocalPlayer (upval), TweenService (upval), u52 (ref), ModuleHandler (val)
        -- upvalues: UserInputService (upval)
        if not u53 then
            return
        end

        u53 = false
        local ownNotif = LocalPlayer and LocalPlayer.PlayerGui:FindFirstChild("ownNotif")
        local FireLabel = ownNotif and ownNotif:FindFirstChild("FireLabel")

        if FireLabel then
            shared.ctr3.Value = 0
            TweenService:Create(
                shared.ctr3,
                TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Value = 360}
            ):Play()

            shared.extinguishEndTime = os.clock() + 5
            FireLabel.Destroying:Once(function() -- Line: 1120
                shared.extinguishEndTime = nil
            end)

            task.wait(5)

            if FireLabel.Parent == ownNotif and ownNotif.Parent ~= nil then
                local _next_3, repairInputConns
                local _next = next
                local v1 = nil

                for k2, v in _next, u52, v1 do
                    if typeof(v) == "Instance" and v:GetAttribute("Fire") then
                        ModuleHandler:FireServer(v, "ext")

                        if v.Name == "Engine"
                            and (v:GetAttribute("Health")) ~= v:GetAttribute("TotalHealth") then
                            if shared.repairInputConns then
                                _next_3 = next
                                repairInputConns = shared.repairInputConns

                                for k3, i in _next_3, repairInputConns do
                                    i:Disconnect()
                                end
                            end

                            if ownNotif:FindFirstChild("RepairLabel") then
                                ownNotif.RepairLabel:Destroy()
                            end

                            if workspace:GetAttribute("allowrepairs") ~= false then
                                if not (UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad") then
                                    shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair" else "Hold to repair", "RepairLabel")
                                else
                                    shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair", "RepairLabel")
                                end
                            end
                        end
                    end
                end

                shared.onFire = false
                u53 = true

                FireLabel:Destroy()

                local _next_2 = next
                local putOutFireConns = shared.putOutFireConns

                for k4, j in _next_2, putOutFireConns do
                    j:Disconnect()
                end
            end
        end

        u53 = true
    end

    local v3 = UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1158; upvalues: u20 (upval), u53 (ref)
        if not a2 then
            if a1.KeyCode == Enum.KeyCode.F
                or a1.KeyCode == Enum.KeyCode.ButtonX then
                u20.holdF()
            end

            if a1.KeyCode == Enum.KeyCode.Six then
                if u53 then
                    u20.tap6()
                end
            elseif a1.KeyCode == Enum.KeyCode.ButtonX and u53 then
                u20.tap6()
            end
        end
    end)

    table.insert(shared.turretConns, v3)

    v3 = UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 1170; upvalues: u20 (upval)
        if not a2 then
            if a1.KeyCode == Enum.KeyCode.F
                or a1.KeyCode == Enum.KeyCode.ButtonX then
                u20.releaseF()
            end
        end
    end)
    table.insert(shared.turretConns, v3)

    v3 = shared.ctr.Changed:Connect(function(a1)
        -- Line: 1179
        -- upvalues: LocalPlayer (upval), a2 (val), UserInputService (upval)
        local ownNotif = LocalPlayer and LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

        if not ownNotif then
            return
        end

        if ownNotif:FindFirstChild("RepairLabel") then
            ownNotif.RepairLabel.Right.ImageLabel.UIGradient.Rotation = math.clamp(a1, 0, 180)
            ownNotif.RepairLabel.Left.ImageLabel.UIGradient.Rotation = math.clamp(a1, 180, 360)

            if a1 == 360 then
                shared.ctr.Value = 0
                shared.ctr2.Value = 0
                shared.ctr3.Value = 0
                shared.ctr4.Value = 0
                shared.ctr5.Value = 0

                if ownNotif:FindFirstChild("RepairLabel") then
                    ownNotif.RepairLabel:Destroy()

                    if not ownNotif:FindFirstChild("UnRepairLabel") and a2:GetAttribute("Dead") ~= true then
                        if shared.repairInputConns then
                            local _next = next
                            local repairInputConns = shared.repairInputConns

                            for k2, v in _next, repairInputConns do
                                v:Disconnect()
                            end
                        end

                        if workspace:GetAttribute("allowrepairs") ~= false then
                            if not (UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad") then
                                shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to stop repairing" else "Hold to stop repairing", "UnRepairLabel")
                            else
                                shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to stop repairing", "UnRepairLabel")
                            end
                        end
                    end
                end

                shared.repairFunc()
            end
        end
    end)
    table.insert(shared.turretConns, v3)

    v3 = shared.ctr2.Changed:Connect(function(a1)
        -- Line: 1212
        -- upvalues: LocalPlayer (upval), a2 (val), UserInputService (upval)
        local ownNotif = LocalPlayer and LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

        if not ownNotif then
            return
        end

        if ownNotif:FindFirstChild("UnRepairLabel") then
            ownNotif.UnRepairLabel.Right.ImageLabel.UIGradient.Rotation = math.clamp(a1, 0, 180)
            ownNotif.UnRepairLabel.Left.ImageLabel.UIGradient.Rotation = math.clamp(a1, 180, 360)

            if a1 == 360 then
                shared.ctr.Value = 0
                shared.ctr2.Value = 0
                shared.ctr3.Value = 0
                shared.ctr4.Value = 0
                shared.ctr5.Value = 0

                if ownNotif:FindFirstChild("UnRepairLabel") and a2:GetAttribute("Dead") ~= true then
                    shared.stopRep()

                    if shared.repairInputConns then
                        local _next = next
                        local repairInputConns = shared.repairInputConns

                        for k2, v in _next, repairInputConns do
                            v:Disconnect()
                        end
                    end

                    if ownNotif:FindFirstChild("UnRepairLabel") then
                        ownNotif.UnRepairLabel:Destroy()
                    end

                    if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
                        shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair", "RepairLabel")
                        return
                    end

                    shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair" else "Hold to repair", "RepairLabel")
                end
            end
        end
    end)
    table.insert(shared.turretConns, v3)

    v3 = shared.ctr3.Changed:Connect(function(a1)
        -- Line: 1242
        -- upvalues: LocalPlayer (upval), a2 (val), UserInputService (upval)
        local ownNotif = LocalPlayer and LocalPlayer.PlayerGui:FindFirstChild("ownNotif")
        local FireLabel = ownNotif and ownNotif:FindFirstChild("FireLabel")

        if FireLabel then
            FireLabel.Right.ImageLabel.UIGradient.Rotation = math.clamp(a1, 0, 180)
            FireLabel.Left.ImageLabel.UIGradient.Rotation = math.clamp(a1, 180, 360)

            if a1 == 360 then
                shared.ctr.Value = 0
                shared.ctr2.Value = 0
                shared.ctr3.Value = 0
                shared.ctr4.Value = 0
                shared.ctr5.Value = 0

                if FireLabel.Parent == ownNotif and a2:GetAttribute("Dead") ~= true then
                    if shared.repairInputConns then
                        local _next = next
                        local repairInputConns = shared.repairInputConns

                        for k2, v in _next, repairInputConns do
                            v:Disconnect()
                        end
                    end

                    if ownNotif:FindFirstChild("RepairLabel") then
                        ownNotif.RepairLabel:Destroy()
                    elseif ownNotif:FindFirstChild("OtherRepairLabel") then
                        ownNotif.OtherRepairLabel:Destroy()
                    end

                    if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
                        shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair", "RepairLabel")
                        return
                    end

                    shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair" else "Hold to repair", "RepairLabel")
                end
            end
        end
    end)
    table.insert(shared.turretConns, v3)

    v3 = shared.ctr4.Changed:Connect(function(a1)
        -- Line: 1273
        -- upvalues: LocalPlayer (upval), a2 (val), UserInputService (upval)
        local ownNotif = LocalPlayer and LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

        if not ownNotif then
            return
        end

        if ownNotif:FindFirstChild("OtherRepairLabel") then
            ownNotif.OtherRepairLabel.Right.ImageLabel.UIGradient.Rotation = math.clamp(a1, 0, 180)
            ownNotif.OtherRepairLabel.Left.ImageLabel.UIGradient.Rotation = math.clamp(a1, 180, 360)

            if a1 == 360 then
                game.ReplicatedStorage.yoomY:FireServer(shared.targetChassisRepair)

                shared.lasthelpedteammate = shared.targetChassisRepair
                shared.ctr.Value = 0
                shared.ctr2.Value = 0
                shared.ctr3.Value = 0
                shared.ctr4.Value = 0
                shared.ctr5.Value = 0

                if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("OtherRepairLabel") then
                    ownNotif.OtherRepairLabel:Destroy()

                    if not LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel")
                        and a2:GetAttribute("Dead") ~= true then
                        if shared.repairInputConns then
                            local _next = next
                            local repairInputConns = shared.repairInputConns

                            for k2, v in _next, repairInputConns do
                                v:Disconnect()
                            end
                        end

                        if workspace:GetAttribute("allowrepairs") ~= false then
                            if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
                                shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to stop repairing ally", "UnOtherRepairLabel")
                                return
                            end

                            shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to stop repairing ally" else "Hold to stop repairing ally", "UnOtherRepairLabel")
                        end
                    end
                end
            end
        end
    end)
    table.insert(shared.turretConns, v3)

    v3 = shared.ctr5.Changed:Connect(function(a1)
        -- Line: 1306
        -- upvalues: LocalPlayer (upval), a2 (val), UserInputService (upval)
        local ownNotif = LocalPlayer and LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

        if not ownNotif then
            return
        end

        if ownNotif:FindFirstChild("UnOtherRepairLabel") then
            ownNotif.UnOtherRepairLabel.Right.ImageLabel.UIGradient.Rotation = math.clamp(a1, 0, 180)
            ownNotif.UnOtherRepairLabel.Left.ImageLabel.UIGradient.Rotation = math.clamp(a1, 180, 360)

            if a1 == 360 then
                game.ReplicatedStorage.ModuleHandler:FireServer("sr")
                game.ReplicatedStorage.yoomY:FireServer(false)

                shared.ctr.Value = 0
                shared.ctr2.Value = 0
                shared.ctr3.Value = 0
                shared.ctr4.Value = 0
                shared.ctr5.Value = 0

                if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel")
                    and a2:GetAttribute("Dead") ~= true then
                    ownNotif.UnOtherRepairLabel:Destroy()

                    if shared.repairInputConns then
                        local _next = next
                        local repairInputConns = shared.repairInputConns

                        for k2, v in _next, repairInputConns do
                            v:Disconnect()
                        end
                    end

                    if LocalPlayer.PlayerGui.ownNotif:FindFirstChild("OtherRepairLabel") then
                        ownNotif.OtherRepairLabel:Destroy()
                    end

                    if workspace:GetAttribute("allowrepairs") ~= false then
                        if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
                            shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to help a homie out", "OtherRepairLabel")
                            return
                        end

                        shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to help a homie out" else "Hold to help a homie out", "OtherRepairLabel")
                    end
                end
            end
        end
    end)
    table.insert(shared.turretConns, v3)
    debug.profileend()
end

local u167 = nil

local function turretLockHeld() -- Line: 1344; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = Vehicles

    if v1 then
        v1 = Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))
    end

    local v2 = false

    if shared.cLatch == true then
        v2 = false

        if v1 ~= nil then
            v2 = false

            if v1:GetAttribute("Dead") ~= true then
                v2 = not _G.controllingdrone
            end
        end
    end

    return v2
end

function shared.clearTurretLockHint() -- Line: 1354; upvalues: u167 (ref), Notification (val)
    shared.cLatch = false
    local v1 = u167

    if not v1 then
        return
    end

    u167 = nil
    Notification.Dismiss(v1)
end

local function notifyTurretLocked()
    -- Line: 1365
    -- upvalues: LocalPlayer (val), u167 (ref), Notification (val), turretLockHeld (val)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    local Notifications = PlayerGui and PlayerGui:FindFirstChild("Notifications")
    local v1 = Notifications and Notifications:FindFirstChild("Notifications")

    if not v1 then
        return
    end

    local v2 = ""
    local v3 = rawget(_G, "getKeybind")

    if type(v3) == "function" then
        local success, err = pcall(v3, "unlockcamera")

        if success and err ~= nil then
            v2 = tostring(err)
        end
    end

    v3 = not (v2 == "") and ("Turret locked! Press %* again to unlock it."):format(v2)
        or "Turret locked! Use the Unlock Camera bind again to unlock it."

    if u167 then
        v2 = u167
        u167 = nil

        Notification.Dismiss(v2)
    end

    local u66 = Notification.NewPersistent(
        v1,
        v3,
        false,
        {TextColor3 = Color3.fromRGB(255, 213, 128)}
    )
    u167 = u66

    task.spawn(function()
        -- Line: 1391
        -- upvalues: u167 (upval), u66 (val), turretLockHeld (upval), Notification (upval)
        while u167 == u66 do
            if not turretLockHeld() then
                break
            end

            task.wait(0.1)
        end

        if u167 == u66 then
            u167 = nil
            Notification.Dismiss(u66)
        end
    end)
end

local u172 = false
local u173 = 0
shared.cToggle = false
local u176 = false
local u177 = 0
shared.cLatch = false
local u180 = nil
local u181 = nil
local u182 = nil
local u183 = nil
local u184 = nil
local u185 = nil

local function returnKeyPress(a1, a2)
    -- Line: 1412
    -- upvalues: UserInputService (val), LocalPlayer (val), InputPriority (val), u20 (val), u172 (ref), u173 (ref)
    -- upvalues: u176 (ref), u177 (ref), notifyTurretLocked (val), u180 (ref), u181 (ref), u182 (ref), u183 (ref)
    -- upvalues: u184 (ref), u185 (ref)
    if not a2 then
        if not (a1.UserInputType.Name:sub(1, 7) == "Gamepad") then
            local _shared = shared
            _shared.lAltPressed = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        end

        local v1 = UserInputService:IsKeyDown(Enum.KeyCode.W)
        local v2 = UserInputService:IsKeyDown(Enum.KeyCode.A)
        local v3 = UserInputService:IsKeyDown(Enum.KeyCode.S)
        local v4 = UserInputService:IsKeyDown(Enum.KeyCode.D)
        local v5 = _G.keybindSystem:getBindingSequence("unlockcamera")
        local v6 = _G.keybindSystem:getBindingSequence("fixedcameratoggle")
        local v7 = false

        if v5 ~= nil then
            v7 = false

            if #v5 > 0 then
                v7 = _G.keybindSystem:areActionKeysPressed("unlockcamera")

                if v7 then
                    local v8 = false

                    if v6 ~= nil then
                        v8 = false

                        if #v6 > 0 then
                            v8 = _G.keybindSystem:areActionKeysPressed("fixedcameratoggle")
                        end
                    end

                    v7 = not v8
                end
            end
        end

        v6 = _G.keybindSystem:isActionActive("fixedcameratoggle")
        v5 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name))

        if not (a1.UserInputType.Name:sub(1, 7) == "Gamepad") and not _G.controllingdrone then
            if InputPriority.active() then
                v1 = false
                v2 = false
                v3 = false
                v4 = false
            end

            if v1 then
                shared.throttle = 1
                local EngineOn = v5 and v5:FindFirstChild("EngineOn")

                if EngineOn and not EngineOn.Value and _G.enginetoggle then
                    local Engine = v5:FindFirstChild("Engine", true)

                    if not Engine or not Engine:GetAttribute("cranking") then
                        _G.enginetoggle("on")
                    end
                end
            end

            if v3 then
                shared.throttle = -1
            end

            if not v1 then
                if not v1 and not v3 then
                    shared.throttle = 0
                end
            elseif v3 or not v1 and not v3 then
                shared.throttle = 0
            end

            if v2 then
                shared.steer = -1
            end

            if v4 then
                shared.steer = 1
            end

            if not v2 then
                if not v2 and not v4 then
                    shared.steer = 0
                end
            elseif v4 or not v2 and not v4 then
                shared.steer = 0
            end
        end

        if _G.keybindSystem:isActionActive("launchdrone") and v5 then
            u20.droneSignal(v5)
        end

        if not (a1.UserInputType.Name:sub(1, 7) == "Gamepad")
            and shared.clientCustomServer == true then
            if not v6 then
                if not v6 and u172 and tick() - u173 < 0.3 then
                    shared.cToggle = not shared.cToggle
                end
            elseif not u172 then
                u173 = tick()
            elseif not v6 and u172 and tick() - u173 < 0.3 then
                shared.cToggle = not shared.cToggle
            end
        end

        u172 = v6

        if not v7 then
            if not v7 and u176 then
                if not (tick() - u177 < 0.3) then
                    shared.cLatch = false
                else
                    shared.cLatch = not shared.cLatch

                    if shared.cLatch and v5 and not _G.controllingdrone then
                        notifyTurretLocked()
                    end
                end
            end
        elseif not u176 then
            u177 = tick()
        elseif not v7 and u176 then
            if not (tick() - u177 < 0.3) then
                shared.cLatch = false
            else
                shared.cLatch = not shared.cLatch

                if shared.cLatch and v5 and not _G.controllingdrone then
                    notifyTurretLocked()
                end
            end
        end

        u176 = v7
        local _shared_2 = shared
        _shared_2.cPressed = if _G.controllingdrone then false else v7 or shared.cLatch or false
        u180 = UserInputService:IsKeyDown(Enum.KeyCode.O)
        u181 = UserInputService:IsKeyDown(Enum.KeyCode.K)
        u182 = UserInputService:IsKeyDown(Enum.KeyCode.L)
        u183 = UserInputService:IsKeyDown(Enum.KeyCode.I)
        u184 = UserInputService:IsKeyDown(Enum.KeyCode.Semicolon)
        u185 = UserInputService:IsKeyDown(Enum.KeyCode.P)
        shared.oPressed = u180
        shared.kPressed = u181
        shared.lPressed = u182
        shared.iPressed = u183
        shared.semicolonPressed = u184
        shared.pPressed = u185
    end

    return nil
end

local function GetHeightAtDistance(a1) -- Line: 1503
    debug.profilebegin("GetHeightAtDistance")

    local v1 = a1
        * math.tan((math.asin(shared.BulletGravity * (a1 - shared.sightVal.Value * 3.57) / (shared.ShellSpeed * 3.57) ^ 2)) * 0.5)
    debug.profileend()

    return v1
end

local function GenerateSightLines(a1, a2) -- Line: 1511; upvalues: GetHeightAtDistance (val)
    local v1
    debug.profilebegin("GenerateSightLines")

    local v2 = {}

    for i = 1, a1 do
        v1 = GetHeightAtDistance(a2 * i) / 2
        v2[i] = (CFrame.new(0, v1, 0))
    end

    debug.profileend()

    return v2
end

function updateUIStrokeAndGradient(a1, a2) -- Line: 1522
    debug.profilebegin("updateUIStrokeAndGradient")

    local v1 = {
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        (NumberSequenceKeypoint.new(1, 1)),
    }
    local UIGradient = a1:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
    UIGradient.Transparency = NumberSequence.new(v1)
    UIGradient.Rotation = a2
    v1 = a1:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
    v1.Transparency = 0.8
    v1.Color = Color3.fromRGB(255, 255, 255)
    v1.Parent = a1
    UIGradient.Parent = a1
    local UIGradient_2 = v1:FindFirstChildOfClass("UIGradient") or UIGradient:Clone()
    UIGradient_2.Transparency = UIGradient.Transparency
    UIGradient_2.Rotation = a2
    UIGradient_2.Parent = v1

    debug.profileend()
end

local function updateMilMarkers(a1, a2, a3) -- Line: 1550; upvalues: SightLines (val)
    local v1, v2, v3, v4, v5, v6, v7
    local CurrentCamera = workspace.CurrentCamera
    local u317 = a1.AbsoluteSize.X / 2
    local v8 = a1.AbsoluteSize.Y / 2

    local function milToPx(a1) -- Line: 1556; upvalues: CurrentCamera (val), u317 (val)
        return CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(a1 / 1000) * 100, 0, -100))).Position).X
            - u317
    end

    local v9 = math.abs((CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(0.5000041667083338, 0, -100))).Position)).X - u317)
    local v10 = 5

    if v9 < 7 then
        v10 = 10
    end

    if v9 * 2 < 7 then
        v10 = 20
    end

    local v11 = math.max(10, v10)
    local v12 = math.abs((CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(v11 / 1000) * 100, 0, -100))).Position)).X - u317)
    v11 = a3 * 1.4 < v12

    for i = 5, 40, 5 do
        v9 = CurrentCamera:WorldToViewportPoint((workspace.Camera.CFrame * (CFrame.new(math.tan(i / 1000) * 100, 0, -100))).Position).X
            - u317
        v2 = i % 10 == 0
        v3 = false

        if i % v10 == 0 then
            v3 = (math.abs(v9)) <= v8 * 0.98
        end

        for i2, v in ipairs({1, -1}) do
            v7 = if not (v > 0) then "L" else "R"
            v5 = "Mil" .. i .. v7
            v6 = v1:FindFirstChild(v5)

            if v3 then
                v6 = v6 or Instance.new("Frame", v1)
                v6.Name = v5
                v6.Visible = true
                v6.AnchorPoint = Vector2.new(0.5, 0.5)
                v6.BorderSizePixel = 0
                v6.BackgroundColor3 = SightLines.getColor()
                v6.Position = UDim2.new(0.5, v9 * v, 0.5, 0)
                v6.Size = UDim2.new(0, 1, if not v2 then 0.005 else 0.01, 0)
                v5 = v6:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", v6)
                v5.Transparency = 0.8
                v5.Color = Color3.fromRGB(255, 255, 255)

                if v2 then
                    v5 = v6:FindFirstChild("MilText") or Instance.new("TextLabel", v6)
                    v5.Name = "MilText"
                    v5.Visible = v11
                    v5.BackgroundTransparency = 1
                    v5.Text = tostring(i)
                    v5.TextColor3 = SightLines.getColor()
                    v5.FontFace = Font.fromName("Jura", Enum.FontWeight.Bold)
                    v5.TextSize = v4
                    v5.TextStrokeTransparency = 0.8
                    v5.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                    v5.AnchorPoint = Vector2.new(0.5, 0)
                    v5.Position = UDim2.new(0.5, 0, 1, 2)
                    v5.Size = UDim2.new(0, v4 * 2, 0, v4)
                    v5.TextXAlignment = Enum.TextXAlignment.Center
                end
            elseif v6 then
                v6.Visible = false
            end
        end
    end
end

function updateSightLines(a1, a2, a3, a4)
    -- Line: 1610
    -- upvalues: GenerateSightLines (val), SightLines (val), updateMilMarkers (val)
    local DistanceText, Offset, v1, v2, v3
    debug.profilebegin("updateSightLines")

    local v4 = GenerateSightLines(a3, a4)
    local v5 = a1.AbsoluteSize.Y / 2
    local v6 = shared.isMobile and v5 * 0.03 + 10 or v5 / 40
    local Y = a2.HorizontalFrame.AbsolutePosition.Y
    local v7 = {}

    for i, v in ipairs(a2:GetChildren()) do
        if v:IsA("Frame") and v.Name:find("Line") then
            v7[v.Name] = v
        end
    end

    for i2, i3 in ipairs(v4) do
        v1 = "Line" .. tostring(i2)
        v2 = v7[v1] or Instance.new("Frame", a2)
        v7[v1] = nil
        v2.Name = v1

        if i3.Y == i3.Y then
            v2.Visible = true
            v2.AnchorPoint = Vector2.new(0.5, 0)
            v2.BorderSizePixel = 0
            v2.BackgroundColor3 = SightLines.getColor()
            v1 = workspace.Camera.CFrame * CFrame.new(0, -i3.Y, -178.5 * i2)
            v2.Position = UDim2.new(0.5, 0, 0.5, (workspace.CurrentCamera:WorldToViewportPoint(v1.p)).Y - v5)
            Offset = v2.Position.Y.Offset

            if not (0 < i2 % 2) then
                v2.Size = UDim2.new(0.01, 0, 0, 1)
                DistanceText = v2:FindFirstChild("DistanceText") or Instance.new("TextLabel", v2)
                DistanceText.Name = "DistanceText"
                DistanceText.Position = UDim2.new(-1, 0, 0, 0)
                DistanceText.Text = tostring(1 * i2)
                DistanceText.TextColor3 = SightLines.getColor()
                DistanceText.BackgroundTransparency = 1
                DistanceText.FontFace = Font.fromName("Jura", Enum.FontWeight.Bold)
                DistanceText.TextSize = v6
                DistanceText.TextStrokeTransparency = 0.8
                DistanceText.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)

                if not ((math.abs(DistanceText.AbsolutePosition.Y - Y)) < v6 / 1.6) then
                    v2.Visible = true
                    Y = DistanceText.AbsolutePosition.Y
                else
                    v2.Visible = false
                end
            else
                v2.Size = UDim2.new(0.005, 0, 0, 1)
            end

            v3 = v2:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", v2)
            v3.Transparency = 0.8
            v3.Color = Color3.fromRGB(255, 255, 255)
        else
            v2.Visible = false
        end
    end

    for k2, j in pairs(v7) do
        j:Destroy()
    end

    updateMilMarkers(a1, a2, v6)
    SightLines.updateStadiaScale(a1, a2, v6)
    debug.profileend()
end

function u20.loadSightLines(a1, a2, a3, a4, a5)
    -- Line: 1684
    -- upvalues: SightLines (val), baseFov (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata, a5: userdata
    local Children_10, Children_7, Children_8, Children_9, CurrentCamera, DistanceLabelBtn, TextLabel, Y,
        ZoomUIElements, _next_4, _next_5, v1, v2, v3, v4, v5
    debug.profilebegin("loadSightLines")

    local v6 = a5.Turret[a5.TurretStr.value]
    local v7 = a5.Gun[a5.GunStr.Value]

    if not v6:GetAttribute("Range") then
        if not shared.zoomed.Value then
            _next_5 = next
            Children_9, Children_10 = a1:GetChildren()

            for k2, v in _next_5, Children_9, Children_10 do
                if not v:IsA("UIListLayout") and v.Name ~= "0" then
                    v:Destroy()
                end
            end
        elseif shared.BToggle then
            _next_5 = next
            Children_9, Children_10 = a1:GetChildren()

            for k3, i in _next_5, Children_9, Children_10 do
                if not i:IsA("UIListLayout") and i.Name ~= "0" then
                    i:Destroy()
                end
            end
        else
            _next_4 = next
            Children_7, Children_8 = a1:GetChildren()

            for k4, j in _next_4, Children_7, Children_8 do
                if j.Name ~= "ZoomUIElements" then
                    j:Destroy()
                end
            end

            ZoomUIElements = a1:FindFirstChild("ZoomUIElements")

            if ZoomUIElements then
                v4 = ZoomUIElements:FindFirstChild("ShellLabel")
                v3 = ZoomUIElements:FindFirstChild("VerticalFrame")
                v1 = ZoomUIElements:FindFirstChild("HorizontalFrame")
            else
                ZoomUIElements = Instance.new("Folder")
                ZoomUIElements.Name = "ZoomUIElements"
                ZoomUIElements.Parent = a1
                v3 = Instance.new("Frame", ZoomUIElements)
                v3.Name = "VerticalFrame"
                v1 = Instance.new("Frame", ZoomUIElements)
                v1.Name = "HorizontalFrame"
                v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
                v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
                TextLabel = Instance.new("TextLabel")
                TextLabel.Font = Enum.Font.Jura
                TextLabel.FontFace.Bold = true
                TextLabel.BackgroundTransparency = 1
                TextLabel.TextColor3 = SightLines.getColor()
                TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextStrokeTransparency = 0.8
                TextLabel.AnchorPoint = Vector2.new(0.5, 1)
                TextLabel.TextScaled = true
                TextLabel.Position = UDim2.new(0.57, 0, 0.485, 0)
                TextLabel.RichText = true
                TextLabel.Size = UDim2.new(0.06, 0, 0.02, 0)
                TextLabel.Text = math.floor(baseFov * 10 / shared.fov + 0.5) / 10 .. "x"
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel.Name = "Zoom"
                TextLabel.Parent = ZoomUIElements
                v2 = TextLabel:Clone()
                v2.Name = "DistanceLabel"
                v2.AnchorPoint = Vector2.new(0.5, 0)
                v2.Position = UDim2.new(0.57, 0, 0.54, 0)
                v2.Parent = ZoomUIElements
                v4 = TextLabel:Clone()
                v4.Name = "ShellLabel"
                v4.Size = UDim2.new(0.2, 0, 0.02, 0)
                v4.AnchorPoint = Vector2.new(0.5, 1)
                v4.TextXAlignment = Enum.TextXAlignment.Right
                v4.Position = UDim2.new(0.36, 0, 0.485, 0)
                v4.Parent = ZoomUIElements
            end

            v4.Text = (v7.Config.Shells[shared.SelectedShell]:GetAttribute("ShellName"))
                .. " <b>" .. shared.SelectedShell .. "</b>"
            ZoomUIElements.DistanceLabel.Text = "Offset: <b>" .. shared.sightVal.Value .. "</b>"

            if shared.isMobile then
                CurrentCamera = workspace.CurrentCamera
                Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 0

                if Y > 0 then
                    v5 = math.round(Y * 0.022 + 8)

                    for k5, n in {
                        ZoomUIElements:FindFirstChild("Zoom"),
                        ZoomUIElements:FindFirstChild("DistanceLabel"),
                        v4,
                    } do
                        if n then
                            n.TextScaled = false
                            n.TextSize = v5
                            n.TextWrapped = false
                        end
                    end
                end
            end

            DistanceLabelBtn = shared.ui.DistanceLabelBtn.DistanceLabelBtn
            DistanceLabelBtn.Visible = 0 < shared.sightVal.Value
            v3.Size = UDim2.new(0.002, 0, 1, 0)
            v3.Position = UDim2.new(0.5, 0, 0.5, 0)
            v3.BorderSizePixel = 0
            v3.BackgroundColor3 = SightLines.getColor()
            v3.AnchorPoint = Vector2.new(0.5, 0.5)

            updateUIStrokeAndGradient(v3, 90)

            v1.Size = UDim2.new(1, 0, 0.002, 0)
            v1.Position = UDim2.new(0.5, 0, 0.5, 0)
            v1.BorderSizePixel = 0
            v1.BackgroundColor3 = SightLines.getColor()
            v1.AnchorPoint = Vector2.new(0.5, 0.5)

            updateUIStrokeAndGradient(v1, 0)
            updateSightLines(a1, ZoomUIElements, 30, 357)
        end
    elseif shared.FCS then
        local Children_5, Children_6, _next_3
        local _next = next
        local Children, Children_2 = a1:GetChildren()

        for k9, i9 in _next, Children, Children_2 do
            if i9.Name ~= "FCS" then
                i9:Destroy()
            end
        end

        if not shared.zoomed.Value then
            _next_3 = next
            Children_5, Children_6 = a1:GetChildren()

            for k10, i10 in _next_3, Children_5, Children_6 do
                if not i10:IsA("UIListLayout") and i10.Name ~= "0" then
                    i10:Destroy()
                end
            end
        elseif shared.BToggle then
            _next_3 = next
            Children_5, Children_6 = a1:GetChildren()

            for k11, i11 in _next_3, Children_5, Children_6 do
                if not i11:IsA("UIListLayout") and i11.Name ~= "0" then
                    i11:Destroy()
                end
            end
        else
            local FCS = a1:FindFirstChild("FCS")

            if not FCS then
                local FCS_2 = game.ReplicatedStorage.VehicleModuleScripts.FCS
                local Attribute = if not shared.DefaultFCSSight then
                    v6:GetAttribute("FCSType") or nil
                else
                    not shared.DefaultFCSSight.Value and v6:GetAttribute("FCSType") or nil
                FCS = (Attribute and FCS_2:FindFirstChild(Attribute) or FCS_2.German1):Clone()
                FCS.Name = "FCS"
                FCS.Parent = a1
            end

            if FCS:FindFirstChild("ShellType") then
                FCS.ShellType.Value.Text = string.upper(shared.SelectedShell)
            end

            if FCS:FindFirstChild("ShellName") then
                FCS.ShellName.Value.Text = string.upper(v7.Config.Shells[shared.SelectedShell]:GetAttribute("ShellName"))
            end

            local Elev = FCS:FindFirstChild("Elev")

            if Elev then
                local BackgroundColor3
                local _next_2 = next
                local Children_3, Children_4 = Elev.Value.Ref:GetChildren()

                for k12, i12 in _next_2, Children_3, Children_4 do
                    BackgroundColor3 = i12.BackgroundColor3
                    i12:SetAttribute("OrigColor", BackgroundColor3)
                end

                Elev.Value.VtLinePos.Size = UDim2.new(Elev.Value.VtLinePos.Size.X.Scale, 0, math.max(-a5.Turret.AlignPartVt.HingeConstraint.LowerAngle, 0) / 180, 0)
                Elev.Value.VtLineNeg.Size = UDim2.new(Elev.Value.VtLineNeg.Size.X.Scale, 0, math.max(a5.Turret.AlignPartVt.HingeConstraint.UpperAngle, 0) / 180, 0)
            end
        end
    elseif not shared.zoomed.Value then
        _next_5 = next
        Children_9, Children_10 = a1:GetChildren()

        for k6, m in _next_5, Children_9, Children_10 do
            if not m:IsA("UIListLayout") and m.Name ~= "0" then
                m:Destroy()
            end
        end
    elseif shared.BToggle then
        _next_5 = next
        Children_9, Children_10 = a1:GetChildren()

        for k7, i5 in _next_5, Children_9, Children_10 do
            if not i5:IsA("UIListLayout") and i5.Name ~= "0" then
                i5:Destroy()
            end
        end
    else
        _next_4 = next
        Children_7, Children_8 = a1:GetChildren()

        for k8, i6 in _next_4, Children_7, Children_8 do
            if i6.Name ~= "ZoomUIElements" then
                i6:Destroy()
            end
        end

        ZoomUIElements = a1:FindFirstChild("ZoomUIElements")

        if ZoomUIElements then
            v4 = ZoomUIElements:FindFirstChild("ShellLabel")
            v3 = ZoomUIElements:FindFirstChild("VerticalFrame")
            v1 = ZoomUIElements:FindFirstChild("HorizontalFrame")
        else
            ZoomUIElements = Instance.new("Folder")
            ZoomUIElements.Name = "ZoomUIElements"
            ZoomUIElements.Parent = a1
            v3 = Instance.new("Frame", ZoomUIElements)
            v3.Name = "VerticalFrame"
            v1 = Instance.new("Frame", ZoomUIElements)
            v1.Name = "HorizontalFrame"
            v3.SizeConstraint = Enum.SizeConstraint.RelativeYY
            v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
            TextLabel = Instance.new("TextLabel")
            TextLabel.Font = Enum.Font.Jura
            TextLabel.FontFace.Bold = true
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextColor3 = SightLines.getColor()
            TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
            TextLabel.TextStrokeTransparency = 0.8
            TextLabel.AnchorPoint = Vector2.new(0.5, 1)
            TextLabel.TextScaled = true
            TextLabel.Position = UDim2.new(0.57, 0, 0.485, 0)
            TextLabel.RichText = true
            TextLabel.Size = UDim2.new(0.06, 0, 0.02, 0)
            TextLabel.Text = math.floor(baseFov * 10 / shared.fov + 0.5) / 10 .. "x"
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.Name = "Zoom"
            TextLabel.Parent = ZoomUIElements
            v2 = TextLabel:Clone()
            v2.Name = "DistanceLabel"
            v2.AnchorPoint = Vector2.new(0.5, 0)
            v2.Position = UDim2.new(0.57, 0, 0.54, 0)
            v2.Parent = ZoomUIElements
            v4 = TextLabel:Clone()
            v4.Name = "ShellLabel"
            v4.Size = UDim2.new(0.2, 0, 0.02, 0)
            v4.AnchorPoint = Vector2.new(0.5, 1)
            v4.TextXAlignment = Enum.TextXAlignment.Right
            v4.Position = UDim2.new(0.36, 0, 0.485, 0)
            v4.Parent = ZoomUIElements
        end

        v4.Text = (v7.Config.Shells[shared.SelectedShell]:GetAttribute("ShellName"))
            .. " <b>" .. shared.SelectedShell .. "</b>"
        ZoomUIElements.DistanceLabel.Text = "Offset: <b>" .. shared.sightVal.Value .. "</b>"

        if shared.isMobile then
            CurrentCamera = workspace.CurrentCamera
            Y = CurrentCamera and CurrentCamera.ViewportSize.Y or 0

            if Y > 0 then
                v5 = math.round(Y * 0.022 + 8)

                for i7, i8 in {
                    ZoomUIElements:FindFirstChild("Zoom"),
                    ZoomUIElements:FindFirstChild("DistanceLabel"),
                    v4,
                } do
                    if i8 then
                        i8.TextScaled = false
                        i8.TextSize = v5
                        i8.TextWrapped = false
                    end
                end
            end
        end

        DistanceLabelBtn = shared.ui.DistanceLabelBtn.DistanceLabelBtn
        DistanceLabelBtn.Visible = 0 < shared.sightVal.Value
        v3.Size = UDim2.new(0.002, 0, 1, 0)
        v3.Position = UDim2.new(0.5, 0, 0.5, 0)
        v3.BorderSizePixel = 0
        v3.BackgroundColor3 = SightLines.getColor()
        v3.AnchorPoint = Vector2.new(0.5, 0.5)

        updateUIStrokeAndGradient(v3, 90)

        v1.Size = UDim2.new(1, 0, 0.002, 0)
        v1.Position = UDim2.new(0.5, 0, 0.5, 0)
        v1.BorderSizePixel = 0
        v1.BackgroundColor3 = SightLines.getColor()
        v1.AnchorPoint = Vector2.new(0.5, 0.5)

        updateUIStrokeAndGradient(v1, 0)
        updateSightLines(a1, ZoomUIElements, 30, 357)
    end

    debug.profileend()
end

function u20.loadDroneSightLines(a1, a2, a3, a4, a5)
    -- Line: 1814
    -- upvalues: LocalPlayer (val), baseFov (val), SightLines (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: userdata, a5: userdata
    debug.profilebegin("loadDroneSightLines")

    if shared.FCS2 then
        local _next = next
        local Children, Children_2 = a1:GetChildren()

        for k4, j in _next, Children, Children_2 do
            if j.Name ~= "FCS2" then
                j:Destroy()
            end
        end

        local FCS2 = a1:FindFirstChild("FCS2")

        if not FCS2 then
            FCS2 = game.ReplicatedStorage.VehicleModuleScripts.FCS:FindFirstChild("Drone"):Clone()
            FCS2.Name = "FCS2"
            FCS2.Parent = a1
        end

        if FCS2:FindFirstChild("ShellType") then
            FCS2.ShellType.Value.Text = string.upper(shared.SelectedShell)
        end

        local Elev = FCS2:FindFirstChild("Elev")

        if Elev then
            local BackgroundColor3
            local _next_2 = next
            local Children_3, Children_4 = Elev.Value.Ref:GetChildren()

            for k5, k6 in _next_2, Children_3, Children_4 do
                BackgroundColor3 = k6.BackgroundColor3
                k6:SetAttribute("OrigColor", BackgroundColor3)
            end

            Elev.Value.VtLinePos.Size = UDim2.new(Elev.Value.VtLinePos.Size.X.Scale, 0, math.max(-a5.Turret.AlignPartVt.HingeConstraint.LowerAngle, 0) / 180, 0)
            Elev.Value.VtLineNeg.Size = UDim2.new(Elev.Value.VtLineNeg.Size.X.Scale, 0, math.max(a5.Turret.AlignPartVt.HingeConstraint.UpperAngle, 0) / 180, 0)
        end
    elseif not shared.FCS2 then
        local _next_4 = next
        local Children_7, Children_8 = a1:GetChildren()

        for k2, v in _next_4, Children_7, Children_8 do
            if not v:IsA("UIListLayout") and v.Name ~= "0" then
                v:Destroy()
            end
        end
    else
        local v1, v2
        local _next_3 = next
        local Children_5, Children_6 = a1:GetChildren()

        for k3, i in _next_3, Children_5, Children_6 do
            if i.Name ~= "ZoomUIElements" then
                i:Destroy()
            end
        end

        LocalPlayer.PlayerGui.ScreenGui.DistanceLabelBtn.Visible = false
        local ZoomUIElements = a1:FindFirstChild("ZoomUIElements")

        if ZoomUIElements then
            ZoomUIElements:FindFirstChild("ShellLabel")

            v2 = ZoomUIElements:FindFirstChild("VerticalFrame")
            v1 = ZoomUIElements:FindFirstChild("HorizontalFrame")
        else
            ZoomUIElements = Instance.new("Folder")
            ZoomUIElements.Name = "ZoomUIElements"
            ZoomUIElements.Parent = a1
            v2 = Instance.new("Frame", ZoomUIElements)
            v2.Name = "VerticalFrame"
            v1 = Instance.new("Frame", ZoomUIElements)
            v1.Name = "HorizontalFrame"
            v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
            v1.SizeConstraint = Enum.SizeConstraint.RelativeYY
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Font = Enum.Font.Jura
            TextLabel.FontFace.Bold = true
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
            TextLabel.TextStrokeTransparency = 0.8
            TextLabel.AnchorPoint = Vector2.new(0.5, 1)
            TextLabel.TextScaled = true
            TextLabel.Position = UDim2.new(0.57, 0, 0.5, 0)
            TextLabel.RichText = true
            TextLabel.Size = UDim2.new(0.06, 0, 0.02, 0)
            TextLabel.Text = math.floor(baseFov * 10 / shared.fov + 0.5) / 10 .. "x"
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.Name = "Zoom"
            TextLabel.Parent = ZoomUIElements
        end

        LocalPlayer.PlayerGui.ScreenGui.DistanceLabelBtn.Visible = false
        v2.Size = UDim2.new(0.002, 0, 1, 0)
        v2.Position = UDim2.new(0.5, 0, 0.5, 0)
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = SightLines.getColor()
        v2.AnchorPoint = Vector2.new(0.5, 0.5)

        updateUIStrokeAndGradient(v2, 90)

        v1.Size = UDim2.new(1, 0, 0.002, 0)
        v1.Position = UDim2.new(0.5, 0, 0.5, 0)
        v1.BorderSizePixel = 0
        v1.BackgroundColor3 = SightLines.getColor()
        v1.AnchorPoint = Vector2.new(0.5, 0.5)

        updateUIStrokeAndGradient(v1, 0)
        updateSightLines(a1, ZoomUIElements, 30, 357)
    end

    debug.profileend()
end

function u20.toggleFCS(a1)
    -- Line: 1908
    -- upvalues: CurrentCamera (val), u20 (val), LocalPlayer (val), u33 (ref), TweenService (val), u107 (ref)
    -- upvalues: u108 (ref), SightLines (val)
    local v1, v2
    debug.profilebegin("toggleFCS")

    local v3 = nil

    if shared.zoomed.Value then
        local v4
        v1 = CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2, 0)
        _, v4 = u20.segmentRay(
            v1.Origin,
            v1.Origin + v1.Direction * 5000,
            {a1, workspace.VehiclesSim, LocalPlayer.Character},
            true
        )
        v3 = v4
    end

    if u33 then
        shared.FCS = not shared.FCS

        if not shared.FCS then
            TweenService:Create(
                shared.barTile(u33, "Sight"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Sight"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.85}
            ):Play()

            if shared.sightVal then
                shared.sightVal.Value = 0
            end
        else
            TweenService:Create(
                shared.barTile(u33, "Sight"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Sight"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()
        end
    end

    if shared.zoomed.Value then
        local _shared = shared
        local Value = shared.FCS and a1.GunnerSightObj.Value
            or a1.Gun[a1.GunStr.Value].Fixed.GunMount
        _shared.rootPart = Value

        if v3 then
            shared.parallaxLookTarget = v3
            shared.parallaxAnchorHullPos = nil
        end

        u20.zoomTransp(a1, if not shared.FCS then 1 else 0, u20._xRayPartsNormal, u20._xRayPartsModules, u20._xRayCrewAttr, u20._xRayPartsNormalT, u20._xRayPartsModulesT)
    end

    local ReloadCircleFrame = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame
    local v5 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
    local v6 = {}
    local v7 = shared.FCS
        and a1.Turret[a1.TurretStr.Value]:GetAttribute("Range")
            and UDim2.new(0.03, 0, 0.03, 0)
        or UDim2.new(0.05, 0, 0.05, 0)
    v6.Size = v7

    TweenService:Create(ReloadCircleFrame, v5, v6):Play()

    v1, v2 = SightLines.load(game.Players.LocalPlayer.PlayerGui.hi.FrameCont, u107, u108, game.Players.LocalPlayer.PlayerGui.hi, a1)
    u107 = v1
    u108 = v2

    debug.profileend()
end

function u20.toggleDroneFCS(a1) -- Line: 1959
    debug.profilebegin("toggleDroneFCS")
    debug.profileend()
end

function u20.toggleThermals(a1, a2) -- Line: 1993; upvalues: u33 (ref), TweenService (val)
    debug.profilebegin("toggleThermals")

    local Attribute = a2 or a1.Turret[a1.TurretStr.Value]:GetAttribute("Thermals")

    if u33 and Attribute and Attribute >= 1 and Attribute <= 3 then
        if not shared.Thermals then
            TweenService:Create(
                shared.barTile(u33, "Thermals"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Thermals"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.85}
            ):Play()
        else
            TweenService:Create(
                shared.barTile(u33, "Thermals"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "Thermals"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()
        end
    end

    debug.profileend()
end

function u20.toggleNightVision(a1, a2) -- Line: 2008; upvalues: u33 (ref), TweenService (val)
    debug.profilebegin("toggleNightVision")

    local Attribute = a2 or a1.Turret[a1.TurretStr.Value]:GetAttribute("NightVision")

    if u33 and Attribute and Attribute >= 1 and Attribute <= 3 then
        if not shared.NightVision then
            TweenService:Create(
                shared.barTile(u33, "NightVision"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "NightVision"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.85}
            ):Play()
        else
            TweenService:Create(
                shared.barTile(u33, "NightVision"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()

            TweenService:Create(
                shared.barTile(u33, "NightVision"),
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 0.5}
            ):Play()
        end
    end

    debug.profileend()
end

local u198 = true
local u199 = {}
u199[1] = (Vector3.new(1, 1, 1))
u199[2] = (Vector3.new(-1, 1, 1))
u199[3] = (Vector3.new(1, 1, -1))
u199[4] = (Vector3.new(-1, 1, -1))
u199[5] = (Vector3.new(1, 0, 0))
u199[6] = (Vector3.new(-1, 0, 0))

local function scoutDbg(...) -- Line: 2040
end

local function scoutingWithoutCursor() -- Line: 2046; upvalues: UserInputService (val)
    local LastInputType = UserInputService:GetLastInputType()

    if LastInputType ~= Enum.UserInputType.Touch and LastInputType.Name:sub(1, 7) ~= "Gamepad" then
        local v1 = true

        if shared.isMobile ~= true then
            v1 = not UserInputService.MouseEnabled
        end

        return v1
    end

    return true
end

local function scoutAimPoint() -- Line: 2054; upvalues: UserInputService (val), CurrentCamera (val), u39 (val)
    local v1
    local LastInputType = UserInputService:GetLastInputType()

    if LastInputType == Enum.UserInputType.Touch then
        v1 = true
    elseif LastInputType.Name:sub(1, 7) ~= "Gamepad" then
        v1 = true

        if shared.isMobile ~= true then
            v1 = not UserInputService.MouseEnabled
        end
    else
        v1 = true
    end

    if v1 then
        local new = Vector2.new
        local v2 = CurrentCamera.ViewportSize.X / 2
        local Y = CurrentCamera.ViewportSize.Y

        return (new(v2, Y / (if not shared.zoomed then 3 else if not shared.zoomed.Value then 3 else 2))), true
    end

    if _G.controllingdrone and _G.ds_p then
        return (Vector2.new(_G.ds_p.X.Offset, _G.ds_p.Y.Offset)), false
    end

    return (UserInputService:GetMouseLocation()) - u39:GetGuiInset(), false
end

local function axisDeadzone(a1) -- Line: 2068; types: a1: number
    local v1 = math.abs(a1)

    if v1 <= 0.35 then
        return 0
    end

    return (math.sign(a1)) * math.min((v1 - 0.35) / 0.65, 1)
end

local function thumbstickDrive(a1, a2) -- Line: 2073; types: a1: number, a2: number
    local v1 = math.max(math.abs(a1), (math.abs(a2)))

    if v1 < 0.0001 then
        return 0, 0
    end

    local v2 = math.sqrt(a1 * a1 + a2 * a2) / v1
    local v3 = a1 * v2
    v1 = math.abs(v3)
    local v4 = if not (v1 <= 0.35) then
        (math.sign(v3)) * math.min((v1 - 0.35) / 0.65, 1)
    else
        0
    local v5 = a2 * v2
    local v6 = math.abs(v5)

    if v6 <= 0.35 then
        return v4, 0
    end

    return v4, (math.sign(v5)) * math.min((v6 - 0.35) / 0.65, 1)
end

function u20.chassisInput()
    -- Line: 2080
    -- upvalues: u198 (ref), u33 (ref), LocalPlayer (val), InputPriority (val), UserInputService (val)
    -- upvalues: returnKeyPress (val)
    debug.profilebegin("chassisInput")

    u198 = true
    u33 = (game.Players.LocalPlayer.PlayerGui:WaitForChild("SSG")):WaitForChild("FrameBox")

    if shared.isMobile then
        task.defer(function()
            -- Line: 2085
            -- upvalues: LocalPlayer (upval), InputPriority (upval), UserInputService (upval)
            local v1 = game.ReplicatedStorage.TouchControlFrame:Clone()
            local touchHostGui = shared.touchHostGui

            if not touchHostGui then
                touchHostGui = nil

                for i, v in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
                    if v.Name == "ScreenGui" and v:FindFirstChild("TouchControlFrame") then
                        touchHostGui = v
                        break
                    end
                end
            elseif not touchHostGui.Parent then
                touchHostGui = nil

                for i2, i3 in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
                    if i3.Name == "ScreenGui" and i3:FindFirstChild("TouchControlFrame") then
                        touchHostGui = i3
                        break
                    end
                end
            end

            local v2 = touchHostGui
                or LocalPlayer.PlayerGui:FindFirstChild("ScreenGui")
                    or LocalPlayer.PlayerGui:WaitForChild("ScreenGui", 5)

            if not v2 then
                v2 = Instance.new("ScreenGui")
                v2.Name = "ScreenGui"
                v2.IgnoreGuiInset = true
                v2.Parent = LocalPlayer.PlayerGui
            end

            shared.touchHostGui = v2
            v1.Parent = v2

            require(game.ReplicatedStorage.PlayerModule.ControlModule.DynamicThumbstick).new().Enable(true, true, v1)

            local v3 = (game:GetService("RunService")).Heartbeat:Connect(function(a1)
                -- Line: 2111
                -- upvalues: InputPriority (upval), UserInputService (upval)
                if not _G.controllingdrone and not InputPriority.active() then
                    local v1, v2
                    local v3 = shared.xTh or 0
                    local v4 = shared.yTh or 0
                    local v5 = math.max(math.abs(v3), (math.abs(v4)))

                    if not (v5 < 0.0001) then
                        local v6 = math.sqrt(v3 * v3 + v4 * v4) / v5
                        local v7 = v3 * v6
                        v5 = math.abs(v7)
                        v1 = if not (v5 <= 0.35) then
                            (math.sign(v7)) * math.min((v5 - 0.35) / 0.65, 1)
                        else
                            0
                        v7 = v4 * v6
                        local v8 = math.abs(v7)
                        v2 = if not (v8 <= 0.35) then
                            (math.sign(v7)) * math.min((v8 - 0.35) / 0.65, 1)
                        else
                            0
                    else
                        v1 = 0
                        v2 = 0
                    end

                    if not UserInputService:IsKeyDown(Enum.KeyCode.W)
                        and not UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        shared.throttle = v2
                    end

                    if not UserInputService:IsKeyDown(Enum.KeyCode.A)
                        and not UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        shared.steer = v1
                    end

                    shared.steerChange.Value = shared.steer
                end
            end)
            table.insert(shared.chassisConns, v3)
        end)
    end

    local _shared = shared
    _shared.lAltPressed = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
    local u27 = false
    local v1 = (game:GetService("RunService")).Heartbeat:Connect(function()
        -- Line: 2130
        -- upvalues: InputPriority (upval), u27 (ref), UserInputService (upval)
        if InputPriority.active() then
            u27 = true

            if shared.throttle == 0 and shared.steer == 0 then
                return
            end

            shared.throttle = 0
            shared.steer = 0
            shared.steerChange.Value = 0

            return
        end

        if u27 then
            u27 = false

            if not _G.controllingdrone then
                local v1 = UserInputService:IsKeyDown(Enum.KeyCode.W)
                local v2 = UserInputService:IsKeyDown(Enum.KeyCode.A)
                local v3 = UserInputService:IsKeyDown(Enum.KeyCode.S)
                local v4 = UserInputService:IsKeyDown(Enum.KeyCode.D)
                local _shared = shared
                _shared.throttle = if not v1 then
                    if not v3 then 0 else if v1 then 0 else -1
                else
                    if v3 then if not v3 then 0 else if v1 then 0 else -1 else 1
                local _shared_2 = shared
                _shared_2.steer = if not v4 then
                    if not v2 then 0 else if v4 then 0 else -1
                else
                    if v2 then if not v2 then 0 else if v4 then 0 else -1 else 1
                shared.steerChange.Value = shared.steer
            end
        end
    end)

    table.insert(shared.chassisConns, v1)

    v1 = UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 2150; upvalues: returnKeyPress (upval)
        if not a2 then
            returnKeyPress(a1, a2)

            shared.steerChange.Value = shared.steer
        end
    end)
    table.insert(shared.chassisConns, v1)

    v1 = UserInputService.InputEnded:Connect(function(a1, a2) -- Line: 2158; upvalues: returnKeyPress (upval)
        if not a2 then
            returnKeyPress(a1, a2)

            shared.steerChange.Value = shared.steer
        end
    end)
    table.insert(shared.chassisConns, v1)
    debug.profileend()
end

function u20.zoomTransp(a1, a2, a3, a4, a5, a6, a7) -- Line: 2168; upvalues: u20 (val)
    debug.profilebegin("zoomTransp")

    if a2 ~= 0 and _G.controllingdrone then
        a2 = 0
    end

    if a2 == 0 then
        if a1.Hull[a1.HullStr.Value]:GetAttribute("TD") then
            local _next = next
            local hullPartsnont = shared.hullPartsnont

            for k11, i7 in _next, hullPartsnont do
                i7.Transparency = i7:GetAttribute("OrigTransp")
            end
        end

        local _next_2 = next
        local turretParts = shared.turretParts

        for k12, i8 in _next_2, turretParts do
            i8.Transparency = i8:GetAttribute("OrigTransp")
        end

        local _next_3 = next
        local gunParts = shared.gunParts

        for k13, i9 in _next_3, gunParts do
            if i9.Name ~= "Breech" and i9:GetAttribute("OrigTransp") then
                i9.Transparency = i9:GetAttribute("OrigTransp")
            end
        end

        local _next_4 = next
        local moduleParts = shared.moduleParts

        for k14, i10 in _next_4, moduleParts do
            i10.Transparency = i10:GetAttribute("OrigTransp")
        end

        local Breech = a1.Gun:FindFirstChild("Breech", true)

        if Breech:GetAttribute("OrigTransp") == 0 then
            Breech.Transparency = Breech:GetAttribute("OrigTransp")
        end
    else
        local Breech_2, _next_5, _next_6, _next_7, _next_8, gunParts_2, hullPartsnont_2, moduleParts_2, turretParts_2

        if not shared.FCS then
            u20.xRayDisable(a3, a6, a4, a7, a5)

            if a1.Hull[a1.HullStr.Value]:GetAttribute("TD") then
                _next_5 = next
                hullPartsnont_2 = shared.hullPartsnont

                for k2, v in _next_5, hullPartsnont_2 do
                    v.Transparency = a2
                end
            end

            _next_6 = next
            turretParts_2 = shared.turretParts

            for k3, i in _next_6, turretParts_2 do
                i.Transparency = a2
            end

            _next_7 = next
            moduleParts_2 = shared.moduleParts

            for k4, j in _next_7, moduleParts_2 do
                j.Transparency = a2
            end

            _next_8 = next
            gunParts_2 = shared.gunParts

            for k5, k6 in _next_8, gunParts_2 do
                if k6.Name ~= "Breech"
                    and k6 ~= shared.scopeBlack
                    and k6 ~= shared.scopeGlass then
                    k6.Transparency = a2
                end
            end

            Breech_2 = a1.Gun:FindFirstChild("Breech", true)

            if Breech_2:GetAttribute("OrigTransp") == 0 then
                Breech_2.Transparency = a2
            end
        elseif shared.crewRole == "gunner" then
            u20.xRayDisable(a3, a6, a4, a7, a5)

            if a1.Hull[a1.HullStr.Value]:GetAttribute("TD") then
                _next_5 = next
                hullPartsnont_2 = shared.hullPartsnont

                for k7, n in _next_5, hullPartsnont_2 do
                    n.Transparency = a2
                end
            end

            _next_6 = next
            turretParts_2 = shared.turretParts

            for k8, m in _next_6, turretParts_2 do
                m.Transparency = a2
            end

            _next_7 = next
            moduleParts_2 = shared.moduleParts

            for k9, i5 in _next_7, moduleParts_2 do
                i5.Transparency = a2
            end

            _next_8 = next
            gunParts_2 = shared.gunParts

            for k10, i6 in _next_8, gunParts_2 do
                if i6.Name ~= "Breech"
                    and i6 ~= shared.scopeBlack
                    and i6 ~= shared.scopeGlass then
                    i6.Transparency = a2
                end
            end

            Breech_2 = a1.Gun:FindFirstChild("Breech", true)

            if Breech_2:GetAttribute("OrigTransp") == 0 then
                Breech_2.Transparency = a2
            end
        end
    end

    debug.profileend()
end

local function hasLineOfSight(a1, a2) -- Line: 2225
    debug.profilebegin("hasLineOfSight")

    local Unit = (a2.Position - a1).Unit
    local Magnitude = (a2.Position - a1).Magnitude
    local v1 = RaycastParams.new()
    v1.ExcludeInstances = {workspace.Vehicles}
    v1.IgnoreWater = true
    local v2 = workspace:Raycast(a1, Unit * Magnitude, v1)
    local Instance_2 = v2 and v2.Instance
    local Position = v2 and v2.Position or a1 + Unit * Magnitude

    if Instance_2 and (Position - a1).Magnitude < Magnitude then
        debug.profileend()
        return false
    end

    debug.profileend()

    return true
end

function u20.scoutTarget()
    -- Line: 2247
    -- upvalues: LocalPlayer (val), u198 (ref), scoutDbg (val), scoutAimPoint (val), CurrentCamera (val)
    -- upvalues: serverBotIsEnemy (val), u199 (val), Moo (val), u33 (ref), TweenService (val), Debris (val)
    debug.profilebegin("scoutTarget")

    local u18 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)

    if u18 and not u18:GetAttribute("Dead") then
        if u198 then
            local Instance_2, PrimaryPart_2, v1
            u198 = false
            local Radio = u18:FindFirstChild("Radio", true)
            local Attribute_2 = Radio and Radio:GetAttribute("Cooldown")

            if not Attribute_2 then
                scoutDbg("no Radio/Cooldown attr -- vehicle cannot scout")

                u198 = true
                debug.profileend()

                return
            end

            local v2 = (Radio:GetAttribute("ScoutRange") or 2500) * 3.57
            local v3 = Attribute_2 / 2
            local v4, v5 = scoutAimPoint()
            local Position = CurrentCamera.CFrame.Position
            local v6 = CurrentCamera.ViewportSize.Y / (if not v5 then 6 else 4)

            scoutDbg(("press: reticle=%s range=%.0f studs, screen window=%.0fpx"):format(if not v5 then "cursor" else "fixed", v2, v6))

            local PrimaryPart = u18:FindFirstChild("HullNode")

            if not PrimaryPart then
                PrimaryPart = u18.PrimaryPart
            end

            local u91 = RaycastParams.new()
            u91.FilterType = Enum.RaycastFilterType.Exclude
            u91.FilterDescendantsInstances = {
                workspace.Vehicles,
                workspace.Drones,
                (workspace:FindFirstChild("Projectiles")),
            }
            u91.IgnoreWater = true

            local function scoutLOS(a1) -- Line: 2283; upvalues: PrimaryPart (val), Position (val), u91 (val)
                local Position_2 = PrimaryPart and PrimaryPart.Position or Position

                if (a1 - Position_2).Magnitude <= 53.55 then
                    return true
                end

                local v1 = a1 - Position
                local Magnitude = v1.Magnitude

                if Magnitude < 0.001 then
                    return true
                end

                local v2 = v1 / Magnitude
                v1 = Position - Position_2
                local v3 = v1:Dot(v2)
                local v4 = v1:Dot(v1) - 2867.6024999999995
                v1 = v3 * v3 - v4
                v4 = 0

                if v1 >= 0 then
                    local v5 = -v3 + math.sqrt(v1)

                    if v5 > 0 then
                        v4 = math.min(v5, Magnitude)
                    end
                end

                return workspace:Raycast(Position + v2 * v4, v2 * (Magnitude - v4), u91)
                    == nil
            end

            local function scoutPart(a1) -- Line: 2309
                if not a1:IsA("Model") then
                    return nil
                end

                return a1:FindFirstChild("HullNode")
                    or a1.PrimaryPart or a1:FindFirstChildWhichIsA("BasePart", true)
            end

            local function isEnemyTank(a1, a2)
                -- Line: 2316
                -- upvalues: u18 (val), serverBotIsEnemy (upval), LocalPlayer (upval)
                if a1 ~= u18 and not a1:GetAttribute("Dead") then
                    if game:GetService("RunService"):IsStudio() or serverBotIsEnemy(a1) then
                        return true
                    end

                    if not a1:GetAttribute("Server") then
                        local Attribute = a2:GetAttribute("Owner") or a1:GetAttribute("Owner")
                        local v1 = Attribute and game.Players:FindFirstChild(Attribute)

                        if v1 and v1.Team ~= LocalPlayer.Team then
                            return true
                        end
                    end

                    return false
                end

                return false
            end

            local v7 = nil
            local v8 = CurrentCamera:ViewportPointToRay(v4.X, v4.Y)
            local v9 = RaycastParams.new()
            v9.FilterType = Enum.RaycastFilterType.Exclude
            v9.FilterDescendantsInstances = {u18, workspace.Drones, workspace:FindFirstChild("Projectiles")}
            v9.IgnoreWater = true

            for i = 1, 4 do
                v1 = workspace:Raycast(v8.Origin, v8.Direction * v2, v9)

                if v1 and v1.Instance then
                    Instance_2 = v1.Instance

                    while Instance_2 do
                        if not Instance_2.Parent or Instance_2.Parent == workspace.Vehicles then
                            break
                        end

                        Instance_2 = Instance_2.Parent
                    end

                    if Instance_2 and Instance_2.Parent == workspace.Vehicles then
                        PrimaryPart_2 = if Instance_2:IsA("Model") then
                            Instance_2:FindFirstChild("HullNode")
                                or Instance_2.PrimaryPart
                                    or Instance_2:FindFirstChildWhichIsA("BasePart", true)
                        else
                            nil

                        if PrimaryPart_2
                            and isEnemyTank(Instance_2, PrimaryPart_2)
                            and (PrimaryPart_2.Position - Position).Magnitude <= v2 then
                            scoutDbg("direct ray: tagged", Instance_2.Name, "via", v1.Instance:GetFullName())

                            v7 = Instance_2
                            break
                        end

                        scoutDbg("direct ray: skipping non-target vehicle", Instance_2.Name)
                        v9:AddToFilter(Instance_2)
                        continue
                    end

                    scoutDbg("direct ray: blocked by world geometry", v1.Instance:GetFullName())
                    break
                end

                scoutDbg("direct ray: no hit within range")
                break
            end

            if not v7 then
                local HullNode, Magnitude, Magnitude_2, Position_3, Position_4, TopPoint, err, success, v10, v11, v12,
                    v13, v14, v15, v16, v17
                v8 = (1 / 0)

                for k2, v in pairs(workspace.Vehicles:GetChildren()) do
                    HullNode = if v:IsA("Model") then
                        v:FindFirstChild("HullNode")
                            or v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true)
                    else
                        nil

                    if HullNode and isEnemyTank(v, HullNode) then
                        Magnitude = (HullNode.Position - Position).Magnitude

                        if not (Magnitude > 0) then
                            if v2 < Magnitude then
                                scoutDbg("candidate", v.Name, ("REJECTED: %.0f studs beyond scout range %.0f"):format(Magnitude, v2))
                            end
                        elseif Magnitude <= v2 then
                            TopPoint = v:FindFirstChild("TopPoint", true)
                            v11 = {HullNode.Position}

                            if TopPoint then
                                table.insert(v11, TopPoint.Position)
                            end

                            success, err, v14 = pcall(v.GetBoundingBox, v)

                            if success then
                                v10 = v14 * 0.4

                                for i2, j in ipairs(u199) do
                                    table.insert(v11, (err:PointToWorldSpace(j * v10)))
                                end
                            end

                            v15 = nil

                            for i3, k3 in ipairs(v11) do
                                v16, v17 = CurrentCamera:WorldToViewportPoint(k3)

                                if v17 then
                                    Magnitude_2 = (Vector2.new(v16.X, v16.Y) - v4).Magnitude

                                    if not v15 or Magnitude_2 < v15 then
                                        v15 = Magnitude_2
                                    end
                                end
                            end

                            if not v15 then
                                scoutDbg("candidate", v.Name, "REJECTED: no sample point on screen")
                            else
                                Position_3 = HullNode.Position
                                Position_4 = PrimaryPart and PrimaryPart.Position or Position
                                v12 = (Position_3 - Position_4).Magnitude <= 53.55 and v6 * 3 or v6

                                if not (v15 < v12) then
                                    if v12 <= v15 then
                                        scoutDbg("candidate", v.Name, ("REJECTED: screen dist %.0fpx > window %.0fpx"):format(v15, v12))
                                    end
                                elseif v15 < v8 then
                                    v13 = false

                                    for i4, n in ipairs(v11) do
                                        if scoutLOS(n) then
                                            scoutDbg("candidate", v.Name, "LoS pass on point", i4, "of", #v11)

                                            v13 = true
                                            break
                                        end
                                    end

                                    if not v13 then
                                        scoutDbg("candidate", v.Name, "REJECTED: all", #v11, "LoS points blocked")
                                    else
                                        v8 = v15
                                        v7 = v
                                    end
                                elseif v12 <= v15 then
                                    scoutDbg("candidate", v.Name, ("REJECTED: screen dist %.0fpx > window %.0fpx"):format(v15, v12))
                                end
                            end
                        elseif v2 < Magnitude then
                            scoutDbg("candidate", v.Name, ("REJECTED: %.0f studs beyond scout range %.0f"):format(Magnitude, v2))
                        end
                    end
                end
            end

            if v7 then
                game.ReplicatedStorage.Scout:FireServer((Moo.encryptString(v7.Name, "ICBM")))
            end

            v8 = scoutDbg
            v8(v7 and "RESULT: scouted " .. v7.Name or "RESULT: no target -- failed-scout cooldown")

            local u758 = u33

            if u758 then
                u758 = shared.barTile(u33, "Scout")
            end

            local v18 = u758 and u758:FindFirstChild("LoadingBar")

            if v18 then
                v18.Size = UDim2.new(1, 0, 0, 0)
                v18.BackgroundTransparency = 0.7
                v18.BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value
                v8 = TweenService
                local v19 = TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0)
                local v20 = {}
                v1 = v7 and Color3.fromRGB(179, 255, 0) or Color3.fromRGB(255, 0, 0)
                v20.BackgroundColor3 = v1

                v8:Create(u758, v19, v20):Play()

                TweenService:Create(
                    u758,
                    TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {BackgroundTransparency = 0.5}
                ):Play()

                task.delay(
                    0.5,
                    function() -- Line: 2445; upvalues: TweenService (upval), u758 (val)
                        TweenService:Create(
                            u758,
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                        ):Play()

                        TweenService:Create(
                            u758,
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundTransparency = 0.85}
                        ):Play()
                    end
                )
            end

            local ScoutSuccess = v7 and game.ReplicatedStorage.ScoutSuccess
                or game.ReplicatedStorage.ScoutFail
            v6 = ScoutSuccess:Clone()
            v6.Parent = workspace.Projectiles

            v6:Play()

            v6.SoundGroup = game.SoundService.Unaffected
            Debris:AddItem(v6, ScoutSuccess.TimeLength / ScoutSuccess.PlaybackSpeed)

            local v21 = v7 and v3 / (workspace:GetAttribute("scoutmult") or 1)
                or (math.min(v3 * 4, 30)) / (workspace:GetAttribute("scoutmult") or 1)

            if v18 then
                TweenService:Create(
                    v18,
                    TweenInfo.new(v21, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                    {Size = UDim2.new(1, 0, 1, 0)}
                ):Play()
            end

            task.delay(
                v21,
                function() -- Line: 2460; upvalues: u33 (upval), TweenService (upval), u198 (upval)
                    if u33
                        and shared.barTile(u33, "Scout")
                        and (shared.barTile(u33, "Scout")):FindFirstChild("LoadingBar") then
                        TweenService:Create(
                            (shared.barTile(u33, "Scout")).LoadingBar,
                            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundTransparency = 1}
                        ):Play()

                        TweenService:Create(
                            (shared.barTile(u33, "Scout")).LoadingBar,
                            TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {BackgroundColor3 = Color3.fromRGB(179, 255, 0)}
                        ):Play()
                    end

                    task.delay(
                        0.2,
                        function() -- Line: 2465; upvalues: u198 (upval)
                            u198 = true
                        end
                    )
                end
            )
        end

        debug.profileend()

        return
    end

    debug.profileend()
end

game.ReplicatedStorage.Scout.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 2474
    -- upvalues: LocalPlayer (val), Debris (val), ToastNotifications (val), CollectionService (val)
    -- types: a1: userdata, a2: userdata, a3: string
    if a1:IsDescendantOf(workspace.Vehicles) then
        if a3 then
            if a2 == LocalPlayer then
                ToastNotifications.CreateToast(math.floor((tick()) * 1000), "<font color=\"rgb(100, 255, 0)\">Scouted " .. (a1.Name:sub(8, #a1.Name)) .. "!</font>", "Nice work!", "rbxassetid://15549670726", Color3.fromRGB(255, 255, 255), 5)
            else
                local ScoutAlert = game.ReplicatedStorage.ScoutAlert
                local v1 = ScoutAlert:Clone()
                v1.SoundGroup = game.SoundService.Unaffected
                v1.Parent = workspace

                v1:Play()
                Debris:AddItem(v1, ScoutAlert.TimeLength / ScoutAlert.PlaybackSpeed)
            end

            local v2 = a1:FindFirstChild("yom", true).WorldPosition + Vector3.new(0, 5, 0)
            local u71 = Instance.new("Attachment", workspace.Terrain)
            local v3 = math.rad((math.random(-179, 180)))

            table.insert(shared.scoutedTanks, a1)

            task.delay(
                30,
                function() -- Line: 2492; upvalues: a1 (val)
                    table.remove(shared.scoutedTanks, table.find(shared.scoutedTanks, a1))
                end
            )

            u71.Position = v2
                + (math.random(0, 20))
                    * Vector3.new(math.sin(v3), 0, (math.cos(v3)))
            v3 = Instance.new("ObjectValue", u71)
            v3.Name = "ObjV"
            v3.Value = a1

            CollectionService:AddTag(u71, "ScoutMarkers")

            v3 = game.ReplicatedStorage.Chevron:Clone()
            local ImageLabel = v3.ImageLabel
            v3.Name = "yoohonkV"

            ImageLabel:SetAttribute("OrigColor", v3.ImageLabel.ImageColor3)

            local Attribute = shared.Thermals and Color3.fromRGB(255, 255, 255)
                or ImageLabel:GetAttribute("OrigColor")
            ImageLabel.ImageColor3 = Attribute
            v3.Name = "ChevronScout"
            v3.Parent = u71

            Debris:AddItem(u71, 30)

            task.spawn(function() -- Line: 2507; upvalues: u71 (val), a1 (val), ImageLabel (val)
                local Attribute, v1, v2

                for i = 1, 10 do
                    task.wait(3)

                    if u71 then
                        if not a1:IsDescendantOf(workspace) then
                            u71:Destroy()
                            return
                        end

                        v1 = a1:FindFirstChild("yom", true).WorldPosition + Vector3.new(0, 5, 0)
                        v2 = math.rad((math.random(-179, 180)))
                        u71.Position = v1
                            + (math.random(0, i * 20))
                                * Vector3.new(math.sin(v2), 0, (math.cos(v2)))
                        Attribute = shared.Thermals
                            and shared.zoomed.Value and Color3.fromRGB(255, 255, 255)
                            or ImageLabel:GetAttribute("OrigColor")
                        ImageLabel.ImageColor3 = Attribute
                    end
                end
            end)

            return
        end

        ToastNotifications.CreateToast(math.floor((tick()) * 1000), "<font color=\"rgb(255, 50, 50)\">" .. (a1.Name:sub(8, #a1.Name)) .. " Already spotted!</font>", "Try again soon!", "rbxassetid://15549670726", Color3.fromRGB(255, 255, 255), 5)
    end
end)

local u223 = nil

function u20.zoomedDo(a1, a2, a3)
    -- Line: 2531
    -- upvalues: CurrentCamera (val), u20 (val), LocalPlayer (val), TweenService (val), u223 (ref), baseFov (val)
    -- upvalues: UserInputService (val)
    local Position_4, Value_3, _shared_11, _shared_7, _shared_9, v1, v2
    debug.profilebegin("zoomedDo")

    local BToggle = shared.BToggle
    local BToggle_2 = true

    if shared.zoomed.Value ~= true then
        BToggle_2 = shared.BToggle
    end

    local v3 = BToggle_2 and not BToggle and CurrentCamera.ViewportSize.Y / 3
        or CurrentCamera.ViewportSize.Y / 2
    local v4 = CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, v3, 0)
    v3 = u20.aimStartAtTurret(a1, v4.Origin, v4.Direction)
    local segmentRay = u20.segmentRay
    local v5 = v4.Origin + v4.Direction * 5000
    local v6 = {a1, workspace.VehiclesSim, LocalPlayer.Character}
    _, v2 = segmentRay(v3, v5, v6, true)

    if shared.zoomed.Value == true then
        shared.BToggle = false
        u20.toggleBinoFX()

        TweenService:Create(
            a2,
            TweenInfo.new(0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {ImageTransparency = 1}
        ):Play()

        shared.storeZoom = shared.zoom
        shared.zoomed.Value = true

        if workspace:FindFirstChild("Interactive") then
            for k2, v in pairs(workspace.Interactive:GetChildren()) do
                if v:IsA("Highlight") and v.Adornee == a1 then
                    v.Enabled = false
                end
            end
        end

        shared.rootPart.CFrame:ToOrientation()

        shared.zoom = 0
        _shared_7 = shared
        Value_3 = shared.FCS and a1.GunnerSightObj.Value
            or a1.Gun[a1.GunStr.Value].Fixed.GunMount
        _shared_7.rootPart = Value_3
        u223 = nil

        if shared.planeLockClamping and shared.GunMount and not shared.FCS2 and v2 then
            Position_4 = shared.rootPart.Position
            v6 = Vector3.new(v2.X - Position_4.X, 0, v2.Z - Position_4.Z)

            if 0.001 < v6.Magnitude then
                v1 = math.asin((math.clamp(shared.GunMount.CFrame.LookVector.Y, -1, 1)))
                u223 = not BToggle and {yAngle = shared.yAngle, barrelPitch = math.deg(v1)}
                    or nil
                v2 = Position_4
                    + (v6.Unit * math.cos(v1)
                        + Vector3.new(0, 1, 0) * math.sin(v1))
                        * 500
            end
        end

        shared.parallaxLookTarget = v2
        shared.parallaxAnchorHullPos = nil
        shared.parallaxLockExpire = nil
        v3 = a1.Turret[a1.TurretStr.Value]:GetAttribute("SightZoom")

        if not shared.isMobile then
            _shared_11 = shared
            _shared_11.fov = math.clamp(shared.storeFoV, baseFov / v3.Y, baseFov / v3.X)
        else
            _shared_9 = shared
            _shared_9.fov = math.clamp(shared.storeFoV, baseFov / math.max(16, v3.Y), baseFov - 0.5)
        end

        UserInputService.MouseDeltaSensitivity = (shared.fov + 44) / 300 * shared.FirstPersonSens
    elseif not shared.BToggle then
        if workspace:FindFirstChild("Interactive") then
            for k3, i in pairs(workspace.Interactive:GetChildren()) do
                if i:IsA("Highlight") and i.Adornee == a1 then
                    i.Enabled = true
                end
            end
        end

        shared.storeFoV = shared.fov
        shared.rootPart = a3
        shared.zoomed.Value = false
        v4 = false

        if u223 and shared.planeLockActive then
            local v7

            if v2 then
                local Value = true

                if workspace:GetAttribute("modifier") ~= "LARP" then
                    Value = workspace:FindFirstChild("modifiers")
                        and workspace.modifiers:FindFirstChild("LARP")
                            and workspace.modifiers.LARP.Value
                        or false
                end

                v5 = math.clamp(not Value and shared.storeZoom or 0, 0, 4) / 4
                local v8 = math.clamp(4 - v6, 0, 4) / 4
                v6 = a1:FindFirstChild("HullNode")
                local Position = v6 and v6:GetRenderCFrame().Position or nil
                local Position_2 = a3 and a3:GetRenderCFrame().Position or nil
                local X = nil
                local Z = nil

                if not Position then
                    if Position_2 then
                        X = Position_2.X
                        Z = Position_2.Z
                    elseif Position then
                        X = Position.X
                        Z = Position.Z
                    end
                elseif Position_2 then
                    X = Position.X * v5 + Position_2.X * v8
                    Z = Position.Z * v5 + Position_2.Z * v8
                elseif Position_2 then
                    X = Position_2.X
                    Z = Position_2.Z
                elseif Position then
                    X = Position.X
                    Z = Position.Z
                end

                if X then
                    local v9 = v2.X - X
                    local v10 = v2.Z - Z

                    if 1e-06 < v9 * v9 + v10 * v10 then
                        v7 = math.deg((math.atan2(-v9, -v10)))
                        shared.xAngle = shared.xAngle + ((v7 - shared.xAngle + 180) % 360 - 180)
                    end
                end
            end

            v5 = 0

            if shared.GunMount then
                v5 = (math.deg((math.asin((math.clamp(shared.GunMount.CFrame.LookVector.Y, -1, 1))))))
                    - u223.barrelPitch
            end

            local _shared_2 = shared
            v7 = u223.yAngle + v5
            _shared_2.yAngle = if not shared.isPlane then
                math.clamp(v7, -80, 80)
            else
                (v7 + 180) % 360 - 180
            shared.snapCameraAngles = true
            shared.parallaxLookTarget = nil
            shared.parallaxAnchorHullPos = nil
            shared.parallaxLockExpire = nil
            shared.parallaxLockLastSet = nil
            shared.parallaxLockAccMouse = nil
            shared.parallaxLockFromRenderedCam = nil
            v4 = true
        end

        u223 = nil

        if not v4 then
            shared.parallaxLookTarget = v2
            local HullNode = a1:FindFirstChild("HullNode")
            local _shared_3 = shared
            _shared_3.parallaxAnchorHullPos = HullNode and HullNode:GetRenderCFrame().Position or nil
            shared.parallaxLockExpire = tick() + 0.25
            shared.parallaxLockLastSet = nil
            shared.parallaxLockAccMouse = nil
            shared.parallaxLockFromRenderedCam = nil
        end

        local Value_2 = true

        if workspace:GetAttribute("modifier") ~= "LARP" then
            Value_2 = workspace:FindFirstChild("modifiers")
                and workspace.modifiers:FindFirstChild("LARP")
                    and workspace.modifiers.LARP.Value
                or false
        end

        local _shared_4 = shared
        _shared_4.zoom = if not Value_2 then shared.storeZoom else 0
        shared.fov = baseFov
        UserInputService.MouseDeltaSensitivity = 1 * shared.ThirdPersonSens
    else
        shared.BToggle = false
        u20.toggleBinoFX()

        TweenService:Create(
            a2,
            TweenInfo.new(0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
            {ImageTransparency = 1}
        ):Play()

        shared.storeZoom = shared.zoom
        shared.zoomed.Value = true

        if workspace:FindFirstChild("Interactive") then
            for k4, j in pairs(workspace.Interactive:GetChildren()) do
                if j:IsA("Highlight") and j.Adornee == a1 then
                    j.Enabled = false
                end
            end
        end

        shared.rootPart.CFrame:ToOrientation()

        shared.zoom = 0
        _shared_7 = shared
        Value_3 = shared.FCS and a1.GunnerSightObj.Value
            or a1.Gun[a1.GunStr.Value].Fixed.GunMount
        _shared_7.rootPart = Value_3
        u223 = nil

        if shared.planeLockClamping and shared.GunMount and not shared.FCS2 and v2 then
            Position_4 = shared.rootPart.Position
            v6 = Vector3.new(v2.X - Position_4.X, 0, v2.Z - Position_4.Z)

            if 0.001 < v6.Magnitude then
                v1 = math.asin((math.clamp(shared.GunMount.CFrame.LookVector.Y, -1, 1)))
                u223 = not BToggle and {yAngle = shared.yAngle, barrelPitch = math.deg(v1)}
                    or nil
                v2 = Position_4
                    + (v6.Unit * math.cos(v1)
                        + Vector3.new(0, 1, 0) * math.sin(v1))
                        * 500
            end
        end

        shared.parallaxLookTarget = v2
        shared.parallaxAnchorHullPos = nil
        shared.parallaxLockExpire = nil
        v3 = a1.Turret[a1.TurretStr.Value]:GetAttribute("SightZoom")

        if not shared.isMobile then
            _shared_11 = shared
            _shared_11.fov = math.clamp(shared.storeFoV, baseFov / v3.Y, baseFov / v3.X)
        else
            _shared_9 = shared
            _shared_9.fov = math.clamp(shared.storeFoV, baseFov / math.max(16, v3.Y), baseFov - 0.5)
        end

        UserInputService.MouseDeltaSensitivity = (shared.fov + 44) / 300 * shared.FirstPersonSens
    end

    TweenService:Create(
        shared.zoomFollow,
        TweenInfo.new(0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Value = shared.zoom}
    ):Play()

    TweenService:Create(
        shared.fovFollow,
        TweenInfo.new(0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Value = shared.fov}
    ):Play()

    debug.profileend()

    return shared.storeZoom, shared.storeFoV, shared.zoom, shared.fov
end

local u225 = 0
local u226 = 0
local u227 = {}
u227[Enum.KeyCode.Thumbstick1] = (Vector3.new(0, 0, 0))
u227[Enum.KeyCode.Thumbstick2] = (Vector3.new(0, 0, 0))
local Gamepad1 = Enum.UserInputType.Gamepad1

local function resolveActiveGamepad() -- Line: 2708; upvalues: UserInputService (val), Gamepad1 (ref)
    local Thumbstick1

    if UserInputService:GetGamepadConnected(Gamepad1)
        and UserInputService:GamepadSupports(Gamepad1, Enum.KeyCode.Thumbstick1) then
        return
    end

    for i, v in ipairs(UserInputService:GetConnectedGamepads()) do
        Thumbstick1 = Enum.KeyCode.Thumbstick1

        if UserInputService:GamepadSupports(v, Thumbstick1) then
            Gamepad1 = v
            return
        end
    end
end

local function seedThumbsticks()
    -- Line: 2721
    -- upvalues: resolveActiveGamepad (val), UserInputService (val), Gamepad1 (ref), u227 (val)
    resolveActiveGamepad()

    for k2, v in pairs(UserInputService:GetGamepadState(Gamepad1)) do
        if u227[v.KeyCode] then
            u227[v.KeyCode] = v.Position
        end
    end
end

seedThumbsticks()
UserInputService.GamepadConnected:Connect(seedThumbsticks)

UserInputService.GamepadDisconnected:Connect(function(a1)
    -- Line: 2734
    -- upvalues: Gamepad1 (ref), u227 (val), resolveActiveGamepad (val)
    if a1 == Gamepad1 then
        u227[Enum.KeyCode.Thumbstick1] = (Vector3.new(0, 0, 0))
        u227[Enum.KeyCode.Thumbstick2] = (Vector3.new(0, 0, 0))

        resolveActiveGamepad()
    end
end)

UserInputService.InputChanged:Connect(function(a1) -- Line: 2742; upvalues: u227 (val), Gamepad1 (ref)
    if a1.UserInputType.Name:sub(1, 7) == "Gamepad" and u227[a1.KeyCode] then
        Gamepad1 = a1.UserInputType
        u227[a1.KeyCode] = a1.Position
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 2750; upvalues: Gamepad1 (ref), u227 (val)
    if a1.UserInputType == Gamepad1 and u227[a1.KeyCode] then
        u227[a1.KeyCode] = (Vector3.new(0, 0, 0))
    end
end)

local function rThumbstick() -- Line: 2756; upvalues: u227 (val)
    return u227[Enum.KeyCode.Thumbstick2]
end

local function lThumbstick() -- Line: 2760; upvalues: u227 (val)
    return u227[Enum.KeyCode.Thumbstick1]
end

local function pollSticks() -- Line: 2764; upvalues: u227 (val), UserInputService (val), Gamepad1 (ref)
    local Position = u227[Enum.KeyCode.Thumbstick1]
    local Position_2 = u227[Enum.KeyCode.Thumbstick2]

    if UserInputService:GetGamepadConnected(Gamepad1) then
        for i, j in UserInputService:GetGamepadState(Gamepad1) do
            if j.KeyCode == Enum.KeyCode.Thumbstick1 then
                Position = j.Position
            elseif j.KeyCode == Enum.KeyCode.Thumbstick2 then
                Position_2 = j.Position
            end
        end
    end

    return Position, Position_2
end

local u260 = 0.5
local u261 = 0
u20.pinchDebug = false

function u20.turretInput(a1, a2, a3, a4, a5)
    -- Line: 2784
    -- upvalues: u76 (val), TweenService (val), UserInputService (val), LocalPlayer (val), baseFov (val), u20 (val)
    -- upvalues: u226 (ref), u225 (ref), u107 (ref), u108 (ref), SightLines (val), Gamepad1 (ref), pollSticks (val)
    -- upvalues: InputPriority (val), u260 (ref), u261 (ref), u91 (ref), u92 (ref), u93 (ref), u94 (ref), u95 (ref)
    -- upvalues: u96 (ref), u97 (ref), u98 (ref), Mouse (val)
    local v1, v2, v3
    debug.profilebegin("turretInput")

    local Attribute = a1.Turret[a1.TurretStr.Value]:GetAttribute("SightZoom")
    local u59 = u76
    local v4 = {"Hull", "Turret"}
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        v3 = a1:FindFirstChild(j)
        v2 = v3 and v3:FindFirstChild("Bounding Box", true)

        if v2 and v2:IsA("BasePart") then
            u59 = math.max(u59, v2.Size.Magnitude * 1.25)
        end
    end

    local u33 = math.max(4, u59 / 9)
    local Value_2 = true

    if workspace:GetAttribute("modifier") ~= "LARP" then
        Value_2 = workspace:FindFirstChild("modifiers")
            and workspace.modifiers:FindFirstChild("LARP")
                and workspace.modifiers.LARP.Value
            or false
    end

    v6 = if not Value_2 then u59 else 0

    if shared.zoomed.Value then
        shared.storeZoom = v6
    elseif not shared.BToggle then
        shared.zoom = v6
        TweenService:Create(
            shared.zoomFollow,
            TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Value = shared.zoom}
        ):Play()
    else
        shared.storeZoom = v6
    end

    if UserInputService.GyroscopeEnabled then
        local PlayerGui = LocalPlayer.PlayerGui
        local u91_2 = nil
        v1 = UserInputService.DeviceRotationChanged:Connect(function(a1, a2)
            -- Line: 2818
            -- upvalues: u91_2 (ref), baseFov (upval)
            debug.profilebegin("DeviceRotationChanged")

            if not u91_2 then
                u91_2 = a2
            end

            local v1, v2, v3 = (a2 * u91_2:Inverse()):ToEulerAnglesXYZ()
            local v4 = workspace.CurrentCamera.FieldOfView / baseFov
            local aimGyroSens = 1

            if shared.zoomed.Value then
                aimGyroSens = shared.aimGyroSens
            end

            local v5 = Vector3.new(-v2, v1, v3) * v4
            local _shared = shared
            _shared.xAngle = _shared.xAngle
                + (math.deg(v5.X)) * shared.xGyroSens * aimGyroSens
            local _shared_2 = shared
            _shared_2.yAngle = _shared_2.yAngle
                + (math.deg(v5.Y)) * shared.yGyroSens * aimGyroSens
            u91_2 = a2

            debug.profileend()
        end)

        table.insert(shared.turretConns, v1)
    end

    if shared.isMobile then
        local function isInDynamicThumbstickArea(a1) -- Line: 2842; upvalues: LocalPlayer (upval); types: a1: vector
            local PlayerGui
            debug.profilebegin("isInDynamicThumbstickArea")

            local touchHostGui = shared.touchHostGui

            if not touchHostGui then
                touchHostGui = nil
                PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

                if PlayerGui then
                    for i, v in ipairs(PlayerGui:GetChildren()) do
                        if v.Name == "ScreenGui" and v:FindFirstChild("TouchControlFrame") then
                            touchHostGui = v
                            break
                        end
                    end
                end
            elseif not touchHostGui.Parent then
                touchHostGui = nil
                PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

                if PlayerGui then
                    for i2, i3 in ipairs(PlayerGui:GetChildren()) do
                        if i3.Name == "ScreenGui" and i3:FindFirstChild("TouchControlFrame") then
                            touchHostGui = i3
                            break
                        end
                    end
                end
            end

            local v1 = nil

            if touchHostGui then
                local DynamicThumbstickFrame

                for i4, j in ipairs(touchHostGui:GetChildren()) do
                    if j.Name == "TouchControlFrame" then
                        DynamicThumbstickFrame = j:FindFirstChild("DynamicThumbstickFrame")

                        if DynamicThumbstickFrame then
                            v1 = DynamicThumbstickFrame
                            break
                        end
                    end
                end
            end

            if not v1 or not touchHostGui.Enabled then
                debug.profileend()
                return false
            end

            local AbsolutePosition = v1.AbsolutePosition
            local v2 = AbsolutePosition + v1.AbsoluteSize

            debug.profileend()

            local v3 = false

            if AbsolutePosition.X <= a1.X then
                v3 = false

                if AbsolutePosition.Y <= a1.Y then
                    v3 = false

                    if a1.X <= v2.X then
                        v3 = a1.Y <= v2.Y
                    end
                end
            end

            return v3
        end

        shared.isInDynamicThumbstickArea = isInDynamicThumbstickArea
        local u108_2 = 0
        local u109 = {}
        u109.Move = Vector2.new()
        u109.Pinch = u59 * a3.AbsoluteSize.Y / 100
        u109.PinchFov = baseFov * a3.AbsoluteSize.Y / 100
        v2 = baseFov / 16

        if Attribute then
            v2 = baseFov / math.max(16, Attribute.Y)
        end

        local u154 = math.clamp(v2, 1, baseFov - 1)
        local u155 = nil

        local function incPanInputCount() -- Line: 2910; upvalues: u108_2 (ref)
            u108_2 = math.max(0, u108_2 + 1)
        end

        local function decPanInputCount() -- Line: 2914; upvalues: u108_2 (ref)
            u108_2 = math.max(0, u108_2 - 1)
        end

        local GuiCreator = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
        local _shared_2 = shared
        local mobileWire = shared.mobileWire or {}
        _shared_2.mobileWire = mobileWire
        local Turret = a1:FindFirstChild("Turret") and a1.Turret:FindFirstChildWhichIsA("Model")
        local u196 = false

        if Turret ~= nil then
            u196 = Turret:GetAttribute("noturret") == true
        end

        if not u196 then
            require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout).markSupported(a1, "zoom")
        end

        local mobileWire_2 = shared.mobileWire

        function mobileWire_2.zoom(a1_2)
            -- Line: 2927
            -- upvalues: u20 (upval), a1 (val), a4 (val), a5 (val), u109 (val), a3 (val), u226 (upval), u225 (upval)
            local v1 = a1_2.MouseButton1Down:Connect(function()
                -- Line: 2928
                -- upvalues: u20 (upval), a1 (upval), a4 (upval), a5 (upval), u109 (upval), a3 (upval), u226 (upval)
                -- upvalues: u225 (upval)
                local v1, v2, v3, v4, v5

                if _G.controllingdrone then
                    shared.zoomed.Value = false
                    u20.zoomTransp(a1, 0)

                    return
                end

                if not shared.sightReady and not shared.zoomed.Value then
                    return
                end

                shared.zoomed.Value = not shared.zoomed.Value
                _, _, _, v1 = u20.zoomedDo(a1, a4, a5)

                if not shared.zoomed.Value then
                    v2 = u109
                    v3 = u109
                    v4 = 16 * a3.AbsoluteSize.Y / 100
                    v5 = v1 * a3.AbsoluteSize.Y / 100
                    v2.Pinch = v4
                    v3.PinchFov = v5
                    u225 = 5
                else
                    v2 = u109
                    v3 = u109
                    v4 = -10 * a3.AbsoluteSize.Y / 100
                    v5 = v1 * a3.AbsoluteSize.Y / 100
                    v2.Pinch = v4
                    v3.PinchFov = v5
                    u226 = 5
                end

                if shared.zoomed.Value ~= false and not shared.BToggle then
                    u20.zoomTransp(a1, 1)
                    return
                end

                u20.zoomTransp(a1, 0)
            end)

            if shared.turretConns then
                table.insert(shared.turretConns, v1)
            end
        end

        task.spawn(function()
            -- Line: 2957
            -- upvalues: u196 (val), LocalPlayer (upval), GuiCreator (val), u20 (upval), a1 (val), a4 (val), a5 (val)
            -- upvalues: u109 (val), a3 (val), u226 (upval), u225 (upval)
            local v1, v2

            if u196 then
                return
            end

            local MobileLayout = require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout)
            MobileLayout.ensureContainer(LocalPlayer)

            local zoom = MobileLayout.instancesFor("zoom")

            if zoom == nil then
                zoom = {false}
            end

            debug.profilebegin("createAimButton")

            local v3 = nil
            local v4 = nil

            for i, j in zoom, v3, v4 do
                v1 = GuiCreator.createAimButton(LocalPlayer)

                if j then
                    MobileLayout.applyGeometry(v1, j, i)
                end

                v2 = v1.MouseButton1Down:Connect(function()
                    -- Line: 2970
                    -- upvalues: u20 (upval), a1 (upval), a4 (upval), a5 (upval), u109 (upval), a3 (upval), u226 (upval)
                    -- upvalues: u225 (upval)
                    local v1, v2, v3, v4, v5

                    if _G.controllingdrone then
                        shared.zoomed.Value = false
                        u20.zoomTransp(a1, 0)

                        return
                    end

                    if not shared.sightReady and not shared.zoomed.Value then
                        return
                    end

                    shared.zoomed.Value = not shared.zoomed.Value
                    _, _, _, v1 = u20.zoomedDo(a1, a4, a5)

                    if not shared.zoomed.Value then
                        v2 = u109
                        v3 = u109
                        v4 = 16 * a3.AbsoluteSize.Y / 100
                        v5 = v1 * a3.AbsoluteSize.Y / 100
                        v2.Pinch = v4
                        v3.PinchFov = v5
                        u225 = 5
                    else
                        v2 = u109
                        v3 = u109
                        v4 = -10 * a3.AbsoluteSize.Y / 100
                        v5 = v1 * a3.AbsoluteSize.Y / 100
                        v2.Pinch = v4
                        v3.PinchFov = v5
                        u226 = 5
                    end

                    if shared.zoomed.Value ~= false and not shared.BToggle then
                        u20.zoomTransp(a1, 1)
                        return
                    end

                    u20.zoomTransp(a1, 0)
                end)
                table.insert(shared.turretConns, v2)
            end

            debug.profileend()
        end)

        local u262 = {}
        local u263 = nil
        local u264 = nil

        local function touchBegan(a1, a2)
            -- Line: 3008
            -- upvalues: u263 (ref), isInDynamicThumbstickArea (val), u108_2 (ref), u262 (ref)
            -- types: a1: userdata, a2: boolean
            debug.profilebegin("touchBegan")

            if a1.UserInputType == Enum.UserInputType.Touch
                and a1.UserInputState == Enum.UserInputState.Begin then
                if u263 then
                    if u263.UserInputState == Enum.UserInputState.End
                        or u263.UserInputState == Enum.UserInputState.Cancel then
                        u263 = nil
                    end
                end

                if u263 == nil and isInDynamicThumbstickArea(a1.Position) and not a2 then
                    u263 = a1
                    debug.profileend()

                    return
                end

                if not a2 then
                    u108_2 = math.max(0, u108_2 + 1)
                end

                u262[a1] = a2
            end

            debug.profileend()
        end

        local function touchEnded(a1, a2)
            -- Line: 3035
            -- upvalues: u263 (ref), u262 (ref), u264 (ref), u108_2 (ref)
            -- types: a1: userdata, a2: boolean
            debug.profilebegin("touchEnded")

            if a1.UserInputType == Enum.UserInputType.Touch
                and a1.UserInputState == Enum.UserInputState.End then
                if a1 == u263 then
                    u263 = nil
                end

                if u262[a1] == false then
                    u264 = nil
                    u108_2 = math.max(0, u108_2 - 1)
                end

                u262[a1] = nil
            end

            debug.profileend()
        end

        local function touchChanged(a1_2, a2_2)
            -- Line: 3054
            -- upvalues: u263 (ref), u262 (ref), UserInputService (upval), a2 (val), u109 (val), a1 (val)
            -- upvalues: TweenService (upval), u264 (ref), a3 (val), baseFov (upval), u59 (ref), u226 (upval)
            -- upvalues: u225 (upval), u20 (upval), a4 (val), a5 (val), u107 (upval), u108 (upval), SightLines (upval)
            -- upvalues: u154 (ref), Attribute (val), u155 (ref)
            debug.profilebegin("touchChanged")

            if a1_2.UserInputType == Enum.UserInputType.Touch
                and a1_2.UserInputState == Enum.UserInputState.Change then
                local v1

                if a1_2 == u263 then
                    debug.profileend()
                    return
                end

                if u262[a1_2] == nil then
                    u262[a1_2] = a2_2
                end

                local v2 = {}

                for k2, v in pairs(u262) do
                    if not v then
                        table.insert(v2, k2)
                    end
                end

                if #v2 == 1 and u262[a1_2] == false then
                    local ReloadCircleFrame, _shared_2, _shared_4
                    local Delta = a1_2.Delta

                    if not _G.freeplaceenabled or not shared.placingArmed then
                        u109.Move = u109.Move + Vector2.new(Delta.X, Delta.Y)
                        _shared_2 = shared
                        _shared_2.xAngle = shared.xAngle
                            - a1_2.Delta.X * 0.4 * (a2.FieldOfView / 70)
                        _shared_4 = shared
                        v1 = shared.yAngle - a1_2.Delta.Y * 0.4 * (a2.FieldOfView / 70)
                        _shared_4.yAngle = if not shared.isPlane then
                            math.clamp(v1, -80, 80)
                        else
                            (v1 + 180) % 360 - 180

                        if not shared.zoomed.Value
                            and game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle") then
                            ReloadCircleFrame = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame
                            ReloadCircleFrame.Position = ReloadCircleFrame.Position
                                + UDim2.new(a1_2.Delta.X / 500, 0, a1_2.Delta.Y / 500, 0)

                            if a1.Hull[a1.HullStr.Value]:GetAttribute("Plane") ~= true then
                                TweenService:Create(
                                    game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame,
                                    TweenInfo.new(0.2 * shared.CameraSmoothing, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                    {
                                        Position = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X / 2, 0, workspace.CurrentCamera.ViewportSize.Y / 3),
                                    }
                                ):Play()
                            else
                                TweenService:Create(
                                    game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame,
                                    TweenInfo.new(0.2 * shared.CameraSmoothing, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                    {Position = UDim2.new(0.5, 0, 0.5, 0)}
                                ):Play()
                            end
                        end
                    else
                        local ViewportSize, _shared, freeplaceAimPoint

                        if not UserInputService.MouseEnabled then
                            ViewportSize = a2.ViewportSize
                            freeplaceAimPoint = shared.freeplaceAimPoint or ViewportSize / 2
                            _shared = shared
                            _shared.freeplaceAimPoint = Vector2.new(math.clamp(freeplaceAimPoint.X + Delta.X, 0, ViewportSize.X), (math.clamp(freeplaceAimPoint.Y + Delta.Y, 0, ViewportSize.Y)))
                        elseif not game:GetService("RunService"):IsStudio() then
                            u109.Move = u109.Move + Vector2.new(Delta.X, Delta.Y)
                            _shared_2 = shared
                            _shared_2.xAngle = shared.xAngle
                                - a1_2.Delta.X * 0.4 * (a2.FieldOfView / 70)
                            _shared_4 = shared
                            v1 = shared.yAngle
                                - a1_2.Delta.Y * 0.4 * (a2.FieldOfView / 70)
                            _shared_4.yAngle = if not shared.isPlane then
                                math.clamp(v1, -80, 80)
                            else
                                (v1 + 180) % 360 - 180

                            if not shared.zoomed.Value
                                and game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle") then
                                ReloadCircleFrame = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame
                                ReloadCircleFrame.Position = ReloadCircleFrame.Position
                                    + UDim2.new(a1_2.Delta.X / 500, 0, a1_2.Delta.Y / 500, 0)

                                if a1.Hull[a1.HullStr.Value]:GetAttribute("Plane") ~= true then
                                    TweenService:Create(
                                        game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame,
                                        TweenInfo.new(0.2 * shared.CameraSmoothing, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                        {
                                            Position = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X / 2, 0, workspace.CurrentCamera.ViewportSize.Y / 3),
                                        }
                                    ):Play()
                                else
                                    TweenService:Create(
                                        game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame,
                                        TweenInfo.new(0.2 * shared.CameraSmoothing, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                        {Position = UDim2.new(0.5, 0, 0.5, 0)}
                                    ):Play()
                                end
                            end
                        else
                            ViewportSize = a2.ViewportSize
                            freeplaceAimPoint = shared.freeplaceAimPoint or ViewportSize / 2
                            _shared = shared
                            _shared.freeplaceAimPoint = Vector2.new(math.clamp(freeplaceAimPoint.X + Delta.X, 0, ViewportSize.X), (math.clamp(freeplaceAimPoint.Y + Delta.Y, 0, ViewportSize.Y)))
                        end
                    end
                end

                if #v2 ~= 2 then
                    u264 = nil
                else
                    local v3, v4, v5

                    if _G.controllingdrone then
                        local Magnitude = (v2[1].Position - v2[2].Position).Magnitude

                        if u264 then
                            local Value = true

                            if workspace:GetAttribute("modifier") ~= "LARP" then
                                Value = workspace:FindFirstChild("modifiers")
                                    and workspace.modifiers:FindFirstChild("LARP")
                                        and workspace.modifiers.LARP.Value
                                    or false
                            end

                            v4 = a3.AbsoluteSize.Y / 100
                            v5 = u109.Pinch - Magnitude + u264
                            local v6 = (if not Value then 12 else 6) * v4
                            u109.Pinch = math.clamp(v5, 4 * v4, v6)
                            shared.zoom = u109.Pinch / v4
                            shared.zoomFollow.Value = shared.zoom
                        end

                        u264 = Magnitude
                    elseif not shared.BToggle then
                        local Magnitude_2 = (v2[1].Position - v2[2].Position).Magnitude

                        if u264 then
                            local v7 = math.floor(shared.fov * 100 + 0.5) / 100

                            if v7 == baseFov then
                                shared.zoomed.Value = false
                                u109.Pinch = math.clamp(u109.Pinch - Magnitude_2 + u264, -10 * a3.AbsoluteSize.Y / 100, u59 * a3.AbsoluteSize.Y / 100)

                                if shared.zoom == 0 then
                                    u226 = 0
                                    u225 = u225 + 1

                                    if u225 == 1 then
                                        u20.zoomedDo(a1, a4, a5, shared.storeZoom, shared.storeFoV)

                                        v7, v4 = SightLines.load(game.Players.LocalPlayer.PlayerGui.hi.FrameCont, u107, u108, game.Players.LocalPlayer.PlayerGui.hi, a1)
                                        u107 = v7
                                        u108 = v4
                                    end
                                end
                            end

                            if u109.Pinch == -10 * a3.AbsoluteSize.Y / 100 then
                                if u264 - Magnitude_2 < 0
                                    or math.floor(shared.fov * 100 + 0.5) / 100 ~= baseFov then
                                    shared.zoomed.Value = true
                                    u109.PinchFov = math.clamp(u109.PinchFov - Magnitude_2 + u264, u154 * a3.AbsoluteSize.Y / 100, baseFov * a3.AbsoluteSize.Y / 100)
                                    u226 = u226 + 1
                                    u225 = 0

                                    if u226 == 1 then
                                        u20.zoomedDo(a1, a4, a5, shared.storeZoom, shared.storeFoV)

                                        u109.PinchFov = shared.fov * a3.AbsoluteSize.Y / 100

                                        if u20.pinchDebug then
                                            print(string.format("[pinchDebug] sight entry: fov=%.2f floor=%.2f pinchFovPx=%.1f guiY=%.0f", shared.fov, u154, u109.PinchFov, a3.AbsoluteSize.Y))
                                        end
                                    end
                                end
                            end
                        end

                        u264 = Magnitude_2
                        local Value_2 = true

                        if workspace:GetAttribute("modifier") ~= "LARP" then
                            Value_2 = workspace:FindFirstChild("modifiers")
                                and workspace.modifiers:FindFirstChild("LARP")
                                    and workspace.modifiers.LARP.Value
                                or false
                        end

                        local _shared_8 = shared
                        v5 = if not Value_2 then u59 else 0
                        _shared_8.zoom = math.clamp(u109.Pinch / (a3.AbsoluteSize.Y / 100), 0, v5)
                        shared.zoomFollow.Value = shared.zoom
                        local _shared_9 = shared
                        _shared_9.fov = math.clamp(u109.PinchFov / (a3.AbsoluteSize.Y / 100), u154, baseFov)
                        shared.fovFollow.Value = shared.fov

                        if u20.pinchDebug then
                            if shared.fov <= u154 + 0.01 and not u20._pinchDbgAtFloor then
                                print(string.format("[pinchDebug] pinch floor: fov=%.2f rendered=%.2f maxZoom=%s", shared.fov, workspace.CurrentCamera.FieldOfView, (tostring(Attribute and math.max(16, Attribute.Y) or 16))))
                            end

                            u20._pinchDbgAtFloor = v3
                        end
                    end

                    local BToggle = shared.BToggle

                    if not BToggle then
                        BToggle = false

                        if 0 <= shared.zoom then
                            BToggle = math.floor(shared.fov * 100 + 0.5) / 100 == baseFov
                        end
                    end

                    v3 = not BToggle

                    if v3 ~= u155 then
                        u155 = v3
                        v1 = if not v3 then 0 else 1

                        u20.zoomTransp(a1, v1)
                    end
                end
            end

            debug.profileend()
        end

        local function resetTouchState() -- Line: 3178; upvalues: u262 (ref), u263 (ref), u264 (ref)
            u262 = {}
            u263 = nil
            u264 = nil
        end

        local function touchesActive() -- Line: 3184; upvalues: u263 (ref), u262 (ref)
            local v1 = true

            if u263 == nil then
                v1 = next(u262) ~= nil
            end

            return v1
        end

        local v7 = (UserInputService.InputBegan:Connect(function(a1_2, a2)
            -- Line: 3188
            -- upvalues: a1 (val), touchBegan (ref)
            if not a1.Parent then
                return
            end

            touchBegan(a1_2, a2)
        end))

        table.insert(shared.turretConns, v7)

        v7 = (UserInputService.InputChanged:Connect(function(a1, a2) -- Line: 3194; upvalues: touchChanged (ref)
            touchChanged(a1, a2)
        end))
        table.insert(shared.turretConns, v7)

        v7 = (UserInputService.InputEnded:Connect(function(a1, a2)
            -- Line: 3199
            -- upvalues: touchEnded (ref), touchesActive (ref), resetTouchState (ref)
            touchEnded(a1, a2)

            if not touchesActive() then
                resetTouchState()
            end
        end))
        table.insert(shared.turretConns, v7)
        a1.Destroying:Once(resetTouchState)
    end

    local u350 = nil
    v1 = shared.sightVal.Changed:Connect(function()
        -- Line: 3213
        -- upvalues: SightLines (upval), u107 (upval), u108 (upval), a1 (val)
        SightLines.load(game.Players.LocalPlayer.PlayerGui.hi.FrameCont, u107, u108, game.Players.LocalPlayer.PlayerGui.hi, a1)
    end)

    table.insert(shared.chassisConns, v1)

    local u364 = false

    local function updateCameraWithThumbstick(a1_2)
        -- Line: 3220
        -- upvalues: a1 (val), UserInputService (upval), Gamepad1 (upval), pollSticks (upval), InputPriority (upval)
        -- upvalues: a2 (val), baseFov (upval), u364 (ref), u260 (upval), u261 (upval), Attribute (val), u59 (ref)
        -- upvalues: u107 (upval), u108 (upval), SightLines (upval)
        debug.profilebegin("updateCameraWithThumbstick")

        if not a1.Parent then
            debug.profileend()
            return
        end

        if UserInputService.GamepadEnabled then
            local v1 = UserInputService
            local v2 = Gamepad1

            if v1:GetGamepadConnected(v2) then
                local v3, v4, v5, v6
                v1 = UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad"
                local ThirdPersonSens = shared.ThirdPersonSens

                if shared.zoomed.Value then
                    ThirdPersonSens = shared.FirstPersonSens
                end

                v2, v6 = pollSticks()

                if InputPriority.active() then
                    v2 = Vector3.new(0, 0, 0)
                    v6 = Vector3.new(0, 0, 0)
                end

                local X = v6.X
                local Y = v6.Y
                v6 = 0
                local v7 = 0
                local FieldOfView = a2.FieldOfView
                local v8 = baseFov

                debug.profilebegin("map")

                local v9 = (FieldOfView - v8) / (3 - v8) * 1 + 2
                debug.profileend()

                local v10 = math.max(math.min(v9, 3), 2)

                if 0.15 < (math.abs(X)) then
                    v6 = (math.sign(X)) * math.abs(X) ^ v10 * (a2.FieldOfView / 70)
                        * a1_2
                        * 120
                end

                if 0.15 < (math.abs(Y)) then
                    v7 = (math.sign(Y)) * math.abs(Y) ^ v10 * (a2.FieldOfView / 70)
                        * a1_2
                        * 120
                end

                local _shared = shared
                _shared.xAngle = _shared.xAngle - v6 * 3 * ThirdPersonSens
                local _shared_2 = shared
                v9 = shared.yAngle + v7 * 3 * ThirdPersonSens
                _shared_2.yAngle = if not shared.isPlane then
                    math.clamp(v9, -80, 80)
                else
                    (v9 + 180) % 360 - 180
                local v11 = UserInputService:IsKeyDown(Enum.KeyCode.W)
                v8 = UserInputService:IsKeyDown(Enum.KeyCode.A)
                v9 = UserInputService:IsKeyDown(Enum.KeyCode.S)
                local v12 = UserInputService:IsKeyDown(Enum.KeyCode.D)
                local X_2 = v2.X
                local Y_2 = v2.Y
                v10 = math.max(math.abs(X_2), (math.abs(Y_2)))

                if not (v10 < 0.0001) then
                    v7 = math.sqrt(X_2 * X_2 + Y_2 * Y_2) / v10
                    v5 = X_2 * v7
                    v10 = math.abs(v5)
                    v3 = if not (v10 <= 0.35) then
                        (math.sign(v5)) * math.min((v10 - 0.35) / 0.65, 1)
                    else
                        0
                    v5 = Y_2 * v7
                    local v13 = math.abs(v5)
                    v4 = if not (v13 <= 0.35) then
                        (math.sign(v5)) * math.min((v13 - 0.35) / 0.65, 1)
                    else
                        0
                else
                    v3 = 0
                    v4 = 0
                end

                local v14 = true

                if not (0.05 < (math.abs(v2.X))) then
                    v14 = 0.05 < (math.abs(v2.Y))
                end

                if v14 or u364 then
                    u364 = v14

                    if not v11 and not v8 and not v9 and not v12 then
                        if _G.controllingdrone then
                            shared.dronethrottle = v2.Y ^ 3
                            shared.dronesteer = v2.X ^ 3
                        else
                            local _shared_3 = shared
                            local _shared_4 = shared
                            _shared_3.steer = v3
                            _shared_4.throttle = v4
                        end
                    end
                end

                if v1 then
                    shared.adj = 0

                    if not shared.BToggle then
                        local v15, v16, v17

                        if not UserInputService:IsGamepadButtonDown(Gamepad1, Enum.KeyCode.ButtonL1)
                            or UserInputService:IsGamepadButtonDown(Gamepad1, Enum.KeyCode.ButtonL3) then
                            if UserInputService:IsGamepadButtonDown(Gamepad1, Enum.KeyCode.ButtonR1) then
                                if not shared.zoomed.Value then
                                    u261 = math.clamp(u261 + a1_2, 0, 1)
                                else
                                    u260 = math.clamp(u260 + a1_2, 0, 1)
                                end
                            end
                        elseif not shared.zoomed.Value then
                            u261 = math.clamp(u261 - a1_2, 0, 1)
                        else
                            u260 = math.clamp(u260 - a1_2, 0, 1)
                        end

                        if shared.zoomed.Value then
                            local _shared_5 = shared
                            v5 = math.sqrt(u260)
                            v17 = baseFov / Attribute.X
                            local v18 = baseFov / Attribute.Y

                            debug.profilebegin("map")

                            v4 = (v5 - 0) / 1 * (v18 - v17) + v17

                            if not (v17 < v18) then
                                debug.profileend()

                                v16 = math.max(math.min(v4, v17), v18)
                            else
                                debug.profileend()

                                v16 = math.max(math.min(v4, v18), v17)
                            end

                            _shared_5.fov = v16
                        elseif u261 < 0.4 then
                            local Value = true

                            if workspace:GetAttribute("modifier") ~= "LARP" then
                                Value = workspace:FindFirstChild("modifiers")
                                    and workspace.modifiers:FindFirstChild("LARP")
                                        and workspace.modifiers.LARP.Value
                                    or false
                            end

                            local _shared_6 = shared

                            if not Value then
                                v5 = u261
                                v17 = u59

                                debug.profilebegin("map")

                                v12 = (v5 - 0) / 0.4 * (0 - v17) + v17

                                if not (v17 < 0) then
                                    debug.profileend()

                                    v16 = math.max(math.min(v12, v17), 0)
                                else
                                    debug.profileend()

                                    v16 = math.max(math.min(v12, 0), v17)
                                end
                            else
                                v16 = 0
                            end

                            _shared_6.zoom = v16
                            shared.fov = baseFov
                        else
                            if not (u261 > 0.6) then
                                shared.fov = baseFov
                            else
                                local _shared_7 = shared
                                v5 = u261
                                v17 = baseFov

                                debug.profilebegin("map")

                                v9 = (v5 - 0.6) / 0.4 * (3 - v17) + v17

                                if not (v17 < 3) then
                                    debug.profileend()

                                    v16 = math.max(math.min(v9, v17), 3)
                                else
                                    debug.profileend()

                                    v16 = math.max(math.min(v9, 3), v17)
                                end

                                _shared_7.fov = v16
                                local _shared_8 = shared
                                v5 = u261

                                debug.profilebegin("map")

                                v8 = (v5 - 0.6) / 0.4 * 8 + 0
                                debug.profileend()

                                _shared_8.adj = math.max(math.min(v8, 8), 0)
                            end

                            shared.zoom = 0
                        end

                        shared.zoomFollow.Value = shared.zoom
                        shared.fovFollow.Value = shared.fov
                        v15, v16 = SightLines.load(game.Players.LocalPlayer.PlayerGui.hi.FrameCont, u107, u108, game.Players.LocalPlayer.PlayerGui.hi, a1)
                        u107 = v15
                        u108 = v16
                    end
                end

                debug.profileend()

                return
            end
        end

        debug.profileend()
    end

    local RunService = game:GetService("RunService")

    local function startRenderStepped()
        -- Line: 3315
        -- upvalues: u350 (ref), RunService (val), updateCameraWithThumbstick (val)
        if not u350 then
            u350 = RunService.RenderStepped:Connect(updateCameraWithThumbstick)

            if shared.turretConns then
                table.insert(shared.turretConns, u350)
            end
        end
    end

    local function stopRenderStepped() -- Line: 3323; upvalues: u350 (ref)
        if u350 then
            u350:Disconnect()

            u350 = nil
        end
    end

    if not u350 then
        u350 = RunService.RenderStepped:Connect(updateCameraWithThumbstick)

        if shared.turretConns then
            table.insert(shared.turretConns, u350)
        end
    end

    local v8 = UserInputService.GamepadConnected:Connect(function()
        -- Line: 3330
        -- upvalues: u350 (ref), RunService (val), updateCameraWithThumbstick (val)
        if not u350 then
            u350 = RunService.RenderStepped:Connect(updateCameraWithThumbstick)

            if shared.turretConns then
                table.insert(shared.turretConns, u350)
            end
        end
    end)
    table.insert(shared.turretConns, v8)

    v8 = UserInputService.GamepadDisconnected:Connect(function()
        -- Line: 3334
        -- upvalues: UserInputService (upval), u350 (ref)
        if #UserInputService:GetConnectedGamepads() == 0 and u350 then
            u350:Disconnect()

            u350 = nil
        end
    end)
    table.insert(shared.turretConns, v8)

    local u420 = a1.Turret:GetChildren()[1]
    local u421 = false
    local __G = _G

    function __G.hullaim() -- Line: 3351; upvalues: u91 (upval), u92 (upval), u20 (upval)
        if _G.keybindSystem:isActionActive("hullaim") then
            u91 = tick()
            u92 = shared.BQToggle

            if shared.hullAimFrozen then
                shared.hullAimFrozen = false
            end

            shared.BQToggle = true
            u20.toggleHullAimFX()

            return
        end

        if u91 then
            if not (tick() - u91 < 0.3) then
                shared.hullAimFrozen = true
                shared.BQToggle = true
            else
                shared.BQToggle = not u92

                if not shared.BQToggle then
                    shared.hullAimFrozen = false
                end
            end

            u20.toggleHullAimFX()

            u91 = nil
        end
    end

    local __G_2 = _G

    function __G_2.binos() -- Line: 3394; upvalues: u93 (upval), u94 (upval), u20 (upval)
        if _G.controllingdrone then
            return
        end

        if _G.keybindSystem:isActionActive("binos") then
            u93 = tick()
            u94 = shared.BToggle
            shared.BToggle = true

            u20.toggleBinoFX()

            return
        end

        if u93 then
            if not (tick() - u93 < 0.3) then
                shared.BToggle = false
            else
                shared.BToggle = not u94
            end

            u20.toggleBinoFX()

            u93 = nil
        end
    end

    local __G_3 = _G

    function __G_3.fcs() -- Line: 3427; upvalues: u20 (upval), a1 (val)
        if _G.controllingdrone then
            u20.toggleDroneFCS(a1)
            return
        end

        u20.toggleFCS(a1)
    end

    local function thermalsOwnsView() -- Line: 3435
        return shared.zoomed.Value and not shared.BToggle
    end

    local function nvdOwnsView() -- Line: 3439; upvalues: u420 (val)
        if shared.BToggle then
            return false
        end

        local v1 = not not u420:GetAttribute("Thermals")

        if shared.zoomed.Value then
            return not v1
        end

        return u420:GetAttribute("ThirdPersonNVD") ~= false
    end

    local __G_4 = _G

    function __G_4.thermals(a1_2) -- Line: 3448; upvalues: u420 (val), u20 (upval), a1 (val), u95 (upval), u96 (upval)
        if not u420:GetAttribute("Thermals") then
            return
        end

        local Value = shared.zoomed.Value and not shared.BToggle

        if not Value and u420:GetAttribute("NightVision") then
            return
        end

        local v1 = _G.keybindSystem:isActionActive("thermals")

        if a1_2 then
            shared.Thermals = not shared.Thermals
            u20.toggleThermals(a1)

            return
        end

        if v1 then
            u95 = tick()
            u96 = shared.Thermals
            shared.Thermals = true

            u20.toggleThermals(a1)

            return
        end

        if u95 then
            if not (tick() - u95 < 0.3) then
                shared.Thermals = false
            else
                shared.Thermals = not u96
            end

            u20.toggleThermals(a1)

            u95 = nil
        end
    end

    local __G_5 = _G

    function __G_5.nightvision(a1_2)
        -- Line: 3487
        -- upvalues: u420 (val), u20 (upval), a1 (val), u97 (upval), u98 (upval)
        local v1

        if not u420:GetAttribute("NightVision") then
            return
        end

        if not shared.BToggle then
            local v2 = not not u420:GetAttribute("Thermals")
            v1 = if not shared.zoomed.Value then
                u420:GetAttribute("ThirdPersonNVD") ~= false
            else
                not v2
        else
            v1 = false
        end

        if not v1 then
            return
        end

        v1 = _G.keybindSystem:isActionActive("nightvision")

        if a1_2 then
            shared.NightVision = not shared.NightVision
            u20.toggleNightVision(a1)

            return
        end

        if v1 then
            u97 = tick()
            u98 = shared.NightVision
            shared.NightVision = true

            u20.toggleNightVision(a1)

            return
        end

        if u97 then
            if not (tick() - u97 < 0.3) then
                shared.NightVision = false
            else
                shared.NightVision = not u98
            end

            u20.toggleNightVision(a1)

            u97 = nil
        end
    end

    local __G_6 = _G

    function __G_6.scout() -- Line: 3530; upvalues: u20 (upval)
        u20.scoutTarget()
    end

    local Value = true

    if workspace:GetAttribute("modifier") ~= "LARP" then
        if not workspace:FindFirstChild("modifiers") or not workspace.modifiers:FindFirstChild("LARP") then
            Value = false
        else
            Value = workspace.modifiers.LARP.Value

            if not Value then
                Value = false
            end
        end
    end

    if Value then
        shared.zoom = 0
    end

    local function armTpZoomParallax() -- Line: 3540; upvalues: a2 (val), u20 (upval), a1 (val), LocalPlayer (upval)
        if not shared.zoomed.Value
            and not shared.BToggle
            and not shared.FCS2
            and not _G.controllingdrone then
            local v1

            if shared.parallaxLookTarget
                and shared.parallaxLockExpire
                and tick() < shared.parallaxLockExpire then
                shared.parallaxLockExpire = tick() + 0.45
                return
            end

            local v2 = a2:ViewportPointToRay(a2.ViewportSize.X / 2, a2.ViewportSize.Y / 3, 0)
            local v3 = u20.aimStartAtTurret(a1, v2.Origin, v2.Direction)
            _, v1 = u20.segmentRay(
                v3,
                v2.Origin + v2.Direction * 5000,
                {a1, workspace.VehiclesSim, LocalPlayer.Character},
                true
            )

            if v1 then
                shared.parallaxLookTarget = v1
                local v4 = a1:FindFirstChild("HullNode")
                local _shared = shared
                _shared.parallaxAnchorHullPos = v4 and v4:GetRenderCFrame().Position or nil
                shared.parallaxLockExpire = tick() + 0.45
                shared.parallaxLockLastSet = nil
                shared.parallaxLockAccMouse = nil
                shared.parallaxLockFromRenderedCam = true
            end
        end
    end

    local __G_7 = _G

    function __G_7.vehiclezoom()
        -- Line: 3569
        -- upvalues: Value (ref), baseFov (upval), Attribute (val), TweenService (upval), UserInputService (upval)
        -- upvalues: u421 (ref), u59 (ref), armTpZoomParallax (val)
        if shared.BToggle then
            return
        end

        local Value_2 = true

        if workspace:GetAttribute("modifier") ~= "LARP" then
            Value_2 = workspace:FindFirstChild("modifiers")
                and workspace.modifiers:FindFirstChild("LARP")
                    and workspace.modifiers.LARP.Value
                or false
        end

        if not _G.controllingdrone then
            if shared.zoomed.Value then
                if not (shared.fov < baseFov / Attribute.Y + 0.1) then
                    shared.fov = baseFov / Attribute.Y
                else
                    shared.fov = baseFov / Attribute.X
                end

                TweenService:Create(
                    shared.fovFollow,
                    TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {Value = shared.fov}
                ):Play()

                return
            end

            local v1 = Value_2

            if not (0.1 < shared.zoom) then
                if shared.zoom <= 0.1 and shared.fov == baseFov then
                    if shared.zoom <= 0.1 and shared.fov == baseFov then
                        if v1 then
                            UserInputService.MouseDeltaSensitivity = shared.ThirdPersonSens
                            return
                        end

                        shared.fov = 12
                    end

                    if not v1 then
                        u421 = true
                        shared.zoom = 0
                    end

                    UserInputService.MouseDeltaSensitivity = shared.fov / baseFov
                        * shared.ThirdPersonSens
                    armTpZoomParallax()

                    TweenService:Create(
                        shared.fovFollow,
                        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Value = shared.fov}
                    ):Play()

                    TweenService:Create(
                        shared.zoomFollow,
                        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Value = shared.zoom}
                    ):Play()

                    return
                end

                if v1 then
                    UserInputService.MouseDeltaSensitivity = shared.ThirdPersonSens
                    return
                end

                u421 = false
                shared.fov = baseFov
                shared.zoom = u59
                UserInputService.MouseDeltaSensitivity = shared.fov / baseFov
                    * shared.ThirdPersonSens

                armTpZoomParallax()

                TweenService:Create(
                    shared.fovFollow,
                    TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {Value = shared.fov}
                ):Play()

                TweenService:Create(
                    shared.zoomFollow,
                    TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                    {Value = shared.zoom}
                ):Play()

                return
            end

            if shared.zoom <= 0.1 and shared.fov == baseFov then
                if v1 then
                    UserInputService.MouseDeltaSensitivity = shared.ThirdPersonSens
                    return
                end

                shared.fov = 12
            end

            if not v1 then
                u421 = true
                shared.zoom = 0
            end

            UserInputService.MouseDeltaSensitivity = shared.fov / baseFov * shared.ThirdPersonSens
            armTpZoomParallax()

            TweenService:Create(
                shared.fovFollow,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Value = shared.fov}
            ):Play()

            TweenService:Create(
                shared.zoomFollow,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                {Value = shared.zoom}
            ):Play()
        end
    end

    local v9 = UserInputService.InputChanged:Connect(function(a1_2, a2_2)
        -- Line: 3621
        -- upvalues: a1 (val), UserInputService (upval), InputPriority (upval), a2 (val), TweenService (upval)
        local ReloadCircleFrame, _shared, _shared_3, v1
        debug.profilebegin("InputChanged")

        if not a1.Parent then
            debug.profileend()
            return
        end

        if not a2_2 then
            if a1_2.UserInputType == Enum.UserInputType.MouseMovement
                and not shared.mapDragging
                and not shared.isMobile
                and not InputPriority.active() then
                _shared = shared
                _shared.xAngle = shared.xAngle
                    - a1_2.Delta.X * 0.4 * (a2.FieldOfView / 70)
                _shared_3 = shared
                v1 = shared.yAngle - a1_2.Delta.Y * 0.4 * (a2.FieldOfView / 70)
                _shared_3.yAngle = if not shared.isPlane then
                    math.clamp(v1, -80, 80)
                else
                    (v1 + 180) % 360 - 180

                if not shared.zoomed.Value
                    and game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle") then
                    ReloadCircleFrame = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame
                    ReloadCircleFrame.Position = ReloadCircleFrame.Position
                        + UDim2.new(a1_2.Delta.X / 1000, 0, a1_2.Delta.Y / 1000, 0)
                    _G.ds_p = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame.Position

                    TweenService:Create(
                        game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame,
                        TweenInfo.new(math.clamp(shared.CameraSmoothing, 0.1, 1000) * 0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {
                            Position = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X / 2, 0, workspace.CurrentCamera.ViewportSize.Y / 3),
                        }
                    ):Play()
                end
            end
        elseif a1_2.UserInputType == Enum.UserInputType.MouseMovement
            and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
            and a1_2.UserInputType == Enum.UserInputType.MouseMovement
            and not shared.mapDragging
            and not shared.isMobile
            and not InputPriority.active() then
            _shared = shared
            _shared.xAngle = shared.xAngle - a1_2.Delta.X * 0.4 * (a2.FieldOfView / 70)
            _shared_3 = shared
            v1 = shared.yAngle - a1_2.Delta.Y * 0.4 * (a2.FieldOfView / 70)
            _shared_3.yAngle = if not shared.isPlane then
                math.clamp(v1, -80, 80)
            else
                (v1 + 180) % 360 - 180

            if not shared.zoomed.Value
                and game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle") then
                ReloadCircleFrame = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame
                ReloadCircleFrame.Position = ReloadCircleFrame.Position
                    + UDim2.new(a1_2.Delta.X / 1000, 0, a1_2.Delta.Y / 1000, 0)
                _G.ds_p = game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame.Position

                TweenService:Create(
                    game.Players.LocalPlayer.PlayerGui.ReloadCircle.ReloadCircleFrame,
                    TweenInfo.new(math.clamp(shared.CameraSmoothing, 0.1, 1000) * 0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {
                        Position = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X / 2, 0, workspace.CurrentCamera.ViewportSize.Y / 3),
                    }
                ):Play()
            end
        end

        debug.profileend()
    end)

    table.insert(shared.turretConns, v9)

    v9 = Mouse.WheelForward:Connect(function()
        -- Line: 3644
        -- upvalues: a1 (val), InputPriority (upval), baseFov (upval), u33 (val), u59 (ref), UserInputService (upval)
        -- upvalues: Attribute (val), armTpZoomParallax (val), TweenService (upval)
        debug.profilebegin("WheelForward")

        if not a1.Parent then
            debug.profileend()
            return
        end

        if not shared.BToggle then
            local Value = true

            if workspace:GetAttribute("modifier") ~= "LARP" then
                Value = workspace:FindFirstChild("modifiers")
                    and workspace.modifiers:FindFirstChild("LARP")
                        and workspace.modifiers.LARP.Value
                    or false
            end

            if _G.canscroll == false or InputPriority.active() or shared.overMap then
                return
            end

            if shared.zoomed.Value ~= false then
                local _shared_3 = shared
                _shared_3.fov = math.clamp(shared.fov / 2, baseFov / Attribute.Y, baseFov / Attribute.X)
                local _shared_4 = shared
                local Value_2 = shared.FCS and a1.GunnerSightObj.Value
                    or a1.Gun[a1.GunStr.Value].Fixed.GunMount
                _shared_4.rootPart = Value_2
                UserInputService.MouseDeltaSensitivity = (shared.fov + 44) / 300
                    * shared.FirstPersonSens
            else
                if shared.zoom == 0 then
                    local _shared = shared
                    _shared.fov = math.clamp(shared.fov / 2, 12, baseFov)
                end

                if shared.fov == baseFov then
                    local _shared_2 = shared
                    local v1 = if not Value then u59 else 0
                    _shared_2.zoom = math.clamp(shared.zoom - u33, 0, v1)
                end

                UserInputService.MouseDeltaSensitivity = shared.fov / baseFov
                    * shared.ThirdPersonSens
            end

            if _G.controllingdrone then
                local _shared_5 = shared
                _shared_5.zoom = math.clamp(shared.zoom, 4, if not Value then 12 else 6)
                local v2 = UserInputService
                local v3 = shared.FCS2 and (shared.fov + 44) / 300 * shared.FirstPersonSens
                    or 1 * shared.ThirdPersonSens
                v2.MouseDeltaSensitivity = v3
            end

            armTpZoomParallax()

            TweenService:Create(
                shared.zoomFollow,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Value = shared.zoom}
            ):Play()

            TweenService:Create(
                shared.fovFollow,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Value = shared.fov}
            ):Play()
        end

        debug.profileend()
    end)
    table.insert(shared.turretConns, v9)

    v9 = Mouse.WheelBackward:Connect(function()
        -- Line: 3683
        -- upvalues: a1 (val), InputPriority (upval), baseFov (upval), u33 (val), u59 (ref), UserInputService (upval)
        -- upvalues: TweenService (upval), Attribute (val), armTpZoomParallax (val)
        debug.profilebegin("WheelBackward")

        if not a1.Parent then
            debug.profileend()
            return
        end

        if not shared.BToggle then
            local Value = true

            if workspace:GetAttribute("modifier") ~= "LARP" then
                Value = workspace:FindFirstChild("modifiers")
                    and workspace.modifiers:FindFirstChild("LARP")
                        and workspace.modifiers.LARP.Value
                    or false
            end

            if _G.canscroll == false or InputPriority.active() or shared.overMap then
                return
            end

            if shared.zoomed.Value ~= false then
                local _shared_5 = shared
                _shared_5.fov = math.clamp(shared.fov * 2, baseFov / Attribute.Y, baseFov / Attribute.X)
                UserInputService.MouseDeltaSensitivity = (shared.fov + 44) / 300
                    * shared.FirstPersonSens
            else
                if shared.zoom == 0 then
                    local _shared = shared
                    _shared.fov = math.clamp(shared.fov * 2, 12, baseFov)
                end

                if shared.fov == baseFov then
                    local _shared_2 = shared
                    local v1 = if not Value then u59 else 0
                    _shared_2.zoom = math.clamp(shared.zoom + u33, 0, v1)
                end

                UserInputService.MouseDeltaSensitivity = shared.fov / baseFov
                    * shared.ThirdPersonSens

                if _G.controllingdrone then
                    local _shared_3 = shared
                    _shared_3.zoom = math.clamp(shared.zoom, 4, if not Value then 12 else 6)
                    UserInputService.MouseDeltaSensitivity = 1 * shared.ThirdPersonSens
                end

                TweenService:Create(
                    shared.zoomFollow,
                    TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = shared.zoom}
                ):Play()
            end

            armTpZoomParallax()

            TweenService:Create(
                shared.fovFollow,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Value = shared.fov}
            ):Play()
        end

        debug.profileend()
    end)
    table.insert(shared.turretConns, v9)

    v9 = (game:GetService("RunService")).RenderStepped:Connect(function()
        -- Line: 3721
        -- upvalues: a1 (val), UserInputService (upval), baseFov (upval)
        if not a1.Parent then
            return
        end

        if not shared.BToggle and not _G.controllingdrone and not shared.FCS2 then
            local Value = shared.fovFollow.Value

            if shared.zoomed.Value then
                UserInputService.MouseDeltaSensitivity = (Value + 44) / 300 * shared.FirstPersonSens
                return
            end

            UserInputService.MouseDeltaSensitivity = Value / baseFov * shared.ThirdPersonSens
        end
    end)
    table.insert(shared.turretConns, v9)

    local u547 = {}
    local u548 = {"hi", "Prompts"}
    local u551 = false

    if shared.cinematicRestore then
        pcall(shared.cinematicRestore)
    end

    shared.UI_HIDE = u551

    local function hideLayer(a1) -- Line: 3743; upvalues: u548 (val), u547 (ref)
        if a1:IsA("LayerCollector") and not table.find(u548, a1.Name) then
            if u547[a1] == nil then
                u547[a1] = a1.Enabled
            end

            a1.Enabled = false
        end
    end

    local function hideUi() -- Line: 3753; upvalues: LocalPlayer (upval), u548 (val), u547 (ref), a1 (val)
        local BillboardGui, HullNode, v1, yom

        for i, v in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
            if v:IsA("LayerCollector") and not table.find(u548, v.Name) then
                if u547[v] == nil then
                    u547[v] = v.Enabled
                end

                v.Enabled = false
            end
        end

        local PrimaryPart = a1 and a1.PrimaryPart
        local _ipairs = ipairs

        for i2, i3 in _ipairs(
            PrimaryPart and PrimaryPart:GetChildren() or {}
        ) do
            if i3:IsA("Attachment")
                and i3.Name == "AttachCrosshair"
                and i3:FindFirstChild("BillboardGui") then
                BillboardGui = i3.BillboardGui

                if BillboardGui:IsA("LayerCollector") and not table.find(u548, BillboardGui.Name) then
                    if u547[BillboardGui] == nil then
                        u547[BillboardGui] = BillboardGui.Enabled
                    end

                    BillboardGui.Enabled = false
                end
            end
        end

        local Vehicles = workspace:FindFirstChild("Vehicles")
        local _ipairs_2 = ipairs

        for i4, j in _ipairs_2(
            Vehicles and Vehicles:GetChildren() or {}
        ) do
            HullNode = j:FindFirstChild("HullNode")
            yom = HullNode and HullNode:FindFirstChild("yom")
            v1 = yom and yom:FindFirstChildOfClass("BillboardGui")

            if v1 and v1:IsA("LayerCollector") and not table.find(u548, v1.Name) then
                if u547[v1] == nil then
                    u547[v1] = v1.Enabled
                end

                v1.Enabled = false
            end
        end

        local CapPoints = workspace:FindFirstChild("CapPoints")
        local _ipairs_3 = ipairs

        for i5, k2 in _ipairs_3(
            CapPoints and CapPoints:GetDescendants() or {}
        ) do
            if k2:IsA("BillboardGui")
                and k2:IsA("LayerCollector")
                and not table.find(u548, k2.Name) then
                if u547[k2] == nil then
                    u547[k2] = k2.Enabled
                end

                k2.Enabled = false
            end
        end
    end

    local function restoreUi() -- Line: 3783; upvalues: u547 (ref)
        for k2, v in pairs(u547) do
            if k2.Parent then
                k2.Enabled = v
            end
        end

        u547 = {}
    end

    local _shared_17 = shared

    function _shared_17.cinematicRestore() -- Line: 3792; upvalues: u551 (ref), u547 (ref)
        if u551 then
            u551 = false
            shared.UI_HIDE = u551

            for k2, v in pairs(u547) do
                if k2.Parent then
                    k2.Enabled = v
                end
            end

            u547 = {}
        end

        shared.cinematicRestore = nil
    end

    local v10 = UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 3801
        -- upvalues: UserInputService (upval), u551 (ref), u547 (ref), hideUi (val)
        debug.profilebegin("InputBegan UI Hide")

        if not a2 and a1 and a1.KeyCode == Enum.KeyCode.U then
            local v1 = UserInputService

            if not v1:IsKeyDown(Enum.KeyCode.LeftShift) then
                u551 = not u551
                shared.UI_HIDE = u551

                if not u551 then
                    for k2, v in pairs(u547) do
                        if k2.Parent then
                            k2.Enabled = v
                        end
                    end

                    u547 = {}
                else
                    v1 = {
                        Title = "Cinematic Mode Enabled",
                        Text = "Press \"U\" to unhide UI",
                        Icon = "rbxassetid://17310899914",
                        Duration = 5,
                        Button1 = "OK",
                    }
                    local Prompt = game.ReplicatedStorage:FindFirstChild("Prompt")

                    if not Prompt then
                        game.StarterGui:SetCore("SendNotification", v1)
                    else
                        require(Prompt).Send(v1)
                    end

                    hideUi()
                end
            elseif u551 then
                u551 = false
                shared.UI_HIDE = u551

                for k3, i in pairs(u547) do
                    if k3.Parent then
                        k3.Enabled = i
                    end
                end

                u547 = {}
            end
        end

        debug.profileend()
    end)

    table.insert(shared.turretConns, v10)

    v10 = LocalPlayer.PlayerGui.ChildAdded:Connect(function(a1) -- Line: 3839; upvalues: u551 (ref), hideLayer (val)
        if u551 then
            task.defer(hideLayer, a1)
        end
    end)
    table.insert(shared.turretConns, v10)
end

return u20