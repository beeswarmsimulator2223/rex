-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls
-- Decompile time: 146.38 ms

local v1, v2, v3, v4, v5
local u1181 = {}
u1181.plr = game:GetService("Players").LocalPlayer
u1181.player = u1181.plr
u1181.mouse = u1181.plr:GetMouse()
u1181.hml = {
    "Fuselage",
    "Rotors",
    "Tail",
    "Transmission",
    "Cooling System",
    "Engine",
    "Fuel Tank",
    "Avionics",
    "Driver",
    "Gunner",
    "Commander",
    "Missile",
    "MAW",
    "LWS",
    "IRCM",
    "Secondary",
    "Radar",
}
local TweenService = game:GetService("TweenService")
u1181.repairmult = 2
u1181.ts = TweenService
u1181.runservice = game:GetService("RunService")
u1181.rs = game:GetService("ReplicatedStorage")
u1181.cs = game:GetService("CollectionService")
u1181.UserInputService = game:GetService("UserInputService")
u1181.chassis = workspace.Vehicles:WaitForChild((("Chassis%*"):format(u1181.plr.Name)))
u1181.hullNode = u1181.chassis.PrimaryPart
u1181._rModuleHandler = u1181.rs:WaitForChild("ModuleHandler", 5)

require(script:WaitForChild("Globals"))(u1181)

u1181.Trajectory = require(u1181.rs.VehicleModuleScripts.Trajectory)
u1181.CasingTypes = u1181.rs.VehicleModuleScripts.CasingTypes
u1181.moduleTable = require(u1181.rs:WaitForChild("module_tbl"))
u1181.crewTable = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
u1181.shakeModule = require(u1181.rs.VehicleModuleScripts.CamShakeGun)
u1181.guiCreatorMS = require(u1181.rs.VehicleModuleScripts.GuiCreator)
u1181.frameBox = (u1181.plr.PlayerGui:WaitForChild("SSG")):WaitForChild("FrameBox")
u1181.shellsTable = {}
u1181.MiscCtrlTbl = {}
u1181.HzHingeCtrlTbl = {}
u1181.VtHingeCtrlTbl = {}
u1181.origReloadTime = 5
u1181.ReloadTime = u1181.origReloadTime
u1181.reloadMultActual = 1
u1181.maxSpeed = (1 / 0)
u1181.heatRot = 0
u1181.overHeated = false
u1181.isSpacePressed = false
u1181.processedforcebailevent = false
u1181.frameBox.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local u1612 = {"Fuselage"}
local u1636 = {["Fuel Tank"] = true}
shared.consolidatedRepairs = {}
local repair_ref = require(script:WaitForChild("repair_ref"))
u1181.playown = true
u1181.playstep = {}
u1181.make = 4
local u159 = RaycastParams.new()

function u1181.segmentRay(a1, a2, a3, a4) -- Line: 88; upvalues: u1181 (val), u159 (val)
    if a3 and a4 then
        for k, v in pairs(u1181.cs:GetTagged("SmokeObj")) do
            table.insert(a3, v)
        end
    end

    u159.ExcludeInstances = a3 or {}
    local v1 = a2 - a1
    local v2 = workspace:Raycast(a1, v1, u159)

    if v2 then
        return v2.Instance, v2.Position, a1, v1
    end

    return nil, a2, a1, v1
end

require(script:WaitForChild("Extra")).init(u1181)
require(script:WaitForChild("VisualUpdate")).init(u1181)

u1181.flareMS = require(u1181.rs.VehicleModuleScripts.Flare)
u1181.countermeasureTbl = u1181.flareMS.initCountermeasures(u1181.chassis)
local Flare = u1181.countermeasureTbl.Flare
local u1854 = 0

for i, j in Flare do
    u1854 = u1854 + (j.part:GetAttribute("Amount") or 0)
end

u1181.guiCreatorMS.createRepairSG()
u1181.guiCreatorMS.createFlareGui(u1181.frameBox, u1854, u1181.countermeasureTbl)

u1181.inputModule = require(u1181.rs.VehicleModuleScripts.Inputs)

local function paintFlareQty() -- Line: 123; upvalues: Flare (val), u1181 (val), u1854 (ref)
    local v1 = 0

    for i, j in Flare do
        v1 = v1 + (j.part:GetAttribute("Amount") or 0)
    end

    local v2 = shared.barTile(u1181.frameBox, "Flare")
    local Qty = v2 and v2:FindFirstChild("Qty")

    if Qty then
        Qty.Text = " " .. v1 .. "/" .. u1854
    end
end

local function fireFlares() -- Line: 135; upvalues: Flare (val), u1181 (val)
    if #Flare == 0 then
        return
    end

    for i, j in Flare do
        if not j.part:GetAttribute("Bursting") then
            local u22 = j.part:GetAttribute("Burst") or 1
            local u28 = j.part:GetAttribute("Cooldown") or 1

            task.spawn(function() -- Line: 141; upvalues: j (val), u22 (val), u1181 (upval), u28 (val)
                j.part:SetAttribute("Bursting", true)

                for i = 1, u22 do
                    u1181.flareMS.launchFlare(j, u1181.chassis, true, nil)

                    if i < u22 then
                        task.wait(j.part:GetAttribute("Interval") or 0.13)
                    end
                end

                task.wait(u28)
                j.part:SetAttribute("Bursting", false)
            end)
        end
    end
end

for k, n in Flare do
    table.insert(shared.heliConns, ((n.part:GetAttributeChangedSignal("Amount")):Connect(paintFlareQty)))
end

paintFlareQty()

local v6 = shared.barTile(u1181.frameBox, "Flare").MouseButton1Click:Connect(fireFlares)
local __G = _G

function __G.scout() -- Line: 160; upvalues: u1181 (val)
    u1181.inputModule.scoutTarget()
end

_G.flare = fireFlares

table.insert(shared.heliConns, v6)

u1181.vm = {}
u1181.hm = {}
u1181.cm = {}

function u1181.bailOut() -- Line: 173; upvalues: u1181 (val)
    if u1181.chassis:GetAttribute("Dead") ~= true then
        if shared.fkeyhb then
            shared.fkeyhb:Disconnect()
        end

        if shared.fkeyhb2 then
            shared.fkeyhb2:Disconnect()
        end

        if shared.jkeyhb then
            shared.jkeyhb:Disconnect()
        end

        u1181.rs.Bail:FireServer(u1181.crewAttr)
    end
end

u1181.camera = workspace.CurrentCamera
u1181.IRModule = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("IRModule"))

function u1181.aimedObj(a1) -- Line: 186; upvalues: u1181 (val)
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

    local v1 = nil
    local v2 = nil
    local v3 = nil

    if a1:GetAttribute("Homing") then
        local Position_3, v4, v5
        local v6 = u1181.IRModule.getLockedTarget()

        if v6 then
            return v6, v6.Position, v6.CFrame:ToObjectSpace((CFrame.new(v6.Position)))
        end

        v6 = RaycastParams.new()

        for i = 1, 30 do
            v5 = u1181.camera:ViewportPointToRay(u1181.camera.ViewportSize.X / 2, u1181.camera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)
            Position_3 = v1 or u1181.camera.CFrame.Position
            v4 = v5.Direction * a1.MaxRange.Value * 3570 / 30
            v6.ExcludeInstances = {
                u1181.chassis,
                workspace.VehiclesSim,
                workspace.Projectiles,
                (unpack((u1181.cs:GetTagged("SmokeObj")))),
            }
            v5 = workspace:Raycast(Position_3, v4, v6)
            v2 = v5 and v5.Instance
            v3 = v5 and v5.Position or Position_3 + v4

            if v2 then
                break
            end

            v1 = v3
        end
    end

    return v2, v3, v2 and v2.CFrame:ToObjectSpace((CFrame.new(v3)))
end

local function getPlayerFromChassis(a1) -- Line: 222
    debug.profilebegin("getPlayerFromChassis")

    local Owner = game.Players:FindFirstChild(a1:FindFirstChild("HullNode") and a1.HullNode:GetAttribute("Owner") or "")
        or game.Players:FindFirstChild((a1.Name:sub(8)))
            or a1:FindFirstChild("Owner") and a1.Owner.Value
    debug.profileend()

    return Owner
end

