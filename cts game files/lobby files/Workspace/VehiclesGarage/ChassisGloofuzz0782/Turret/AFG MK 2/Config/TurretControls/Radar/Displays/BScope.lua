-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.Displays.BScope
-- Decompile time: 53.10 ms

local u0 = {}
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local CollectionService = game:GetService("CollectionService")
local RadarCore = require(script.Parent.Parent.RadarCore)
local RadarScan = require(script.Parent.Parent.RadarScan)
local RadarEW = require(script.Parent.Parent.RadarEW)
local RadarTracking = require(script.Parent.Parent.RadarTracking)
local RadarDatalink = require(script.Parent.Parent.RadarDatalink)
local RadarTooltip = require(script.Parent.Parent.RadarTooltip)
local RadarLayout = require(script.Parent.Parent.RadarLayout)
u0.__index = u0

function u0.new(a1, a2, a3) -- Line: 18; upvalues: u0 (val), RadarCore (val), CollectionService (val)
    local chassis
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
    v1._atgmFolder = nil
    local _next = next
    local Tagged, Tagged_2 = CollectionService:GetTagged("radarinfo")

    for k, v in _next, Tagged, Tagged_2 do
        chassis = a2.chassis

        if v:IsDescendantOf(chassis) and v.Name == "ATGM" then
            v1._atgmFolder = v
            break
        end
    end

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
    gui.Name = "BScopeGUI"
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
    self.readout = self.scope:FindFirstChild("Range And Azimuth Info")
    self.azScale = self.scope:FindFirstChild("AzScale")
    self.distScale = self.scope:FindFirstChild("DistScale")
    local Jamming = self.scope:FindFirstChild("Jamming")
    self.curtain = Jamming and Jamming:FindFirstChild("Curtain")

    if self.curtain then
        local curtain = self.curtain
        local curtain_2 = self.curtain
        curtain.Visible = true
        curtain_2.BackgroundTransparency = 1
    end

    local Grid = self.scope:FindFirstChild("Grid")
    self.sweepLine = Grid and Grid:FindFirstChild("Sweep")

    if self.sweepLine then
        self.sweepGradient = self.sweepLine:FindFirstChildOfClass("UIGradient")

        if not self.sweepGradient then
            self.sweepGradient = Instance.new("UIGradient")
            self.sweepGradient.Parent = self.sweepLine
        end

        self.sweepLine.ZIndex = (self.tracks and self.tracks.ZIndex or 2) - 1
        self.sweepLine.Parent = self.scope
    end

    self:_buildLimitLines()
    self:_buildRangeBracket()

    self.cursor = self:_buildCursor()
    self:_updateLabels()

    local Resize = self.scope:FindFirstChild("Resize")

    if Resize then
        RadarLayout.init(self.scope, Resize)
    end
end

function u0:_getTemplates(a2) -- Line: 147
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

function u0:_getWeaponMaxRangeM() -- Line: 167
    local _atgmFolder = self._atgmFolder

    if _atgmFolder and _atgmFolder.Parent then
        local MaxRange = _atgmFolder:FindFirstChild("MaxRange")

        if MaxRange and not (MaxRange.Value <= 0) then
            return MaxRange.Value * 1000
        end

        return nil
    end

    return nil
end

