-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.SeekerTrack
-- Decompile time: 111.00 ms

local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TrajectoryShared = require(game.ReplicatedStorage.VehicleModuleScripts.TrajectoryShared)
local Kinds = script:WaitForChild("Kinds")
local u31 = {}
u31.IR = require(Kinds:WaitForChild("IR"))
u31.ARH = require(Kinds:WaitForChild("ARH"))
u31.ARM = require(Kinds:WaitForChild("ARM"))
u31.TV = require(Kinds:WaitForChild("TV"))
u31.SARH = require(Kinds:WaitForChild("SARH"))
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local u65 = {
    INTENSITY_SCALE = 1500,
    SPIRAL_PERIOD = 30,
    SPIRAL_TURNS = 10,
    SPIRAL_AMP_FRAC = 1,
    JITTER_AMP_FRAC = 0.01,
    FOV_MULT = 10,
    JAM_COOLDOWN = 0.5,
}
local u70 = Color3.new(1, 0.298039, 0.298039)
local u75 = Color3.new(1, 1, 1)
local u76 = nil
local u77 = true
local u78 = 0

local function resolveIRCMChassis(a1) -- Line: 44
    local Parent = a1.Parent

    while Parent do
        if Parent.Parent == workspace.Vehicles then
            break
        end

        Parent = Parent.Parent
    end

    return Parent
end

local function rebuildIRCMCache() -- Line: 52; upvalues: u76 (ref), CollectionService (val), u77 (ref), u78 (ref)
    local Parent, VehiclesSim, _workspace, v1
    u76 = {}

    for i, v in ipairs(CollectionService:GetTagged("IRCM")) do
        if v:IsA("BasePart") and v.Parent then
            _workspace = workspace

            if v:IsDescendantOf(_workspace) then
                VehiclesSim = workspace.VehiclesSim

                if not v:IsDescendantOf(VehiclesSim) then
                    v1 = {part = v}
                    Parent = v.Parent

                    while Parent do
                        if Parent.Parent == workspace.Vehicles then
                            break
                        end

                        Parent = Parent.Parent
                    end

                    v1.chassis = Parent
                    table.insert(u76, v1)
                end
            end
        end
    end

    u77 = false
    u78 = os.clock()
end

;(CollectionService:GetInstanceAddedSignal("IRCM")):Connect(function() -- Line: 64; upvalues: u77 (ref)
    u77 = true
end)

;(CollectionService:GetInstanceRemovedSignal("IRCM")):Connect(function() -- Line: 65; upvalues: u77 (ref)
    u77 = true
end)

local function getIRCMs() -- Line: 67; upvalues: u77 (ref), u76 (ref), u78 (ref), rebuildIRCMCache (val)
    if u77 or not u76 or 0.5 <= os.clock() - u78 then
        rebuildIRCMCache()
    end

    return u76
end

local u98 = {camera = CurrentCamera, cs = CollectionService, IRCM = u65}
u98.__index = u98
local u99 = 0

function u98.new(a1) -- Line: 83; upvalues: u31 (val), u99 (ref), u98 (val)
    local IR = a1.kind and u31[a1.kind] or u31.IR
    u99 = u99 + 1

    return (setmetatable(
        {
            locked = false,
            scanning = false,
            lastSmokeUpdate = 0,
            SMOKE_UPDATE_INTERVAL = 0.5,
            trueLockPlaying = false,
            spiralPhase = 0,
            jamLastSeen = (-1 / 0),
            scanKey = "SeekerScan" .. u99,
            threads = {},
            tasks = {},
            gm = a1.gm,
            gb = a1.gb,
            gbn = a1.gb.Name,
            sf = a1.sf,
            kind = IR,
            kindOverridden = a1.kind ~= nil,
            assets = a1.lockAssets,
            targetCFrame = CFrame.new(),
            ID = math.random(),
        },
        u98
    ))
end

