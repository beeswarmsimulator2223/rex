-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.Displays.PPI
-- Decompile time: 49.41 ms

local u0 = {}
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RadarCore = require(script.Parent.Parent.RadarCore)
local RadarScan = require(script.Parent.Parent.RadarScan)
local RadarEW = require(script.Parent.Parent.RadarEW)
local RadarTracking = require(script.Parent.Parent.RadarTracking)
local RadarDatalink = require(script.Parent.Parent.RadarDatalink)
local RadarTooltip = require(script.Parent.Parent.RadarTooltip)
local RadarLayout = require(script.Parent.Parent.RadarLayout)
u0.__index = u0

local function polarToScreen(a1, a2) -- Line: 15
    local v1 = math.rad(a1 - 90)
    return UDim2.fromScale(0.5 + a2 * 0.5 * math.cos(v1), 0.5 + a2 * 0.5 * math.sin(v1))
end

local function resolveBasePart(a1) -- Line: 20
    if not a1 then
        return nil
    end

    if a1:IsA("BasePart") then
        return a1
    end

    return a1:FindFirstChild("HullNode") or a1:FindFirstChildWhichIsA("BasePart", true)
end

function u0.new(a1, a2, a3) -- Line: 27; upvalues: u0 (val), RadarCore (val)
    shared.jammereffect = 0
    local v1 = setmetatable(
        {},
        u0
    )
    v1.vehicle = a1
    v1.module = a2
    v1.radarScript = a3
    v1.isActive = false
    v1.maxRange = (a1:GetAttribute("Range") or 4) * 1000
    v1.currentRange = math.clamp(2000, RadarCore.MIN_RANGE, v1.maxRange)
    v1.hzAngle = a1:GetAttribute("HzAngle") or 360
    v1.halfFOV = v1.hzAngle / 2
    v1.advancedRadar = a1:GetAttribute("AdvRadar") == true
    v1.datalink = a1:GetAttribute("Datalink") == true
    v1.twsMode = a1:GetAttribute("TWS") == true
    v1.sttMode = not v1.twsMode
    v1.mtiMinSpeed = nil
    v1.mtiMaxSpeed = nil
    v1.isLocked = false
    v1.lockedModel = nil
    v1.lockedPart = nil
    v1.connections = {}
    v1.blips = {}
    v1.lastPing = {}
    v1.lastUpdate = {}
    v1.lockLines = {}
    v1.lockedTargets = {}
    v1.datalinkBlips = {}
    v1.tslb = {}
    v1.sweepAzDeg = 0
    v1.pendingLock = false
    v1.spinMotor = a1:FindFirstChild("SpinMotor")
    v1.hinge = a1:FindFirstChildOfClass("HingeConstraint")
    local Part1 = v1.spinMotor and v1.spinMotor.Part1
        or v1.hinge and v1.hinge.Attachment1 and v1.hinge.Attachment1.Parent
    v1.dish = Part1
    local Attribute = a1:GetAttribute("SpinRate")
        or v1.hinge and v1.hinge.AngularVelocity or 0
    v1.origRate = Attribute
    local v2 = true

    if v1.spinMotor == nil then
        v2 = v1.hinge ~= nil
    end

    local v3 = math.abs(v1.origRate) / 6.283185307179586
    local v4 = v1.hzAngle < 360 and 360 / v1.hzAngle or 1
    local v5 = if not (v1.hzAngle < 360) then 1 else 2
    v1.rate = math.max((v2 and v3 or 1) * v4 * v5, 0.1)
    v1.servoSpeed = (math.abs(v1.origRate))
    v1.servoGoalL = true
    v1.servoGoalR = false
    v1.gateWidth = a1:GetAttribute("GateWidth") or 1
    local Attribute_2 = a1:GetAttribute("Fade") or 5 / v1.rate
    v1.fadeTime = Attribute_2
    v1.cache = RadarCore.getCache()
    v1.byType = RadarCore.getByType()
    v1.radarFolders = RadarCore.getRadarFolders(a2.chassis)
    v1._radarStowed = false

    return v1
end

