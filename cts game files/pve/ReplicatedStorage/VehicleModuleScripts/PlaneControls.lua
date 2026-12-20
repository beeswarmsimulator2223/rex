-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.PlaneControls
-- Decompile time: 124.53 ms

local _shared_15, _shared_16, prefix, repairDepth, v1, v2, v3, v4, v5, v6
local u999 = {}
u999.plr = game:GetService("Players").LocalPlayer
u999.player = u999.plr
u999.mouse = u999.plr:GetMouse()
u999.hml = {
    "Fuselage",
    "Rotors",
    "Tail",
    "Transmission",
    "Cooling System",
    "Engine",
    "Fuel Tank",
    "Avionics",
    "Wing",
    "Elevator",
    "Rudder",
    "Aileron",
    "Flap",
    "Prop",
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
u999.repairmult = 2
u999.repairCrewFloor = 3
u999.ts = TweenService
u999.runservice = game:GetService("RunService")
u999.rs = game:GetService("ReplicatedStorage")
u999.cs = game:GetService("CollectionService")
u999.UserInputService = game:GetService("UserInputService")
u999.chassis = workspace.Vehicles:WaitForChild((("Chassis%*"):format(u999.plr.Name)))
u999.hullNode = u999.chassis.PrimaryPart
u999._rModuleHandler = u999.rs:WaitForChild("ModuleHandler", 5)

require(script:WaitForChild("Globals"))(u999)

u999.Trajectory = require(u999.rs.VehicleModuleScripts.Trajectory)
u999.CasingTypes = u999.rs.VehicleModuleScripts.CasingTypes
u999.moduleTable = require(u999.rs:WaitForChild("module_tbl"))
u999.crewTable = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
u999.shakeModule = require(u999.rs.VehicleModuleScripts.CamShakeGun)
u999.guiCreatorMS = require(u999.rs.VehicleModuleScripts.GuiCreator)
u999.frameBox = (u999.plr.PlayerGui:WaitForChild("SSG")):WaitForChild("FrameBox")
u999.shellsTable = {}
u999.MiscCtrlTbl = {}
u999.origReloadTime = 5
u999.ReloadTime = u999.origReloadTime
u999.reloadMultActual = 1
u999.maxSpeed = (1 / 0)
u999.heatRot = 0
u999.overHeated = false
u999.isSpacePressed = false
u999.processedforcebailevent = false
u999.frameBox.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local repair_ref = require(script:WaitForChild("repair_ref"))
u999.playown = true
u999.playstep = {}
u999.make = 4
local u158 = RaycastParams.new()

function u999.segmentRay(a1, a2, a3, a4) -- Line: 82; upvalues: u999 (val), u158 (val)
    if a3 and a4 then
        for k, v in pairs(u999.cs:GetTagged("SmokeObj")) do
            table.insert(a3, v)
        end
    end

    u158.ExcludeInstances = a3 or {}
    local v1 = a2 - a1
    local v2 = workspace:Raycast(a1, v1, u158)

    if v2 then
        return v2.Instance, v2.Position, a1, v1
    end

    return nil, a2, a1, v1
end

require(script:WaitForChild("Extra")).init(u999)
require(script:WaitForChild("VisualUpdate")).init(u999)

u999.flareMS = require(u999.rs.VehicleModuleScripts.Flare)
u999.countermeasureTbl = u999.flareMS.initCountermeasures(u999.chassis)
local Flare = u999.countermeasureTbl.Flare
local u1570 = 0

for i, j in Flare do
    u1570 = u1570 + (j.part:GetAttribute("Amount") or 0)
end

u999.guiCreatorMS.createRepairSG()
u999.guiCreatorMS.createFlareGui(u999.frameBox, u1570, u999.countermeasureTbl)

u999.inputModule = require(u999.rs.VehicleModuleScripts.Inputs)

local function paintFlareQty() -- Line: 118; upvalues: Flare (val), u999 (val), u1570 (ref)
    local v1 = 0

    for i, j in Flare do
        v1 = v1 + (j.part:GetAttribute("Amount") or 0)
    end

    local v2 = shared.barTile(u999.frameBox, "Flare")
    local Qty = v2 and v2:FindFirstChild("Qty")

    if Qty then
        Qty.Text = " " .. v1 .. "/" .. u1570
    end
end

local function fireFlares() -- Line: 130; upvalues: Flare (val), u999 (val)
    if #Flare == 0 then
        return
    end

    for i, j in Flare do
        if not j.part:GetAttribute("Bursting") then
            local u22 = j.part:GetAttribute("Burst") or 1
            local u28 = j.part:GetAttribute("Cooldown") or 1

            task.spawn(function() -- Line: 136; upvalues: j (val), u22 (val), u999 (upval), u28 (val)
                j.part:SetAttribute("Bursting", true)

                for i = 1, u22 do
                    u999.flareMS.launchFlare(j, u999.chassis, true, nil)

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

local v7 = shared.barTile(u999.frameBox, "Flare").MouseButton1Click:Connect(fireFlares)
local __G = _G

function __G.scout() -- Line: 155; upvalues: u999 (val)
    u999.inputModule.scoutTarget()
end

_G.flare = fireFlares

table.insert(shared.heliConns, v7)

u999.vm = {}
u999.hm = {}
u999.cm = {}

function u999.bailOut(a1) -- Line: 168; upvalues: u999 (val)
    if u999.chassis:GetAttribute("Dead") ~= true then
        if shared.fkeyhb then
            shared.fkeyhb:Disconnect()
        end

        if shared.fkeyhb2 then
            shared.fkeyhb2:Disconnect()
        end

        if shared.jkeyhb then
            shared.jkeyhb:Disconnect()
        end

        u999.rs.Bail:FireServer(u999.crewAttr, not (type(a1) ~= "string") and a1 or nil)
    end
end

u999.camera = workspace.CurrentCamera
u999.IRModule = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("IRModule"))

function u999.aimedObj(a1) -- Line: 181; upvalues: u999 (val)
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
        local v6 = u999.IRModule.getLockedTarget()

        if v6 then
            return v6, v6.Position, v6.CFrame:ToObjectSpace((CFrame.new(v6.Position)))
        end

        v6 = RaycastParams.new()

        for i = 1, 30 do
            v5 = u999.camera:ViewportPointToRay(u999.camera.ViewportSize.X / 2, u999.camera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)
            Position_3 = v1 or u999.camera.CFrame.Position
            v4 = v5.Direction * a1.MaxRange.Value * 3570 / 30
            v6.ExcludeInstances = {
                u999.chassis,
                workspace.VehiclesSim,
                workspace.Projectiles,
                (unpack((u999.cs:GetTagged("SmokeObj")))),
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

local function getPlayerFromChassis(a1) -- Line: 217
    debug.profilebegin("getPlayerFromChassis")

    local Owner = game.Players:FindFirstChild(a1:FindFirstChild("HullNode") and a1.HullNode:GetAttribute("Owner") or "")
        or game.Players:FindFirstChild((a1.Name:sub(8)))
            or a1:FindFirstChild("Owner") and a1.Owner.Value
    debug.profileend()

    return Owner
end

function u999.isDifferentTeamOrStudio(a1) -- Line: 227; upvalues: getPlayerFromChassis (val)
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
    local success = pcall(function() -- Line: 238; upvalues: u23 (ref)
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

require(script:WaitForChild("CoreCall"))(u999)

shared.ui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
shared.ui.IgnoreGuiInset = true
u999.modulesforlabels = {}
u999.gui = Instance.new("ScreenGui", u999.plr.PlayerGui)
u999.gui.IgnoreGuiInset = true
u999.gui.Name = "ViewPort"
u999.gui.DisplayOrder = 1

u999.gui:AddTag("dronehide")

u999.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local v8 = Instance.new("UIPadding", u999.gui)
v8.PaddingBottom = UDim.new(0, 10)
v8.PaddingLeft = UDim.new(0, 10)
v8.PaddingRight = UDim.new(0, 10)
v8.PaddingTop = UDim.new(0, 10)
v8 = Instance.new("Frame", u999.gui)
v8.ZIndex = 0
v8.Size = UDim2.new(0.35, 0, 0.35, 0)
v8.SizeConstraint = Enum.SizeConstraint.RelativeYY
v8.BackgroundColor3 = Color3.fromRGB()
v8.BackgroundTransparency = 1
v8.AnchorPoint = Vector2.new(0, 1)
v8.Position = UDim2.new(0, 0, 1, 0)
u999.xRayPartsNormal = {}
u999.xRayPartsNormalT = {}
u999.xRayPartsModules = {}
u999.xRayPartsModulesT = {}
shared.repairSpecialName = {}
u999.attachCrosshairTbl = {}
u999.ejectTbl = {}
u999.secondaryEjectTbl = {}
u999.mslCtr = 0
u999.secondaryMissileTbl = {}
u999.secondaryMissileTblReload = {}

debug.profilebegin("MissileSetup")

local _next = next
local Descendants, Descendants_2 = u999.chassis:GetDescendants()

for k2, v in _next, Descendants, Descendants_2 do
    if v:IsA("BasePart") then
        if v.Name == "Missile" or v.Name == "Bomb" then
            v7 = tonumber((v:GetAttribute("Order")))

            if not v7 or not v:FindFirstChild("GunBrick") then
                if v7 then
                    warn((("[PlaneControls] %* has Order %* but no GunBrick/Config -- not registered as a launcher"):format(v:GetFullName(), v7)))
                end
            elseif v:FindFirstChild("Config") then
                u999.secondaryMissileTbl[v7] = v
                u999.secondaryMissileTblReload[v7] = false
            elseif v7 then
                warn((("[PlaneControls] %* has Order %* but no GunBrick/Config -- not registered as a launcher"):format(v:GetFullName(), v7)))
            end
        end
    end
end

u999.salvo = require(u999.rs.VehicleModuleScripts.SalvoReload).client(u999, shared.gunConns)
shared.ui2 = v8
local u1409 = require(u999.rs.VehicleModuleScripts.Inputs)
u999.secondaryCtr = 0
u999.secondaryGunBrickTbl = {}
u999.overheatGuns = {}
local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
u999.haslws = false

function u999.makeCrosshair(a1, a2) -- Line: 328; upvalues: u999 (val)
    debug.profilebegin("makeCrosshair")

    local v1 = Instance.new("Attachment", u999.chassis.HullNode)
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

    if u999.turretModel and u999.turretModel:GetAttribute("noturret") then
        BillboardGui.Enabled = false
        v2.Visible = false
    end

    debug.profileend()

    return v1, BillboardGui
end

function u999.backblast(a1) -- Line: 358; upvalues: TweenService (val)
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

u999.guiCreatorMS.createTeamPing(u999.frameBox)

local _next_2 = next
local Descendants_3, Descendants_4 = u999.chassis:GetDescendants()

for k4, i5 in _next_2, Descendants_3, Descendants_4 do
    if i5:IsA("Beam") then
        table.insert(u999.beamTrax, i5)
    elseif i5.Name == "MiscAll" then
        table.insert(u999.MiscCtrlTbl, i5)
    elseif i5.Name == "VtSight" then
        table.insert(u999.VtHingeCtrlTbl, i5)
    elseif i5.Name == "HzSight" then
        table.insert(u999.HzHingeCtrlTbl, i5)
    end

    if not table.find(u999.crewTable, i5.Name) then
        if table.find(u999.hml, i5.Name) and i5:IsA("BasePart") then
            table.insert(u999.hm, i5)

            v1 = repair_ref[i5.Name]

            if v1 then
                table.insert(shared.repairMods, i5)

                if i5:GetAttribute("Health") and i5:GetAttribute("PartRef") then
                    prefix = v1.prefix or i5.Name
                    v2 = prefix .. i5:GetAttribute("PartRef")
                    shared[v2] = false

                    table.insert(shared.repairSpecialName, v2)
                end
            end
        end
    elseif i5:IsA("BasePart") then
        table.insert(u999.cm, i5)

        _shared_15 = shared
        _shared_15.totalCrew = _shared_15.totalCrew + 1
        _shared_16 = shared
        _shared_16.counterCrew = _shared_16.counterCrew + 1
    elseif table.find(u999.hml, i5.Name) and i5:IsA("BasePart") then
        table.insert(u999.hm, i5)

        v1 = repair_ref[i5.Name]

        if v1 then
            table.insert(shared.repairMods, i5)

            if i5:GetAttribute("Health") and i5:GetAttribute("PartRef") then
                prefix = v1.prefix or i5.Name
                v2 = prefix .. i5:GetAttribute("PartRef")
                shared[v2] = false

                table.insert(shared.repairSpecialName, v2)
            end
        end
    end

    if table.find(u999.moduleTable, i5.Name) and i5:IsA("BasePart") then
        table.insert(u999.vm, i5)
    end

    if not i5:IsA("BasePart") then
        if i5:IsA("Attachment") and i5.Name == "Eject" then
            if not i5:FindFirstChild("SecondaryGunBrick") then
                table.insert(u999.ejectTbl, i5)
            else
                table.insert(u999.secondaryEjectTbl, i5)
            end
        end
    elseif i5.Name == "Secondary" then
        u999.secondaryCtr = u999.secondaryCtr + 1
        v1 = i5.GunBrick.Attachment
        u999.secondaryGunBrickTbl[i5.GunBrick] = {v1.MuzzleFire, v1.MuzzleSmoke, v1.MuzzleLight, v1.MuzzleSparks}
        u999.overheatGuns[i5] = {0, false}
        v2, v3 = u999.makeCrosshair(Color3.fromRGB(255, 255, 255), i5.Config.GunCaliber.Value)

        table.insert(
            u999.attachCrosshairTbl,
            {v2, v3, i5}
        )
    elseif i5:IsA("Attachment") and i5.Name == "Eject" then
        if not i5:FindFirstChild("SecondaryGunBrick") then
            table.insert(u999.ejectTbl, i5)
        else
            table.insert(u999.secondaryEjectTbl, i5)
        end
    end

    if i5.Name == "AmmoCrate" and i5:GetAttribute("resources") and 0 < (i5:GetAttribute("resources")) then
        u999.guiCreatorMS.crate(i5, u999)
    end

    if i5.Name == "HealthCrate"
        and i5:GetAttribute("resources")
        and 0 < (i5:GetAttribute("resources")) then
        u999.guiCreatorMS.crate(i5, u999)
    end

    if i5.Name == "StructureCrate"
        and i5:GetAttribute("resources")
        and 0 < (i5:GetAttribute("resources")) then
        u999.guiCreatorMS.structures(i5, u999)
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
            or i5.Name == "Secondary" then
            v1 = (i5.Name:gsub(" ", "")) .. (i5:GetAttribute("PartRef")) .. "Repairing"
            shared[v1] = false

            table.insert(shared.repairSpecialName, v1)
        end
    end

    if i5:IsA("BasePart") and i5.Name == "MAW" then
        maw = require(script:WaitForChild("MAW"))
        maw.init(u999.chassis)

        v1 = "MAW" .. i5:GetAttribute("PartRef")
        shared[v1] = false

        table.insert(shared.repairSpecialName, v1)
    end

    if i5:IsA("BasePart") and i5.Name == "LWS" then
        u999.haslws = true
        lws = require(script:WaitForChild("LWS"))

        lws.init(u999.chassis, i5)

        v1 = "LWS" .. i5:GetAttribute("PartRef")
        shared[v1] = false

        table.insert(shared.repairSpecialName, v1)
    end

    if i5:IsA("BasePart") then
        if i5.Name == "Missile" then
            if tonumber((i5:GetAttribute("Order")))
                and i5:FindFirstChild("GunBrick")
                and i5:FindFirstChild("Config")
                and u999.secondaryMissileTbl[tonumber((i5:GetAttribute("Order")))] ~= i5 then
                table.insert(u999.secondaryMissileTbl, i5)
            end
        elseif i5.Name == "Bomb"
            and tonumber((i5:GetAttribute("Order")))
            and i5:FindFirstChild("GunBrick")
            and i5:FindFirstChild("Config")
            and u999.secondaryMissileTbl[tonumber((i5:GetAttribute("Order")))] ~= i5 then
            table.insert(u999.secondaryMissileTbl, i5)
        end
    end

    if i5.Name == "Radar" and i5:GetAttribute("Health") then
        v1, v2 = pcall(function() -- Line: 496; upvalues: u999 (val), i5 (val)
            require(script:WaitForChild("Radar")).init(u999, i5)
        end)

        if not v1 then
            warn(v2)
        end
    end

    if i5.Name == "Radio" and i5:GetAttribute("Health") then
        u999.guiCreatorMS.createScoutingGui(u999.frameBox)
    end

    if i5:IsA("BasePart") or i5:IsA("Part") or i5:IsA("UnionOperation") or i5:IsA("MeshPart") then
        if not i5:GetAttribute("TotalHealth") then
            if i5.Transparency ~= 1 then
                table.insert(u999.xRayPartsNormal, i5)
                table.insert(u999.xRayPartsNormalT, i5.Material)
            end
        elseif i5.Name ~= "Cannon" then
            table.insert(u999.xRayPartsModules, i5)
            table.insert(u999.xRayPartsModulesT, i5.Transparency)
            table.insert(shared.moduleParts, i5)
        end
    end
end

local u470 = {}
u470[1] = shared.hullParts
u470[2] = shared.hullPartsnont
u470[3] = shared.turretParts
u470[4] = shared.moduleParts
u470[5] = shared.gunParts
u470[6] = shared.clips
u470[7] = shared.ammoracktbl
u470[8] = shared.repairMods
u470[9] = u999.xRayPartsNormal
u470[10] = u999.xRayPartsNormalT
u470[11] = u999.xRayPartsModules
u470[12] = u999.xRayPartsModulesT
u470[13] = u999.secondaryMissileTbl
u470[14] = u999.secondaryGunBrickTbl

u999.chassis.Destroying:Once(function() -- Line: 533; upvalues: u470 (val), u999 (val)
    for i, v in ipairs(u470) do
        if type(v) == "table" then
            table.clear(v)
        end
    end

    if type(shared.mobileSupported) == "table"
        and shared.mobileSupported.chassis == u999.chassis then
        shared.mobileSupported = nil
    end
end)

u999.otherRepairers = {}
local v9 = game.ReplicatedStorage.yoomY.OnClientEvent:Connect(function(a1, a2) -- Line: 548; upvalues: u999 (val)
    if not u999.otherRepairers[a1] and a2 then
        u999.otherRepairers[a1] = a2
        local _shared = shared
        _shared.otherRepairing = _shared.otherRepairing + a2

        return
    end

    if u999.otherRepairers[a1] and not a2 then
        local _shared_2 = shared
        _shared_2.otherRepairing = math.max(shared.otherRepairing - u999.otherRepairers[a1], 0)
        u999.otherRepairers[a1] = nil
    end
end)

table.insert(shared.heliConns, v9)

local u514 = {}
local u515 = nil

local function repairMatch(a1) -- Line: 563; upvalues: repair_ref (val)
    local img, sharedKey, v1

    if a1:GetAttribute("Severed") then
        return nil
    end

    local v2 = a1

    for k, v in pairs(repair_ref) do
        if v.nameMatch == "find" and string.find(v2.Name, k) or v2.Name == k then
            if v.checkHealth ~= "zero" then
                v1 = (v2:GetAttribute("Health")) ~= v2:GetAttribute("TotalHealth")
            else
                v1 = true

                if not ((v2:GetAttribute("Health")) <= 0) then
                    v1 = (v2:GetAttribute("Health")) ~= v2:GetAttribute("TotalHealth")
                end
            end

            if not v1 then
                return nil
            end

            if not v.usesPartRef then
                sharedKey = v.sharedKey
            else
                sharedKey = (v.prefix or k) .. (v2:GetAttribute("PartRef")) .. "Repairing"

                if shared[sharedKey] == nil then
                    shared[sharedKey] = false
                end
            end

            img = v.dynamicImg and v.dynamicImg(v2) or v.img

            return sharedKey, img
        end
    end

    return nil
end

local function repairRate(a1) -- Line: 585; upvalues: u999 (val)
    local v1 = math.clamp(a1:GetAttribute("Health") or 0, 0, 9999)
    local v2 = a1:GetAttribute("TotalHealth") or 1
    local v3 = math.max(shared.counterCrew or shared.totalCrew or 0, u999.repairCrewFloor)

    return (0.4 + v1 / v2) * ((v3 + shared.otherRepairing + 1) * 2) * u999.repairmult
end

local function dropFromRepairing(a1) -- Line: 592
    local v1 = table.find(shared.currentlyrepairing, a1)

    if v1 then
        table.remove(shared.currentlyrepairing, v1)
    end
end

local function repairEntryDone(a1, a2) -- Line: 597; upvalues: u999 (val)
    shared[a1.key] = false
    local part = a1.part
    local v1 = table.find(shared.currentlyrepairing, part)

    if v1 then
        table.remove(shared.currentlyrepairing, v1)
    end

    if a2 then
        u999._rModuleHandler:FireServer(a1.part, "Fix", #shared.currentlyrepairing)
    end
end

local function resetRepairQueue() -- Line: 605; upvalues: u514 (val), u515 (ref)
    local part, v1

    for i, v in ipairs(u514) do
        part = v.part
        v1 = table.find(shared.currentlyrepairing, part)

        if v1 then
            table.remove(shared.currentlyrepairing, v1)
        end
    end

    table.clear(u514)

    u515 = nil
end

local function finishRepairRun(a1, a2) -- Line: 613; upvalues: u515 (ref), TweenService (val)
    local v1

    if a1.conn then
        a1.conn:Disconnect()
    end

    if u515 == a1 then
        u515 = nil
    end

    local gui = a1.gui

    if not a2 then
        gui:Destroy()
        return
    end

    TweenService:Create(
        a1.left,
        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
    ):Play()

    TweenService:Create(
        a1.right,
        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
    ):Play()

    TweenService:Create(
        gui,
        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        {ImageTransparency = 1}
    ):Play()

    local _next = next
    local Descendants, Descendants_2 = gui:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("ImageLabel") then
            v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
            TweenService:Create(
                v,
                v1,
                {ImageTransparency = 1}
            ):Play()
        end
    end

    task.delay(
        0.5,
        function() -- Line: 629; upvalues: gui (val)
            gui:Destroy()
        end
    )
end

local function startRepairRun()
    -- Line: 632
    -- upvalues: u515 (ref), u514 (val), u999 (val), finishRepairRun (val), repairRate (val)
    if not u515 and #u514 ~= 0 then
        local v1 = u514[1]
        local u8, v2, v3, u11, u12, v4 = shared.makeRepairGui(v1.img)
        local u14 = {
            progress = 0,
            elapsed = 0,
            gui = u8,
            right = v2,
            left = v3,
            rightGrad = u11,
            leftGrad = u12,
            setRemaining = v4,
            img = v1.img,
        }
        u515 = u14
        u14.conn = u999.runservice.Heartbeat:Connect(function(a1)
            -- Line: 641
            -- upvalues: u999 (upval), u514 (upval), u14 (val), u515 (upval), finishRepairRun (upval), u8 (val)
            -- upvalues: repairRate (upval), u11 (val), u12 (val)
            local part_2, v1, v2, v3

            if u999.chassis:GetAttribute("Dead") then
                local part, v4

                for i2, v in ipairs(u514) do
                    shared[v.key] = false
                    part = v.part
                    v4 = table.find(shared.currentlyrepairing, part)

                    if v4 then
                        table.remove(shared.currentlyrepairing, v4)
                    end
                end

                table.clear(u514)

                v1 = u14

                if v1.conn then
                    v1.conn:Disconnect()
                end

                if u515 == v1 then
                    u515 = nil
                end

                v1.gui:Destroy()

                return
            end

            for i = #u514, 1, -1 do
                v2 = u514[i]

                if not v2.part.Parent
                    or (v2.part:GetAttribute("Health")) == v2.part:GetAttribute("TotalHealth") then
                    shared[v2.key] = false
                    part_2 = v2.part
                    v3 = table.find(shared.currentlyrepairing, part_2)

                    if v3 then
                        table.remove(shared.currentlyrepairing, v3)
                    end

                    table.remove(u514, i)

                    if i == 1 then
                        u14.progress = 0
                    end
                end
            end

            if #u514 == 0 then
                u14.setRemaining(0)
                finishRepairRun(u14, true)

                return
            end

            v1 = u514[1]

            if v1.img ~= u14.img then
                u14.img = v1.img
                local Icon = u8:FindFirstChild("Icon")

                if Icon then
                    Icon.Image = v1.img
                end
            end

            local v5 = repairRate(v1.part)

            if u999.hullNode.AssemblyLinearVelocity.Magnitude < 1 then
                u14.progress = u14.progress + a1 * v5
                u14.elapsed = u14.elapsed + a1
            end

            local v6 = (60 - u14.progress) / v5
            v2 = #u514

            for j = 2, v2 do
                v6 = v6 + 60 / repairRate(u514[j].part)
            end

            v5 = u14.elapsed / math.max(u14.elapsed + v6, 0.001)
            u11.Rotation = math.clamp(v5 * 360, 0, 180)
            u12.Rotation = math.clamp(v5 * 360, 180, 360)

            u14.setRemaining(v6)

            if 60 <= u14.progress then
                u14.progress = 0
                table.remove(u514, 1)

                shared[v1.key] = false
                local part_3 = v1.part
                v6 = table.find(shared.currentlyrepairing, part_3)

                if v6 then
                    table.remove(shared.currentlyrepairing, v6)
                end

                u999._rModuleHandler:FireServer(v1.part, "Fix", #shared.currentlyrepairing)
            end
        end)

        table.insert(shared.repairConns, u14.conn)
    end
end

local function wingHolder(a1) -- Line: 689; upvalues: u999 (val)
    local v1 = nil

    for i, v in ipairs(u999.chassis:GetDescendants()) do
        if v:IsA("BasePart") and v:GetAttribute("id") == a1 and v:GetAttribute("Health") ~= nil then
            if v.Name == "Wing" then
                return v
            end

            v1 = v1 or v
        end
    end

    return v1
end

local function repairParents(a1) -- Line: 702; upvalues: wingHolder (val)
    local v1
    local v2 = {}
    local Attribute = a1:GetAttribute("connectedto")

    if type(Attribute) == "string" and Attribute ~= "" then
        v1 = wingHolder(Attribute)

        if v1 and v1 ~= a1 then
            table.insert(v2, v1)
        end
    end

    local Attribute_2 = a1:GetAttribute("id")

    if type(Attribute_2) == "string" and Attribute_2 ~= "" and a1.Name ~= "Wing" then
        v1 = wingHolder(Attribute_2)

        if v1 and v1 ~= a1 and v1.Name == "Wing" then
            table.insert(v2, v1)
        end
    end

    return v2
end

function repairDepth(a1, a2) -- Line: 717; upvalues: repairParents (val), repairDepth (val)
    local v1 = a2 or {}

    if v1[a1] then
        return 0
    end

    v1[a1] = true
    local v2 = 0

    for i, v in ipairs((repairParents(a1))) do
        v2 = math.max(v2, (repairDepth(v, v1)) + 1)
    end

    return v2
end

local function sortRepairQueue(a1) -- Line: 728; upvalues: u514 (val), repairDepth (val)
    local v1 = a1 and table.remove(u514, 1) or nil

    for i, v in ipairs(u514) do
        v.order = i
        v.depth = repairDepth(v.part)
    end

    table.sort(
        u514,
        function(a1, a2) -- Line: 734
            if a1.depth ~= a2.depth then
                return a1.depth < a2.depth
            end

            return a1.order < a2.order
        end
    )

    if v1 then
        table.insert(u514, 1, v1)
    end
end

local _shared_3 = shared

function _shared_3.repairFunc()
    -- Line: 743
    -- upvalues: u515 (ref), u514 (val), u999 (val), repairMatch (val), sortRepairQueue (val), startRepairRun (val)
    local v1

    if u515 and not u515.conn.Connected then
        local part

        for i, v in ipairs(u514) do
            part = v.part
            v1 = table.find(shared.currentlyrepairing, part)

            if v1 then
                table.remove(shared.currentlyrepairing, v1)
            end
        end

        table.clear(u514)

        u515 = nil
    end

    if workspace:GetAttribute("allowrepairs") ~= false and not u999.chassis:GetAttribute("Dead") then
        local v2
        local _next = next
        local repairMods = shared.repairMods

        for k, i2 in _next, repairMods do
            if i2.Parent and (i2:GetAttribute("Health")) ~= i2:GetAttribute("TotalHealth") then
                v2, v1 = repairMatch(i2)

                if v2 and shared[v2] == false then
                    shared[v2] = true
                    shared.repairing = true

                    table.insert(
                        u514,
                        {part = i2, key = v2, img = v1}
                    )

                    if not table.find(shared.currentlyrepairing, i2) then
                        table.insert(shared.currentlyrepairing, i2)
                    end
                end
            end
        end

        sortRepairQueue(u515 ~= nil)
        startRepairRun()
    end
end

u999.inputModule.holdToRepair(u999.hm, u999.chassis)

function u999.findPerpendicularPoint(a1, a2, a3) -- Line: 770
    local v1 = a2 - a1
    local v2 = a3 - a1
    local Unit = v1.Unit

    return a1 + Unit * math.clamp(v2:Dot(Unit), 0, v1.Magnitude)
end

u999.rocketReloading = false
u999.allowedSpeed = true
local v10 = nil
local _next_3 = next
local v11 = nil

for k5, i6 in _next_3, u999.secondaryMissileTbl, v11 do
    if not v10
        or (tonumber((i6:GetAttribute("Order"))) or (1 / 0)) < (tonumber((v10:GetAttribute("Order"))) or (1 / 0)) then
        v10 = i6
    end
end

if v10 then
    local u561 = u999.guiCreatorMS.createMissileGui(u999.frameBox, v10.Config.Shells:FindFirstChildWhichIsA("Folder"))
    local u562 = false

    if shared.isMobile then
        task.spawn(function() -- Line: 796; upvalues: u999 (val), TweenService (val)
            local u5 = u999.guiCreatorMS.createMobileRktButton(u999.plr)
            local v1 = u5.MouseButton1Down:Connect(function()
                -- Line: 798
                -- upvalues: TweenService (upval), u5 (val), u999 (upval)
                debug.profilebegin("MobileRktButtonDown")

                TweenService:Create(
                    u5,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {
                        BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                    }
                ):Play()

                u999.isRKeyPressed = true
                debug.profileend()
            end)

            table.insert(shared.gunConns, v1)

            v1 = u5.MouseButton1Up:Connect(function()
                -- Line: 806
                -- upvalues: TweenService (upval), u5 (val), u999 (upval)
                debug.profilebegin("MobileRktButtonUp")

                TweenService:Create(
                    u5,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                u999.isRKeyPressed = false
                debug.profileend()
            end)
            table.insert(shared.gunConns, v1)

            v1 = u5.MouseLeave:Connect(function() -- Line: 814; upvalues: TweenService (upval), u5 (val), u999 (upval)
                debug.profilebegin("MobileRktButtonLeave")

                TweenService:Create(
                    u5,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                u999.isRKeyPressed = false
                debug.profileend()
            end)
            table.insert(shared.gunConns, v1)
        end)
    end

    v11 = u561.MouseButton1Down:Connect(function() -- Line: 824; upvalues: u562 (ref), u999 (val)
        debug.profilebegin("MissileButtonDown")

        u562 = true

        while u562 do
            debug.profilebegin("MissileButtonLoop")

            if not u999.chassis:IsDescendantOf(workspace) then
                return
            end

            if u999.rocketReloading or not u999.allowedSpeed then
                task.wait()
            else
                u999.rocketReloading = true
                u999.fireSecondaryATGM("ATGM")
                task.wait(0.3)

                u999.rocketReloading = false
            end

            debug.profileend()
        end

        debug.profileend()
    end)
    local v12 = u999.runservice.Heartbeat:Connect(function(a1) -- Line: 843; upvalues: u999 (val), u561 (val)
        debug.profilebegin("MissileHeartbeat")

        if u999.chassis and u999.chassis.PrimaryPart then
            if u999.chassis:GetAttribute("Dead") == true then
                return
            end

            if not (u999.chassis.PrimaryPart.AssemblyLinearVelocity.Magnitude
                <= u999.maxSpeed) then
                u999.allowedSpeed = false
                u561.BackgroundTransparency = 0.5
                u561.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            else
                u999.allowedSpeed = true
                u561.BackgroundTransparency = 0.7
                u561.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            end
        end

        debug.profileend()
    end)

    table.insert(shared.gunConns, v12)

    v12 = u561.MouseButton1Up:Connect(function() -- Line: 866; upvalues: u562 (ref)
        debug.profilebegin("MissileButtonUp")

        u562 = false
        debug.profileend()
    end)
    table.insert(shared.gunConns, v11)
    table.insert(shared.gunConns, v12)

    local function reloadGui(a1) -- Line: 875; upvalues: u999 (val), TweenService (val)
        u999.SATGMRight.Rotation = 0
        u999.SATGMLeft.Rotation = 180
        u999.frameSecondaryATGM.Left.ImageLabel.ImageTransparency = 0
        u999.frameSecondaryATGM.Right.ImageLabel.ImageTransparency = 0

        TweenService:Create(
            u999.SATGMRight,
            TweenInfo.new(a1 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Rotation = 180}
        ):Play()

        task.delay(
            a1 / 2,
            function() -- Line: 881; upvalues: TweenService (upval), u999 (upval), a1 (val)
                TweenService:Create(
                    u999.SATGMLeft,
                    TweenInfo.new(a1 / 2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = 360}
                ):Play()
            end
        )

        task.delay(
            a1,
            function() -- Line: 884; upvalues: TweenService (upval), u999 (upval)
                TweenService:Create(
                    u999.frameSecondaryATGM.Right.ImageLabel,
                    TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageTransparency = 1}
                ):Play()

                TweenService:Create(
                    u999.frameSecondaryATGM.Left.ImageLabel,
                    TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageTransparency = 1}
                ):Play()
            end
        )
    end

    u999.salvo.onReload = reloadGui
    v11 = (u999.rs.yonkshoo.OnClientEvent:Connect(function(a1) -- Line: 891; upvalues: u999 (val), reloadGui (val)
        debug.profilebegin("yonkshooEvent")

        if not a1 then
            reloadGui(u999.reloadTime)

            task.delay(
                u999.reloadTime,
                function() -- Line: 899; upvalues: u999 (upval)
                    u999.secondaryATGMReloaded = true
                end
            )

            debug.profilebegin("MissileReloadLoop")

            for k, v in next, u999.secondaryMissileTbl do
                if not u999.salvo.of(k) then
                    task.delay(
                        v:GetAttribute("ReplenishTime"),
                        function() -- Line: 905; upvalues: u999 (upval), k (val)
                            u999.secondaryMissileTblReload[k] = false
                        end
                    )
                end
            end

            debug.profileend()
        elseif not u999.salvo.spent(a1) then
            u999.secondaryMissileTblReload[a1] = false
        end

        debug.profileend()
    end))

    table.insert(shared.gunConns, v11)

    local __G_2 = _G

    function __G_2.firerockets() -- Line: 916; upvalues: u999 (val)
        u999.isRKeyPressed = not u999.isRKeyPressed
    end
end

u999.reloadingGuns = {}
u999.clipReloading = {}

if 0 < u999.secondaryCtr then
    local Parent, clips, v13, v14, v15, v16, v17, v18

    if shared.isMobile then
        task.spawn(function() -- Line: 927; upvalues: u999 (val), TweenService (val)
            local u5 = u999.guiCreatorMS.createMobileMGButton(u999.plr)
            local v1 = u5.MouseButton1Down:Connect(function()
                -- Line: 929
                -- upvalues: TweenService (upval), u5 (val), u999 (upval)
                debug.profilebegin("MobileMGButtonDown")

                TweenService:Create(
                    u5,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {
                        BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                    }
                ):Play()

                u999.isSpacePressed = true
                debug.profileend()
            end)

            table.insert(shared.gunConns, v1)

            v1 = u5.MouseButton1Up:Connect(function()
                -- Line: 937
                -- upvalues: TweenService (upval), u5 (val), u999 (upval)
                debug.profilebegin("MobileMGButtonUp")

                TweenService:Create(
                    u5,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                u999.isSpacePressed = false
                debug.profileend()
            end)
            table.insert(shared.gunConns, v1)

            v1 = u5.MouseLeave:Connect(function() -- Line: 945; upvalues: TweenService (upval), u5 (val), u999 (upval)
                debug.profilebegin("MobileMGButtonLeave")

                TweenService:Create(
                    u5,
                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                ):Play()

                u999.isSpacePressed = false
                debug.profileend()
            end)
            table.insert(shared.gunConns, v1)
        end)
    end

    v10 = u999.guiCreatorMS.createSecondaryGui(u999.frameBox)
    local u637 = false

    debug.profilebegin("SecondaryGunGuiSetup")

    for k6, i7 in next, u999.secondaryGunBrickTbl do
        Parent = k6.Parent
        v13 = "Hull " .. k6.Parent.Config.GunCaliber.Value .. "mm"
        v5 = u999.overheatGuns[Parent]
        v6 = u999.overheatGuns[Parent]
        v14 = u999.overheatGuns[Parent]
        v15, v16, v17, v18 = u999.guiCreatorMS.createIndividualMGGui(u999.frameBox.Parent.MGBar, k6.Parent, v13, u999.clipReloading)
        v5[3] = v15
        v6[4] = v16
        v14[5] = v17
        cliplbl = v18
        clips = shared.clips
        clips[Parent] = {Parent:GetAttribute("Clips") or 0, cliplbl, false}
    end

    debug.profileend()

    v4 = v10.MouseButton1Down:Connect(function() -- Line: 971; upvalues: u637 (ref), u999 (val)
        debug.profilebegin("SecondaryButtonDown")

        u637 = true

        while u637 do
            debug.profilebegin("SecondaryButtonLoop")

            if not u999.chassis:IsDescendantOf(workspace) then
                return
            end

            for k, v in next, u999.secondaryGunBrickTbl do
                task.spawn(u999.fireSecondary, k.Parent, v)
            end

            task.wait()
            debug.profileend()
        end

        debug.profileend()
    end)
    v11 = v10.MouseButton1Up:Connect(function() -- Line: 986; upvalues: u637 (ref)
        debug.profilebegin("SecondaryButtonUp")

        u637 = false
        debug.profileend()
    end)

    table.insert(shared.gunConns, v4)
    table.insert(shared.gunConns, v11)

    local __G_3 = _G

    function __G_3.firesecondary() -- Line: 995; upvalues: u999 (val)
        if _G.controllingdrone then
            u999.isSpacePressed = false
            return
        end

        u999.isSpacePressed = not u999.isSpacePressed
    end
end

require(script:WaitForChild("ShellEject")).init(u999)
require(script:WaitForChild("Functions")).init(u999)
require(script:WaitForChild("Fire")).init(u999)
require(script:WaitForChild("Visual")).init(u999)
u1409.holdXRay(u999.xRayPartsNormal, u999.xRayPartsModules, u999.cm, u999.xRayPartsNormalT, u999.xRayPartsModulesT)
u999.guiCreatorMS.createXRayGui(u999.frameBox, u999.xRayPartsNormal, u999.xRayPartsModules, u999.crewAttr, u999.xRayPartsNormalT, u999.xRayPartsModulesT, true)

if u999.guiCreatorMS.createLawGui then
    local success, err = pcall(u999.guiCreatorMS.createLawGui, u999.frameBox)

    if not success then
        warn("[PlaneControls] flight law tile: " .. tostring(err))
    end
end

local UserInputService = game:GetService("UserInputService")
local TweenService_2 = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local u816 = nil
local u817 = nil
local u818 = 0

local function clearHold(a1)
    -- Line: 1029
    -- upvalues: u816 (ref), u818 (ref), u817 (ref), TweenService_2 (val), u999 (val)
    if u816 then
        u816:Disconnect()

        u816 = nil
    end

    u818 = 0

    if u817 then
        local v1
        local u9 = u817
        u817 = nil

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
            function() -- Line: 1047; upvalues: u9 (val)
                u9:Destroy()
            end
        )
    end

    if a1 then
        u999.bailOut()
    end
end

v5 = UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 1056
    -- upvalues: u817 (ref), u999 (val), PlayerGui (val), u818 (ref), u816 (ref), RunService (val), clearHold (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.J then
        if not u817 and not _G.controllingdrone then
            if u999.chassis and not u999.chassis:GetAttribute("Dead") then
                local ownNotif = PlayerGui:FindFirstChild("ownNotif")

                if not ownNotif then
                    return
                end

                u817 = Instance.new("Frame", ownNotif)
                local v1 = Instance.new("UICorner", u817)
                v1.CornerRadius = UDim.new(0.1, 0)
                u817.Name = "jframe"
                u817.Size = UDim2.new(0.2, 0, 0.05, 0)
                u817.AnchorPoint = Vector2.new(0.5, 0.5)
                u817.Position = UDim2.new(0.5, 0, 0.5, 0)
                u817.BackgroundTransparency = 0.5
                u817.BorderSizePixel = 0
                u817.BackgroundColor3 = Color3.new(0, 0, 0)
                local u66 = Instance.new("Frame", u817)
                u66.Size = UDim2.new(0, 0, 1, 0)
                u66.BackgroundTransparency = 0.5
                u66.BorderSizePixel = 0
                u66.BackgroundColor3 = Color3.new(1, 0.290196, 0.290196)
                v1:Clone().Parent = u66
                v1 = Instance.new("TextLabel", u817)
                v1.Size = UDim2.new(1, 0, 1, 0)
                v1.BackgroundTransparency = 1
                v1.TextColor3 = Color3.new(1, 1, 1)
                v1.BorderSizePixel = 0
                v1.TextScaled = true
                v1.Font = Enum.Font.Gotham
                v1.Text = "Hold J to bail out"
                v1.ZIndex = 3
                u818 = 0
                u816 = RunService.Heartbeat:Connect(function(a1)
                    -- Line: 1098
                    -- upvalues: u999 (upval), clearHold (upval), u818 (upval), u66 (val)
                    if u999.chassis and not u999.chassis:GetAttribute("Dead") then
                        u818 = u818 + a1
                        u66.Size = UDim2.new(math.clamp(u818 / 3, 0, 1), 0, 1, 0)

                        if u818 >= 3 then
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
v6 = UserInputService.InputEnded:Connect(function(a1) -- Line: 1111; upvalues: clearHold (val)
    if a1.KeyCode == Enum.KeyCode.J then
        clearHold(false)
    end
end)

table.insert(shared.heliConns, v5)
table.insert(shared.heliConns, v6)

v4 = ((game:GetService("ReplicatedStorage")):WaitForChild("Crashed")).Event:Once(function()
    -- Line: 1123
    -- upvalues: u999 (val)
    u999.bailOut()
end)
table.insert(shared.heliConns, v4)

v4 = (ReplicatedStorage_2:WaitForChild("heliscout")).Event:Connect(function() -- Line: 1129; upvalues: u1409 (val)
    u1409.scoutTarget()
end)
table.insert(shared.heliConns, v4)

return u999