function u98.beginlock(a1) -- Line: 114; upvalues: u31 (val), RunService (val)
    if not a1.gb then
        return
    end

    if not a1.kindOverridden and a1.shellreference then
        local IR = u31[(a1.shellreference:GetAttribute("SeekerType"))] or u31.IR
        a1.kind = IR
    end

    if not a1.kind.acquisitionGate(a1) then
        if a1.gb then
            a1.gb:SetAttribute("warming", false)
            a1.gb:SetAttribute("warm", false)
        end

        return
    end

    if a1.startthread then
        pcall(function() -- Line: 132; upvalues: a1 (val)
            task.cancel(a1.startthread)
        end)
    end

    a1.startthread = task.spawn(function() -- Line: 134; upvalues: a1 (val), RunService (upval)
        a1.scanning = true
        a1:attemptlock()

        if a1.kind.needsRadar then
            local v1 = task.spawn(function() -- Line: 139; upvalues: a1 (upval), RunService (upval)
                while a1.scanning do
                    if not a1.kind.runtimeGate(a1) then
                        a1.scanning = false
                        a1.gb:SetAttribute("warming", false)
                        a1.gb:SetAttribute("warm", false)
                        RunService:UnbindFromRenderStep(a1.scanKey)
                        a1:stop()

                        return
                    end

                    task.wait(0.1)
                end
            end)
            table.insert(a1.tasks, v1)
        end

        task.wait(a1.gb:GetAttribute("IRWaitTime") or 10)

        if not a1.locked then
            a1.scanning = false
            a1.gb:SetAttribute("warming", false)
            a1.gb:SetAttribute("warm", false)
            a1:stop()
        end
    end)
end

