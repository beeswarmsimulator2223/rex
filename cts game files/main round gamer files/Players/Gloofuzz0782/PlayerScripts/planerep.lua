-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.planerep
-- Decompile time: 22.53 ms

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlaneHi = ReplicatedStorage:WaitForChild("PlaneHi")
local NetRep = require(PlaneHi:WaitForChild("NetRep"))
local Surfaces = require(PlaneHi:WaitForChild("Surfaces"))
local Sound = require(PlaneHi:WaitForChild("Sound"))
local AircraftSpec = require(PlaneHi:WaitForChild("AircraftSpec"))
local Contrails = require(PlaneHi:WaitForChild("Contrails"))
local v1 = require(ReplicatedStorage:WaitForChild("RigConversion"))
local LandingGear = require(((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("HeliControls")):WaitForChild("LandingGear"))
local v2 = ReplicatedStorage:WaitForChild(NetRep.REMOTE)
local u73 = ReplicatedStorage:WaitForChild(NetRep.VIEW_REMOTE, 30)
local u76 = v1.WorldStudsPerMeter()
local u78 = 700 * u76
local u80 = 9000 * u76
local u82 = 1500 * u76
local u84 = 8000 * u76
local u86 = 3000 * u76
local u88 = 120 * u76
local u90 = 9000 * u76
local copies = NetRep.copies
local u92 = {}

local function ease(a1, a2, a3) -- Line: 49
    return a1 + (a2 - a1) * a3
end

local function hullOf(a1) -- Line: 53
    local HullNode = a1:FindFirstChild("HullNode") or a1.PrimaryPart
    return HullNode and HullNode:IsA("BasePart") and HullNode or nil
end

local function configFor(a1) -- Line: 58; upvalues: AircraftSpec (val), u76 (val)
    local Config = a1:FindFirstChild("Config")
    local Config_2 = Config and Config:FindFirstChild("Config")

    if Config_2 and Config_2:IsA("ModuleScript") then
        local success, err = pcall(require, Config_2)

        if success and type(err) == "table" then
            local v1

            if err.schema ~= 2 then
                v1 = table.clone(err)
            else
                local success_2, err_2 = pcall(AircraftSpec.toConfig, err, a1)
                v1 = success_2 and not (type(err_2) ~= "table") and err_2 or nil
            end

            if v1 then
                v1.STUDS_PER_METER = u76
            end

            return v1
        end

        return nil
    end

    return nil
end

local function boostRolloff(a1, a2) -- Line: 75; upvalues: u88 (val), u90 (val)
    if a1:GetAttribute("rep_min0") then
        return
    end

    a1:SetAttribute("rep_min0", a1.RollOffMinDistance)
    a1:SetAttribute("rep_max0", a1.RollOffMaxDistance)

    if a1.RollOffMode == Enum.RollOffMode.InverseTapered then
        if 40 <= a1.RollOffMinDistance then
            a1.RollOffMinDistance = math.max(a1.RollOffMinDistance, u88)
        end
    elseif a1.RollOffMode == Enum.RollOffMode.Inverse and 40 <= a1.RollOffMinDistance then
        a1.RollOffMinDistance = math.max(a1.RollOffMinDistance, u88)
    end

    a1.RollOffMaxDistance = math.max(a1.RollOffMaxDistance, u90)
    table.insert(a2, a1)
end

local function restoreRolloff(a1) -- Line: 87
    local Attribute, v1
    local _ipairs = ipairs
    local v2 = a1

    for i, v in _ipairs(
        a1 or {}
    ) do
        v1 = v:GetAttribute("rep_min0")
        Attribute = v:GetAttribute("rep_max0")

        if type(v1) == "number" then
            v.RollOffMinDistance = v1
        end

        if type(Attribute) == "number" then
            v.RollOffMaxDistance = Attribute
        end

        v:SetAttribute("rep_min0", nil)
        v:SetAttribute("rep_max0", nil)
    end

    if v2 then
        table.clear(v2)
    end
end

local u98 = {}
u98.__index = u98

local function newCopy(a1)
    -- Line: 101
    -- upvalues: configFor (val), u98 (val), NetRep (val), boostRolloff (val), u84 (val)
    local Magnitude, states, v1, v2
    local HullNode = a1:FindFirstChild("HullNode") or a1.PrimaryPart
    local v3 = HullNode and HullNode:IsA("BasePart") and HullNode or nil

    if not v3 then
        return nil
    end

    if not a1:GetAttribute("plane") and not a1:FindFirstChild("PlaneControls", true) then
        return nil
    end

    local v4 = configFor(v3)

    if not v4 then
        return nil
    end

    local v5 = {model = a1, hull = v3, cfg = v4, boosted = {}}
    local u164 = setmetatable(v5, u98)
    u164.byDoors = v4.ENGINE_TYPE ~= "prop"
    u164.engines = NetRep.engineList(a1)
    v5 = {}
    local v6 = {}
    v4 = 0
    local v7 = a1

    for i, v in ipairs(a1:GetDescendants()) do
        if not v:IsA("BasePart") then
            if v:IsA("Sound") then
                if v.Name == "RotorSound"
                    or v.Name == "TurbineSound"
                    or v.Name == "ExhaustSound" then
                    boostRolloff(v, u164.boosted)

                    v4 = math.max(v4, v.RollOffMaxDistance)
                end
            end
        elseif v.Name == "Engine" then
            table.insert(v5, v)
        elseif v.Name == "Prop" then
            table.insert(v6, v)
        end
    end

    u164.modules = {Engine = v5, Prop = v6}
    u164.soundRange = v4 > 0 and math.min(v4, u84) or u84
    u164.hasProps = #v6 > 0
    u164.propEngine = {}

    for i2, i3 in ipairs(v6) do
        v1 = nil
        v2 = (1 / 0)

        for i4, j in ipairs(u164.engines) do
            Magnitude = (j.part.Position - i3.Position).Magnitude

            if Magnitude < v2 then
                v1 = i4
                v2 = Magnitude
            end
        end

        u164.propEngine[i3] = v1
    end

    u164.st = {engines = {}}
    u164.cur = {
        pitch = 0,
        roll = 0,
        yaw = 0,
        flap = 0,
        spoiler = 0,
        airbrake = 0,
        reverse = 0,
        blade = 0,
        core = 0,
        load = 0,
        n1 = 0,
        liftL = 0,
        liftR = 0,
        engines = {},
    }
    u164.trailIn = {}
    u164.states = {}

    for i5, k in ipairs(u164.engines) do
        u164.cur.engines[i5] = {rpm = 0, core = 0, load = 0}
        states = u164.states
        v2 = {
            rpm = 0,
            core = 0,
            live = false,
            part = k.part,
            ref = k.ref,
        }
        states[i5] = v2
    end

    u164.lastAt = 0

    function u164.rpmOf(a1) -- Line: 150; upvalues: u164 (val)
        local v1 = u164.propEngine[a1]
        local v2 = v1 and u164.cur.engines[v1]

        return v2 and v2.rpm or u164.cur.blade
    end

    u164.gearConns = {
        (v7:GetAttributeChangedSignal("gear_down")):Connect(function() -- Line: 157; upvalues: u164 (val)
            u164:_syncGear()
        end),
        ((v7:GetAttributeChangedSignal("gear_cmd_at")):Connect(function() -- Line: 158; upvalues: u164 (val)
            u164:_syncGear()
        end)),
    }

    return u164
end

function u98:_syncGear() -- Line: 163; upvalues: NetRep (val)
    local gear = self.gear

    if not gear then
        return
    end

    local Attribute = self.model:GetAttribute("gear_down")
    gear._deploy = NetRep.gearDeploy(self.model, workspace:GetServerTimeNow())
    gear._deployTarget = if Attribute ~= false then 1 else 0
    gear._deployClock = os.clock()
end

function u98:_buildGear() -- Line: 172; upvalues: NetRep (val), LandingGear (val)
    if not self.gear and not self.gearBuilding then
        if NetRep.coastModel == self.model then
            return
        end

        if LandingGear.drawn and LandingGear.drawn(self.hull) then
            return
        end

        if self.gearFailedAt and os.clock() - self.gearFailedAt < 10 then
            return
        end

        self.gearBuilding = true
        task.spawn(function() -- Line: 178; upvalues: LandingGear (upval), self (val)
            local success, err = pcall(LandingGear.new, self.hull, self.cfg, nil, true)
            self.gearBuilding = false

            if not success then
                warn("[planerep] gear copy not built for " .. self.model.Name .. ": " .. tostring(err))

                self.gearFailedAt = os.clock()

                return
            end

            if not self.dead and self.wantGear then
                self.gear = err
                self:_syncGear()

                return
            end

            pcall(err.Destroy, err)
        end)
    end
end

function u98:_dropGear() -- Line: 195
    if self.gear then
        pcall(self.gear.Destroy, self.gear)

        self.gear = nil
    end
end

function u98:_dropSurfaces() -- Line: 202
    if self.surfaces then
        pcall(self.surfaces.Destroy, self.surfaces)

        self.surfaces = nil
    end
end

function u98:_dropSound() -- Line: 209
    if self.sound then
        pcall(self.sound.Cleanup, self.sound)

        self.sound = nil
    end
end

function u98:_dropTrails() -- Line: 217
    local trails = self.trails

    if trails then
        self.trails = nil
        trails:Stop()

        task.delay(
            6,
            function() -- Line: 222; upvalues: trails (val)
                pcall(trails.Destroy, trails)
            end
        )
    end
end

function u98:_drawTrails(a2) -- Line: 227; upvalues: Contrails (val), u76 (val)
    local trails = self.trails

    if not trails then
        local v1 = {Wings = {}, Flap = {}}

        for i, v in ipairs(self.model:GetDescendants()) do
            if v:IsA("BasePart") then
                if v.Name == "Wings" or v.Name == "Wing" then
                    table.insert(v1.Wings, v)
                elseif v.Name == "Flap" then
                    table.insert(v1.Flap, v)
                end
            end
        end

        local success, err = pcall(Contrails.new, self.hull, self.cfg, v1, nil)

        if not success then
            self.trailsFailed = true
            return
        end

        self.trails = err
    end

    local hull_2 = self.hull
    local cur = self.cur
    local trailIn = self.trailIn
    trailIn.tasMS = hull_2.AssemblyLinearVelocity.Magnitude / u76
    trailIn.altitudeM = hull_2.Position.Y / u76
    trailIn.flaps = cur.flap
    local liftL = cur.liftL
    local liftR = cur.liftR
    trailIn.liftL = liftL
    trailIn.liftR = liftR

    trails:Update(a2, trailIn)
end

function u98.Destroy(a1) -- Line: 253; upvalues: restoreRolloff (val)
    if a1.dead then
        return
    end

    a1.dead = true
    a1.wantGear = false

    a1:_dropSurfaces()
    a1:_dropSound()
    a1:_dropGear()
    a1:_dropTrails()
    restoreRolloff(a1.boosted)

    local _ipairs = ipairs
    local gearConns = a1.gearConns or {}

    for i, v in _ipairs(gearConns) do
        v:Disconnect()
    end
end

v2.OnClientEvent:Connect(function(a1, a2) -- Line: 265; upvalues: NetRep (val), copies (val), u92 (val), newCopy (val)
    if typeof(a1) == "Instance" and a1:IsA("Model") and a1.Parent then
        if a1 ~= NetRep.localModel and NetRep.valid(a2) then
            local v1 = copies[a1]

            if not v1 then
                if u92[a1] and os.clock() - u92[a1] < 10 then
                    return
                end

                v1 = newCopy(a1)

                if not v1 then
                    u92[a1] = (os.clock())
                    return
                end

                u92[a1] = nil
                copies[a1] = v1
            end

            local v2 = os.clock()
            local v3 = buffer.readu8(a2, 0)

            if v2 - v1.lastAt < 1 and not NetRep.newer(v3, v1.st.seq) then
                return
            end

            NetRep.decode(a2, v1.st)

            v1.lastAt = v2
        end
    end
end)

function u98:_ease(a2, a3) -- Line: 290
    local core_2, core_4, failed, live, load_2, rpm, rpm_3, v1
    local st = self.st
    local cur = self.cur
    local stopped = st.stopped or 3 < a3 - self.lastAt
    local v2 = 1 - math.exp(-a2 / 0.08)
    local v3 = -a2
    local v4 = 1 - math.exp(v3 / (if not stopped then 0.25 else 2))
    local pitch = cur.pitch
    cur.pitch = pitch + ((not stopped and st.pitch or 0) - pitch) * v2
    local roll = cur.roll
    cur.roll = roll + ((not stopped and st.roll or 0) - roll) * v2
    local yaw = cur.yaw
    cur.yaw = yaw + ((not stopped and st.yaw or 0) - yaw) * v2
    local flap = cur.flap
    cur.flap = flap + ((st.flap or 0) - flap) * v2
    local spoiler = cur.spoiler
    cur.spoiler = spoiler + ((st.spoiler or 0) - spoiler) * v2
    local airbrake = cur.airbrake
    cur.airbrake = airbrake + ((st.airbrake or 0) - airbrake) * v2
    local reverse = cur.reverse
    cur.reverse = reverse + ((not stopped and st.reverse or 0) - reverse) * v2
    local blade = cur.blade
    cur.blade = blade + ((not stopped and st.blade or 0) - blade) * v4
    local core = cur.core
    cur.core = core + ((not stopped and st.core or 0) - core) * v4
    local load = cur.load
    cur.load = load + ((not stopped and st.load or 0) - load) * v4
    local n1 = cur.n1
    cur.n1 = n1 + ((not stopped and st.n1 or 0) - n1) * v4
    local v5 = cur.liftL or 0
    cur.liftL = v5 + ((not stopped and st.liftL or 0) - v5) * v2
    v5 = cur.liftR or 0
    cur.liftR = v5 + ((not stopped and st.liftR or 0) - v5) * v2
    cur.live = not stopped and st.live == true
    cur.hasLoad = st.hasLoad == true

    for i, v in ipairs(cur.engines) do
        v2 = st.engines[i]
        rpm = v.rpm
        v.rpm = rpm + ((not stopped and v2 and v2.rpm or 0) - rpm) * v4
        core_2 = v.core
        v.core = core_2 + ((not stopped and v2 and v2.core or 0) - core_2) * v4
        load_2 = v.load
        v.load = load_2 + ((not stopped and v2 and v2.load or 0) - load_2) * v4
        v1 = self.states[i]
        rpm_3 = v.rpm
        core_4 = v.core
        v1.rpm = rpm_3
        v1.core = core_4
        v1.load = v2 and v2.hasLoad and v.load or nil
        live = not stopped

        if live then
            live = false

            if v2 ~= nil then
                live = v2.live
            end
        end

        v1.live = live
        failed = false

        if v2 ~= nil then
            failed = v2.failed
        end

        v1.failed = failed
    end

    return stopped
end

function u98:_ensureSurfaces() -- Line: 326; upvalues: Surfaces (val)
    local surfaces = self.surfaces

    if not surfaces then
        self.surfaces = (Surfaces.new(self.hull, self.cfg))
    end

    return surfaces
end

function u98:_drawSurfaces(a2) -- Line: 335
    local v1 = self:_ensureSurfaces()
    local cur = self.cur

    v1:SetDragDevices(cur.spoiler, cur.airbrake)
    v1:Update(cur.pitch, cur.roll, cur.yaw, cur.flap, self.rpmOf, a2)
    v1:Render()
end

function u98:_drawProps(a2) -- Line: 343
    local v1 = self:_ensureSurfaces()
    v1:UpdateProps(self.rpmOf, a2)
    v1:Render()
end

function u98:_drive(a2, a3) -- Line: 349; upvalues: Sound (val), NetRep (val)
    local sound = self.sound

    if not sound then
        self.sound = (Sound.new(
            self.hull,
            self.cfg,
            self.modules,
            {remote = true}
        ))
    end

    local cur = self.cur
    sound:Update(cur.blade, cur.core, 1, 0, 0, 0, nil, 0, nil, a2, cur.hasLoad and cur.load or nil, cur.live, self.states)
    sound:UpdateMechanical(a2, cur.reverse, self.byDoors, cur.n1, cur.blade, NetRep.gearDeploy(self.model, a3), cur.flap)
end

local u119 = {}
local u120 = {}

local function inView(a1, a2, a3) -- Line: 365
    local v1, v2 = a1:WorldToViewportPoint(a2)

    if v1.Z <= 0 then
        return false
    end

    if v2 then
        return true
    end

    local ViewportSize = a1.ViewportSize
    local v3 = false
    local X = v1.X

    if -a3 < X then
        v3 = false
        local Y = v1.Y

        if -a3 < Y then
            v3 = false

            if v1.X < ViewportSize.X + a3 then
                v3 = v1.Y < ViewportSize.Y + a3
            end
        end
    end

    return v3
end

RunService.PreRender:Connect(function(a1)
    -- Line: 373
    -- upvalues: u119 (val), u120 (val), copies (val), NetRep (val), u78 (val), u80 (val), u86 (val), u82 (val)
    local Magnitude, ViewportSize, hasProps, hull, soundRange, v1, v2, v3, v4, v5, v6
    debug.profilebegin("planerep")

    local v7 = math.min(a1, 0.1)
    local CurrentCamera = workspace.CurrentCamera
    local Position = CurrentCamera and CurrentCamera.CFrame.Position
    local v8 = os.clock()
    local ServerTimeNow = workspace:GetServerTimeNow()

    table.clear(u119)
    table.clear(u120)

    for k, v in pairs(copies) do
        hull = v.hull

        if not k.Parent or not hull.Parent or k == NetRep.localModel then
            NetRep.release(k)
        else
            v2 = v8 - v.lastAt

            if not (v2 > 20) then
                v2 = v:_ease(v7, v8)
                Magnitude = Position and (hull.Position - Position).Magnitude or 0
                v._d = Magnitude
                hasProps = v.hasProps and 0.01 < v.cur.blade

                if Magnitude < u78 then
                    v.full = true
                    v:_drawSurfaces(v7)
                elseif not v.surfaces or not v.full then
                    if not hasProps or not (Magnitude < u80) then
                        if v.surfaces then
                            if not hasProps or not (Magnitude < u80 * 1.2) then
                                v.full = false
                                v:_dropSurfaces()
                            else
                                v.surfaces:Render()
                            end
                        end
                    elseif CurrentCamera then
                        v5, v6 = CurrentCamera:WorldToViewportPoint(hull.Position)

                        if v5.Z <= 0 then
                            v4 = false
                        elseif not v6 then
                            ViewportSize = CurrentCamera.ViewportSize
                            v4 = false

                            if -80 < v5.X then
                                v4 = false

                                if -80 < v5.Y then
                                    v4 = false

                                    if v5.X < ViewportSize.X + 80 then
                                        v4 = v5.Y < ViewportSize.Y + 80
                                    end
                                end
                            end
                        else
                            v4 = true
                        end

                        if v4 then
                            table.insert(u120, v)
                        elseif v.surfaces then
                            if not hasProps or not (Magnitude < u80 * 1.2) then
                                v.full = false
                                v:_dropSurfaces()
                            else
                                v.surfaces:Render()
                            end
                        end
                    elseif v.surfaces then
                        if not hasProps or not (Magnitude < u80 * 1.2) then
                            v.full = false
                            v:_dropSurfaces()
                        else
                            v.surfaces:Render()
                        end
                    end
                elseif Magnitude < u78 * 1.2 then
                    v.full = true
                    v:_drawSurfaces(v7)
                elseif not hasProps or not (Magnitude < u80) then
                    if v.surfaces then
                        if not hasProps or not (Magnitude < u80 * 1.2) then
                            v.full = false
                            v:_dropSurfaces()
                        else
                            v.surfaces:Render()
                        end
                    end
                elseif CurrentCamera then
                    v5, v6 = CurrentCamera:WorldToViewportPoint(hull.Position)

                    if v5.Z <= 0 then
                        v4 = false
                    elseif not v6 then
                        ViewportSize = CurrentCamera.ViewportSize
                        v4 = false

                        if -80 < v5.X then
                            v4 = false

                            if -80 < v5.Y then
                                v4 = false

                                if v5.X < ViewportSize.X + 80 then
                                    v4 = v5.Y < ViewportSize.Y + 80
                                end
                            end
                        end
                    else
                        v4 = true
                    end

                    if v4 then
                        table.insert(u120, v)
                    elseif v.surfaces then
                        if not hasProps or not (Magnitude < u80 * 1.2) then
                            v.full = false
                            v:_dropSurfaces()
                        else
                            v.surfaces:Render()
                        end
                    end
                elseif v.surfaces then
                    if not hasProps or not (Magnitude < u80 * 1.2) then
                        v.full = false
                        v:_dropSurfaces()
                    else
                        v.surfaces:Render()
                    end
                end

                if v.trailsFailed then
                    if v.trails then
                        v:_dropTrails()
                    end
                elseif Magnitude < u86 then
                    v:_drawTrails(v7)
                elseif not v.trails then
                    if v.trails then
                        v:_dropTrails()
                    end
                elseif Magnitude < u86 * 1.2 then
                    v:_drawTrails(v7)
                elseif v.trails then
                    v:_dropTrails()
                end

                v3 = true

                if k:GetAttribute("gear_down") ~= false then
                    v3 = (NetRep.gearDeploy(k, ServerTimeNow)) < 0.999
                end

                if Magnitude < u82 then
                    v.wantGear = true
                    v:_buildGear()
                elseif v.gear then
                    if Magnitude < u82 * 1.2 then
                        v.wantGear = true
                        v:_buildGear()
                    elseif not v3 or not (Magnitude < u80) then
                        v.wantGear = false
                        v:_dropGear()
                    else
                        v.wantGear = true
                        v:_buildGear()
                    end
                elseif not v.gearBuilding then
                    if not v3 or not (Magnitude < u80) then
                        v.wantGear = false
                        v:_dropGear()
                    else
                        v.wantGear = true
                        v:_buildGear()
                    end
                elseif Magnitude < u82 * 1.2 then
                    v.wantGear = true
                    v:_buildGear()
                elseif not v3 or not (Magnitude < u80) then
                    v.wantGear = false
                    v:_dropGear()
                else
                    v.wantGear = true
                    v:_buildGear()
                end

                soundRange = v.sound and v.soundRange * 1.2 or v.soundRange
                v1 = v2

                if v1 then
                    v1 = false

                    if v.cur.blade < 0.01 then
                        v1 = v.cur.core < 0.01
                    end
                end

                if Magnitude < soundRange and not v1 then
                    table.insert(u119, v)
                end
            else
                NetRep.release(k)
            end
        end
    end

    table.sort(
        u120,
        function(a1, a2) -- Line: 431
            return a1._d < a2._d
        end
    )

    for i, i2 in ipairs(u120) do
        if i <= 8 then
            i2.full = false
            i2:_drawProps(v7)
        elseif i2.surfaces and not i2.full then
            i2.surfaces:Render()
        end
    end

    table.sort(
        u119,
        function(a1, a2) -- Line: 441
            return a1._d < a2._d
        end
    )

    for i3, j in ipairs(u119) do
        if i3 <= 10 then
            j._heard = true
        end
    end

    for k2, k3 in pairs(copies) do
        if k3._heard then
            k3._heard = nil
            k3:_drive(v7, ServerTimeNow)
        elseif k3.sound then
            k3:_dropSound()
        end
    end

    debug.profileend()
end)

local u131 = setmetatable(
    {},
    {__mode = "k"}
)

local function noteVehicle(a1) -- Line: 462; upvalues: u131 (val)
    if not a1:IsA("Model") then
        return
    end

    local function check() -- Line: 464; upvalues: a1 (val), u131 (upval)
        if a1.Parent then
            if a1:GetAttribute("plane") == true or a1:FindFirstChild("PlaneControls", true) then
                u131[a1] = true
            end
        end
    end

    if a1.Parent then
        if a1:GetAttribute("plane") == true or a1:FindFirstChild("PlaneControls", true) then
            u131[a1] = true
        end
    end

    task.delay(3, check)
end

for i, v in ipairs({"Vehicles", "VehiclesGarage"}) do
    task.spawn(function() -- Line: 473; upvalues: v (val), u131 (val), noteVehicle (val)
        local check
        local v1 = workspace:WaitForChild(v, 30)

        if not v1 then
            return
        end

        for i, i2 in ipairs(v1:GetChildren()) do
            if i2:IsA("Model") then
                function check() -- Line: 464; upvalues: i2 (val), u131 (upval)
                    if i2.Parent then
                        if i2:GetAttribute("plane") == true or i2:FindFirstChild("PlaneControls", true) then
                            u131[i2] = true
                        end
                    end
                end

                if i2.Parent then
                    if i2:GetAttribute("plane") == true or i2:FindFirstChild("PlaneControls", true) then
                        u131[i2] = true
                    end
                end

                task.delay(3, check)
            end
        end

        v1.ChildAdded:Connect(noteVehicle)

        v1.ChildRemoved:Connect(function(a1) -- Line: 478; upvalues: u131 (upval)
            u131[a1] = nil
        end)
    end)
end

local function anyAircraft() -- Line: 481; upvalues: u131 (val)
    for k in pairs(u131) do
        if k.Parent then
            return true
        end

        u131[k] = nil
    end

    return false
end

task.spawn(function() -- Line: 488; upvalues: u73 (val), u131 (val)
    local CurrentCamera, ViewportSize, v1, v2

    while true do
        task.wait(0.2)

        CurrentCamera = workspace.CurrentCamera

        if u73 and CurrentCamera then
            for k in pairs(u131) do
                if not k.Parent then
                    u131[k] = nil
                    continue
                else
                    v1 = true
                end

                if v1 then
                    ViewportSize = CurrentCamera.ViewportSize
                    v2 = 0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1.78

                    u73:FireServer(CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector, (math.atan((math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)) * (math.sqrt(1 + v2 * v2)))))
                end

                break
            end

            if false then
                ViewportSize = CurrentCamera.ViewportSize
                v2 = 0 < ViewportSize.Y and ViewportSize.X / ViewportSize.Y or 1.78

                u73:FireServer(CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector, (math.atan((math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)) * (math.sqrt(1 + v2 * v2)))))
            end
        end
    end
end)