function u1181.isDifferentTeamOrStudio(a1) -- Line: 232; upvalues: getPlayerFromChassis (val)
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
    local success = pcall(function() -- Line: 243; upvalues: u23 (ref)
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

require(script:WaitForChild("CoreCall"))(u1181)

shared.ui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
shared.ui.IgnoreGuiInset = true
u1181.modulesforlabels = {}
u1181.gui = Instance.new("ScreenGui", u1181.plr.PlayerGui)
u1181.gui.IgnoreGuiInset = true
u1181.gui.Name = "ViewPort"
u1181.gui.DisplayOrder = 1

u1181.gui:AddTag("dronehide")

u1181.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local v7 = Instance.new("UIPadding", u1181.gui)
v7.PaddingBottom = UDim.new(0, 10)
v7.PaddingLeft = UDim.new(0, 10)
v7.PaddingRight = UDim.new(0, 10)
v7.PaddingTop = UDim.new(0, 10)
v7 = Instance.new("Frame", u1181.gui)
v7.ZIndex = 0
v7.Size = UDim2.new(0.35, 0, 0.35, 0)
v7.SizeConstraint = Enum.SizeConstraint.RelativeYY
v7.BackgroundColor3 = Color3.fromRGB()
v7.BackgroundTransparency = 1
v7.AnchorPoint = Vector2.new(0, 1)
v7.Position = UDim2.new(0, 0, 1, 0)
u1181.xRayPartsNormal = {}
u1181.xRayPartsNormalT = {}
u1181.xRayPartsModules = {}
u1181.xRayPartsModulesT = {}
shared.repairSpecialName = {}
u1181.attachCrosshairTbl = {}
u1181.ejectTbl = {}
u1181.secondaryEjectTbl = {}
u1181.mslCtr = 0
u1181.secondaryMissileTbl = {}
u1181.secondaryMissileTblReload = {}

debug.profilebegin("MissileSetup")

local _next = next
local Descendants, Descendants_2 = u1181.chassis:GetDescendants()

for k2, v in _next, Descendants, Descendants_2 do
    if v:IsA("BasePart") then
        if v.Name == "Missile" or v.Name == "Bomb" then
            v6 = tonumber((v:GetAttribute("Order")))

            if not v6 or not v:FindFirstChild("GunBrick") then
                if v6 then
                    warn((("[HeliControls] %* has Order %* but no GunBrick/Config -- not registered as a launcher"):format(v:GetFullName(), v6)))
                end
            elseif v:FindFirstChild("Config") then
                u1181.secondaryMissileTbl[v6] = v
                u1181.secondaryMissileTblReload[v6] = false
            elseif v6 then
                warn((("[HeliControls] %* has Order %* but no GunBrick/Config -- not registered as a launcher"):format(v:GetFullName(), v6)))
            end
        end
    end
end

u1181.salvo = require(u1181.rs.VehicleModuleScripts.SalvoReload).client(u1181, shared.gunConns)
shared.ui2 = v7
local u1681 = require(u1181.rs.VehicleModuleScripts.Inputs)
u1181.secondaryCtr = 0
u1181.secondaryGunBrickTbl = {}
u1181.overheatGuns = {}
local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
u1181.haslws = false

function u1181.makeCrosshair(a1, a2) -- Line: 335; upvalues: u1181 (val)
    debug.profilebegin("makeCrosshair")

    local v1 = Instance.new("Attachment", u1181.chassis.HullNode)
    v1.Name = "AttachCrosshair"
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Size = UDim2.new(1, 30, 1, 30)
    BillboardGui.Parent = v1
    BillboardGui.Adornee = v1
    local v2 = Instance.new("Frame", BillboardGui)
    v2.Size = UDim2.new(0.5 * (a2 / 100) ^ 0.5, 0, 0.5 * (a2 / 100) ^ 0.5, 0)
    v2.Position = UDim2.new(0.5, 0, 0.5, 0)
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.BackgroundTransparency = 1
    local v3 = Instance.new("UICorner", v2)
    v3.CornerRadius = UDim.new(1, 0)
    v3 = Instance.new("UIStroke", v2)
    v3.Transparency = 0.3
    v3.Color = a1
    v3.Thickness = 1

    if u1181.turretModel and u1181.turretModel:GetAttribute("noturret") then
        BillboardGui.Enabled = false
        v2.Visible = false
    end

    debug.profileend()

    return v1, BillboardGui
end

function u1181.backblast(a1) -- Line: 365; upvalues: TweenService (val)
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

if _G.clickconn then
    for k3, m in pairs(_G.clickconn) do
        m:Disconnect()
    end

    _G.clickconn = nil
end

_G.cratebtns = {}
_G.placementbtns = {}
shared.counterCrew = 0
shared.totalCrew = 0

u1181.guiCreatorMS.createTeamPing(u1181.frameBox)

local _next_2 = next
local Descendants_3, Descendants_4 = u1181.chassis:GetDescendants()

for k4, i5 in _next_2, Descendants_3, Descendants_4 do
    if i5:IsA("Beam") then
        table.insert(u1181.beamTrax, i5)
    elseif i5.Name == "MiscAll" then
        table.insert(u1181.MiscCtrlTbl, i5)
    elseif i5.Name == "VtSight" then
        table.insert(u1181.VtHingeCtrlTbl, i5)
    elseif i5.Name == "HzSight" then
        table.insert(u1181.HzHingeCtrlTbl, i5)
    end

    if not table.find(u1181.crewTable, i5.Name) then
        if table.find(u1181.hml, i5.Name) and i5:IsA("BasePart") then
            table.insert(u1181.hm, i5)

            v1 = repair_ref[i5.Name]

            if v1 then
                table.insert(shared.repairMods, i5)

                if i5:GetAttribute("Health") and i5:GetAttribute("PartRef") then
                    v3 = v1.prefix or i5.Name
                    v2 = v3 .. i5:GetAttribute("PartRef")
                    shared[v2] = false

                    table.insert(shared.repairSpecialName, v2)
                end
            end
        end
    elseif i5:IsA("BasePart") then
        table.insert(u1181.cm, i5)

        v1 = shared
        v1.totalCrew = v1.totalCrew + 1
        v1 = shared
        v1.counterCrew = v1.counterCrew + 1
    elseif table.find(u1181.hml, i5.Name) and i5:IsA("BasePart") then
        table.insert(u1181.hm, i5)

        v1 = repair_ref[i5.Name]

        if v1 then
            table.insert(shared.repairMods, i5)

            if i5:GetAttribute("Health") and i5:GetAttribute("PartRef") then
                v3 = v1.prefix or i5.Name
                v2 = v3 .. i5:GetAttribute("PartRef")
                shared[v2] = false

                table.insert(shared.repairSpecialName, v2)
            end
        end
    end

    if table.find(u1181.moduleTable, i5.Name) and i5:IsA("BasePart") then
        table.insert(u1181.vm, i5)
    end

    if not i5:IsA("BasePart") or i5.Name ~= "Secondary" or not i5:FindFirstChild("GunBrick") then
        if i5:IsA("Attachment") and i5.Name == "Eject" then
            if not i5:FindFirstChild("SecondaryGunBrick") then
                table.insert(u1181.ejectTbl, i5)
            else
                table.insert(u1181.secondaryEjectTbl, i5)
            end
        end
    elseif i5:FindFirstChild("Config") then
        u1181.secondaryCtr = u1181.secondaryCtr + 1
        v1 = i5.GunBrick.Attachment
        u1181.secondaryGunBrickTbl[i5.GunBrick] = {v1.MuzzleFire, v1.MuzzleSmoke, v1.MuzzleLight, v1.MuzzleSparks}
        u1181.overheatGuns[i5] = {0, false}
        v2, v3 = u1181.makeCrosshair(Color3.fromRGB(255, 255, 255), i5.Config.GunCaliber.Value)

        table.insert(
            u1181.attachCrosshairTbl,
            {v2, v3, i5}
        )
    elseif i5:IsA("Attachment") and i5.Name == "Eject" then
        if not i5:FindFirstChild("SecondaryGunBrick") then
            table.insert(u1181.ejectTbl, i5)
        else
            table.insert(u1181.secondaryEjectTbl, i5)
        end
    end

    if i5.Name == "AmmoCrate" and i5:GetAttribute("resources") and 0 < (i5:GetAttribute("resources")) then
        u1181.guiCreatorMS.crate(i5, u1181)
    end

    if i5.Name == "HealthCrate"
        and i5:GetAttribute("resources")
        and 0 < (i5:GetAttribute("resources")) then
        u1181.guiCreatorMS.crate(i5, u1181)
    end

    if i5.Name == "StructureCrate"
        and i5:GetAttribute("resources")
        and 0 < (i5:GetAttribute("resources")) then
        u1181.guiCreatorMS.structures(i5, u1181)
    end

    if i5.Name == "Seeker" then
        require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("IRModule")).initializeSeeker(i5)
    end

    if i5:IsA("BasePart") then
        if i5.Name == "Radar"
            or i5.Name == "APS"
            or i5.Name == "APS Radar"
            or i5.Name == "LWS"
            or i5.Name == "MAW"
            or i5.Name == "IRCM"
            or i5.Name == "Sensor"
            or i5.Name == "Secondary" then
            v1 = (i5.Name:gsub(" ", "")) .. (i5:GetAttribute("PartRef")) .. "Repairing"
            shared[v1] = false

            table.insert(shared.repairSpecialName, v1)
        end
    end

    if i5:IsA("BasePart") and i5.Name == "MAW" then
        maw = require(script:WaitForChild("MAW"))
        maw.init(u1181.chassis)

        v1 = "MAW" .. i5:GetAttribute("PartRef")
        shared[v1] = false

        table.insert(shared.repairSpecialName, v1)
    end

    if i5:IsA("BasePart") and i5.Name == "LWS" then
        u1181.haslws = true
        lws = require(script:WaitForChild("LWS"))

        lws.init(u1181.chassis, i5)

        v1 = "LWS" .. i5:GetAttribute("PartRef")
        shared[v1] = false

        table.insert(shared.repairSpecialName, v1)
    end

    if i5:IsA("BasePart") and i5.Name == "Sensor" then
        require(u1181.rs.VehicleModuleScripts.TurretControls.Sensor).init(u1181.chassis, i5)

        v1 = "Sensor" .. i5:GetAttribute("PartRef")
        shared[v1] = false

        table.insert(shared.repairSpecialName, v1)
    end

    if i5:IsA("BasePart") then
        if i5.Name == "Missile" then
            if tonumber((i5:GetAttribute("Order")))
                and i5:FindFirstChild("GunBrick")
                and i5:FindFirstChild("Config")
                and u1181.secondaryMissileTbl[tonumber((i5:GetAttribute("Order")))] ~= i5 then
                table.insert(u1181.secondaryMissileTbl, i5)
            end
        elseif i5.Name == "Bomb"
            and tonumber((i5:GetAttribute("Order")))
            and i5:FindFirstChild("GunBrick")
            and i5:FindFirstChild("Config")
            and u1181.secondaryMissileTbl[tonumber((i5:GetAttribute("Order")))] ~= i5 then
            table.insert(u1181.secondaryMissileTbl, i5)
        end
    end

    if i5.Name == "Radar" and i5:GetAttribute("Health") then
        v1, v2 = pcall(function() -- Line: 514; upvalues: u1181 (val), i5 (val)
            require(script:WaitForChild("Radar")).init(u1181, i5)
        end)

        if not v1 then
            warn(v2)
        end
    end

    if i5.Name == "Radio" and i5:GetAttribute("Health") then
        u1181.guiCreatorMS.createScoutingGui(u1181.frameBox)
    end

    if i5:IsA("BasePart") or i5:IsA("Part") or i5:IsA("UnionOperation") or i5:IsA("MeshPart") then
        if not i5:GetAttribute("TotalHealth") then
            if i5.Transparency ~= 1 then
                table.insert(u1181.xRayPartsNormal, i5)
                table.insert(u1181.xRayPartsNormalT, i5.Material)
            end
        elseif i5.Name ~= "Cannon" then
            table.insert(u1181.xRayPartsModules, i5)
            table.insert(u1181.xRayPartsModulesT, i5.Transparency)
            table.insert(shared.moduleParts, i5)
        end
    end