function u0.initialize(a1) -- Line: 79
    if a1.isActive then
        return
    end

    a1.isActive = true
    a1:_buildGui()
    a1:_setupControls()
    a1:_startLoops()
end

function u0:_buildGui() -- Line: 87; upvalues: RadarLayout (val)
    local LocalPlayer = game.Players.LocalPlayer
    self.gui = Instance.new("ScreenGui")
    local gui = self.gui
    local gui_2 = self.gui
    local gui_3 = self.gui
    gui.Name = "PPIRadarGUI"
    gui_2.IgnoreGuiInset = true
    gui_3.ResetOnSpawn = false

    self.gui:AddTag("dronehide")

    self.gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    self.container = script.Container:Clone()
    self.container.Parent = self.gui
    self.scope = self.container:WaitForChild("Scope")

    if self.scope:IsA("TextButton") then
        local scope = self.scope
        local scope_2 = self.scope
        scope.Text = ""
        scope_2.AutoButtonColor = false
    end

    RadarLayout.scale(self.scope)

    local v1 = RadarLayout.pinLeft(self.scope)

    if v1 then
        table.insert(self.connections, v1)
    end

    self.templates = self:_getTemplates((self.scope:FindFirstChild("Blips")))
    self.datalinkTemplates = self:_getTemplates((self.scope:FindFirstChild("DatalinkBlips")))
    local Tracks = self.scope:FindFirstChild("Tracks")

    if Tracks then
        local TrackFrame = Tracks:FindFirstChild("TrackFrame")

        if not TrackFrame then
            TrackFrame = Instance.new("Frame")
            local v2 = UDim2.new(1, 0, 1, 0)
            TrackFrame.Name = "TrackFrame"
            TrackFrame.Size = v2
            TrackFrame.BackgroundTransparency = 1
            TrackFrame.Parent = Tracks
        end

        self.tracks = TrackFrame
    end

    local Heading = self.scope:FindFirstChild("Heading")
    self.headingText = Heading and Heading:FindFirstChild("TextLabel")
    self.rangeLabel = self.scope:FindFirstChild("Range And Azimuth Info")
    local Jamming = self.scope:FindFirstChild("Jamming")
    self.curtain = Jamming and Jamming:FindFirstChild("Curtain")

    if self.curtain then
        local curtain = self.curtain
        local curtain_2 = self.curtain
        curtain.Visible = true
        curtain_2.BackgroundTransparency = 1
    end

    local Line = self.scope.Grid:FindFirstChild("Line")
        or self.scope.Grid:FindFirstChild("Sweep")
    self.sweepLine = Line

    if self.sweepLine then
        self.sweepLine.ZIndex = (self.tracks and self.tracks.ZIndex or 2) - 1
        self.sweepLine.Parent = self.scope
    end

    self:_buildTrackingLine()
    self:_buildLimitLines()

    self.cursor = self:_buildCursor()
    self:_updateLabels()

    local Resize = self.scope:FindFirstChild("Resize")

    if Resize then
        RadarLayout.init(self.scope, Resize)
    end
end

function u0:_getTemplates(a2) -- Line: 139
    if not a2 then
        return {}
    end

    if self.advancedRadar then
        return {
            Enemy = a2:FindFirstChild("Enemy"),
            Friendly = a2:FindFirstChild("Friendly"),
            Airborne = a2:FindFirstChild("Airborne"),
            Missile = a2:FindFirstChild("Missile"),
            Chaff = a2:FindFirstChild("Chaff"),
        }
    end

    return {
        Enemy = a2:FindFirstChild("Basic"),
        Friendly = a2:FindFirstChild("BasicFriendly"),
        Airborne = a2:FindFirstChild("Basic"),
        Missile = a2:FindFirstChild("BasicMissile"),
        Chaff = a2:FindFirstChild("BasicChaff"),
    }
end