function u0:_getMissileFlightProfile() -- Line: 175
    local _atgmFolder = self._atgmFolder

    if _atgmFolder and _atgmFolder.Parent then
        local LaunchVelocity = _atgmFolder:FindFirstChild("LaunchVelocity")
        local ShellSpeed = _atgmFolder:FindFirstChild("ShellSpeed")
        local ActivationTime = _atgmFolder:FindFirstChild("ActivationTime")

        if LaunchVelocity and ShellSpeed and ActivationTime then
            local Value = LaunchVelocity.Value
            local Value_2 = ShellSpeed.Value
            local Value_3 = ActivationTime.Value

            if not (Value <= 0) and not (Value_2 <= 0) then
                local v1 = 0
                local _atgmTypeFolder = self._atgmTypeFolder

                if _atgmTypeFolder and _atgmTypeFolder.Parent then
                    v1 = _atgmTypeFolder:GetAttribute("AccelTime") or 0
                end

                if Value_3 < 0 then
                    Value_3 = 0
                end

                if v1 < 0 then
                    v1 = 0
                end

                local v2 = Value * Value_3

                return {
                    launchV = Value,
                    shellV = Value_2,
                    activation = Value_3,
                    accel = v1,
                    d1 = v2,
                    d2 = v2 + (Value + Value_2) * 0.5 * v1,
                }
            end

            return nil
        end

        return nil
    end

    return nil
end

function u0._missileTof(a1, a2, a3) -- Line: 207
    if a2 <= a3.d1 then
        return a2 / a3.launchV
    end

    if not (a2 <= a3.d2) then
        return a3.activation + a3.accel + (a2 - a3.d2) / a3.shellV
    end

    local v1 = (a3.shellV - a3.launchV) / a3.accel
    local v2 = a2 - a3.d1
    local v3 = a3.launchV * a3.launchV + 2 * v1 * v2

    if v3 < 0 then
        v3 = 0
    end

    return a3.activation + (-a3.launchV + (math.sqrt(v3))) / v1
end

function u0:_getLauncherBrick() -- Line: 222
    local _atgmFolder = self._atgmFolder

    if _atgmFolder and _atgmFolder.Parent then
        local Parent = _atgmFolder.Parent
            and _atgmFolder.Parent.Parent and _atgmFolder.Parent.Parent.Parent

        if not Parent then
            return nil
        end

        return Parent:FindFirstChild("GunBrick")
    end

    return nil
end

function u0:_getLaunchOffBoresightRad() -- Line: 231
    local v1 = self:_getLauncherBrick()

    if v1 and self.lockedPart and self.lockedPart.Parent then
        local v2 = self.lockedPart.Position - v1.Position
        local Magnitude = v2.Magnitude

        if Magnitude < 1 then
            return 0
        end

        return (math.acos((math.clamp(v1.CFrame.LookVector:Dot(v2 / Magnitude), -1, 1))))
    end

    return 0
end

function u0:_getNezFarM(a2, a3) -- Line: 241
    local v1
    local v2 = self:_getWeaponMaxRangeM()

    if not v2 then
        return nil
    end

    local v3 = math.max(a2 or 0, 0)
    local v4 = self:_getMissileFlightProfile()

    if not v4 then
        return nil
    end

    local v5 = 0

    if a3 and a3 > 0 then
        v1 = self:_getLauncherBrick()
        v1 = math.rad((math.max(v1 and v1:GetAttribute("TrackRate") or 45, 0.1)))
        v5 = v4.shellV * a3 / v1
    end

    if v3 < 0.1 then
        return (math.max(v2 - v5, 0))
    end

    v1 = 1 + v3 / v4.shellV
    local v6 = v2
        - v3
            * self:_missileTof(math.clamp(v2 - v3 * (self:_missileTof(math.clamp(v2 - v3 * (self:_missileTof(math.clamp((v2 - (v3 * (v4.activation + v4.accel) - v3 * (v4.d2 / v4.shellV))) / v1, 0, v2), v4)), 0, v2), v4)), 0, v2), v4)
        - v5

    if v6 <= 0 then
        return 0
    end

    if v2 < v6 then
        v6 = v2
    end

    return v6
end

function u0:_guidanceAttr(a2, a3) -- Line: 273
    local _atgmTypeFolder = self._atgmTypeFolder

    if _atgmTypeFolder and _atgmTypeFolder.Parent then
        local Attribute = _atgmTypeFolder:GetAttribute(a2)

        if type(Attribute) == "number" then
            return Attribute
        end
    end

    local _atgmFolder = self._atgmFolder

    if _atgmFolder and _atgmFolder.Parent then
        local Attribute_2 = _atgmFolder:GetAttribute(a2)

        if type(Attribute_2) == "number" then
            return Attribute_2
        end
    end

    return a3