function u98:attemptlock()
    -- Line: 165
    -- upvalues: RunService (val), Kinds (val), u75 (val), CollectionService (val), UserInputService (val)
    -- upvalues: CurrentCamera (val), u65 (val), u77 (ref), u76 (ref), u78 (ref), rebuildIRCMCache (val)
    -- upvalues: TrajectoryShared (val), u70 (val)
    local u50
    RunService:UnbindFromRenderStep(self.scanKey)

    self.snapNextFrame = true
    local u7 = {
        BASE_TEMP = 90,
        MIN_DISTANCE = 1,
        LOCK_THRESHOLD = 0.01,
        MAX_RAYCAST_DISTANCE = 17850,
        CLOSE_RANGE_DISTANCE = 178.5,
        CLOSE_RANGE_FOV = 30,
        AMBIENT_TEMP = 15,
        MIN_DETECT_DIFF = 3,
        BASE_PITCH = 0.8,
        MAX_PITCH = 1,
        PITCH_SMOOTH = 1,
        REF_SIGMA = 1,
        ALPHA = 1,
        MIN_SCALE = 0.0001,
    }
    self.CONFIG = u7
    local gb = self.gb
    local Attachment = self.gb.Attachment
    local v1 = Kinds:FindFirstChild(self.kind.name)
    local LockIndicator_2 = v1 and v1:FindFirstChild("LockIndicator") or self.assets.LockIndicator

    if self._activeLockAttachment then
        self._activeLockAttachment:Destroy()

        self._activeLockAttachment = nil
    end

    if not LockIndicator_2:IsA("Attachment") then
        u50 = Instance.new("Attachment")
        u50.Name = "LockIndicator"
        u50.Parent = self.gb
        LockIndicator_2:Clone().Parent = u50
    else
        u50 = LockIndicator_2:Clone()
        u50.Parent = self.gb
    end

    self._activeLockAttachment = u50

    local function cloneShellSound(a1) -- Line: 213; upvalues: self (val)
        if not self.shellreference then
            return nil
        end

        local v1 = self.shellreference:FindFirstChild(a1, true)

        if v1 and v1:IsA("Sound") then
            local v2 = v1:Clone()
            v2.SoundGroup = game.SoundService.Unaffected
            v2.Parent = game.SoundService

            return v2
        end

        return nil
    end

    local Growl = cloneShellSound("Growl")
    local TrueLock = cloneShellSound("TrueLock")
    self._growl = Growl
    self._trueLock = TrueLock
    local u66 = nil

    for i, v in ipairs(u50:GetDescendants()) do
        if v:IsA("BillboardGui") then
            u66 = v
            break
        end
    end

    u66.Adornee = u50

    for i2, i3 in ipairs(self.gb:GetChildren()) do
        if i3.Name == "AimingReticle" then
            i3:Destroy()
        end
    end

    local u110 = Instance.new("Attachment")
    u110.Name = "AimingReticle"
    u110.Parent = self.gb
    local u117 = u66:Clone()
    u117.Parent = u110
    u117.Adornee = u110
    u117.Enabled = true
    local Frame = u117:FindFirstChild("Frame", true)
    local UIStroke = Frame

    if UIStroke then
        UIStroke = Frame:FindFirstChildOfClass("UIStroke")
    end

    local u135 = self.gb:FindFirstChild("Attachment")
    local u136 = {false, self.gm.chassis}
    self.jamLastSeen = (-1 / 0)
    self.spiralPhase = 0
    self._irHoldTarget = nil
    self._irHoldStart = 0

    if UIStroke then
        UIStroke.Color = u75
    end

    local function collectCrosshairs(a1) -- Line: 263
        if not a1 then
            return nil
        end

        local Scan = a1:FindFirstChild("Scan", true)

        if not Scan then
            return nil
        end

        local v1 = {}

        for i, v in ipairs(Scan:GetChildren()) do
            if v.Name == "Crosshair" then
                table.insert(v1, v)
            end
        end

        return {frame = Scan, crosshairs = v1}
    end

    local u151 = collectCrosshairs(u66)
    local u156 = collectCrosshairs(u117)

    local function setCrosshairsVisible(a1, a2) -- Line: 279
        if not a1 then
            return
        end

        for i, v in ipairs(a1.crosshairs) do
            v.Visible = a2
        end
    end

    if u151 then
        for i4, j in ipairs(u151.crosshairs) do
            j.Visible = false
        end
    end

    if u156 then
        for i5, k in ipairs(u156.crosshairs) do
            k.Visible = false
        end
    end

    local function isTVShell() -- Line: 287; upvalues: self (val)
        return self.shellreference and self.shellreference:GetAttribute("SeekerType") == "TV"
    end

    self._flashPhase = 0
    local u205 = math.rad((gb:GetAttribute("FoV")) or 30) / 2
    local u216 = math.rad(u7.CLOSE_RANGE_FOV) / 2
    local u219 = RaycastParams.new()

    local function updateIgnoreList(a1) -- Line: 304; upvalues: self (val), gb (val), CollectionService (upval)
        local v1

        if not self.cachedIgnoreList then
            v1 = {gb, self.gm.chassis, workspace.Projectiles}

            for k, v in pairs(CollectionService:GetTagged("SmokeObj")) do
                table.insert(v1, v)
            end

            self.cachedIgnoreList = v1
            self.lastSmokeUpdate = a1
        else
            v1 = a1 - self.lastSmokeUpdate

            if self.SMOKE_UPDATE_INTERVAL < v1 then
                v1 = {gb, self.gm.chassis, workspace.Projectiles}

                for k2, i in pairs(CollectionService:GetTagged("SmokeObj")) do
                    table.insert(v1, i)
                end

                self.cachedIgnoreList = v1
                self.lastSmokeUpdate = a1
            end
        end

        return self.cachedIgnoreList
    end

    local function checkSmokeObstruction(a1, a2) -- Line: 316; upvalues: gb (val), CollectionService (upval)
        if gb:GetAttribute("IgnoreSmoke") then
            return false
        end

        local Tagged = CollectionService:GetTagged("SmokeObj")

        if #Tagged == 0 then
            return false
        end

        local v1 = RaycastParams.new()
        v1.IncludeInstances = Tagged
        local v2 = workspace:Raycast(a1, a2 - a1, v1)

        return v2 and v2.Instance and v2.Instance:HasTag("SmokeObj") or false
    end

    local u222 = {}

    local function getBoundingBoxes(a1) -- Line: 331; upvalues: u222 (val)
        if not a1 then
            return {}
        end

        if not u222[a1] then
            local v1 = {}

            for i, v in ipairs(a1:GetDescendants()) do
                if v.Name == "Bounding Box" and v:IsA("BasePart") then
                    table.insert(v1, v)
                end
            end

            local Fuselage = a1:FindFirstChild("Fuselage")

            if Fuselage and Fuselage:IsA("Folder") then
                for i2, i3 in ipairs(Fuselage:GetDescendants()) do
                    if i3.Name == "Bounding Box" and i3:IsA("BasePart") then
                        table.insert(v1, i3)
                    end
                end
            end

            u222[a1] = v1
        end

        return u222[a1]
    end

    local function updateGrowl(a1) -- Line: 399; upvalues: Growl (val), TrueLock (val), self (val), u7 (val)
        if not Growl and not TrueLock then
            return
        end

        if not self.gb:GetAttribute("warm") then
            if Growl and Growl.IsPlaying then
                Growl:Stop()
            end

            if TrueLock and TrueLock.IsPlaying then
                TrueLock:Stop()
            end

            self.trueLockPlaying = false

            return
        end

        local v1 = math.clamp(a1 / 1, 0, 1) * 100

        if v1 >= 95 then
            if Growl and Growl.IsPlaying then
                Growl:Stop()
            end

            if TrueLock and not TrueLock.IsPlaying then
                TrueLock:Play()
            end

            self.trueLockPlaying = TrueLock ~= nil

            return
        end

        if TrueLock and TrueLock.IsPlaying then
            TrueLock:Stop()
        end

        self.trueLockPlaying = false

        if Growl then
            Growl.PlaybackSpeed = math.clamp(Growl.PlaybackSpeed + (u7.BASE_PITCH + v1 / 100 * (u7.MAX_PITCH - u7.BASE_PITCH) - Growl.PlaybackSpeed) * u7.PITCH_SMOOTH, u7.BASE_PITCH, u7.MAX_PITCH)

            if not Growl.IsPlaying then
                Growl:Play()
            end
        end
    end

    updateGrowl(0)

    if u66 then
        u66.Enabled = false
    end

    if u117 then
        u117.Enabled = true
    end

    local u256 = 0
    local u257 = {CONFIG = u7, head = Attachment}

    function u257.inFOV(a1, a2, a3, a4) -- Line: 295; upvalues: u7 (val), u216 (val), u205 (val)
        local v1 = a4 <= u7.CLOSE_RANGE_DISTANCE ^ 2 and u216 or u205
        return math.acos((math.clamp(a3:Dot((a1 - a2).Unit), -1, 1))) <= v1
    end

    function u257.visible(a1, a2, a3, a4, a5)
        -- Line: 357
        -- upvalues: u7 (val), self (val), checkSmokeObstruction (val), updateIgnoreList (val), getBoundingBoxes (val)
        -- upvalues: u219 (val)
        if a3 and a3.Parent then
            local v1 = a1 - a2
            local v2 = v1:Dot(v1)

            if u7.MAX_RAYCAST_DISTANCE ^ 2 < v2 then
                return false
            end

            if not self.kind.usesLOS() then
                return true
            end

            if checkSmokeObstruction(a2, a1) then
                return false
            end

            local v3 = table.clone((updateIgnoreList(a5)))

            if a4 then
                local v4 = a4:FindFirstChild("Hull")
                local Turret = a4:FindFirstChild("Turret")
                local Fuselage = a4:FindFirstChild("Fuselage")

                if v4 then
                    table.insert(v3, v4)
                end

                if Turret then
                    table.insert(v3, Turret)
                end

                if Fuselage then
                    table.insert(v3, Fuselage)
                end

                for i, v in ipairs((getBoundingBoxes(a4))) do
                    table.insert(v3, v)
                end
            end

            u219.ExcludeInstances = v3
            v3 = workspace:Raycast(a2, v1, u219)

            if not v3 then
                return true
            end

            if v3.Instance ~= a3 and not v3.Instance:IsDescendantOf(a4 or a3) then
                local v5 = (v3.Position - a2):Dot(v3.Position - a2)
                v5 = v2 - 2 <= v5

                return v5
            end

            return true
        end

        return false
    end

    u257.ownChassis = self.gm.chassis
    u257.vehicleCache = {}
    u257.droneCache = {}
    u257.shell = self.shellreference
    self.ctx = u257

    RunService:BindToRenderStep(
        self.scanKey,
        Enum.RenderPriority.Camera.Value,
        function(a1)
            -- Line: 452
            -- upvalues: self (val), updateGrowl (val), u66 (ref), u117 (val), u50 (ref), u110 (val)
            -- upvalues: UserInputService (upval), CurrentCamera (upval), u219 (val), u135 (val), u65 (upval)
            -- upvalues: u77 (upval), u76 (upval), u78 (upval), rebuildIRCMCache (upval), TrajectoryShared (upval)
            -- upvalues: u136 (val), UIStroke (val), u70 (upval), u75 (upval), u256 (ref), u257 (val), Attachment (val)
            -- upvalues: u151 (val), Growl (val), TrueLock (val), u156 (val), u7 (val)
            local v1, v2, v3, v4, v5

            if not self.kind.runtimeGate(self) then
                self.scanning = false
                self.gb:SetAttribute("warming", false)
                self.gb:SetAttribute("warm", false)
                updateGrowl(0)

                if u66 then
                    u66.Enabled = false
                end

                if u117 then
                    u117.Enabled = true
                end

                local BillboardGui = u50:FindFirstChild("BillboardGui")

                if BillboardGui then
                    BillboardGui.Enabled = false
                end

                self.lockedobj = nil
                self.locked = false

                self:stop()

                return
            end

            local v6 = os.clock()

            if self.targetCFrame
                and self.gb
                and self.gb:FindFirstChild("Attachment")
                and not self.snapNextFrame then
                v1 = math.rad((self.gb:GetAttribute("TrackRate")) or 45)
                local CFrame_2 = self.gb.Attachment.CFrame
                local targetCFrame = self.targetCFrame
                v4, v5 = (CFrame_2:Inverse() * targetCFrame):ToAxisAngle()

                if 0.001 < v4.Magnitude and v5 == v5 then
                    v3 = v5 * (1 - (math.exp(-10 * a1)))
                    v2 = v1 * a1
                    v3 = CFrame.fromAxisAngle(v4.Unit, (math.clamp(v3, -v2, v2)))
                    self.gb.Attachment.CFrame = CFrame_2 * v3
                end
            end

            if self.shellreference and self.gb:FindFirstChild("Attachment") then
                local Unit_3, v7, v8, v9, v10, v11
                local Attachment_2 = self.gb.Attachment
                u110.WorldPosition = Attachment_2.WorldPosition
                    + Attachment_2.WorldCFrame.LookVector * 17850

                if not (self.shellreference:GetAttribute("IRSlewing") == true)
                    or not shared.isTracking
                    or not shared.trackedTarget
                    or not shared.trackedTarget.Parent then
                    local X, Y, Y_2

                    if not self.gm.chassis then
                        X = CurrentCamera.ViewportSize.X / 2
                        Y_2 = CurrentCamera.ViewportSize.Y
                        Y = Y_2 / (if not shared.zoomed.Value then 3 else 2)
                    else
                        local MouseLocation

                        if self.gm.chassis:GetAttribute("heli") then
                            if not UserInputService.MouseEnabled then
                                X = CurrentCamera.ViewportSize.X / 2
                                Y = CurrentCamera.ViewportSize.Y / 2
                            else
                                MouseLocation = UserInputService:GetMouseLocation()
                                X = MouseLocation.X
                                Y = MouseLocation.Y
                            end
                        elseif not self.gm.chassis:GetAttribute("plane") then
                            X = CurrentCamera.ViewportSize.X / 2
                            Y_2 = CurrentCamera.ViewportSize.Y
                            Y = Y_2 / (if not shared.zoomed.Value then 3 else 2)
                        elseif not UserInputService.MouseEnabled then
                            X = CurrentCamera.ViewportSize.X / 2
                            Y = CurrentCamera.ViewportSize.Y / 2
                        else
                            MouseLocation = UserInputService:GetMouseLocation()
                            X = MouseLocation.X
                            Y = MouseLocation.Y
                        end
                    end

                    v4 = CurrentCamera:ViewportPointToRay(X, Y, 0)
                    u219.ExcludeInstances = {
                        self.gm.chassis,
                        workspace.VehiclesSim,
                        workspace.Projectiles,
                    }
                    v3 = (self.gb:GetAttribute("ConeRange") or 50) * 3570
                    v2 = workspace:Raycast(v4.Origin, v4.Direction * v3, u219)
                    v10 = v2 and v2.Position or v4.Origin + v4.Direction * v3
                else
                    v10 = not (shared.trackedTargetOffsetFor ~= shared.trackedTarget)
                        and shared.trackedTargetOffset
                        or shared.trackedTarget.Position
                end

                v1 = self.gb:FindFirstChild("Attachment")

                if not v1 then
                    return
                end

                local Parent = v1.Parent
                v3 = math.rad((self.gb:GetAttribute("Gimbal")) or 25) / 2
                local LookVector_2 = self.gb.CFrame.LookVector
                v4 = v10 - v1.WorldPosition

                if v4.Magnitude < 0.001 then
                    return
                end

                local Unit = v4.Unit

                if not ((math.acos((math.clamp(LookVector_2:Dot(Unit), -1, 1)))) <= v3) then
                    v11 = LookVector_2:Cross(Unit)
                    Unit_3 = if not (0.001 < v11.Magnitude) then
                        LookVector_2
                    else
                        (CFrame.fromAxisAngle(v11.Unit, v3) * LookVector_2).Unit
                else
                    Unit_3 = Unit
                end

                local v12 = Parent.CFrame:ToObjectSpace((CFrame.lookAt(v1.WorldPosition, v1.WorldPosition + Unit_3, (Vector3.new(0, 1, 0)))))
                v5 = (CFrame.new(v1.CFrame.Position)) * (v12 - v12.Position)
                v12 = 0
                local shellreference = true

                if self.kind.name ~= "ARM" then
                    shellreference = true

                    if self.kind.name ~= "ARH" then
                        shellreference = true

                        if self.kind.name ~= "SARH" then
                            shellreference = self.shellreference
                                and self.shellreference:GetAttribute("IRCCM") == true
                        end
                    end
                end

                if not shellreference and u135 then
                    local Attribute_3, LookVector_3, Position_2, _ipairs, chassis, part, v13, v14

                    if self.gb:GetAttribute("warming") then
                        Position_2 = self.gb.Position
                        LookVector_3 = u135.WorldCFrame.LookVector
                        v10 = math.rad((math.min((self.gb:GetAttribute("FoV") or 30) * u65.FOV_MULT, 360)) / 2)
                        chassis = self.gm.chassis
                        _ipairs = ipairs

                        if u77 or not u76 or 0.5 <= os.clock() - u78 then
                            rebuildIRCMCache()
                        end

                        v7 = a1

                        for i, v in _ipairs(u76) do
                            part = v.part

                            if not part.Parent then
                                u77 = true
                            elseif v.chassis ~= chassis
                                and not TrajectoryShared.tdcmDisabled("IRCM", v.chassis) then
                                Attribute_3 = part:GetAttribute("Health")

                                if not Attribute_3 or not (Attribute_3 <= 0) then
                                    v13 = part:GetAttribute("ConeAngle") or 30

                                    if TrajectoryShared.isInCone(part.Position, part.CFrame.LookVector, Position_2, v13) then
                                        v14 = math.clamp(LookVector_3:Dot((part.Position - Position_2).Unit), -1, 1)

                                        if math.acos(v14) <= v10 then
                                            u136[1] = v.chassis

                                            if TrajectoryShared.hasLineOfSight(part.Position, Position_2, part, u136) then
                                                v14 = (Position_2 - part.Position).Magnitude / 3.57
                                                v12 = math.min(v12 + (part:GetAttribute("Power") or 1) * u65.INTENSITY_SCALE / math.max(v14 * v14, 1), 1)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    elseif self.gb:GetAttribute("warm") then
                        Position_2 = self.gb.Position
                        LookVector_3 = u135.WorldCFrame.LookVector
                        v10 = math.rad((math.min((self.gb:GetAttribute("FoV") or 30) * u65.FOV_MULT, 360)) / 2)
                        chassis = self.gm.chassis
                        _ipairs = ipairs

                        if u77 or not u76 or 0.5 <= os.clock() - u78 then
                            rebuildIRCMCache()
                        end

                        v7 = a1

                        for i2, i3 in _ipairs(u76) do
                            part = i3.part

                            if not part.Parent then
                                u77 = true
                            elseif i3.chassis ~= chassis
                                and not TrajectoryShared.tdcmDisabled("IRCM", i3.chassis) then
                                Attribute_3 = part:GetAttribute("Health")

                                if not Attribute_3 or not (Attribute_3 <= 0) then
                                    v13 = part:GetAttribute("ConeAngle") or 30

                                    if TrajectoryShared.isInCone(part.Position, part.CFrame.LookVector, Position_2, v13) then
                                        v14 = math.clamp(LookVector_3:Dot((part.Position - Position_2).Unit), -1, 1)

                                        if math.acos(v14) <= v10 then
                                            u136[1] = i3.chassis

                                            if TrajectoryShared.hasLineOfSight(part.Position, Position_2, part, u136) then
                                                v14 = (Position_2 - part.Position).Magnitude / 3.57
                                                v12 = math.min(v12 + (part:GetAttribute("Power") or 1) * u65.INTENSITY_SCALE / math.max(v14 * v14, 1), 1)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                if v12 > 0 then
                    self.jamLastSeen = v6
                end

                self.jammed = v6 - self.jamLastSeen <= u65.JAM_COOLDOWN

                if UIStroke then
                    UIStroke.Color = v4 and u70 or u75
                end

                if not (v12 > 0) or not u135 then
                    self.spiralPhase = 0
                    self.targetCFrame = v5
                else
                    self.spiralPhase = self.spiralPhase + v7 / u65.SPIRAL_PERIOD
                    v4 = math.rad((self.gb:GetAttribute("Gimbal")) or 25) / 2
                    v11 = math.min(self.spiralPhase, 1) * v4 * u65.SPIRAL_AMP_FRAC
                        * v12
                    v8 = self.spiralPhase * u65.SPIRAL_TURNS * 3.141592653589793 * 2
                    v9 = v4 * u65.JITTER_AMP_FRAC * v12
                    v4 = v5
                        * CFrame.Angles(math.sin(v8) * v11 + (math.random() * 2 - 1) * v9, math.cos(v8) * v11 + (math.random() * 2 - 1) * v9, 0)
                    self.targetCFrame = v4
                    u135.CFrame = v4
                end

                if self.snapNextFrame then
                    self.gb.Attachment.CFrame = self.targetCFrame
                    self.snapNextFrame = false
                end

                local WorldPosition_2 = self.gb.Attachment.WorldPosition
                v5 = {}

                if 0.5 < v6 - u256 then
                    u257.vehicleCache = workspace.Vehicles:GetChildren()
                    u257.droneCache = workspace.Drones:GetChildren()
                    u256 = v6
                end

                self.kind.collectTargets(u257, WorldPosition_2, v6, self.shellreference:GetAttribute("Sensitivity") or 8, v5)

                table.sort(
                    v5,
                    function(a1, a2) -- Line: 646
                        return a2.strength < a1.strength
                    end
                )

                local SUN = workspace:FindFirstChild("SUN")
                v8 = false

                if self.kind.name == "IR" and SUN and SUN:IsA("BasePart") then
                    if self.gb:GetAttribute("warming") or self.gb:GetAttribute("warm") then
                        v9 = SUN.Position - WorldPosition_2
                        local Magnitude = v9.Magnitude

                        if Magnitude > 1
                            and (math.deg((math.acos((math.clamp(Attachment.WorldCFrame.LookVector:Dot(v9 / Magnitude), -1, 1))))))
                                <= math.deg((math.atan((math.max(SUN.Size.X, SUN.Size.Y, SUN.Size.Z)) * 0.5 / Magnitude)))
                                    + 10 then
                            local v15 = RaycastParams.new()
                            v15.ExcludeInstances = {self.gm.chassis, SUN}

                            if not workspace:Raycast(WorldPosition_2, v9, v15) then
                                v8 = true
                            end
                        end
                    end
                end

                self.sunlocked = v8

                if v8 and self.gb:GetAttribute("warm") then
                    if u66 then
                        u66.Enabled = true
                    end

                    if u117 then
                        u117.Enabled = false
                    end

                    u50.WorldPosition = SUN.Position

                    if u151 then
                        for i4, j in ipairs(u151.crosshairs) do
                            j.Visible = true
                        end
                    end

                    local shellreference_2 = self.shellreference
                        and self.shellreference:GetAttribute("SeekerType") == "TV"

                    if not shellreference_2 then
                        local Frame = u66:FindFirstChild("Frame", true)

                        if Frame and Frame:FindFirstChildOfClass("UIStroke") then
                            local UIStroke_2 = Frame:FindFirstChildOfClass("UIStroke")
                            UIStroke_2.Color = u70
                        end
                    end

                    self.lockedobj = SUN
                    self.bestpos = SUN.Position
                    self.locked = true
                    self.targetList = {}

                    if not Growl and not TrueLock then
                        return
                    end

                    if not self.gb:GetAttribute("warm") then
                        if Growl and Growl.IsPlaying then
                            Growl:Stop()
                        end

                        if TrueLock and TrueLock.IsPlaying then
                            TrueLock:Stop()
                        end

                        self.trueLockPlaying = false

                        return
                    end

                    if Growl and Growl.IsPlaying then
                        Growl:Stop()
                    end

                    if TrueLock and not TrueLock.IsPlaying then
                        TrueLock:Play()
                    end

                    self.trueLockPlaying = TrueLock ~= nil

                    return
                end

                if #v5 > 0 and self.gb:GetAttribute("warm") then
                    v8 = v5[1]

                    if self.kind.name == "IR" then
                        if v8.target ~= self._irHoldTarget then
                            self._irHoldTarget = v8.target
                            self._irHoldStart = v6
                        end

                        if v6 - self._irHoldStart < 0.2 then
                            if u151 then
                                for i5, k in ipairs(u151.crosshairs) do
                                    k.Visible = false
                                end
                            end

                            if u156 then
                                for i6, n in ipairs(u156.crosshairs) do
                                    n.Visible = false
                                end
                            end

                            if u66 then
                                u66.Enabled = false
                            end

                            if u117 then
                                u117.Enabled = true
                            end

                            self.lockedobj = nil
                            self.locked = false
                            self.targetList = {}

                            updateGrowl(0)

                            return
                        end
                    end

                    local shellreference_3 = self.shellreference
                        and self.shellreference:GetAttribute("SeekerType") == "TV"

                    if shellreference_3
                        and (TrajectoryShared.calculateTVLockQualityIntegrated(self.shellreference, v8.target, WorldPosition_2, u257.head.WorldCFrame.LookVector))
                            < (u7.LOCK_THRESHOLD or 0.01) then
                        if u151 then
                            for i7, m in ipairs(u151.crosshairs) do
                                m.Visible = false
                            end
                        end

                        if u156 then
                            for i8, i52 in ipairs(u156.crosshairs) do
                                i52.Visible = false
                            end
                        end

                        if u66 then
                            u66.Enabled = false
                        end

                        if not self.gb:GetAttribute("warm") then
                            if u117 then
                                u117.Enabled = true
                            end

                            self._flashPhase = 0
                        else
                            self._flashPhase = (self._flashPhase or 0) + v7
                            local v16 = math.floor(self._flashPhase * 4) % 2 == 0

                            if u117 then
                                u117.Enabled = v16
                            end
                        end

                        self.lockedobj = nil
                        self.locked = false
                        self.targetList = {}

                        updateGrowl(0)

                        return
                    end

                    if u66 then
                        u66.Enabled = true
                    end

                    if u117 then
                        u117.Enabled = false
                    end

                    if u151 then
                        for i9, i62 in ipairs(u151.crosshairs) do
                            i62.Visible = true
                        end
                    end

                    local position = v8.position
                    u50.WorldPosition = position
                    local shellreference_4 = self.shellreference
                        and self.shellreference:GetAttribute("SeekerType") == "TV"

                    if not shellreference_4 then
                        local Frame_2 = u66:FindFirstChild("Frame", true)

                        if Frame_2 and Frame_2:FindFirstChildOfClass("UIStroke") then
                            local UIStroke_3 = Frame_2:FindFirstChildOfClass("UIStroke")
                            UIStroke_3.Color = u70
                        end
                    end

                    self.lockedobj = v8.target
                    self.bestpos = position
                    self.locked = true
                    self.targetList = v5

                    updateGrowl(v8.strength)

                    return
                end

                self._irHoldTarget = nil

                if u151 then
                    for i10, i72 in ipairs(u151.crosshairs) do
                        i72.Visible = false
                    end
                end

                if u156 then
                    for i11, i82 in ipairs(u156.crosshairs) do
                        i82.Visible = false
                    end
                end

                local shellreference_5 = self.shellreference
                    and self.shellreference:GetAttribute("SeekerType") == "TV"

                if not shellreference_5 or not self.gb:GetAttribute("warm") then
                    if u66 then
                        local shellreference_6 = self.shellreference
                            and self.shellreference:GetAttribute("SeekerType") == "TV"

                        if not shellreference_6 then
                            local Frame_3 = u66:FindFirstChild("Frame", true)

                            if Frame_3 and Frame_3:FindFirstChildOfClass("UIStroke") then
                                local UIStroke_4 = Frame_3:FindFirstChildOfClass("UIStroke")
                                UIStroke_4.Color = u75
                            end
                        end

                        u66.Enabled = false
                    end

                    if u117 then
                        u117.Enabled = true
                    end

                    self._flashPhase = 0
                else
                    self._flashPhase = (self._flashPhase or 0) + v7
                    v9 = math.floor(self._flashPhase * 4) % 2 == 0

                    if u117 then
                        u117.Enabled = v9
                    end

                    if u66 then
                        u66.Enabled = false
                    end
                end

                self.lockedobj = nil
                self.locked = false
                self.targetList = {}

                updateGrowl(0)
            end
        end
    )