function u0:_buildTrackingLine() -- Line: 159
    self.trackingContainer = Instance.new("Frame")
    self.trackingContainer.Name = "TrackingContainer"
    self.trackingContainer.Size = UDim2.fromScale(1, 1)
    self.trackingContainer.BackgroundTransparency = 1
    self.trackingContainer.BorderSizePixel = 0
    self.trackingContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    self.trackingContainer.Position = UDim2.fromScale(0.5, 0.5)
    self.trackingContainer.ZIndex = (self.tracks and self.tracks.ZIndex or 2) - 1
    self.trackingContainer.Parent = self.scope
    self.trackingLine = Instance.new("Frame")
    self.trackingLine.Name = "TrackingLine"
    self.trackingLine.Size = UDim2.fromScale(0.005, 0.5)
    self.trackingLine.BackgroundColor3 = Color3.new(1, 1, 1)
    self.trackingLine.BackgroundTransparency = 0.5
    self.trackingLine.BorderSizePixel = 0
    self.trackingLine.AnchorPoint = Vector2.new(0.5, 1)
    self.trackingLine.Position = UDim2.fromScale(0.5, 0.5)
    self.trackingLine.Visible = false
    self.trackingLine.ZIndex = 9
    self.trackingLine.Parent = self.trackingContainer
end

function u0:_buildLimitLines() -- Line: 183
    local Frame

    if 360 <= self.hzAngle then
        return
    end

    local _next = next
    local v1 = {"LeftLimit", "RightLimit"}
    local v2 = nil
    local v3 = self

    for k, v in _next, v1, v2 do
        Frame = Instance.new("Frame")
        Frame.Name = v
        Frame.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.new(0, 2, 0.5, 0)
        Frame.AnchorPoint = Vector2.new(0.5, 1)
        Frame.ZIndex = (v3.tracks and v3.tracks.ZIndex or 2) + 2
        Frame.Position = UDim2.fromScale(0.5, 0.5)
        Frame.Parent = v3.scope
        v3[if v ~= "LeftLimit" then "rightLimitLine" else "leftLimitLine"] = Frame
    end
end

function u0:_buildCursor() -- Line: 199
    local Frame = Instance.new("Frame")
    Frame.Name = "RadarCursor"
    Frame.Size = UDim2.fromOffset(24, 24)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.ZIndex = 100
    Frame.Visible = false
    Frame.Parent = self.scope
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Thickness = 2
    UIStroke.Parent = Frame

    return Frame
end

function u0:_updateLabels() -- Line: 219; upvalues: RadarTooltip (val)
    local DistScale = self.scope:FindFirstChild("DistScale")

    if DistScale then
        local v1
        local v2 = self.currentRange / 4

        for k, v in next, {"Range1", "Range2", "Range3", "Range4"} do
            v1 = DistScale:FindFirstChild(v)

            if v1 then
                v1.Text = tostring((math.floor(v2 * k)))
            end
        end
    end

    if self.rangeLabel then
        self.rangeLabel.Text = ""
        self.rangeLabel.ClipsDescendants = true
        local _next_2 = next
        local Children, Children_2 = self.rangeLabel:GetChildren()

        for k2, i in _next_2, Children, Children_2 do
            i:Destroy()
        end

        if not self._tooltip then
            self._tooltip = RadarTooltip.buildTooltip(self.scope, (self.tracks and self.tracks.ZIndex or 2) + 10)
        end

        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 8)
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.Parent = self.rangeLabel

        local function makeChunk(a1, a2, a3) -- Line: 247; upvalues: self (val), RadarTooltip (upval)
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Text = a1
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextStrokeTransparency = 0.8
            TextLabel.BorderSizePixel = 0
            TextLabel.AutomaticSize = Enum.AutomaticSize.XY
            TextLabel.Size = UDim2.new(0, 0, 0, 0)
            TextLabel.Font = self.rangeLabel.Font
            TextLabel.TextSize = 14
            TextLabel.TextScaled = true
            TextLabel.TextColor3 = self.rangeLabel.TextColor3
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center
            TextLabel.LayoutOrder = a2
            TextLabel.ZIndex = self.rangeLabel.ZIndex + 1
            TextLabel.Parent = self.rangeLabel

            if a3 then
                RadarTooltip.attachToLabel(TextLabel, a3, self._tooltip)
            end
        end

        makeChunk(string.format("R %dm", self.currentRange), 1, "R")
        makeChunk(string.format("AZ ±%d°", self.halfFOV), 2, "AZ")

        for k3, j in next, {
            {attr = "AdvRadar", token = "ADV", order = 3},
            {attr = "Datalink", token = "DL", order = 4},
            {attr = "MTI", token = "MTI", order = 6},
            {attr = "Kinematics", token = "THREAT", order = 7},
        } do
            if self.vehicle:GetAttribute(j.attr) == true then
                makeChunk(j.token, j.order, j.token)
            end
        end

        makeChunk(if not self.twsMode then "STT" else "TWS", 5, if not self.twsMode then "STT" else "TWS")
    end