end

local u471 = {}
u471[1] = shared.hullParts
u471[2] = shared.hullPartsnont
u471[3] = shared.turretParts
u471[4] = shared.moduleParts
u471[5] = shared.gunParts
u471[6] = shared.clips
u471[7] = shared.ammoracktbl
u471[8] = shared.repairMods
u471[9] = u1181.xRayPartsNormal
u471[10] = u1181.xRayPartsNormalT
u471[11] = u1181.xRayPartsModules
u471[12] = u1181.xRayPartsModulesT
u471[13] = u1181.secondaryMissileTbl
u471[14] = u1181.secondaryGunBrickTbl

u1181.chassis.Destroying:Once(function() -- Line: 551; upvalues: u471 (val), u1181 (val)
    for i, v in ipairs(u471) do
        if type(v) == "table" then
            table.clear(v)
        end
    end

    if type(shared.mobileSupported) == "table"
        and shared.mobileSupported.chassis == u1181.chassis then
        shared.mobileSupported = nil
    end
end)

u1181.otherRepairers = {}
local v8 = game.ReplicatedStorage.yoomY.OnClientEvent:Connect(function(a1, a2) -- Line: 566; upvalues: u1181 (val)
    if not u1181.otherRepairers[a1] and a2 then
        u1181.otherRepairers[a1] = a2
        local _shared = shared
        _shared.otherRepairing = _shared.otherRepairing + a2

        return
    end

    if u1181.otherRepairers[a1] and not a2 then
        local _shared_2 = shared
        _shared_2.otherRepairing = math.max(shared.otherRepairing - u1181.otherRepairers[a1], 0)
        u1181.otherRepairers[a1] = nil
    end
end)

table.insert(shared.heliConns, v8)

