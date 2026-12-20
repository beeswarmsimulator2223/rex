-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls.Fire.IRLock_Backup
-- Decompile time: 56.18 ms

game:GetService("TweenService")

local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local RCSRadarModule = require(game.ReplicatedStorage.VehicleModuleScripts.TurretControls.Radar.RCSRadarModule)
local u23 = {}
u23.camera = workspace.CurrentCamera
u23.cs = CollectionService
u23.__index = u23

function u23.new(a1, a2, a3) -- Line: 14; upvalues: u23 (val)
    local v1 = {
        locked = false,
        scanning = false,
        lastSmokeUpdate = 0,
        SMOKE_UPDATE_INTERVAL = 0.5,
        trueLockPlaying = false,
        threads = {},
        tasks = {},
        gm = a1,
        gb = a2,
        gbn = a2.Name,
        sf = a3,
        targetCFrame = CFrame.new(),
        ID = math.random(),
    }
    setmetatable(v1, u23)

    return v1
end

function u23.beginlock(a1) -- Line: 40; upvalues: RunService (val)
    if a1.gb then
        if a1.gb:GetAttribute("Seeker") == "ARH" then
            if shared.isTracking and shared.trackedTarget then
                if a1.startthread then
                    pcall(function() -- Line: 51; upvalues: a1 (val)
                        task.cancel(a1.startthread)
                    end)
                end

                a1.startthread = task.spawn(function() -- Line: 53; upvalues: a1 (val), RunService (upval)
                    a1.scanning = true
                    a1:attemptlock()

                    if a1.gb:GetAttribute("SeekerType") == "ARH" then
                        local v1 = task.spawn(function() -- Line: 58; upvalues: a1 (upval), RunService (upval)
                            while a1.scanning do
                                if shared.isTracking and shared.trackedTarget then
                                    task.wait(0.1)
                                    continue
                                end

                                warn("Radar lock lost - canceling ARH lock")

                                a1.scanning = false
                                a1.gb:SetAttribute("warming", false)
                                a1.gb:SetAttribute("warm", false)
                                RunService:UnbindFromRenderStep("scan")
                                a1:stop()

                                return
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

                return
            end

            warn("Cannot begin IR lock: ARH missile requires radar lock")

            return
        end

        if a1.startthread then
            pcall(function() -- Line: 51; upvalues: a1 (val)
                task.cancel(a1.startthread)
            end)
        end

        a1.startthread = task.spawn(function() -- Line: 53; upvalues: a1 (val), RunService (upval)
            a1.scanning = true
            a1:attemptlock()

            if a1.gb:GetAttribute("SeekerType") == "ARH" then
                local v1 = task.spawn(function() -- Line: 58; upvalues: a1 (upval), RunService (upval)
                    while a1.scanning do
                        if shared.isTracking and shared.trackedTarget then
                            task.wait(0.1)
                            continue
                        end

                        warn("Radar lock lost - canceling ARH lock")

                        a1.scanning = false
                        a1.gb:SetAttribute("warming", false)
                        a1.gb:SetAttribute("warm", false)
                        RunService:UnbindFromRenderStep("scan")
                        a1:stop()

                        return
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
end

function u23:attemptlock()
    -- Line: 86
    -- upvalues: RunService (val), CollectionService (val), RCSRadarModule (val), u23 (val)
    RunService:UnbindFromRenderStep("scan")

    local u6 = {
        MAX_WEIGHT = 3.4,
        MAX_LOCK_STRENGTH = 340,
        BASE_PITCH = 0.8,
        MAX_PITCH = 1,
        PITCH_SMOOTH = 1,
        MAX_RAYCAST_DISTANCE = 17850,
        CLOSE_RANGE_DISTANCE = 178.5,
        CLOSE_RANGE_FOV = 30,
        AMBIENT_TEMP = 20,
        MIN_DETECT_DIFF = 3,
        REF_DISTANCE = 500,
        REF_SIGMA = 1,
        ALPHA = 1,
        MIN_SCALE = 0.0001,
    }
    u6.MIN_LOCK_THRESHOLD = self.gb:GetAttribute("Threshold") or 5
    self.CONFIG = u6
    local gb = self.gb
    local Attachment = self.gb.Attachment
    local LockIndicator = script:WaitForChild("LockIndicator")
    local Growl = script.Growl
    local TrueLock = script.TrueLock
    Growl.SoundGroup = game.SoundService.Unaffected
    TrueLock.SoundGroup = game.SoundService.Unaffected
    local u31 = nil

    for i, v in ipairs(LockIndicator:GetDescendants()) do
        if v:IsA("BillboardGui") then
            u31 = v
            break
        end
    end

    u31.Adornee = LockIndicator
    local Attachment_2 = Instance.new("Attachment")
    Attachment_2.Name = "AimingReticle"
    Attachment_2.Parent = self.gb
    local u64 = u31:Clone()
    u64.Parent = Attachment_2
    u64.Adornee = Attachment_2
    u64.Enabled = true
    local u75 = math.rad((gb:GetAttribute("FoV")) or 30) / 2
    local u81 = math.rad(u6.CLOSE_RANGE_FOV) / 2
    local u82 = {}
    u82[1] = (Vector3.new(1, 0, 0))
    u82[2] = (Vector3.new(-1, 0, 0))
    u82[3] = (Vector3.new(0, 1, 0))
    u82[4] = (Vector3.new(0, -1, 0))
    u82[5] = (Vector3.new(0, 0, 1))
    u82[6] = (Vector3.new(0, 0, -1))
    u82[7] = (Vector3.new(0, 0, 0))
    u82[8] = (Vector3.new(1, 1, 1))
    u82[9] = (Vector3.new(1, 1, -1))
    u82[10] = (Vector3.new(-1, 1, 1))
    u82[11] = (Vector3.new(-1, 1, -1))
    u82[12] = (Vector3.new(1, -1, 1))
    u82[13] = (Vector3.new(1, -1, -1))
    u82[14] = (Vector3.new(-1, -1, 1))
    u82[15] = (Vector3.new(-1, -1, -1))

    local function getPoints(a1) -- Line: 152; upvalues: u82 (val)
        if a1 and a1.Parent then
            local v1
            local success, err = pcall(function() -- Line: 154; upvalues: a1 (val)
                return a1.Size
            end)

            if not success then
                return {}
            end

            local CFrame_2 = a1.CFrame
            local v2 = err * 0.5
            local v3 = table.create(#u82)

            for i, v in ipairs(u82) do
                v1 = v * v2
                v3[i] = (CFrame_2:PointToWorldSpace(v1))
            end

            return v3
        end

        return {}
    end

    local function inFOV(a1, a2, a3, a4) -- Line: 168; upvalues: u6 (val), u81 (val), u75 (val)
        local v1 = a4 <= u6.CLOSE_RANGE_DISTANCE ^ 2 and u81 or u75
        return math.acos((math.clamp(a3:Dot((a1 - a2).Unit), -1, 1))) <= v1
    end

    local u101 = RaycastParams.new()

    local function updateIgnoreList(a1) -- Line: 177; upvalues: self (val), gb (val), CollectionService (upval)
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

    local function checkSmokeObstruction(a1, a2) -- Line: 189; upvalues: gb (val), CollectionService (upval)
        if gb:GetAttribute("IgnoreSmoke") or false then
            return false
        end

        local v1 = RaycastParams.new()
        local Tagged = CollectionService:GetTagged("SmokeObj")

        if #Tagged == 0 then
            return false
        end

        v1.IncludeInstances = Tagged
        local v2 = a2 - a1
        local v3 = workspace:Raycast(a1, v2, v1)

        if v3 and v3.Instance and v3.Instance:HasTag("SmokeObj") then
            return true
        end

        return false
    end

    local function visible(a1, a2, a3, a4, a5)
        -- Line: 210
        -- upvalues: u6 (val), self (val), checkSmokeObstruction (val), updateIgnoreList (val), u101 (val)
        if a3 and a3.Parent then
            local v1 = a1 - a2
            local v2 = v1:Dot(v1)

            if u6.MAX_RAYCAST_DISTANCE ^ 2 < v2 then
                return false
            end

            local shellreference = self.shellreference
                and self.shellreference:GetAttribute("SeekerType") == "ARH"

            if shellreference then
                return true
            end

            if checkSmokeObstruction(a2, a1) then
                return false
            end

            local v3 = table.clone((updateIgnoreList(a5)))

            if a4 then
                local v4 = a4:FindFirstChild("Hull")
                local Turret = a4:FindFirstChild("Turret")

                if v4 then
                    table.insert(v3, v4)
                end

                if Turret then
                    table.insert(v3, Turret)
                end
            end

            u101.ExcludeInstances = v3
            v3 = workspace:Raycast(a2, v1, u101)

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

    local u105 = {1, 2, 3, 4, 5, 6, 7, 8, 12}

    local function calculateRCSStrength(a1, a2) -- Line: 257; upvalues: RCSRadarModule (upval), u6 (val)
        local v1 = {
            p = 4,
            front = a1:GetAttribute("RCSFront") or 20,
            side = a1:GetAttribute("RCSSide") or 30,
            rear = a1:GetAttribute("RCSRear") or 30,
            top = a1:GetAttribute("RCSTop") or 30,
        }
        local v2 = RCSRadarModule.rcs(a1.CFrame, a2, v1)
        v2 = (RCSRadarModule.rangeScale(v2, u6.REF_SIGMA, u6.ALPHA, u6.MIN_SCALE)) ^ 0.5
            * 10

        return (math.clamp(v2, 0, 10))
    end

    local function calcLock(a1, a2, a3)
        -- Line: 276
        -- upvalues: Attachment (val), self (val), getPoints (val), calculateRCSStrength (val), u6 (val), u105 (val)
        -- upvalues: u81 (val), u75 (val), visible (val), LockIndicator (val)
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        local WorldPosition = Attachment.WorldPosition
        local LookVector = Attachment.WorldCFrame.LookVector
        local v14 = Vector3.new(0, 0, 0)
        local v15 = 0
        local v16 = 0

        if not a1[1] then
            a1 = {a1}
        end

        local shellreference = self.shellreference
            and self.shellreference:GetAttribute("SeekerType") == "ARH"
        local v17, v18 = a2, a3

        for i, v in ipairs(a1) do
            if v and v.Parent then
                v1 = Vector3.new(0, 0, 0)
                v2 = 0
                v3 = 0
                v4 = getPoints(v)
                v5 = v:FindFirstAncestorWhichIsA("Model")

                if not shellreference then
                    v7 = math.max((v:GetAttribute("Temp") or 90) - u6.AMBIENT_TEMP, 0)
                    v6 = if not (v7 < u6.MIN_DETECT_DIFF) then (v7 / 10) ^ 1.2 else 0
                else
                    v6 = calculateRCSStrength(v, v17)
                end

                if not (v6 <= 0) then
                    for i2, i3 in ipairs(u105) do
                        v8 = v4[i3]

                        if not v8 then
                            break
                        end

                        v9 = if i3 ~= 7 then 0.2 else 2
                        v10 = v8 - WorldPosition
                        v11 = v10:Dot(v10)
                        v10 = v11 <= u6.CLOSE_RANGE_DISTANCE ^ 2 and u81 or u75
                        v12 = math.acos((math.clamp(LookVector:Dot((v8 - WorldPosition).Unit), -1, 1)))
                            <= v10

                        if v12 and visible(v8, WorldPosition, v, v5, v18) then
                            v13 = math.clamp(1 / ((math.sqrt(v11) / u6.REF_DISTANCE) ^ 2 + 1), 0, 1)
                            v12 = v9 * v6 * v13
                            v1 = v1 + v8 * v12
                            v2 = v2 + v12
                            v3 = v3 + v12
                        end
                    end

                    if v2 > 0 then
                        v14 = v14 + v1
                        v15 = v15 + v2
                        v16 = v16 + v3
                    end
                end
            end
        end

        if not (v15 > 0) then
            return v16, nil
        end

        local v19 = v14 / v15
        LockIndicator.WorldPosition = v19

        return v16, v19
    end

    local function updateGrowl(a1) -- Line: 351; upvalues: Growl (val), TrueLock (val), self (val), u6 (val)
        if Growl and TrueLock then
            if not self.gb:GetAttribute("warm") then
                if Growl.IsPlaying then
                    Growl:Stop()
                end

                if TrueLock.IsPlaying then
                    TrueLock:Stop()
                end

                self.trueLockPlaying = false

                return
            end

            local v1 = a1 / u6.MAX_WEIGHT * 100

            if v1 >= 95 then
                if Growl.IsPlaying then
                    Growl:Stop()
                end

                if not TrueLock.IsPlaying then
                    TrueLock:Play()
                end

                self.trueLockPlaying = true

                return
            end

            if TrueLock.IsPlaying then
                TrueLock:Stop()
            end

            self.trueLockPlaying = false
            Growl.PlaybackSpeed = math.clamp(Growl.PlaybackSpeed + (u6.BASE_PITCH + v1 / 100 * (u6.MAX_PITCH - u6.BASE_PITCH) - Growl.PlaybackSpeed) * u6.PITCH_SMOOTH, u6.BASE_PITCH, u6.MAX_PITCH)

            if not Growl.IsPlaying then
                Growl:Play()
            end
        end
    end

    updateGrowl(0)

    if u31 then
        u31.Enabled = false
    end

    if u64 then
        u64.Enabled = true
    end

    local u130 = {}
    local u131 = {}
    local u132 = 0

    RunService:BindToRenderStep(
        "scan",
        Enum.RenderPriority.Camera.Value,
        function(a1)
            -- Line: 402
            -- upvalues: self (val), updateGrowl (val), u31 (ref), u64 (val), Attachment_2 (val), u23 (upval)
            -- upvalues: u101 (val), u132 (ref), u130 (ref), u131 (ref), calcLock (val), u6 (val), LockIndicator (val)
            local Attachment, Attachment_3, CFrame_2, Frame, Frame_2, LookVector_2, Parent, Position, Position_2,
                PrimaryPart, PrimaryPart_2, UIStroke, UIStroke_2, Unit, Unit_3, WorldPosition_2, Y, camera,
                shellreference, shellreference_2, targetCFrame, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
            local dispatch = 0

            while true do
                if dispatch < 35 then
                    if dispatch < 17 then
                        if dispatch < 8 then
                            if dispatch < 4 then
                                if not (dispatch < 2) then
                                    dispatch = if dispatch < 3 then
                                        if shellreference ~= "ARH" then 13 else 3
                                    else
                                        if not shared.isTracking then 5 else 4
                                elseif dispatch < 1 then
                                    shellreference = self.shellreference
                                    dispatch = if not shellreference then 2 else 1
                                else
                                    shellreference = self.shellreference:GetAttribute("SeekerType")
                                    dispatch = 2
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    dispatch = if shared.trackedTarget then 13 else 5
                                else
                                    self.scanning = false
                                    self.gb:SetAttribute("warming", false)
                                    self.gb:SetAttribute("warm", false)
                                    updateGrowl(0)

                                    dispatch = if not u31 then 7 else 6
                                end
                            elseif dispatch < 7 then
                                u31.Enabled = false
                                dispatch = 7
                            else
                                dispatch = if not u64 then 9 else 8
                            end
                        elseif dispatch < 12 then
                            if dispatch < 10 then
                                if dispatch < 9 then
                                    u64.Enabled = true
                                    dispatch = 9
                                else
                                    dispatch = if not script.LockIndicator then 12 else 10
                                end
                            elseif dispatch < 11 then
                                dispatch = if not script.LockIndicator:FindFirstChild("BillboardGui") then
                                    12
                                else
                                    11
                            else
                                script.LockIndicator.BillboardGui.Enabled = false
                                dispatch = 12
                            end
                        elseif dispatch < 14 then
                            if dispatch < 13 then
                                self.lockedobj = nil
                                self.locked = false

                                self:stop()

                                return
                            else
                                v1 = os.clock()
                                dispatch = if not self.targetCFrame then 17 else 14
                            end
                        elseif dispatch < 15 then
                            dispatch = if not self.gb then 17 else 15
                        elseif dispatch < 16 then
                            dispatch = if not self.gb:FindFirstChild("Attachment") then 17 else 16
                        else
                            v4 = math.rad((self.gb:GetAttribute("TrackRate")) or 45)
                            CFrame_2 = self.gb.Attachment.CFrame
                            targetCFrame = self.targetCFrame
                            v8, v9 = (CFrame_2:Inverse() * targetCFrame):ToAxisAngle()
                            v7 = v9 * (1 - math.exp(-10 * a1))
                            v9 = v4 * a1
                            v9 = CFrame.fromAxisAngle(v8, (math.clamp(v7, -v9, v9)))
                            self.gb.Attachment.CFrame = CFrame_2 * v9
                            dispatch = 17
                        end
                    elseif dispatch < 26 then
                        if dispatch < 21 then
                            if dispatch < 19 then
                                if dispatch < 18 then
                                    dispatch = if not self.shellreference then 108 else 18
                                else
                                    Attachment = self.gb.Attachment
                                    dispatch = if not Attachment then 20 else 19
                                end
                            elseif dispatch < 20 then
                                Attachment_2.WorldPosition = Attachment.WorldPosition
                                    + Attachment.WorldCFrame.LookVector * 17850
                                dispatch = 20
                            else
                                dispatch = if self.shellreference:GetAttribute("IRSlewing") == true then
                                    22
                                else
                                    21
                            end
                        elseif not (dispatch < 23) then
                            dispatch = if dispatch < 24 then
                                if not v4 then 28 else 24
                            else
                                if dispatch < 25 then
                                    if not shared.isTracking then 28 else 25
                                else
                                    if not shared.trackedTarget then 28 else 26
                        else
                            v4 = not (dispatch < 22)
                            dispatch = 23
                        end
                    elseif dispatch < 30 then
                        if dispatch < 28 then
                            if dispatch < 27 then
                                dispatch = if not shared.trackedTarget.Parent then 28 else 27
                            else
                                Position = shared.trackedTarget.Position
                                dispatch = 35
                            end
                        elseif dispatch < 29 then
                            camera = u23.camera
                            v8 = u23.camera.ViewportSize.X / 2
                            Y = u23.camera.ViewportSize.Y
                            dispatch = if not shared.zoomed.Value then 30 else 29
                        else
                            v11 = 2
                            dispatch = 31
                        end
                    elseif dispatch < 32 then
                        if dispatch < 31 then
                            v11 = 3
                            dispatch = 31
                        else
                            v6 = camera:ViewportPointToRay(v8, Y / v11, 0)
                            u101.ExcludeInstances = {
                                self.gm.chassis,
                                workspace.VehiclesSim,
                                workspace.Projectiles,
                            }
                            v7 = (self.gb:GetAttribute("ConeRange") or 50) * 3570
                            v8 = workspace:Raycast(v6.Origin, v6.Direction * v7, u101)
                            dispatch = if not v8 then 33 else 32
                        end
                    elseif dispatch < 33 then
                        Position_2 = v8.Position
                        dispatch = if Position_2 then 34 else 33
                    elseif dispatch < 34 then
                        Position_2 = v6.Origin + v6.Direction * v7
                        dispatch = 34
                    else
                        Position = Position_2
                        dispatch = 35
                    end
                elseif dispatch < 91 then
                    if dispatch < 64 then
                        if dispatch < 39 then
                            if dispatch < 37 then
                                if dispatch < 36 then
                                    Attachment_3 = self.gb.Attachment
                                    Parent = Attachment_3.Parent
                                    v7 = math.rad((self.gb:GetAttribute("Gimbal")) or 25)
                                    LookVector_2 = self.gb.CFrame.LookVector
                                    Unit = (Position - Attachment_3.WorldPosition).Unit
                                    dispatch = if not ((math.acos((math.clamp(LookVector_2:Dot(Unit), -1, 1))))
                                        <= v7) then
                                        37
                                    else
                                        36
                                else
                                    Unit_3 = Unit
                                    dispatch = 40
                                end
                            elseif dispatch < 38 then
                                v11 = LookVector_2:Cross(Unit)
                                dispatch = if not (0.001 < v11.Magnitude) then 39 else 38
                            else
                                Unit_3 = (CFrame.fromAxisAngle(v11.Unit, v7) * LookVector_2).Unit
                                dispatch = 40
                            end
                        elseif dispatch < 41 then
                            if dispatch < 40 then
                                Unit_3 = LookVector_2
                                dispatch = 40
                            else
                                v10 = Parent.CFrame:ToObjectSpace((CFrame.lookAt(Attachment_3.WorldPosition, Attachment_3.WorldPosition + Unit_3, (Vector3.new(0, 1, 0)))))
                                self.targetCFrame = (CFrame.new(Attachment_3.CFrame.Position))
                                    * (v10 - v10.Position)
                                WorldPosition_2 = self.gb.Attachment.WorldPosition
                                v9 = {}
                                dispatch = if not (0.5 < v1 - u132) then 42 else 41
                            end
                        elseif dispatch < 42 then
                            u130 = workspace.Vehicles:GetChildren()
                            u131 = workspace.Drones:GetChildren()
                            u132 = v1
                            dispatch = 42
                        else
                            local dispatchExit = nil

                            for i10, i72 in ipairs(u130) do
                                local dispatch2 = 43

                                while true do
                                    if dispatch2 < 50 then
                                        if dispatch2 < 46 then
                                            if dispatch2 < 44 then
                                                if not i72 then
                                                    break
                                                else
                                                    dispatch2 = 44
                                                end
                                            elseif dispatch2 < 45 then
                                                if not i72.Parent then
                                                    break
                                                else
                                                    dispatch2 = 45
                                                end
                                            elseif i72 == self.gm.chassis then
                                                break
                                            else
                                                dispatch2 = 46
                                            end
                                        elseif dispatch2 < 48 then
                                            if dispatch2 < 47 then
                                                v8 = {}
                                                v7 = i72:FindFirstChild("Hull")
                                                dispatch2 = if not v7 then 49 else 47
                                            else
                                                v6 = v7:FindFirstChild("Bounding Box", true)
                                                dispatch2 = if not v6 then 49 else 48
                                            end
                                        elseif dispatch2 < 49 then
                                            table.insert(v8, v6)

                                            dispatch2 = 49
                                        else
                                            v7 = i72:FindFirstChild("Turret")
                                            dispatch2 = if not v7 then 56 else 50
                                        end
                                    elseif dispatch2 < 59 then
                                        if dispatch2 < 57 then
                                            if dispatch2 < 56 then
                                                local dispatchExit2 = nil

                                                for i11, i82 in ipairs(v7:GetDescendants()) do
                                                    local dispatch3 = 51

                                                    while true do
                                                        if not (dispatch3 < 53) then
                                                            if not (dispatch3 < 54) then
                                                                table.insert(v8, (i82:FindFirstChild("Bounding Box")))

                                                                dispatchExit2 = 56
                                                                break
                                                            end

                                                            if not i82:FindFirstChild("Bounding Box") then
                                                                break
                                                            else
                                                                dispatch3 = 54
                                                            end
                                                        elseif dispatch3 < 52 then
                                                            if i82.Name ~= "Turret" then
                                                                break
                                                            else
                                                                dispatch3 = 52
                                                            end
                                                        elseif not i82:IsA("Model") then
                                                            break
                                                        else
                                                            dispatch3 = 53
                                                        end
                                                    end

                                                    if dispatchExit2 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit2 then end

                                                dispatch2 = 56
                                            else
                                                PrimaryPart_2 = i72.PrimaryPart

                                                if not PrimaryPart_2 then
                                                    break
                                                else
                                                    dispatch2 = 57
                                                end
                                            end
                                        elseif dispatch2 < 58 then
                                            if not PrimaryPart_2:IsA("BasePart") then
                                                break
                                            else
                                                dispatch2 = 58
                                            end
                                        elseif not PrimaryPart_2.Parent then
                                            break
                                        else
                                            dispatch2 = 59
                                        end
                                    elseif not (dispatch2 < 61) then
                                        if not (dispatch2 < 62) then
                                            table.insert(
                                                v9,
                                                {
                                                    type = "vehicle",
                                                    target = PrimaryPart_2,
                                                    weight = v2,
                                                    position = v3,
                                                    distance = (v3 - WorldPosition_2).Magnitude,
                                                }
                                            )
                                            break
                                        end

                                        if not (u6.MIN_LOCK_THRESHOLD <= v2 / u6.MAX_WEIGHT * 100) then
                                            break
                                        else
                                            dispatch2 = 62
                                        end
                                    elseif dispatch2 < 60 then
                                        v2, v3 = calcLock(v8, WorldPosition_2, v1)

                                        if not (v2 > 0) then
                                            break
                                        else
                                            dispatch2 = 60
                                        end
                                    elseif not v3 then
                                        break
                                    else
                                        dispatch2 = 61
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 64
                        end
                    elseif dispatch < 86 then
                        if dispatch < 84 then
                            if dispatch < 83 then
                                local dispatchExit3 = nil

                                for i12, i92 in ipairs(u131) do
                                    local dispatch4 = 65

                                    while true do
                                        if dispatch4 < 75 then
                                            if dispatch4 < 68 then
                                                if dispatch4 < 66 then
                                                    if not i92 then
                                                        break
                                                    else
                                                        dispatch4 = 66
                                                    end
                                                elseif dispatch4 < 67 then
                                                    if not i92.Parent then
                                                        break
                                                    else
                                                        dispatch4 = 67
                                                    end
                                                elseif i92 == self.gm.chassis then
                                                    break
                                                else
                                                    dispatch4 = 68
                                                end
                                            elseif dispatch4 < 73 then
                                                v5 = {}
                                                local dispatchExit4 = nil

                                                for i13, i102 in ipairs(i92:GetDescendants()) do
                                                    local dispatch5 = 69

                                                    while true do
                                                        if not (dispatch5 < 70) then
                                                            if not (dispatch5 < 71) then
                                                                table.insert(v5, i102)
                                                                break
                                                            end

                                                            if i102.Name ~= "Hitbox" then
                                                                break
                                                            else
                                                                dispatch5 = 71
                                                            end
                                                        elseif not i102:IsA("BasePart") then
                                                            break
                                                        else
                                                            dispatch5 = 70
                                                        end
                                                    end

                                                    if dispatchExit4 then
                                                        break
                                                    end
                                                end

                                                dispatch4 = 73
                                            elseif dispatch4 < 74 then
                                                PrimaryPart = i92.PrimaryPart
                                                dispatch4 = if PrimaryPart then 75 else 74
                                            else
                                                PrimaryPart = v5[1]
                                                dispatch4 = 75
                                            end
                                        elseif dispatch4 < 78 then
                                            if dispatch4 < 76 then
                                                if not PrimaryPart then
                                                    break
                                                else
                                                    dispatch4 = 76
                                                end
                                            elseif dispatch4 < 77 then
                                                if not PrimaryPart:IsA("BasePart") then
                                                    break
                                                else
                                                    dispatch4 = 77
                                                end
                                            elseif not PrimaryPart.Parent then
                                                break
                                            else
                                                dispatch4 = 78
                                            end
                                        elseif not (dispatch4 < 80) then
                                            if not (dispatch4 < 81) then
                                                table.insert(
                                                    v9,
                                                    {
                                                        type = "drone",
                                                        target = PrimaryPart,
                                                        weight = v2,
                                                        position = v3,
                                                        distance = (v3 - WorldPosition_2).Magnitude,
                                                    }
                                                )
                                                break
                                            end

                                            if not (u6.MIN_LOCK_THRESHOLD <= v2 / u6.MAX_WEIGHT * 100) then
                                                break
                                            else
                                                dispatch4 = 81
                                            end
                                        elseif dispatch4 < 79 then
                                            v2, v3 = calcLock(v5, WorldPosition_2, v1)

                                            if not (v2 > 0) then
                                                break
                                            else
                                                dispatch4 = 79
                                            end
                                        elseif not v3 then
                                            break
                                        else
                                            dispatch4 = 80
                                        end
                                    end

                                    if dispatchExit3 then
                                        break
                                    end
                                end

                                dispatch = 83
                            else
                                table.sort(
                                    v9,
                                    function(a1, a2) -- Line: 580
                                        return a2.weight < a1.weight
                                    end
                                )

                                dispatch = if not (#v9 > 0) then 99 else 84
                            end
                        elseif dispatch < 85 then
                            dispatch = if not self.gb:GetAttribute("warm") then 99 else 85
                        else
                            shellreference_2 = self.shellreference
                            dispatch = if not shellreference_2 then 87 else 86
                        end
                    elseif dispatch < 88 then
                        if dispatch < 87 then
                            shellreference_2 = self.shellreference:GetAttribute("SeekerType")
                            dispatch = 87
                        else
                            dispatch = if shellreference_2 ~= "ARH" then 91 else 88
                        end
                    elseif dispatch < 89 then
                        dispatch = if not shared.isTracking then 90 else 89
                    else
                        if not (dispatch < 90) then
                            warn("Radar lock lost during IR lock - stopping")

                            self.scanning = false
                            self.gb:SetAttribute("warming", false)
                            self.gb:SetAttribute("warm", false)
                            self:stop()

                            return
                        end

                        dispatch = if shared.trackedTarget then 91 else 90
                    end
                elseif dispatch < 100 then
                    if dispatch < 95 then
                        if dispatch < 93 then
                            if dispatch < 92 then
                                v10 = v9[1]
                                dispatch = if not u31 then 93 else 92
                            else
                                u31.Enabled = true
                                dispatch = 93
                            end
                        elseif dispatch < 94 then
                            dispatch = if not u64 then 95 else 94
                        else
                            u64.Enabled = false
                            dispatch = 95
                        end
                    elseif dispatch < 97 then
                        if dispatch < 96 then
                            LockIndicator.WorldPosition = v10.position
                            Frame = u31:FindFirstChild("Frame", true)
                            dispatch = if not Frame then 98 else 96
                        else
                            dispatch = if not Frame:FindFirstChildOfClass("UIStroke") then 98 else 97
                        end
                    elseif dispatch < 98 then
                        UIStroke = Frame:FindFirstChildOfClass("UIStroke")
                        UIStroke.Color = Color3.new(1, 0.298039, 0.298039)
                        dispatch = 98
                    elseif dispatch < 99 then
                        self.lockedobj = v10.target
                        self.bestpos = v10.position
                        self.locked = true
                        self.targetList = v9

                        updateGrowl(v10.weight)

                        return
                    else
                        dispatch = if not u31 then 103 else 100
                    end
                elseif dispatch < 104 then
                    if dispatch < 102 then
                        if dispatch < 101 then
                            Frame_2 = u31:FindFirstChild("Frame", true)
                            dispatch = if not Frame_2 then 103 else 101
                        else
                            dispatch = if not Frame_2:FindFirstChildOfClass("UIStroke") then 103 else 102
                        end
                    elseif dispatch < 103 then
                        UIStroke_2 = Frame_2:FindFirstChildOfClass("UIStroke")
                        UIStroke_2.Color = Color3.new(1, 1, 1)
                        dispatch = 103
                    else
                        dispatch = if not u31 then 105 else 104
                    end
                elseif dispatch < 106 then
                    if dispatch < 105 then
                        u31.Enabled = false
                        dispatch = 105
                    else
                        dispatch = if not u64 then 107 else 106
                    end
                elseif dispatch < 107 then
                    u64.Enabled = true
                    dispatch = 107
                else
                    if not (dispatch < 108) then
                        return
                    end

                    self.lockedobj = nil
                    self.locked = false
                    self.targetList = {}

                    updateGrowl(0)

                    dispatch = 108
                end
            end
        end
    )
end

function u23:stop() -- Line: 631; upvalues: RunService (val)
    for k, v in pairs(self.threads) do
        v:Disconnect()
    end

    for k2, i in pairs(self.tasks) do
        if i then
            task.cancel(i)
        end
    end

    RunService:UnbindFromRenderStep("scan")
    script.Growl:Stop()

    if script:FindFirstChild("TrueLock") then
        script.TrueLock:Stop()
    end

    script.LockIndicator.BillboardGui.Enabled = false
    local BillboardGui = script.LockIndicator:FindFirstChild("BillboardGui")

    if BillboardGui then
        local Frame = BillboardGui:FindFirstChild("Frame", true)

        if Frame and Frame:FindFirstChildOfClass("UIStroke") then
            local UIStroke = Frame:FindFirstChildOfClass("UIStroke")
            UIStroke.Color = Color3.new(1, 1, 1)
        end
    end

    if self.gb then
        local AimingReticle = self.gb:FindFirstChild("AimingReticle")

        if AimingReticle then
            AimingReticle:Destroy()
        end
    end

    if self.startthread then
        pcall(function() -- Line: 656; upvalues: self (ref)
            task.cancel(self.startthread)
        end)
    end

    self.scanning = false
    self.trueLockPlaying = false
    self = nil
end

return u23