end

function u0:_setupControls()
    -- Line: 287
    -- upvalues: RadarCore (val), UserInputService (val), GuiService (val), RadarTracking (val)
    if not RadarCore.radarOperational(self.vehicle, self.radarFolders) then
        self._radarStowed = true
        RadarCore.parkHinge(self.hinge, self.vehicle:GetAttribute("RestTargetAngle"), self.origRate)
    else
        RadarCore.setupHinge(self.hinge, self.hzAngle, self.halfFOV, self.origRate, self.servoSpeed)
    end

    local function stepRange(a1) -- Line: 296; upvalues: self (val), RadarCore (upval)
        if not (a1 < 1) then
            self.currentRange = math.min(self.currentRange * a1, self.maxRange)
        else
            self.currentRange = math.max(self.currentRange * a1, RadarCore.MIN_RANGE)
        end

        self:_updateLabels()
    end

    function self._rangeUp() -- Line: 305; upvalues: self (val)
        self.currentRange = math.min(self.currentRange * 2, self.maxRange)
        self:_updateLabels()
    end

    function self._rangeDown() -- Line: 306; upvalues: self (val), RadarCore (upval)
        self.currentRange = math.max(self.currentRange * 0.5, RadarCore.MIN_RANGE)
        self:_updateLabels()
    end

    _G.radarrangeup = self._rangeUp
    _G.radarrangedown = self._rangeDown

    table.insert(
        self.connections,
        (UserInputService.InputChanged:Connect(function(a1)
            -- Line: 310
            -- upvalues: self (val), UserInputService (upval), GuiService (upval)
            if a1.UserInputType ~= Enum.UserInputType.MouseMovement or not self.cursor then
                return
            end

            local v1 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
            local AbsolutePosition = self.scope.AbsolutePosition
            local AbsoluteSize = self.scope.AbsoluteSize
            local v2 = false

            if AbsolutePosition.X <= v1.X then
                v2 = false

                if v1.X <= AbsolutePosition.X + AbsoluteSize.X then
                    v2 = false

                    if AbsolutePosition.Y <= v1.Y then
                        v2 = v1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end

            self.cursor.Visible = v2

            if v2 then
                self.cursor.Position = UDim2.fromScale((v1.X - AbsolutePosition.X) / AbsoluteSize.X, (v1.Y - AbsolutePosition.Y) / AbsoluteSize.Y)
            end
        end))
    )

    if self.scope:IsA("TextButton") then
        table.insert(
            self.connections,
            (self.scope.MouseButton1Click:Connect(function()
                -- Line: 324
                -- upvalues: UserInputService (upval), GuiService (upval), RadarTracking (upval), self (val)
                local v1 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
                RadarTracking.handleScopeClick(self, v1, self.scope.AbsolutePosition, self.scope.AbsoluteSize)
            end))
        )
    end

    local v1 = RadarTracking.setupCameraLock(self)

    if v1 then
        table.insert(self.connections, v1)
    end
end