end

function u0:_getNezNearM(a2, a3, a4) -- Line: 287
    local v1 = self:_getMissileFlightProfile()

    if not v1 then
        return 0
    end

    local d1 = v1.d1
    local v2 = 0
    local v3 = self:_guidanceAttr("MaxG", 4)
    local v4 = self:_guidanceAttr("Nav", 3)
    local v5 = v3 * 9.81

    if v5 > 0 then
        v3 = math.max(a2 or 0, 0)
        v2 = v4 * math.max(a3 or v1.shellV, 1) * v3 / v5
    end

    if a4 and a4 > 0 and v5 > 0 then
        v2 = math.max(v2, v1.shellV * v1.shellV * a4 / v5)
    end

    return (math.max(d1, v2))
end

function u0:_buildRangeBracket() -- Line: 310
    local Bracket = self.scope:FindFirstChild("Bracket")
    local Container = Bracket and Bracket:FindFirstChild("Container")

    if not Container then
        return
    end

    self.bracketContainer = Container
    self.engageRange = Container:FindFirstChild("EngageRange")
    self.nezRange = Container:FindFirstChild("NEZ")
    self.trackMarker = Container:FindFirstChild("Track")

    if self.engageRange then
        self.engageRange.Visible = false
    end

    if self.nezRange then
        self.nezRange.Visible = false
    end

    if self.trackMarker then
        self.trackMarker.Visible = false
    end
end

function u0:_resolveAtgmFolder() -- Line: 324; upvalues: CollectionService (val)
    local Tagged, Tagged_2, _next, chassis

    if not self._atgmFolder then
        self._atgmFolder = nil
        _next = next
        Tagged, Tagged_2 = CollectionService:GetTagged("radarinfo")

        for k, v in _next, Tagged, Tagged_2 do
            chassis = self.module.chassis

            if v:IsDescendantOf(chassis) and v.Name == "ATGM" then
                self._atgmFolder = v
                break
            end
        end
    elseif not self._atgmFolder.Parent then
        self._atgmFolder = nil
        _next = next
        Tagged, Tagged_2 = CollectionService:GetTagged("radarinfo")

        for k2, i in _next, Tagged, Tagged_2 do
            chassis = self.module.chassis

            if i:IsDescendantOf(chassis) and i.Name == "ATGM" then
                self._atgmFolder = i
                break
            end
        end
    end

    if not self._atgmFolder then
        self._atgmTypeFolder = nil
        return nil
    end

    local ATGMType = self._atgmFolder:FindFirstChild("ATGMType")
    local Value = ATGMType and ATGMType.Value or nil

    if self._atgmTypeFolder
        and self._atgmTypeFolder.Parent
        and self._atgmTypeFolder.Name == Value then
        return self._atgmFolder
    end

    self._atgmTypeFolder = nil

    if Value then
        local VehicleModuleScripts = game:GetService("ReplicatedStorage"):FindFirstChild("VehicleModuleScripts")
        local v1 = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("ATGMTypes")

        if v1 then
            self._atgmTypeFolder = v1:FindFirstChild(Value)
        end
    end

    return self._atgmFolder
end