end

function u98:stop() -- Line: 797; upvalues: RunService (val)
    for k, v in pairs(self.threads) do
        v:Disconnect()
    end

    local v1 = coroutine.running()

    for k2, i in pairs(self.tasks) do
        if i and i ~= v1 then
            pcall(task.cancel, i)
        end
    end

    table.clear(self.tasks)
    RunService:UnbindFromRenderStep(self.scanKey)

    if self.gb then
        self.gb:SetAttribute("warming", false)
        self.gb:SetAttribute("warm", false)
    end

    self.spiralPhase = 0
    self.jammed = false
    self.jamLastSeen = (-1 / 0)

    if self._growl then
        if self._growl.IsPlaying then
            self._growl:Stop()
        end

        self._growl:Destroy()

        self._growl = nil
    end

    if self._trueLock then
        if self._trueLock.IsPlaying then
            self._trueLock:Stop()
        end

        self._trueLock:Destroy()

        self._trueLock = nil
    end

    if self._activeLockAttachment then
        self._activeLockAttachment:Destroy()

        self._activeLockAttachment = nil
    end

    if self.gb then
        for i2, j in ipairs(self.gb:GetChildren()) do
            if j.Name == "AimingReticle" then
                j:Destroy()
            end
        end
    end

    if self.startthread then
        pcall(function() -- Line: 841; upvalues: self (val)
            task.cancel(self.startthread)
        end)
    end

    self.scanning = false
    self.trueLockPlaying = false
end

return u98