function u0:_startLoops()
    -- Line: 335
    -- upvalues: RunService (val), RadarCore (val), RadarScan (val), RadarDatalink (val), RadarTracking (val)
    local CurrentCamera = workspace.CurrentCamera
    table.insert(
        self.connections,
        (RunService.Heartbeat:Connect(function(a1)
            -- Line: 338
            -- upvalues: self (val), RadarCore (upval), CurrentCamera (val), RadarScan (upval), RadarDatalink (upval)
            -- upvalues: RadarTracking (upval)
            if not self.isActive then
                return
            end

            if self.vehicle
                and self.vehicle.Parent
                and self.module.chassis
                and self.module.chassis.Parent then
                if not RadarCore.radarOperational(self.vehicle, self.radarFolders) then
                    self._radarStowed = true

                    if self.container then
                        self.container.Visible = false
                    end

                    RadarCore.parkHinge(self.hinge, self.vehicle:GetAttribute("RestTargetAngle"), self.origRate)

                    return
                end

                if self._radarStowed then
                    self._radarStowed = false

                    if self.container then
                        self.container.Visible = true
                    end

                    RadarCore.setupHinge(self.hinge, self.hzAngle, self.halfFOV, self.origRate, self.servoSpeed)

                    self.servoGoalL = true
                    self.servoGoalR = false
                end

                local v1 = self.vehicle:GetAttribute("Health") or 0

                if not (v1 <= 0) and self.module.chassis:GetAttribute("Dead") ~= true then
                    local v2, v3

                    if not self.hinge then
                        if self.hinge and self.hinge.AngularVelocity ~= self.origRate then
                            self.hinge.AngularVelocity = self.origRate
                        end
                    elseif self.hzAngle < 360 then
                        v2, v3 = RadarCore.updateServoSweep(self.hinge, self.halfFOV, self.servoGoalL, self.servoGoalR)
                        self.servoGoalL = v2
                        self.servoGoalR = v3
                    elseif self.hinge and self.hinge.AngularVelocity ~= self.origRate then
                        self.hinge.AngularVelocity = self.origRate
                    end

                    if self.headingText then
                        self.headingText.Text = string.format("HDG %03d°", RadarCore.getYawDeg(CurrentCamera.CFrame))
                    end

                    v1 = RadarCore.getAntennaCF(self.dish, self.module, self.vehicle)
                    local v4 = self.prevAntCF or v1
                    self.prevAntCF = v1
                    v2, v3 = RadarCore.getYawVectors(CurrentCamera)
                    self.sweepAzDeg = math.deg((math.atan2(v2:Dot((RadarCore.h(v1.LookVector))), (v3:Dot((RadarCore.h(v1.LookVector)))))))

                    RadarScan.sweep(self, v4, v1)
                    self:_updateSweepLine(v1, CurrentCamera)
                    self:_updateLimitLines(CurrentCamera)
                    self:_updateTrackingLine(CurrentCamera)

                    local v5 = self:_updateJammer()
                    shared.jammereffect = v5

                    RadarScan.updateDisplay(self)
                    RadarDatalink.updateBlips(self)
                    RadarTracking.updateLockLines(self, a1)

                    if self.tracks then
                        self.tracks.Rotation = RadarCore.getYawDeg(CurrentCamera.CFrame)
                    end

                    return
                end

                if self.hinge
                    and self.hinge.ActuatorType == Enum.ActuatorType.Motor
                    and self.hinge.AngularVelocity ~= 0 then
                    self.hinge.AngularVelocity = 0
                end

                return
            end

            self:destroy()
        end))
    )

    table.insert(
        self.connections,
        (task.spawn(function() -- Line: 407; upvalues: self (val), RadarDatalink (upval)
            while task.wait(0.5) do
                if not self.isActive or not self.datalink then
                    break
                end

                RadarDatalink.poll(self)
            end
        end))
    )
end

function u0:_updateSweepLine(a2, a3) -- Line: 415; upvalues: RadarCore (val)
    if not self.sweepLine then
        return
    end

    local v1, v2 = RadarCore.getYawVectors(a3)
    local v3 = RadarCore.h(a2.LookVector)
    local v4 = v1:Dot(v3)
    local v5 = v2:Dot(v3)
    self.sweepLine.Rotation = math.deg((math.atan2(v4, v5)))
    self.sweepLine.AnchorPoint = Vector2.new(0.5, 0.5)
    self.sweepLine.Position = UDim2.fromScale(0.5, 0.5)
end