function u0:_updateRangeBracket() -- Line: 355; upvalues: RadarCore (val)
    local v1

    if not self.bracketContainer then
        return
    end

    self:_resolveAtgmFolder()

    local v2 = self:_getWeaponMaxRangeM()
    local engageRange = self.engageRange

    if engageRange then
        if v2 then
            v1 = math.clamp(v2 / self.currentRange, 0, 1)
            engageRange.AnchorPoint = Vector2.new(engageRange.AnchorPoint.X, 1)
            engageRange.Position = UDim2.fromScale(engageRange.Position.X.Scale, 1)
            engageRange.Size = UDim2.new(engageRange.Size.X.Scale, engageRange.Size.X.Offset, v1, 0)
            engageRange.Visible = true
        else
            engageRange.Visible = false
        end
    end

    local trackMarker = self.trackMarker

    if trackMarker then
        if not self.isLocked or not self.lockedPart or not self.lockedPart.Parent then
            trackMarker.Visible = false
        else
            v1 = (self.lockedPart.Position - self.vehicle.Position).Magnitude
                / RadarCore.STUDS_PER_M

            if not (self.currentRange < v1) then
                trackMarker.Position = UDim2.new(trackMarker.Position.X.Scale, trackMarker.Position.X.Offset, math.clamp(1 - v1 / self.currentRange, 0, 1), 0)
                trackMarker.Visible = true
            else
                trackMarker.Visible = false
            end
        end
    end

    local nezRange = self.nezRange

    if nezRange then
        v1 = false

        if v2 and self.isLocked and self.lockedPart and self.lockedPart.Parent then
            local v3 = self.lockedPart.Position - self.vehicle.Position
            local Magnitude = v3.Magnitude
            local v4 = 0
            local v5 = 0
            local v6 = nil

            if Magnitude > 0 then
                local v7 = v3 / Magnitude
                local AssemblyLinearVelocity = self.lockedPart.AssemblyLinearVelocity
                local v8 = AssemblyLinearVelocity:Dot(v7)

                if v8 > 0 then
                    v4 = v8 / RadarCore.STUDS_PER_M
                end

                v5 = (AssemblyLinearVelocity - v7 * v8).Magnitude / RadarCore.STUDS_PER_M
                local v9 = self:_getMissileFlightProfile()

                if v9 then
                    v6 = v9.shellV - v8 / RadarCore.STUDS_PER_M

                    if v6 < 1 then
                        v6 = 1
                    end
                end
            end

            local v10 = self:_getLaunchOffBoresightRad()
            v3 = self:_getNezFarM(v4, v10)
            v4 = self:_getNezNearM(v5, v6, v10)

            if v3 and v3 >= 1 and v4 < v3 then
                v6 = math.clamp(v3 / self.currentRange, 0, 1)
                v5 = math.clamp(v4 / self.currentRange, 0, 1)
                v10 = math.max(v6 - v5, 0)
                nezRange.AnchorPoint = Vector2.new(nezRange.AnchorPoint.X, 1)
                nezRange.Position = UDim2.fromScale(nezRange.Position.X.Scale, 1 - v5)
                nezRange.Size = UDim2.new(nezRange.Size.X.Scale, nezRange.Size.X.Offset, v10, 0)
                v1 = v10 > 0
            end
        end

        nezRange.Visible = v1
    end
end

function u0:_buildLimitLines() -- Line: 426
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
        Frame.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.new(0, 1, 1, 0)
        Frame.AnchorPoint = Vector2.new(0.5, 0)
        Frame.ZIndex = (v3.tracks and v3.tracks.ZIndex or 2) + 2
        Frame.Parent = v3.scope
        v3[if v ~= "LeftLimit" then "rightLimitLine" else "leftLimitLine"] = Frame
    end
end

function u0:_buildCursor() -- Line: 441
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