local function repairStuff(a1, a2, a3) -- Line: 578; upvalues: u1181 (val), u1636 (val), TweenService (val)
    task.defer(function()
        -- Line: 579
        -- upvalues: u1181 (upval), a2 (val), a3 (val), u1636 (upval), a1 (val), TweenService (upval)
        if not u1181.chassis:GetAttribute("Dead") then
            if workspace:GetAttribute("allowrepairs") == false and not a2:find("Tire") then
                return false
            end

            local u20, u21, u22, u23, u24, u25 = shared.makeRepairGui(a3)
            local RunService = game:GetService("RunService")
            local u31 = 0
            local u32 = nil
            local u38 = u1636[a1.Name] == true

            if not table.find(shared.currentlyrepairing, a1) then
                table.insert(shared.currentlyrepairing, a1)
            end

            u32 = (RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 593
                -- upvalues: a1 (upval), u32 (ref), a2 (upval), u20 (val), u38 (val), u1181 (upval), u31 (ref)
                -- upvalues: u23 (val), u24 (val), u25 (val), TweenService (upval), u22 (val), u21 (val)
                local Descendants, Descendants_2, _next, counterCrew, v1, v2, v3, v4

                if (a1:GetAttribute("Health")) == a1:GetAttribute("TotalHealth") then
                    u32:Disconnect()

                    shared[a2] = false
                    u20:Destroy()

                    if table.find(shared.currentlyrepairing, a1) then
                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, a1))
                    end

                    return
                end

                if u38 then
                    v3 = 0.4
                        + (math.clamp(a1:GetAttribute("Health"), 0, 9999))
                            / a1:GetAttribute("TotalHealth")
                    counterCrew = shared.counterCrew or shared.totalCrew
                    v2 = v3 * ((counterCrew + shared.otherRepairing + 1) * 2) * u1181.repairmult
                    u31 = u31 + a1_2 * v2
                    u23.Rotation = math.clamp(u31 * 6, 0, 180)
                    u24.Rotation = math.clamp(u31 * 6, 180, 360)

                    u25((60 - u31) / v2)

                    if u31 >= 60 then
                        u32:Disconnect()

                        task.delay(
                            0.5,
                            function() -- Line: 613; upvalues: u20 (upval)
                                u20:Destroy()
                            end
                        )

                        if table.find(shared.currentlyrepairing, a1) then
                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, a1))
                        end

                        u1181._rModuleHandler:FireServer(a1, "Fix", #shared.currentlyrepairing)

                        shared[a2] = false
                        TweenService:Create(
                            u20,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        TweenService:Create(
                            u22,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        TweenService:Create(
                            u21,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        _next = next
                        Descendants, Descendants_2 = u20:GetDescendants()

                        for k, v in _next, Descendants, Descendants_2 do
                            if v:IsA("ImageLabel") then
                                v4 = TweenService
                                v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                v4:Create(
                                    v,
                                    v1,
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                        end
                    end
                elseif u1181.hullNode.AssemblyLinearVelocity.Magnitude < 1 then
                    v3 = 0.4
                        + (math.clamp(a1:GetAttribute("Health"), 0, 9999))
                            / a1:GetAttribute("TotalHealth")
                    counterCrew = shared.counterCrew or shared.totalCrew
                    v2 = v3 * ((counterCrew + shared.otherRepairing + 1) * 2) * u1181.repairmult
                    u31 = u31 + a1_2 * v2
                    u23.Rotation = math.clamp(u31 * 6, 0, 180)
                    u24.Rotation = math.clamp(u31 * 6, 180, 360)

                    u25((60 - u31) / v2)

                    if u31 >= 60 then
                        u32:Disconnect()

                        task.delay(
                            0.5,
                            function() -- Line: 613; upvalues: u20 (upval)
                                u20:Destroy()
                            end
                        )

                        if table.find(shared.currentlyrepairing, a1) then
                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, a1))
                        end

                        u1181._rModuleHandler:FireServer(a1, "Fix", #shared.currentlyrepairing)

                        shared[a2] = false
                        TweenService:Create(
                            u20,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        TweenService:Create(
                            u22,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        TweenService:Create(
                            u21,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        _next = next
                        Descendants, Descendants_2 = u20:GetDescendants()

                        for k2, i in _next, Descendants, Descendants_2 do
                            if i:IsA("ImageLabel") then
                                v4 = TweenService
                                v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                v4:Create(
                                    i,
                                    v1,
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                        end
                    end
                end
            end))
            table.insert(shared.repairConns, u32)
        end
    end)
end

local function repairStuffConsolidated(a1, a2, a3, a4)
    -- Line: 635
    -- upvalues: u1181 (val), u1636 (val), TweenService (val)
    if u1181.chassis:GetAttribute("Dead") then
        return
    end

    if workspace:GetAttribute("allowrepairs") == false and not a3:find("Tire") then
        return
    end

    local v1 = shared.consolidatedRepairs[a1]

    if not v1 then
        v1 = {time2 = 0, ready = false, parts = {a2}, repKeys = {a3}}
        shared.consolidatedRepairs[a1] = v1

        if not table.find(shared.currentlyrepairing, a2) then
            table.insert(shared.currentlyrepairing, a2)
        end

        task.defer(function()
            -- Line: 671
            -- upvalues: a1 (val), a4 (val), u1636 (upval), u1181 (upval), TweenService (upval)
            local u3 = shared.consolidatedRepairs[a1]

            if not u3 then
                return
            end

            local v1, v2, v3, v4, v5, u12 = shared.makeRepairGui(a4)
            u3.gui = v1
            u3.right = v2
            u3.left = v3
            u3.rightGrad = v4
            u3.leftGrad = v5
            u3.ready = true
            v5 = game:GetService("RunService")
            local u20 = nil
            u20 = (v5.Heartbeat:Connect(function(a1_2)
                -- Line: 685
                -- upvalues: a1 (upval), u3 (val), u20 (ref), u1636 (upval), u1181 (upval), u12 (val)
                -- upvalues: TweenService (upval)
                local Descendants, Descendants_2, _next, _rModuleHandler, counterCrew, gui, left, right, v1, v2, v3,
                    v4, v5, v6, v7
                local v8 = shared.consolidatedRepairs[a1]

                if v8 ~= u3 then
                    u20:Disconnect()

                    for i12, i112 in ipairs(u3.parts) do
                        v7 = table.find(shared.currentlyrepairing, i112)

                        if v7 then
                            if not v8 or not table.find(v8.parts, i112) then
                                table.remove(shared.currentlyrepairing, v7)
                            end
                        end
                    end

                    for i13, i122 in ipairs(u3.repKeys) do
                        if not v8 or not table.find(v8.repKeys, i122) then
                            shared[i122] = false
                        end
                    end

                    return
                end

                if not v8.ready then
                    u20:Disconnect()
                    return
                end

                local v9 = true

                for i, v in ipairs(v8.parts) do
                    if (v:GetAttribute("Health")) ~= v:GetAttribute("TotalHealth") then
                        v9 = false
                        break
                    end
                end

                if v9 then
                    local v10
                    u20:Disconnect()
                    v8.gui:Destroy()

                    for i10, i92 in ipairs(v8.parts) do
                        v10 = table.find(shared.currentlyrepairing, i92)

                        if v10 then
                            table.remove(shared.currentlyrepairing, v10)
                        end
                    end

                    for i11, i102 in ipairs(v8.repKeys) do
                        shared[i102] = false
                    end

                    shared.consolidatedRepairs[a1] = nil

                    return
                end

                v9 = true

                for i2, i3 in ipairs(v8.parts) do
                    if u1636[i3.Name] ~= true then
                        v9 = false
                        break
                    end
                end

                if v9 then
                    v4 = 0
                    v5 = 0

                    for i4, j in ipairs(v8.parts) do
                        v4 = v4 + math.clamp(j:GetAttribute("Health"), 0, 9999)
                        v5 = v5 + j:GetAttribute("TotalHealth")
                    end

                    v7 = v4 / v5 + 0.4
                    counterCrew = shared.counterCrew or shared.totalCrew
                    v6 = v7 * ((counterCrew + shared.otherRepairing + 1) * 2) * u1181.repairmult
                    v8.time2 = v8.time2 + a1_2 * v6
                    v8.rightGrad.Rotation = math.clamp(v8.time2 * 6, 0, 180)
                    v8.leftGrad.Rotation = math.clamp(v8.time2 * 6, 180, 360)

                    u12((60 - v8.time2) / v6)

                    if 60 <= v8.time2 then
                        u20:Disconnect()

                        gui = v8.gui
                        left = v8.left
                        right = v8.right

                        task.delay(
                            0.5,
                            function() -- Line: 751; upvalues: gui (val)
                                gui:Destroy()
                            end
                        )

                        for i5, k in ipairs(v8.parts) do
                            v1 = table.find(shared.currentlyrepairing, k)

                            if v1 then
                                table.remove(shared.currentlyrepairing, v1)
                            end

                            _rModuleHandler = u1181._rModuleHandler
                            v3 = #shared.currentlyrepairing

                            _rModuleHandler:FireServer(k, "Fix", v3)
                        end

                        for i6, n in ipairs(v8.repKeys) do
                            shared[n] = false
                        end

                        TweenService:Create(
                            gui,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        TweenService:Create(
                            left,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        TweenService:Create(
                            right,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        _next = next
                        Descendants, Descendants_2 = gui:GetDescendants()

                        for k2, m in _next, Descendants, Descendants_2 do
                            if m:IsA("ImageLabel") then
                                v1 = TweenService
                                v2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                v1:Create(
                                    m,
                                    v2,
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                        end

                        shared.consolidatedRepairs[a1] = nil
                    end
                elseif u1181.hullNode.AssemblyLinearVelocity.Magnitude < 1 then
                    v4 = 0
                    v5 = 0

                    for i7, i52 in ipairs(v8.parts) do
                        v4 = v4 + math.clamp(i52:GetAttribute("Health"), 0, 9999)
                        v5 = v5 + i52:GetAttribute("TotalHealth")
                    end

                    v7 = v4 / v5 + 0.4
                    counterCrew = shared.counterCrew or shared.totalCrew
                    v6 = v7 * ((counterCrew + shared.otherRepairing + 1) * 2) * u1181.repairmult
                    v8.time2 = v8.time2 + a1_2 * v6
                    v8.rightGrad.Rotation = math.clamp(v8.time2 * 6, 0, 180)
                    v8.leftGrad.Rotation = math.clamp(v8.time2 * 6, 180, 360)

                    u12((60 - v8.time2) / v6)

                    if 60 <= v8.time2 then
                        u20:Disconnect()

                        gui = v8.gui
                        left = v8.left
                        right = v8.right

                        task.delay(
                            0.5,
                            function() -- Line: 751; upvalues: gui (val)
                                gui:Destroy()
                            end
                        )

                        for i8, i62 in ipairs(v8.parts) do
                            v1 = table.find(shared.currentlyrepairing, i62)

                            if v1 then
                                table.remove(shared.currentlyrepairing, v1)
                            end

                            _rModuleHandler = u1181._rModuleHandler
                            v3 = #shared.currentlyrepairing

                            _rModuleHandler:FireServer(i62, "Fix", v3)
                        end

                        for i9, i72 in ipairs(v8.repKeys) do
                            shared[i72] = false
                        end

                        TweenService:Create(
                            gui,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        TweenService:Create(
                            left,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        TweenService:Create(
                            right,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        _next = next
                        Descendants, Descendants_2 = gui:GetDescendants()

                        for k3, i82 in _next, Descendants, Descendants_2 do
                            if i82:IsA("ImageLabel") then
                                v1 = TweenService
                                v2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                v1:Create(
                                    i82,
                                    v2,
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                        end

                        shared.consolidatedRepairs[a1] = nil
                    end
                end
            end))

            table.insert(shared.repairConns, u20)
        end)

        return
    end

    if not table.find(v1.parts, a2) then
        table.insert(v1.parts, a2)
    end

    if not table.find(v1.repKeys, a3) then
        table.insert(v1.repKeys, a3)
    end

    if not table.find(shared.currentlyrepairing, a2) then
        table.insert(shared.currentlyrepairing, a2)
    end

    v1.time2 = 0
end

local function getConsolidateGroup(a1) -- Line: 779; upvalues: u1612 (val)
    for i, v in ipairs(u1612) do
        if string.find(a1, v) then
            return v
        end
    end

    return nil
end

local function repairFuncs(a1)
    -- Line: 788
    -- upvalues: repair_ref (val), getConsolidateGroup (val), repairStuffConsolidated (val), u1181 (val), u1636 (val)
    -- upvalues: TweenService (val)
    if (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
        shared.repairing = true
        task.defer(function()
            -- Line: 791
            -- upvalues: repair_ref (upval), a1 (val), getConsolidateGroup (upval), repairStuffConsolidated (upval)
            -- upvalues: u1181 (upval), u1636 (upval), TweenService (upval)
            local v1, v2

            for k, v in pairs(repair_ref) do
                v1 = not (v.nameMatch ~= "find") and string.find(a1.Name, k)
                    or a1.Name == k

                if v1 then
                    if v.checkHealth ~= "zero" then
                        v1 = (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                    else
                        v1 = true

                        if not ((a1:GetAttribute("Health")) <= 0) then
                            v1 = (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                        end
                    end

                    if v1 then
                        if not v.usesPartRef then
                            sharedKey = v.sharedKey
                        else
                            local sharedKey = (v.prefix or k)
                                .. (a1:GetAttribute("PartRef")) .. "Repairing"

                            if shared[sharedKey] == nil then
                                shared[sharedKey] = false
                            end
                        end

                        if shared[sharedKey] == false then
                            shared[sharedKey] = true

                            if not v.dynamicImg then
                                img = v.img
                            else
                                local img = v.dynamicImg(a1)

                                if not img then
                                    img = v.img
                                end
                            end

                            v2 = getConsolidateGroup(a1.Name)

                            if not v2 then
                                local u94 = a1
                                task.defer(function()
                                    -- Line: 579
                                    -- upvalues: u1181 (upval), sharedKey (val), img (val), u1636 (upval), u94 (val)
                                    -- upvalues: TweenService (upval)
                                    if not u1181.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not sharedKey:find("Tire") then
                                            return false
                                        end

                                        local u20, u21, u22, u23, u24, u25 = shared.makeRepairGui(img)
                                        local RunService = game:GetService("RunService")
                                        local u31 = 0
                                        local u32 = nil
                                        local u38 = u1636[u94.Name] == true

                                        if not table.find(shared.currentlyrepairing, u94) then
                                            table.insert(shared.currentlyrepairing, u94)
                                        end

                                        u32 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 593
                                            -- upvalues: u94 (upval), u32 (ref), sharedKey (upval), u20 (val), u38 (val)
                                            -- upvalues: u1181 (upval), u31 (ref), u23 (val), u24 (val), u25 (val)
                                            -- upvalues: TweenService (upval), u22 (val), u21 (val)
                                            local Descendants, Descendants_2, _next, counterCrew, v1, v2, v3, v4

                                            if (u94:GetAttribute("Health")) == u94:GetAttribute("TotalHealth") then
                                                u32:Disconnect()

                                                shared[sharedKey] = false
                                                u20:Destroy()

                                                if table.find(shared.currentlyrepairing, u94) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u94))
                                                end

                                                return
                                            end

                                            if u38 then
                                                v3 = 0.4
                                                    + (math.clamp(u94:GetAttribute("Health"), 0, 9999))
                                                        / u94:GetAttribute("TotalHealth")
                                                counterCrew = shared.counterCrew or shared.totalCrew
                                                v2 = v3 * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * u1181.repairmult
                                                u31 = u31 + a1 * v2
                                                u23.Rotation = math.clamp(u31 * 6, 0, 180)
                                                u24.Rotation = math.clamp(u31 * 6, 180, 360)

                                                u25((60 - u31) / v2)

                                                if u31 >= 60 then
                                                    u32:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 613; upvalues: u20 (upval)
                                                            u20:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u94) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u94))
                                                    end

                                                    u1181._rModuleHandler:FireServer(u94, "Fix", #shared.currentlyrepairing)

                                                    shared[sharedKey] = false
                                                    TweenService:Create(
                                                        u20,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u21,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    _next = next
                                                    Descendants, Descendants_2 = u20:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v1,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            elseif u1181.hullNode.AssemblyLinearVelocity.Magnitude < 1 then
                                                v3 = 0.4
                                                    + (math.clamp(u94:GetAttribute("Health"), 0, 9999))
                                                        / u94:GetAttribute("TotalHealth")
                                                counterCrew = shared.counterCrew or shared.totalCrew
                                                v2 = v3 * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * u1181.repairmult
                                                u31 = u31 + a1 * v2
                                                u23.Rotation = math.clamp(u31 * 6, 0, 180)
                                                u24.Rotation = math.clamp(u31 * 6, 180, 360)

                                                u25((60 - u31) / v2)

                                                if u31 >= 60 then
                                                    u32:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 613; upvalues: u20 (upval)
                                                            u20:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u94) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u94))
                                                    end

                                                    u1181._rModuleHandler:FireServer(u94, "Fix", #shared.currentlyrepairing)

                                                    shared[sharedKey] = false
                                                    TweenService:Create(
                                                        u20,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u21,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    _next = next
                                                    Descendants, Descendants_2 = u20:GetDescendants()

                                                    for k2, i in _next, Descendants, Descendants_2 do
                                                        if i:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                i,
                                                                v1,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u32)
                                    end
                                end)
                            else
                                repairStuffConsolidated(v2, a1, sharedKey, img)
                            end
                        end
                    end
                end
            end
        end)
    end
end

local _shared_3 = shared

function _shared_3.repairFunc() -- Line: 824; upvalues: repairFuncs (val)
    if shared.onFire then
        return
    end

    local _next = next
    local repairMods = shared.repairMods

    for k, v in _next, repairMods do
        repairFuncs(v)
    end
end

u1181.inputModule.holdToRepair(u1181.hm, u1181.chassis)

local FireDoT = game.ReplicatedStorage:WaitForChild("FireDoT", 5)
u1181._heliBurning = {}

local function makeFireLabel() -- Line: 841; upvalues: u1181 (val)
    local ownNotif = u1181.player.PlayerGui:FindFirstChild("ownNotif")

    if ownNotif and not ownNotif:FindFirstChild("FireLabel") then
        if (u1181.UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
            shared.makeRepairButton("Press <b>Ⓧ</b> to put out fire", "FireLabel")
            return
        end

        shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Press <b>6</b> to put out fire" else "Tap to put out fire", "FireLabel")
    end
end

local function clearRepairPrompts() -- Line: 852; upvalues: u1181 (val)
    local v1
    local ownNotif = u1181.player.PlayerGui:FindFirstChild("ownNotif")

    if not ownNotif then
        return
    end

    for i, v in ipairs({"RepairLabel", "UnRepairLabel", "OtherRepairLabel", "UnOtherRepairLabel"}) do
        v1 = ownNotif:FindFirstChild(v)

        if v1 then
            if v == "UnOtherRepairLabel" then
                u1181._rModuleHandler:FireServer("sr")
                game.ReplicatedStorage.yoomY:FireServer(false)
            end

            v1:Destroy()
        end
    end

    if shared.repairInputConns then
        local _next = next
        local repairInputConns = shared.repairInputConns

        for k, i2 in _next, repairInputConns do
            i2:Disconnect()
        end
    end
end

local function spreadFire(a1, a2) -- Line: 872; upvalues: u1181 (val), FireDoT (val)
    local v1

    for k, v in next, u1181.hm do
        if v ~= a1
            and v.Name ~= "Cannon"
            and not string.find(v.Name, "Track")
            and not string.find(v.Name, "Wheel")
            and v.Name ~= "APS"
            and v.Name ~= "APS Radar"
            and v.Name ~= "LWS"
            and v.Name ~= "MAW"
            and v.Name ~= "IRCM"
            and v.Name ~= "Radar"
            and v.Name ~= "Secondary"
            and (a1.Position - v.Position).Magnitude < a2 then
            v1 = math.clamp((a1.Position - v.Position).Magnitude ^ -1, 0, 1)
            FireDoT:FireServer(v, v1)
        end
    end

    for k2, i in next, u1181.cm do
        if (a1.Position - i.Position).Magnitude < a2 then
            v1 = math.clamp((a1.Position - i.Position).Magnitude ^ -1, 0, 1)
            FireDoT:FireServer(i, v1)
        end
    end
end

local function startFire(a1)
    -- Line: 900
    -- upvalues: u1181 (val), clearRepairPrompts (val), makeFireLabel (val), spreadFire (val)
    if u1181._heliBurning[a1] then
        return
    end

    u1181._heliBurning[a1] = true
    shared.onFire = true

    pcall(shared.stopRep)
    clearRepairPrompts()
    makeFireLabel()

    task.spawn(function() -- Line: 908; upvalues: a1 (val), u1181 (upval), spreadFire (upval)
        local v1 = 0

        while a1:GetAttribute("Fire") == 1 do
            if u1181.chassis:GetAttribute("Dead") == true
                or not u1181.chassis:IsDescendantOf(workspace) then
                break
            end

            v1 = v1 + 0.3
            spreadFire(a1, v1)
            task.wait(0.3)
        end

        u1181._heliBurning[a1] = nil

        if next(u1181._heliBurning) == nil then
            shared.onFire = false
            local ownNotif = u1181.player.PlayerGui:FindFirstChild("ownNotif")
            local FireLabel = ownNotif and ownNotif:FindFirstChild("FireLabel")

            if FireLabel then
                FireLabel:Destroy()

                local _next = next
                local putOutFireConns = shared.putOutFireConns

                for k, v in _next, putOutFireConns do
                    v:Disconnect()
                end
            end
        end
    end)
end

local _next_3 = next
local v9 = nil

for k5, i6 in _next_3, u1181.hm, v9 do
    if i6:GetAttribute("Fire") == 1 then
        startFire(i6)
    end

    ;(i6:GetAttributeChangedSignal("Fire")):Connect(function() -- Line: 939; upvalues: i6 (val), startFire (val)
        if i6:GetAttribute("Fire") == 1 then
            startFire(i6)
        end
    end)
end

function u1181.findPerpendicularPoint(a1, a2, a3) -- Line: 947
    local v1 = a2 - a1
    local v2 = a3 - a1
    local Unit = v1.Unit

    return a1 + Unit * math.clamp(v2:Dot(Unit), 0, v1.Magnitude)
end

u1181.rocketReloading = false
u1181.allowedSpeed = true
local _shared_4 = shared
local mobileWire = shared.mobileWire or {}
_shared_4.mobileWire = mobileWire

local function wireGunFlag(a1, a2) -- Line: 963; upvalues: TweenService (val)
    local THEME = game.ReplicatedStorage:FindFirstChild("THEME")

    local function release() -- Line: 969; upvalues: TweenService (upval), a1 (val), a2 (val)
        TweenService:Create(
            a1,
            TweenInfo.new(0.1),
            {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
        ):Play()

        a2(false)
    end

    table.insert(
        shared.gunConns,
        (a1.MouseButton1Down:Connect(function()
            -- Line: 965
            -- upvalues: THEME (val), TweenService (upval), a1 (val), a2 (val)
            if THEME then
                TweenService:Create(
                    a1,
                    TweenInfo.new(0.1),
                    {BackgroundColor3 = THEME.Value}
                ):Play()
            end

            a2(true)
        end))
    )

    table.insert(shared.gunConns, (a1.MouseButton1Up:Connect(release)))
    table.insert(shared.gunConns, (a1.MouseLeave:Connect(release)))
end

local mobileWire_2 = shared.mobileWire

function mobileWire_2.fireMain(a1) -- Line: 977; upvalues: wireGunFlag (val), u1181 (val)
    wireGunFlag(
        a1,
        function(a1) -- Line: 977; upvalues: u1181 (upval)
            u1181.mouseDown = a1
        end
    )
end

local mobileWire_3 = shared.mobileWire

function mobileWire_3.fireSecondary(a1) -- Line: 978; upvalues: wireGunFlag (val), u1181 (val)
    wireGunFlag(
        a1,
        function(a1) -- Line: 978; upvalues: u1181 (upval)
            u1181.isSpacePressed = a1
        end
    )
end

local mobileWire_4 = shared.mobileWire

function mobileWire_4.fireMissile(a1) -- Line: 979; upvalues: wireGunFlag (val), u1181 (val)
    wireGunFlag(
        a1,
        function(a1) -- Line: 979; upvalues: u1181 (upval)
            u1181.isRKeyPressed = a1
        end
    )
end

local v10 = nil
local _next_4 = next
v3 = nil

for k6, i7 in _next_4, u1181.secondaryMissileTbl, v3 do
    if not v10
        or (tonumber((i7:GetAttribute("Order"))) or (1 / 0)) < (tonumber((v10:GetAttribute("Order"))) or (1 / 0)) then
        v10 = i7
    end
end

if v10 then
    require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout).markSupported(u1181.chassis, "fireMissile")

    local u607 = u1181.guiCreatorMS.createMissileGui(u1181.frameBox, v10.Config.Shells:FindFirstChildWhichIsA("Folder"))
    local u608 = false

    if shared.isMobile then
        task.spawn(function() -- Line: 996; upvalues: u1181 (val), TweenService (val)
            local v1
            local MobileLayout = require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout)

            MobileLayout.ensureContainer(u1181.plr)

            local fireMissile = MobileLayout.instancesFor("fireMissile")

            if fireMissile == nil then
                fireMissile = {false}
            end

            local v2 = nil
            local v3 = nil

            for i, j in fireMissile, v2, v3 do
                local u32 = u1181.guiCreatorMS.createMobileRktButton(u1181.plr)

                if j then
                    MobileLayout.applyGeometry(u32, j, i)
                end

                v1 = u32.MouseButton1Down:Connect(function()
                    -- Line: 1004
                    -- upvalues: TweenService (upval), u32 (val), u1181 (upval)
                    debug.profilebegin("MobileRktButtonDown")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {
                            BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                        }
                    ):Play()

                    u1181.isRKeyPressed = true
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseButton1Up:Connect(function()
                    -- Line: 1012
                    -- upvalues: TweenService (upval), u32 (val), u1181 (upval)
                    debug.profilebegin("MobileRktButtonUp")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1181.isRKeyPressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseLeave:Connect(function()
                    -- Line: 1020
                    -- upvalues: TweenService (upval), u32 (val), u1181 (upval)
                    debug.profilebegin("MobileRktButtonLeave")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1181.isRKeyPressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)
            end
        end)
    end

    v3 = u607.MouseButton1Down:Connect(function() -- Line: 1031; upvalues: u608 (ref), u1181 (val)
        local v1
        debug.profilebegin("MissileButtonDown")

        u608 = true

        while u608 do
            debug.profilebegin("MissileButtonLoop")

            if not u1181.chassis:IsDescendantOf(workspace) then
                return
            end

            if u1181.rocketReloading or not u1181.allowedSpeed then
                task.wait()
            else
                u1181.rocketReloading = true
                v1 = u1181.getSecondaryATGMSalvoDelay()

                u1181.fireSecondaryATGM("ATGM")
                task.wait(v1)

                u1181.rocketReloading = false
            end

            debug.profileend()
        end

        debug.profileend()
    end)
    local v11 = u1181.runservice.Heartbeat:Connect(function(a1) -- Line: 1051; upvalues: u1181 (val), u607 (val)
        debug.profilebegin("MissileHeartbeat")

        if u1181.chassis and u1181.chassis.PrimaryPart then
            if u1181.chassis:GetAttribute("Dead") == true then
                return
            end

            if not (u1181.chassis.PrimaryPart.AssemblyLinearVelocity.Magnitude
                <= u1181.maxSpeed) then
                u1181.allowedSpeed = false
                u607.BackgroundTransparency = 0.5
                u607.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            else
                u1181.allowedSpeed = true
                u607.BackgroundTransparency = 0.7
                u607.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            end
        end

        debug.profileend()
    end)

    table.insert(shared.gunConns, v11)

    v11 = u607.MouseButton1Up:Connect(function() -- Line: 1074; upvalues: u608 (ref)
        debug.profilebegin("MissileButtonUp")

        u608 = false
        debug.profileend()
    end)
    table.insert(shared.gunConns, v3)
    table.insert(shared.gunConns, v11)

    local function reloadGui(a1) -- Line: 1083; upvalues: u1181 (val), TweenService (val)
        u1181.SATGMRight.Rotation = 0
        u1181.SATGMLeft.Rotation = 180
        u1181.frameSecondaryATGM.Left.ImageLabel.ImageTransparency = 0
        u1181.frameSecondaryATGM.Right.ImageLabel.ImageTransparency = 0

        TweenService:Create(
            u1181.SATGMRight,
            TweenInfo.new(a1 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Rotation = 180}
        ):Play()

        task.delay(
            a1 / 2,
            function() -- Line: 1089; upvalues: TweenService (upval), u1181 (upval), a1 (val)
                TweenService:Create(
                    u1181.SATGMLeft,
                    TweenInfo.new(a1 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = 360}
                ):Play()
            end
        )

        task.delay(
            a1,
            function() -- Line: 1092; upvalues: TweenService (upval), u1181 (upval)
                TweenService:Create(
                    u1181.frameSecondaryATGM.Right.ImageLabel,
                    TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageTransparency = 1}
                ):Play()

                TweenService:Create(
                    u1181.frameSecondaryATGM.Left.ImageLabel,
                    TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageTransparency = 1}
                ):Play()
            end
        )
    end

    u1181.salvo.onReload = reloadGui
    v3 = (u1181.rs.yonkshoo.OnClientEvent:Connect(function(a1) -- Line: 1099; upvalues: u1181 (val), reloadGui (val)
        debug.profilebegin("yonkshooEvent")

        if not a1 then
            reloadGui(u1181.reloadTime)

            task.delay(
                u1181.reloadTime,
                function() -- Line: 1107; upvalues: u1181 (upval)
                    u1181.secondaryATGMReloaded = true
                end
            )

            debug.profilebegin("MissileReloadLoop")

            for k, v in next, u1181.secondaryMissileTbl do
                if not u1181.salvo.of(k) then
                    task.delay(
                        v:GetAttribute("ReplenishTime"),
                        function() -- Line: 1113; upvalues: u1181 (upval), k (val)
                            u1181.secondaryMissileTblReload[k] = false
                        end
                    )
                end
            end

            debug.profileend()
        elseif not u1181.salvo.spent(a1) then
            u1181.secondaryMissileTblReload[a1] = false
        end

        debug.profileend()
    end))

    table.insert(shared.gunConns, v3)

    local __G_2 = _G

    function __G_2.firerockets() -- Line: 1124; upvalues: u1181 (val)
        u1181.isRKeyPressed = not u1181.isRKeyPressed
    end
end

u1181.reloadingGuns = {}
u1181.clipReloading = {}

if 0 < u1181.secondaryCtr then
    local Parent, clips, v12, v13, v14, v15, v16, v17
    require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout).markSupported(u1181.chassis, "fireSecondary")

    if shared.isMobile then
        task.spawn(function() -- Line: 1137; upvalues: u1181 (val), TweenService (val)
            local v1
            local MobileLayout = require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout)

            MobileLayout.ensureContainer(u1181.plr)

            local fireSecondary = MobileLayout.instancesFor("fireSecondary")

            if fireSecondary == nil then
                fireSecondary = {false}
            end

            local v2 = nil
            local v3 = nil

            for i, j in fireSecondary, v2, v3 do
                local u32 = u1181.guiCreatorMS.createMobileMGButton(u1181.plr)

                if j then
                    MobileLayout.applyGeometry(u32, j, i)
                end

                v1 = u32.MouseButton1Down:Connect(function()
                    -- Line: 1145
                    -- upvalues: TweenService (upval), u32 (val), u1181 (upval)
                    debug.profilebegin("MobileMGButtonDown")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {
                            BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                        }
                    ):Play()

                    u1181.isSpacePressed = true
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseButton1Up:Connect(function()
                    -- Line: 1153
                    -- upvalues: TweenService (upval), u32 (val), u1181 (upval)
                    debug.profilebegin("MobileMGButtonUp")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1181.isSpacePressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)

                v1 = u32.MouseLeave:Connect(function()
                    -- Line: 1161
                    -- upvalues: TweenService (upval), u32 (val), u1181 (upval)
                    debug.profilebegin("MobileMGButtonLeave")

                    TweenService:Create(
                        u32,
                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                    ):Play()

                    u1181.isSpacePressed = false
                    debug.profileend()
                end)
                table.insert(shared.gunConns, v1)
            end
        end)
    end

    v10 = u1181.guiCreatorMS.createSecondaryGui(u1181.frameBox)
    local u693 = false

    debug.profilebegin("SecondaryGunGuiSetup")

    for k7, i8 in next, u1181.secondaryGunBrickTbl do
        Parent = k7.Parent
        v12 = "Hull " .. k7.Parent.Config.GunCaliber.Value .. "mm"
        v13 = u1181.overheatGuns[Parent]
        v4 = u1181.overheatGuns[Parent]
        v5 = u1181.overheatGuns[Parent]
        v14, v15, v16, v17 = u1181.guiCreatorMS.createIndividualMGGui(u1181.frameBox.Parent.MGBar, k7.Parent, v12, u1181.clipReloading)
        v13[3] = v14
        v4[4] = v15
        v5[5] = v16
        cliplbl = v17
        clips = shared.clips
        clips[Parent] = {Parent:GetAttribute("Clips") or 0, cliplbl, false}
    end

    debug.profileend()

    v2 = v10.MouseButton1Down:Connect(function() -- Line: 1188; upvalues: u693 (ref), u1181 (val)
        debug.profilebegin("SecondaryButtonDown")

        u693 = true

        while u693 do
            debug.profilebegin("SecondaryButtonLoop")

            if not u1181.chassis:IsDescendantOf(workspace) then
                return
            end

            for k, v in next, u1181.secondaryGunBrickTbl do
                task.spawn(u1181.fireSecondary, k.Parent, v)
            end

            task.wait()
            debug.profileend()
        end

        debug.profileend()
    end)
    v3 = v10.MouseButton1Up:Connect(function() -- Line: 1203; upvalues: u693 (ref)
        debug.profilebegin("SecondaryButtonUp")

        u693 = false
        debug.profileend()
    end)

    table.insert(shared.gunConns, v2)
    table.insert(shared.gunConns, v3)

    local __G_3 = _G

    function __G_3.firesecondary() -- Line: 1212; upvalues: u1181 (val)
        if _G.controllingdrone then
            u1181.isSpacePressed = false
            return
        end

        u1181.isSpacePressed = not u1181.isSpacePressed
    end
end

require(script:WaitForChild("ShellEject")).init(u1181)
require(script:WaitForChild("Functions")).init(u1181)
require(script:WaitForChild("Fire")).init(u1181)
require(script:WaitForChild("Visual")).init(u1181)
u1681.holdXRay(u1181.xRayPartsNormal, u1181.xRayPartsModules, u1181.cm, u1181.xRayPartsNormalT, u1181.xRayPartsModulesT)
u1181.guiCreatorMS.createXRayGui(u1181.frameBox, u1181.xRayPartsNormal, u1181.xRayPartsModules, u1181.crewAttr, u1181.xRayPartsNormalT, u1181.xRayPartsModulesT, true)
u1181.guiCreatorMS.createHoverGui(u1181.frameBox)

u1181.opticsModel = u1181.chassis
u1181.lighting = require(script:WaitForChild("Lighting"))

u1181.lighting.init(u1181)

u1181.hasthermals = false
u1181.hasnvd = false
u1181.thermals = u1181.chassis:GetAttribute("Thermals")

if u1181.thermals then
    if not (1 <= u1181.thermals) or not (u1181.thermals <= 3) then
        warn("THERMAL GEN OUT OF RANGE")
    else
        u1181.hasthermals = true
        u1181.guiCreatorMS.createThermalsGui(u1181.frameBox)
    end
end

u1181.nightvision = u1181.chassis:GetAttribute("NightVision")

if u1181.nightvision then
    if not (1 <= u1181.nightvision) or not (u1181.nightvision <= 3) then
        warn("NIGHT VISION GEN OUT OF RANGE")
    else
        u1181.hasnvd = true
        u1181.guiCreatorMS.createNightVisionGui(u1181.frameBox)
    end
end

local Attribute = u1181.chassis:GetAttribute("ThirdPersonNVD")
local hasnvd = u1181.hasnvd and Attribute ~= false
u1181.thirdpersonnvd = hasnvd

if u1181.hasthermals or u1181.hasnvd then
    local u905 = nil
    local u906 = nil
    local u907 = nil
    local u908 = nil

    local function thermalsOwnsView() -- Line: 1268
        return shared.zoomed.Value and not shared.BToggle
    end

    local function nvdOwnsView() -- Line: 1272; upvalues: u1181 (val)
        if shared.BToggle then
            return false
        end

        if shared.zoomed.Value then
            return not u1181.hasthermals
        end

        return u1181.thirdpersonnvd == true
    end

    local __G_4 = _G

    function __G_4.thermals(a1) -- Line: 1280; upvalues: u1181 (val), u905 (ref), u906 (ref)
        if not u1181.hasthermals then
            return
        end

        local Value = shared.zoomed.Value and not shared.BToggle

        if not Value and u1181.hasnvd then
            return
        end

        if a1 then
            shared.Thermals = not shared.Thermals
            u1181.inputModule.toggleThermals(u1181.chassis, u1181.thermals)

            return
        end

        if _G.keybindSystem:isActionActive("thermals") then
            u905 = tick()
            u906 = shared.Thermals
            shared.Thermals = true

            u1181.inputModule.toggleThermals(u1181.chassis, u1181.thermals)

            return
        end

        if u905 then
            if not (tick() - u905 < 0.3) then
                shared.Thermals = false
            else
                shared.Thermals = not u906
            end

            u1181.inputModule.toggleThermals(u1181.chassis, u1181.thermals)

            u905 = nil
        end
    end

    local __G_5 = _G

    function __G_5.nightvision(a1) -- Line: 1310; upvalues: u1181 (val), u907 (ref), u908 (ref)
        if not u1181.hasnvd
            or not (if not shared.BToggle then
                if not shared.zoomed.Value then
                    u1181.thirdpersonnvd == true
                else
                    not u1181.hasthermals
            else
                false) then
            return
        end

        if a1 then
            shared.NightVision = not shared.NightVision
            u1181.inputModule.toggleNightVision(u1181.chassis, u1181.nightvision)

            return
        end

        if _G.keybindSystem:isActionActive("nightvision") then
            u907 = tick()
            u908 = shared.NightVision
            shared.NightVision = true

            u1181.inputModule.toggleNightVision(u1181.chassis, u1181.nightvision)

            return
        end

        if u907 then
            if not (tick() - u907 < 0.3) then
                shared.NightVision = false
            else
                shared.NightVision = not u908
            end

            u1181.inputModule.toggleNightVision(u1181.chassis, u1181.nightvision)

            u907 = nil
        end
    end

    local u916 = nil
    u916 = (u1181.runservice.Heartbeat:Connect(function() -- Line: 1341; upvalues: u1181 (val), u916 (ref)
        if u1181.chassis and u1181.chassis.Parent then
            if u1181.chassis:GetAttribute("Dead") then
                if u1181.hasthermals then
                    u1181.lighting.thermal_f(u1181, true)
                end

                if u1181.hasnvd then
                    u1181.lighting.nvd_f(u1181, true)
                end

                return
            end

            if u1181.hasthermals then
                u1181.lighting.thermal_f(u1181)
            end

            if u1181.hasnvd then
                u1181.lighting.nvd_f(u1181)
            end

            return
        end

        u916:Disconnect()
    end))

    table.insert(shared.heliConns, u916)

    u1181.chassis.Destroying:Once(function() -- Line: 1367; upvalues: u1181 (val)
        local _shared = shared
        local _shared_2 = shared
        _shared.Thermals = false
        _shared_2.NightVision = false

        pcall(function() -- Line: 1369; upvalues: u1181 (upval)
            u1181.lighting.thermal_f(u1181, true)
        end)

        pcall(function() -- Line: 1370; upvalues: u1181 (upval)
            u1181.lighting.nvd_f(u1181, true)
        end)
    end)
end

local UserInputService = game:GetService("UserInputService")
local TweenService_2 = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local u957 = nil
local u958 = nil
local u959 = 0

local function clearHold(a1)
    -- Line: 1383
    -- upvalues: u957 (ref), u959 (ref), u958 (ref), TweenService_2 (val), u1181 (val)
    if u957 then
        u957:Disconnect()

        u957 = nil
    end

    u959 = 0

    if u958 then
        local v1
        local u9 = u958
        u958 = nil

        for i, v in ipairs({u9, u9:FindFirstChildOfClass("Frame")}) do
            if v then
                v1 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
                TweenService_2:Create(
                    v,
                    v1,
                    {BackgroundTransparency = 1}
                ):Play()
            end
        end

        local TextLabel = u9:FindFirstChildOfClass("TextLabel")

        if TextLabel then
            TweenService_2:Create(
                TextLabel,
                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                {TextTransparency = 1}
            ):Play()
        end

        task.delay(
            0.25,
            function() -- Line: 1401; upvalues: u9 (val)
                u9:Destroy()
            end
        )
    end

    if a1 then
        u1181.bailOut()
    end
end

v4 = UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 1410
    -- upvalues: u958 (ref), u1181 (val), PlayerGui (val), u959 (ref), u957 (ref), RunService (val), clearHold (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.J then
        if not u958 and not _G.controllingdrone then
            if u1181.chassis and not u1181.chassis:GetAttribute("Dead") then
                local ownNotif = PlayerGui:FindFirstChild("ownNotif")

                if not ownNotif then
                    return
                end

                u958 = Instance.new("Frame", ownNotif)
                local v1 = Instance.new("UICorner", u958)
                v1.CornerRadius = UDim.new(0.1, 0)
                u958.Name = "jframe"
                u958.Size = UDim2.new(0.2, 0, 0.05, 0)
                u958.AnchorPoint = Vector2.new(0.5, 0.5)
                u958.Position = UDim2.new(0.5, 0, 0.5, 0)
                u958.BackgroundTransparency = 0.5
                u958.BorderSizePixel = 0
                u958.BackgroundColor3 = Color3.new(0, 0, 0)
                local u66 = Instance.new("Frame", u958)
                u66.Size = UDim2.new(0, 0, 1, 0)
                u66.BackgroundTransparency = 0.5
                u66.BorderSizePixel = 0
                u66.BackgroundColor3 = Color3.new(1, 0.290196, 0.290196)
                v1:Clone().Parent = u66
                v1 = Instance.new("TextLabel", u958)
                v1.Size = UDim2.new(1, 0, 1, 0)
                v1.BackgroundTransparency = 1
                v1.TextColor3 = Color3.new(1, 1, 1)
                v1.BorderSizePixel = 0
                v1.TextScaled = true
                v1.Font = Enum.Font.Gotham
                v1.Text = "Hold J to bail out"
                v1.ZIndex = 3
                u959 = 0
                u957 = RunService.Heartbeat:Connect(function(a1)
                    -- Line: 1452
                    -- upvalues: u1181 (upval), clearHold (upval), u959 (upval), u66 (val)
                    if u1181.chassis and not u1181.chassis:GetAttribute("Dead") then
                        u959 = u959 + a1
                        u66.Size = UDim2.new(math.clamp(u959 / 3, 0, 1), 0, 1, 0)

                        if u959 >= 3 then
                            clearHold(true)
                        end

                        return
                    end

                    clearHold(false)
                end)
            end
        end
    end
end)
v5 = UserInputService.InputEnded:Connect(function(a1) -- Line: 1465; upvalues: clearHold (val)
    if a1.KeyCode == Enum.KeyCode.J then
        clearHold(false)
    end
end)

table.insert(shared.heliConns, v4)
table.insert(shared.heliConns, v5)

v3 = ((game:GetService("ReplicatedStorage")):WaitForChild("Crashed")).Event:Once(function()
    -- Line: 1477
    -- upvalues: u1181 (val)
    u1181.bailOut()
end)
table.insert(shared.heliConns, v3)

v3 = (ReplicatedStorage_2:WaitForChild("heliscout")).Event:Connect(function() -- Line: 1483; upvalues: u1681 (val)
    u1681.scoutTarget()
end)
table.insert(shared.heliConns, v3)

return u1181