function u0:_updateLimitLines(a2) -- Line: 425; upvalues: RadarCore (val)
    if self.leftLimitLine and self.rightLimitLine then
        local v1, v2 = RadarCore.getYawVectors(a2)
        local v3 = RadarCore.h(self.vehicle.CFrame.LookVector)
        v3 = math.deg((math.atan2(v1:Dot(v3), (v2:Dot(v3)))))
        local leftLimitLine = self.leftLimitLine
        local leftLimitLine_2 = self.leftLimitLine
        leftLimitLine.Rotation = v3 - self.halfFOV
        leftLimitLine_2.Visible = true
        local rightLimitLine = self.rightLimitLine
        local rightLimitLine_2 = self.rightLimitLine
        rightLimitLine.Rotation = v3 + self.halfFOV
        rightLimitLine_2.Visible = true
    end
end

function u0:_updateTrackingLine(a2) -- Line: 435; upvalues: RadarCore (val)
    if shared.isTracking and shared.trackedTarget then
        local trackedTarget = shared.trackedTarget
        local u8 = nil

        if pcall(function() -- Line: 441; upvalues: trackedTarget (val), u8 (ref)
                if not trackedTarget:IsA("BasePart") then
                    local v1

                    if trackedTarget:IsA("Model") then
                        if trackedTarget.PrimaryPart then
                            u8 = trackedTarget.PrimaryPart.Position
                            return
                        end
                    end

                    if trackedTarget then
                        if not trackedTarget:IsA("BasePart") then
                            v1 = trackedTarget:FindFirstChild("HullNode")

                            if not v1 then
                                v1 = trackedTarget:FindFirstChildWhichIsA("BasePart", true)
                            end
                        else
                            v1 = trackedTarget
                        end
                    else
                        v1 = nil
                    end

                    if v1 then
                        u8 = v1.Position
                    end
                else
                    u8 = trackedTarget.Position
                end
            end)
            and u8 then
            local v1, v2 = RadarCore.getYawVectors(a2)
            local v3 = u8 - self.vehicle.Position
            local v4 = v1:Dot(v3)
            local v5 = v2:Dot(v3)
            v2 = (math.sqrt(v4 * v4 + v5 * v5)) / RadarCore.STUDS_PER_M

            if not (v2 <= self.currentRange) or not (v5 > 0) then
                self.trackingLine.Visible = false
            else
                self.trackingContainer.Rotation = math.deg((math.atan2(v4, v5)))
                self.trackingLine.Size = UDim2.fromScale(0.005, v2 / self.currentRange / 2)
                self.trackingLine.Visible = true
            end

            return
        end

        self.trackingLine.Visible = false

        return
    end

    self.trackingLine.Visible = false
end

function u0:_updateJammer() -- Line: 467; upvalues: RadarEW (val)
    local v1 = RadarEW.calculateJammer(self.vehicle.Position, self.module.chassis, self.vehicle)
    RadarEW.updateCurtain(self.curtain, v1)
    RadarEW.updateJammerSound(self.module.chassis, v1)

    return v1
end

function u0.updateBlipPosition(a1, a2, a3, a4, a5) -- Line: 474; upvalues: RadarCore (val), RadarScan (val)
    local Position = a1.vehicle.Position
    local v1 = a3.Position - Position
    local v2 = (math.sqrt(v1.X * v1.X + v1.Z * v1.Z))
        / RadarCore.STUDS_PER_M

    if a1.currentRange < v2 then
        a4.Visible = false
        return
    end

    local v3 = math.deg((math.atan2(v1.X, -v1.Z)))
    v1 = math.clamp(v2 / a1.currentRange, 0, 1)
    v2 = shared.jammereffect or 0

    if v2 > 0 then
        local Attribute = a2 and not (typeof(a2) ~= "Instance") and a2:GetAttribute("Owner") or 0
        local v4 = Random.new(math.floor((os.clock()) * 2) + Attribute)
        v3 = v3 + v4:NextNumber(-45, 45) * v2
        v1 = math.clamp(v1 + v4:NextNumber(-0.3, 0.3) * v2, 0, 1)
    end

    v2 = math.rad(v3 - 90)
    a4.Position = UDim2.fromScale(0.5 + v1 * 0.5 * math.cos(v2), 0.5 + v1 * 0.5 * math.sin(v2))
    a4.Rotation = v3
    a4.Visible = true
    local Alt = a4:FindFirstChild("Alt")

    if Alt and Alt:IsA("TextLabel") then
        if not a1.advancedRadar then
            Alt.Visible = false
        else
            Alt.Text = (string.format(if not a5 then "%+d" else "DL %+d", (math.floor((a3.Position.Y - Position.Y) / RadarCore.STUDS_PER_M + 0.5))))
            Alt.Visible = true
        end
    end

    if not a5 then
        RadarScan.drawVelocityLine(a4, a3, Position, Vector3.new(1, 0, 0), (Vector3.new(0, 0, -1)))
    end