function u0:_updateLabels() -- Line: 461; upvalues: RadarTooltip (val)
    local v1, v2

    if self.azScale then
        v1 = {
            -self.halfFOV,
            -math.floor(self.halfFOV / 2),
            math.floor(self.halfFOV / 2),
            self.halfFOV,
        }

        for k, v in next, {"AzLeft2", "AzLeft1", "AzRight1", "AzRight2"} do
            v2 = self.azScale:FindFirstChild(v)

            if v2 then
                v2.Text = string.format("%+d°", v1[k])
            end
        end
    end

    if self.distScale then
        v1 = self.currentRange / 4

        for k2, i in next, {"Range1", "Range2", "Range3", "Range4"} do
            v2 = self.distScale:FindFirstChild(i)

            if v2 then
                v2.Text = string.format("%dm", v1 * k2)
            end
        end
    end

    if self.readout then
        self.readout.Text = ""
        self.readout.ClipsDescendants = true
        local _next_3 = next
        local Children, Children_2 = self.readout:GetChildren()

        for k3, j in _next_3, Children, Children_2 do
            j:Destroy()
        end

        if not self._tooltip then
            self._tooltip = RadarTooltip.buildTooltip(self.scope, (self.tracks and self.tracks.ZIndex or 2) + 10)
        end

        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 8)
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.Parent = self.readout

        local function makeChunk(a1, a2, a3) -- Line: 495; upvalues: self (val), RadarTooltip (upval)
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Text = a1
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextStrokeTransparency = 0.8
            TextLabel.BorderSizePixel = 0
            TextLabel.AutomaticSize = Enum.AutomaticSize.XY
            TextLabel.Size = UDim2.new(0, 0, 0, 0)
            TextLabel.Font = self.readout.Font
            TextLabel.TextSize = 14
            TextLabel.TextScaled = true
            TextLabel.TextColor3 = self.readout.TextColor3
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center
            TextLabel.LayoutOrder = a2
            TextLabel.ZIndex = self.readout.ZIndex + 1
            TextLabel.Parent = self.readout

            if a3 then
                RadarTooltip.attachToLabel(TextLabel, a3, self._tooltip)
            end
        end

        makeChunk(string.format("R %dm", self.currentRange), 1, "R")
        makeChunk(string.format("AZ ±%d°", self.halfFOV), 2, "AZ")

        for k4, k5 in next, {
            {attr = "AdvRadar", token = "ADV", order = 3},
            {attr = "Datalink", token = "DL", order = 4},
            {attr = "MTI", token = "MTI", order = 6},
            {attr = "Kinematics", token = "THREAT", order = 7},
        } do
            if self.vehicle:GetAttribute(k5.attr) == true then
                makeChunk(k5.token, k5.order, k5.token)
            end
        end

        makeChunk(if not self.twsMode then "STT" else "TWS", 5, if not self.twsMode then "STT" else "TWS")
    end
end

function u0:_setupControls()
    -- Line: 535
    -- upvalues: RadarCore (val), UserInputService (val), GuiService (val), RadarTracking (val)
    if not RadarCore.radarOperational(self.vehicle, self.radarFolders) then
        self._radarStowed = true
        RadarCore.parkHinge(self.hinge, self.vehicle:GetAttribute("RestTargetAngle"), self.origRate)
    else
        RadarCore.setupHinge(self.hinge, self.hzAngle, self.halfFOV, self.origRate, self.servoSpeed)
    end

    local function stepRange(a1) -- Line: 544; upvalues: self (val), RadarCore (upval)
        if not (a1 < 1) then
            self.currentRange = math.min(self.currentRange * a1, self.maxRange)
        else
            self.currentRange = math.max(self.currentRange * a1, RadarCore.MIN_RANGE)
        end

        self:_updateLabels()
        self:_updateRangeBracket()
    end

    function self._rangeUp() -- Line: 554; upvalues: self (val)
        self.currentRange = math.min(self.currentRange * 2, self.maxRange)
        self:_updateLabels()
        self:_updateRangeBracket()
    end

    function self._rangeDown() -- Line: 555; upvalues: self (val), RadarCore (upval)
        self.currentRange = math.max(self.currentRange * 0.5, RadarCore.MIN_RANGE)
        self:_updateLabels()
        self:_updateRangeBracket()
    end

    _G.radarrangeup = self._rangeUp
    _G.radarrangedown = self._rangeDown

    table.insert(
        self.connections,
        (UserInputService.InputChanged:Connect(function(a1)
            -- Line: 559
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
                -- Line: 573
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
    -- Line: 584
    -- upvalues: RunService (val), RadarCore (val), RadarScan (val), RadarDatalink (val), RadarTracking (val)
    local CurrentCamera = workspace.CurrentCamera
    table.insert(
        self.connections,
        (RunService.Heartbeat:Connect(function(a1)
            -- Line: 587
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
                    local v2, v3, v4

                    if not self.hinge then
                        if self.hinge and self.hinge.AngularVelocity ~= self.origRate then
                            self.hinge.AngularVelocity = self.origRate
                        end
                    elseif self.hzAngle < 360 then
                        v3, v4 = RadarCore.updateServoSweep(self.hinge, self.halfFOV, self.servoGoalL, self.servoGoalR)
                        self.servoGoalL = v3
                        self.servoGoalR = v4
                    elseif self.hinge and self.hinge.AngularVelocity ~= self.origRate then
                        self.hinge.AngularVelocity = self.origRate
                    end

                    if self.headingText then
                        _, v2 = CurrentCamera.CFrame:ToOrientation()
                        self.headingText.Text = string.format("HDG %03d°", (math.deg(v2) + 360) % 360)
                    end

                    v1 = RadarCore.getAntennaCF(self.dish, self.module, self.vehicle)
                    v2 = self.prevAntCF or v1
                    self.prevAntCF = v1
                    v3, v4 = RadarCore.getYawVectors(CurrentCamera)
                    local v5 = v3:Dot((RadarCore.h(v1.LookVector)))
                    local v6 = v4:Dot((RadarCore.h(v1.LookVector)))
                    local sweepAzDeg = self.sweepAzDeg
                    self.sweepAzDeg = math.deg((math.atan2(v5, v6)))
                    local v7 = math.clamp(self.sweepAzDeg / self.halfFOV * 0.5 + 0.5, 0, 1)

                    RadarScan.sweep(self, v2, v1)
                    self:_updateSweepLine(v7)
                    self:_updateLimitLines(v3, v4)
                    self:_updateRangeBracket()

                    v7 = self:_updateJammer()
                    shared.jammereffect = v7

                    RadarScan.updateDisplay(self)
                    RadarDatalink.updateBlips(self)
                    RadarTracking.updateLockLines(self, a1)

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
        (task.spawn(function() -- Line: 655; upvalues: self (val), RadarDatalink (upval)
            while task.wait(0.5) do
                if not self.isActive or not self.datalink then
                    break
                end

                RadarDatalink.poll(self)
            end
        end))
    )
end

function u0:_updateSweepLine(a2) -- Line: 663
    if not self.sweepLine then
        return
    end

    local v1 = math.sin(a2 * 3.141592653589793) ^ 3
    self.sweepLine.Position = UDim2.fromScale(a2, 0)

    if self.sweepGradient then
        self.sweepGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v1),
            NumberSequenceKeypoint.new(0.5, 0),
            (NumberSequenceKeypoint.new(1, v1)),
        })
    end

    self.sweepLine.Size = UDim2.new(v1 * 0.1 + 0.02, 0, 1, 0)
end

function u0:_updateLimitLines(a2, a3) -- Line: 677; upvalues: RadarCore (val)
    if self.leftLimitLine and self.rightLimitLine then
        local v1 = RadarCore.h(self.vehicle.CFrame.LookVector)
        v1 = math.deg((math.atan2(a2:Dot(v1), (a3:Dot(v1)))))
        local v2 = v1 - self.hzAngle / 2
        local v3 = v1 + self.hzAngle / 2
        local leftLimitLine = self.leftLimitLine
        local v4 = false

        if -self.halfFOV <= v2 then
            v4 = v2 <= self.halfFOV
        end

        leftLimitLine.Visible = v4
        local rightLimitLine = self.rightLimitLine
        v4 = false

        if -self.halfFOV <= v3 then
            v4 = v3 <= self.halfFOV
        end

        rightLimitLine.Visible = v4

        if self.leftLimitLine.Visible then
            self.leftLimitLine.Position = UDim2.fromScale(math.clamp(v2 / self.halfFOV * 0.5 + 0.5, 0, 1), 0)
        end

        if self.rightLimitLine.Visible then
            self.rightLimitLine.Position = UDim2.fromScale(math.clamp(v3 / self.halfFOV * 0.5 + 0.5, 0, 1), 0)
        end
    end
end

function u0:_updateJammer() -- Line: 689; upvalues: RadarEW (val)
    local v1 = RadarEW.calculateJammer(self.vehicle.Position, self.module.chassis, self.vehicle)
    RadarEW.updateCurtain(self.curtain, v1)
    RadarEW.updateJammerSound(self.module.chassis, v1)

    return v1
end

function u0.updateBlipPosition(a1, a2, a3, a4, a5)
    -- Line: 696
    -- upvalues: RadarCore (val), RadarEW (val), RadarScan (val)
    local CurrentCamera = workspace.CurrentCamera
    local Position = a1.vehicle.Position
    local v1, v2 = RadarCore.getYawVectors(CurrentCamera)
    local v3 = a3.Position - Position
    local v4 = v1:Dot(v3)
    local v5 = v2:Dot(v3)

    if v5 <= 0 then
        a4.Visible = false
        return
    end

    v3 = (math.sqrt(v4 * v4 + v5 * v5)) / RadarCore.STUDS_PER_M
    local v6 = math.deg((math.atan2(v4, v5)))

    if not (a1.halfFOV < (math.abs(v6))) and not (a1.currentRange < v3) then
        v5 = math.clamp(v6 / a1.halfFOV * 0.5 + 0.5, 0, 1)
        v6 = math.clamp(1 - v3 / a1.currentRange, 0, 1)
        v4 = shared.jammereffect or 0

        if v4 > 0
            and a4:GetAttribute("TargetType") ~= "chaff"
            and RadarEW.shouldOccludeTarget(v4, a1.vehicle.Position, a3.Position, a1.module.chassis, a1.vehicle) then
            a4.Visible = false
            return
        end

        a4.Position = (UDim2.fromScale(v5, v6))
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
            RadarScan.drawVelocityLine(a4, a3, Position, v1, v2, false)
        end

        return
    end

    a4.Visible = false
end

function u0.positionLockLine(a1, a2, a3, a4, a5, a6) -- Line: 740; upvalues: RadarCore (val)
    local v1 = a3.Position - a4
    local v2 = a5:Dot(v1)
    local v3 = a6:Dot(v1)

    if v3 <= 0 then
        a2.Visible = false
        return
    end

    v1 = (math.sqrt(v2 * v2 + v3 * v3)) / RadarCore.STUDS_PER_M
    local v4 = math.deg((math.atan2(v2, v3)))

    if not (a1.currentRange < v1) then
        local v5 = math.abs(v4)

        if not (a1.halfFOV < v5) then
            v3 = math.clamp(v4 / a1.halfFOV * 0.5 + 0.5, 0, 1)
            v4 = math.clamp(1 - v1 / a1.currentRange, 0, 1)
            v5 = UDim2.fromScale(v3, v4)
            local v6 = UDim2.fromScale(0.005, 1 - v4)
            local v7 = Vector2.new(0.5, 0)
            a2.Position = v5
            a2.Size = v6
            a2.AnchorPoint = v7
            a2.Visible = true

            return
        end
    end

    a2.Visible = false
end

function u0.handleBlipClick(a1, a2, a3) -- Line: 752; upvalues: RadarTracking (val)
    RadarTracking.handleBlipClick(a1, a2, a3)
end

function u0.untrack(a1) -- Line: 756; upvalues: RadarTracking (val)
    RadarTracking.untrack(a1)
end

function u0:destroy() -- Line: 760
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