end

function u0.positionLockLine(a1, a2, a3, a4, a5, a6) -- Line: 512; upvalues: RadarCore (val)
    local u6 = nil

    if pcall(function() -- Line: 514; upvalues: a3 (val), u6 (ref)
            if not a3:IsA("BasePart") then
                local v1

                if a3 then
                    if not a3:IsA("BasePart") then
                        v1 = a3:FindFirstChild("HullNode")

                        if not v1 then
                            v1 = a3:FindFirstChildWhichIsA("BasePart", true)
                        end
                    else
                        v1 = a3
                    end
                else
                    v1 = nil
                end

                if v1 then
                    u6 = v1.Position
                end
            else
                u6 = a3.Position
            end
        end)
        and u6 then
        local v1 = u6 - a4
        local v2 = a5:Dot(v1)
        local v3 = a6:Dot(v1)
        v1 = (math.sqrt(v2 * v2 + v3 * v3)) / RadarCore.STUDS_PER_M
        local v4 = math.deg((math.atan2(v2, v3)))

        if a1.currentRange < v1 then
            a2.Visible = false
            return
        end

        local v5 = math.clamp(v1 / a1.currentRange, 0, 1)
        v2 = math.rad(v4 - 90)
        v3 = UDim2.fromScale(0.5 + v5 * 0.5 * math.cos(v2), 0.5 + v5 * 0.5 * math.sin(v2))
        v5 = UDim2.fromOffset(12, 12)
        local v6 = Vector2.new(0.5, 0.5)
        a2.Position = v3
        a2.Size = v5
        a2.AnchorPoint = v6
        a2.Visible = true

        return
    end

    a2.Visible = false
end

function u0.handleBlipClick(a1, a2, a3) -- Line: 532; upvalues: RadarTracking (val)
    RadarTracking.handleBlipClick(a1, a2, a3)
end

function u0.untrack(a1) -- Line: 536; upvalues: RadarTracking (val)
    RadarTracking.untrack(a1)
end

function u0:destroy() -- Line: 540
    self.isActive = false

    if _G.radarrangeup == self._rangeUp then
        _G.radarrangeup = nil
    end

    if _G.radarrangedown == self._rangeDown then
        _G.radarrangedown = nil
    end

    self._rangeUp = nil
    self._rangeDown = nil

    for k, v in next, self.connections do
        if typeof(v) == "RBXScriptConnection" then
            v:Disconnect()
        elseif typeof(v) == "thread" then
            task.cancel(v)
        end
    end

    if self._tooltip and self._tooltip.Parent then
        self._tooltip:Destroy()
    end

    self._tooltip = nil
    table.clear(self.connections)

    if self.gui then
        self.gui:Destroy()
    end

    if self.hinge and self.hinge.ActuatorType == Enum.ActuatorType.Motor then
        self.hinge.AngularVelocity = 0
    end

    for k2, i in next, self.lockLines do
        i:Destroy()
    end

    for k3, j in next, self.blips do
        j:Destroy()
    end

    for k4, k5 in next, self.datalinkBlips do
        if k5.blip then
            k5.blip:Destroy()
        end
    end

    table.clear(self.lockLines)
    table.clear(self.blips)
    table.clear(self.lastPing)
    table.clear(self.datalinkBlips)
    table.clear(self.tslb)
end

return u0