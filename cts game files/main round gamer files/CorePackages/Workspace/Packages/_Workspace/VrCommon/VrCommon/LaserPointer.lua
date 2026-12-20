-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.LaserPointer
-- Decompile time: 39.60 ms

local VrCommon = script:FindFirstAncestor("VrCommon")
local Parent = VrCommon.Parent
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local Create = require(Parent.AppCommonLib).Create
local VRUtil = require(VrCommon.VRUtil)

require(VrCommon.Panel3D)

local u46 = game:DefineFastFlag("EnableUserInputCFrameLogging", false)
local EngineFeature = game:GetEngineFeature("RenderCaptureAlwaysOnTopGui")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.Changed:wait()

    LocalPlayer = Players.LocalPlayer
end

local function fromLinearRGB(a1) -- Line: 32
    return Color3.new(a1.r ^ 2.2, a1.g ^ 2.2, a1.b ^ 2.2)
end

local function addPartsToGame(...) -- Line: 36; upvalues: GuiService (val)
    local u0 = {}
    u0[1] = ...
    local CoreEffectFolder = GuiService.CoreEffectFolder

    if not CoreEffectFolder then
        coroutine.wrap(function() -- Line: 42; upvalues: GuiService (upval), u0 (val), CoreEffectFolder (val)
            while GuiService.Changed:wait() ~= "CoreEffectFolder" do
                if GuiService.CoreEffectFolder ~= nil then
                    break
                end
            end

            for k, v in pairs(u0) do
                v.Parent = CoreEffectFolder
                v.CanTouch = false
                v.CanCollide = false
                v.CanQuery = false
            end
        end)()
        return
    end

    for k, v in pairs(u0) do
        v.Parent = CoreEffectFolder
        v.CanTouch = false
        v.CanCollide = false
        v.CanQuery = false
    end
end

local function removePartsFromGame(...) -- Line: 64
    for k, v in pairs({...}) do
        v.Parent = nil
    end
end

local function getLocalHumanoid() -- Line: 71; upvalues: LocalPlayer (ref)
    local Character = LocalPlayer.Character

    if not Character then
        return
    end

    for k, v in pairs(Character:GetChildren()) do
        if v:IsA("Humanoid") then
            return v
        end
    end
end

local function applyExpCurve(a1, a2) -- Line: 85
    local v1 = a1 ^ a2

    if v1 ~= v1 then
        v1 = math.abs(a1) ^ a2
    end

    return v1
end

local u66 = {
    Disabled = 0,
    Pointer = 1,
    Navigation = 2,
    Hidden = 3,
    DualPointer = 4,
}
local u68 = {
    MODE_ENABLED = true,
    ARC_THICKNESS = 0.0125,
    PLOP_GOOD = "rbxasset://textures/ui/VR/VRPointerDiscBlue.png",
    PLOP_BAD = "rbxasset://textures/ui/VR/VRPointerDiscRed.png",
    PLOP_BALL_SIZE = 0.5,
    PLOP_SIZE = 2,
    PLOP_PULSE_MIN_SIZE = 0,
    PLOP_PULSE_MAX_SIZE = 2,
    MAX_VALID_DISTANCE = 100,
    BUTTON_DOWN_THRESHOLD = 0.95,
    BUTTON_UP_THRESHOLD = 0.5,
    MIN_VELOCITY = 10,
    RANGE_T_EXP = 2,
    G = 10,
    PULSE_DURATION = 0.8,
    PULSE_PERIOD = 1,
    PULSE_EXP = 2,
    PULSE_SIZE_0 = 0.25,
    PULSE_SIZE_1 = 2,
    BALL_WAVE_PERIOD = 2,
    BALL_WAVE_AMPLITUDE = 0.5,
    BALL_WAVE_START = 0.25,
    BALL_WAVE_EXP = 0.8,
    FLOOR_OFFSET = 4.5,
    FADE_OUT_DURATION = 0.125,
    FADE_IN_DURATION = 0.125,
    TRANSITION_DURATION = 0.25,
}
local v1 = Color3.fromRGB(0, 162, 255)
u68.ARC_COLOR_GOOD = Color3.new(v1.r ^ 2.2, v1.g ^ 2.2, v1.b ^ 2.2)
v1 = Color3.fromRGB(253, 68, 72)
u68.ARC_COLOR_BAD = Color3.new(v1.r ^ 2.2, v1.g ^ 2.2, v1.b ^ 2.2)
u68.PLOP_BALL_COLOR_GOOD = BrickColor.new("Bright green")
u68.PLOP_BALL_COLOR_BAD = BrickColor.new("Bright red")
local u103 = {
    MODE_ENABLED = true,
    ARC_THICKNESS = 0.01,
    MAX_DISTANCE = 50,
    G = 0,
    SWITCH_AIM_THRESHOLD = 0.2617993877991494,
    TRANSITION_DURATION = 0.075,
    ARC_COLOR_GOOD = u68.ARC_COLOR_GOOD,
    ARC_COLOR_BAD = u68.ARC_COLOR_BAD,
}
local v2 = Color3.fromRGB(0, 255, 162)
u103.ARC_COLOR_HIT = Color3.new(v2.r ^ 2.2, v2.g ^ 2.2, v2.b ^ 2.2)
local u124 = Vector2.new(0, 0)
local u128 = Vector2.new(1, 1)
local u129 = {}
u129.__index = u129
u129.Mode = u66

function u129.new(a1)
    -- Line: 184
    -- upvalues: u129 (val), VRService (val), Create (val), CoreGui (val), u68 (val), u128 (val), u124 (val)
    -- upvalues: EngineFeature (val), GuiService (val)
    local u4 = setmetatable(
        {},
        u129
    )
    u4.laserMaxDistance = VRService.LaserDistance
    u4.laserHand = 0
    u4.inputUserCFrame = Enum.UserCFrame.RightHand
    u4.equippedTool = false
    u4.lastLaserModeHit = tick()
    u4.guiMenuIsOpen = false
    u4.externalForcePointer = false
    u4.forceDotActive = true
    u4.navHitPoint = Vector3.new(0, 0, 0)
    u4.navHitNormal = Vector3.new(0, 1, 0)
    u4.navHitPart = nil
    u4.navigationIsValid = false
    u4.lastNavigationValidityChangeTime = tick()
    u4.plopBallBounceStart = tick()
    u4.buttonPressStart = 0
    u4.showPlopBallOnPointer = false
    u4.parabola = Create("ParabolaAdornment")({
        Name = "LaserPointerParabola",
        A = -1,
        B = 2,
        C = 0,
        Visible = false,
        Parent = CoreGui,
        Thickness = u68.ARC_THICKNESS,
    })
    u4.originPart = Create("Part")({
        Name = "LaserPointerOrigin",
        Anchored = true,
        CanCollide = false,
        Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224),
        Transparency = 1,
        TopSurface = Enum.SurfaceType.SmoothNoOutlines,
        BottomSurface = Enum.SurfaceType.SmoothNoOutlines,
        Material = Enum.Material.SmoothPlastic,
    })
    u4.parabola.Adornee = u4.originPart
    u4.parabolaOffhand = Create("ParabolaAdornment")({
        Name = "LaserPointerparabolaOffhand",
        A = 0,
        B = 1e-06,
        C = 0,
        Transparency = 0.5,
        Visible = false,
        Parent = CoreGui,
        Color3 = Color3.new(1, 1, 1),
        Thickness = u68.ARC_THICKNESS,
    })
    u4.originPartOffhand = Create("Part")({
        Name = "LaserPointerOriginOffhand",
        Anchored = true,
        CanCollide = false,
        Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224),
        Transparency = 1,
        TopSurface = Enum.SurfaceType.SmoothNoOutlines,
        BottomSurface = Enum.SurfaceType.SmoothNoOutlines,
        Material = Enum.Material.SmoothPlastic,
    })
    u4.parabolaOffhand.Adornee = u4.originPartOffhand
    u4.plopPart = Create("Part")({
        Name = "LaserPointerTeleportPlop",
        Anchored = true,
        CanCollide = false,
        Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224),
        Transparency = 1,
    })
    u4.plopBall = Create("Part")({
        Name = "LaserPointerTeleportPlopBall",
        Anchored = true,
        CanCollide = false,
        TopSurface = Enum.SurfaceType.SmoothNoOutlines,
        BottomSurface = Enum.SurfaceType.SmoothNoOutlines,
        Material = Enum.Material.Neon,
        BrickColor = u68.PLOP_BALL_COLOR_GOOD,
        Shape = Enum.PartType.Ball,
        Size = Vector3.new(1, 1, 1) * u68.PLOP_BALL_SIZE,
    })
    u4.plopAdorn = Create("ImageHandleAdornment")({
        Name = "LaserPointerTeleportPlopAdorn",
        Parent = u4.plopPart,
        Adornee = u4.plopPart,
        Size = u128 * u68.PLOP_SIZE,
        Image = u68.PLOP_GOOD,
    })
    u4.plopAdornPulse = Create("ImageHandleAdornment")({
        Name = "LaserPointerTeleportPlopAdornPulse",
        Transparency = 0.5,
        Parent = u4.plopPart,
        Adornee = u4.plopPart,
        Size = u124,
        Image = u68.PLOP_GOOD,
    })
    u4.cursorPart = Create("Part")({
        Name = "Cursor",
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Anchored = true,
        Transparency = 1,
    })
    u4.cursorSurfaceGui = Create("SurfaceGui")({
        Name = "CursorSurfaceGui",
        Active = false,
        AlwaysOnTop = true,
        Enabled = false,
        ZOffset = 10,
        Adornee = if not EngineFeature then nil else u4.cursorPart,
        Parent = if not EngineFeature then u4.cursorPart else CoreGui,
    })
    u4.cursorImage = Create("ImageLabel")({
        Image = "rbxasset://textures/Cursors/Gamepad/Pointer.png",
        BackgroundTransparency = 1,
        ImageColor3 = Color3.new(0, 1, 0),
        Parent = u4.cursorSurfaceGui,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 1, 0),
    })
    u4.connections = {}

    table.insert(
        u4.connections,
        ((VRService:GetPropertyChangedSignal("LaserPointer")):Connect(function() -- Line: 323; upvalues: u4 (val)
            u4:onModeChanged()
        end))
    )

    u4:onModeChanged()

    GuiService.MenuOpened:connect(function() -- Line: 330; upvalues: u4 (val)
        u4.guiMenuIsOpen = true
    end)

    GuiService.MenuClosed:connect(function() -- Line: 333; upvalues: u4 (val)
        u4.guiMenuIsOpen = false
    end)

    u4.inputUserCFrame = VRService.GuiInputUserCFrame
    VRService.Changed:connect(function(a1) -- Line: 338; upvalues: u4 (val), VRService (upval)
        if a1 == "GuiInputUserCFrame" then
            u4.inputUserCFrame = VRService.GuiInputUserCFrame
            return
        end

        if a1 ~= "PointerHitCFrame" and a1 ~= "DidPointerHit" then
            if a1 == "VRSessionState"
                and VRService.VRSessionState == Enum.VRSessionState.Focused then
                u4:updateInputUserCFrame()
            end

            return
        end

        u4:cursorInputsChanged()
    end)

    VRService.LaserPointerTriggered:connect(function(a1) -- Line: 348; upvalues: u4 (val)
        if game:GetEngineFeature("ImprovedTriggerFire")
            and a1.UserInputState ~= Enum.UserInputState.End then
            return
        end

        if a1.KeyCode ~= Enum.KeyCode.ButtonR1
            and a1.KeyCode ~= Enum.KeyCode.ButtonR2
            and a1.KeyCode ~= Enum.KeyCode.ButtonR3
            and a1.KeyCode ~= Enum.KeyCode.ButtonA
            and a1.KeyCode ~= Enum.KeyCode.ButtonB then
            if a1.KeyCode == Enum.KeyCode.ButtonL1
                or a1.KeyCode == Enum.KeyCode.ButtonL2
                or a1.KeyCode == Enum.KeyCode.ButtonL3
                or a1.KeyCode == Enum.KeyCode.ButtonX then
                if u4.laserHand ~= 1 then
                    u4.laserHand = 1
                    u4:updateInputUserCFrame()
                end
            elseif a1.KeyCode == Enum.KeyCode.ButtonY and u4.laserHand ~= 1 then
                u4.laserHand = 1
                u4:updateInputUserCFrame()
            end

            return
        end

        if u4.laserHand ~= 0 then
            u4.laserHand = 0
            u4:updateInputUserCFrame()

            return
        end

        if a1.KeyCode == Enum.KeyCode.ButtonL1
            or a1.KeyCode == Enum.KeyCode.ButtonL2
            or a1.KeyCode == Enum.KeyCode.ButtonL3
            or a1.KeyCode == Enum.KeyCode.ButtonX then
            if u4.laserHand ~= 1 then
                u4.laserHand = 1
                u4:updateInputUserCFrame()
            end
        elseif a1.KeyCode == Enum.KeyCode.ButtonY and u4.laserHand ~= 1 then
            u4.laserHand = 1
            u4:updateInputUserCFrame()
        end
    end)

    VRService.UserCFrameEnabled:Connect(function(a1, a2) -- Line: 377; upvalues: u4 (val)
        u4:updateInputUserCFrame()
    end)

    u4:updateInputUserCFrame()

    return u4
end

function u129.hasAnyHandController() -- Line: 386; upvalues: VRService (val)
    return VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand)
        or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)
end

function u129.getModeName(a1) -- Line: 391; upvalues: u66 (val)
    for k, v in pairs(u66) do
        if a1 == v then
            return k
        end
    end

    return "unknown"
end

function u129:updateInputUserCFrame() -- Line: 401; upvalues: u46 (val), VRService (val)
    local GuiInputUserCFrame = nil

    if u46 then
        GuiInputUserCFrame = VRService.GuiInputUserCFrame
    end

    if not VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
        if not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
            if VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
                VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
            elseif not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
                VRService.GuiInputUserCFrame = Enum.UserCFrame.Head
            else
                VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
            end
        elseif self.laserHand == 1 then
            VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
        elseif VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
            VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
        elseif not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
            VRService.GuiInputUserCFrame = Enum.UserCFrame.Head
        else
            VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
        end
    elseif self.laserHand == 0 then
        VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
    elseif not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        if VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
            VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
        elseif not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
            VRService.GuiInputUserCFrame = Enum.UserCFrame.Head
        else
            VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
        end
    elseif self.laserHand == 1 then
        VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
    elseif VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) then
        VRService.GuiInputUserCFrame = Enum.UserCFrame.RightHand
    elseif not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        VRService.GuiInputUserCFrame = Enum.UserCFrame.Head
    else
        VRService.GuiInputUserCFrame = Enum.UserCFrame.LeftHand
    end

    if u46 and GuiInputUserCFrame ~= VRService.GuiInputUserCFrame then
        print("Updated GuiInputUserCFrame is: " .. tostring(VRService.GuiInputUserCFrame))
    end
end

function u129:onModeChanged(a2)
    -- Line: 422
    -- upvalues: VRService (val), addPartsToGame (val), removePartsFromGame (val)
    self:updateInputUserCFrame()

    if VRService.LaserPointer == Enum.VRLaserPointerMode.Disabled then
        addPartsToGame(self.originPart, self.cursorPart)
        removePartsFromGame(self.plopPart, self.plopBall, self.originPartOffhand)

        self.forceDotActive = true
        self.parabola.Visible = false
        self.parabolaOffhand.Visible = false

        self:setNavigationActionEnabled(false)

        return
    end

    if VRService.LaserPointer == Enum.VRLaserPointerMode.Pointer then
        addPartsToGame(self.originPart, self.cursorPart)
        removePartsFromGame(self.plopPart, self.plopBall, self.originPartOffhand)

        self.parabola.Visible = true
        self.parabolaOffhand.Visible = false

        self:setNavigationActionEnabled(false)

        self.forceDotActive = false

        return
    end

    if VRService.LaserPointer == Enum.VRLaserPointerMode.DualPointer then
        addPartsToGame(self.originPart, self.originPartOffhand, self.cursorPart)
        removePartsFromGame(self.plopPart, self.plopBall)

        self.parabola.Visible = true
        self.parabolaOffhand.Visible = true

        self:setNavigationActionEnabled(false)

        self.forceDotActive = false
    end
end

function u129.setMode(a1, a2) -- Line: 456; upvalues: u66 (val), VRService (val)
    if a2 ~= u66.Disabled and a2 ~= u66.Hidden then
        if a2 ~= u66.Pointer and a2 ~= u66.Navigation then
            if a2 == u66.DualPointer then
                VRService.LaserPointer = Enum.VRLaserPointerMode.DualPointer
            end

            return
        end

        VRService.LaserPointer = Enum.VRLaserPointerMode.Pointer

        return
    end

    VRService.LaserPointer = Enum.VRLaserPointerMode.Disabled
end

function u129.setEnableAmbidexterousPointer(a1, a2) -- Line: 466
end

function u129.calculateLaunchVelocity(a1, a2, a3, a4) -- Line: 470
    return -(math.sqrt(a2 / 0.7071067811865476) * a3)
        / math.sqrt(2 * a4 * 0.7071067811865476 + 2 * a3 * 0.7071067811865476)
end

function u129.isHeadMounted(a1) -- Line: 479; upvalues: VRService (val)
    return VRService.GuiInputUserCFrame == Enum.UserCFrame.Head
end

function u129:shouldForcePointer() -- Line: 483
    return self.externalForcePointer or self.guiMenuIsOpen
end

function u129.setForcePointer(a1, a2) -- Line: 487
    a1.externalForcePointer = a2
end

function u129.getNavigationOrigin(a1) -- Line: 491; upvalues: getLocalHumanoid (val)
    local v1 = getLocalHumanoid()

    if not v1 then
        return
    end

    local Torso = v1.Torso

    if not Torso then
        return
    end

    local HipHeight = v1.HipHeight

    if v1.RigType == Enum.HumanoidRigType.R6 then
        HipHeight = 2
    end

    return Torso.Position + Vector3.new(0, -(Torso.Size.Y / 2) - HipHeight, 0)
end

function u129.horzDistanceFromCharacter(a1, a2) -- Line: 510; upvalues: LocalPlayer (ref)
    local Character = LocalPlayer.Character

    if not Character then
        return (1 / 0)
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return (1 / 0)
    end

    return ((HumanoidRootPart:GetRenderCFrame().p - a2) * Vector3.new(1, 0, 1)).magnitude
end

function u129:onNavigateAction(a2, a3, a4) -- Line: 523; upvalues: VRService (val)
    if a3 == Enum.UserInputState.Begin then
        VRService:RequestNavigation((CFrame.new(self.navHitPoint, self.navHitPoint + self.navHitNormal)) * CFrame.Angles(1.5707963267948966, 0, 0), self.inputUserCFrame)
    end
end

function u129.setNavigationActionEnabled(a1, a2) -- Line: 532; upvalues: ContextActionService (val)
    if not a2 then
        ContextActionService:UnbindCoreAction("LaserPointerNavigate")
        return
    end

    local ButtonA = Enum.KeyCode.ButtonA
    ContextActionService:BindCoreAction(
        "LaserPointerNavigate",
        function(...) -- Line: 534; upvalues: a1 (val)
            a1:onNavigateAction(...)
        end,
        false,
        ButtonA
    )
end

function u129.setArcLaunchParams(a1, a2, a3, a4, a5) -- Line: 542
    local v1 = math.cos(a2) * a3
    local v2 = math.sin(a2) * a3

    if v1 == 0 then
        v1 = 1e-06
    end

    a1.parabola.A = -(0.5 * a4) * (1 / v1 ^ 2)
    a1.parabola.B = v2 / v1
    a1.parabola.C = 0
    a1.parabola.Range = a5 * 1.5
end

function u129.renderAsParabola(a1, a2, a3) -- Line: 557
    local v1 = a3 * Vector3.new(1, 0, 1)
    a1.originPart.CFrame = (CFrame.new(a2, a2 + v1)) * CFrame.Angles(0, 1.5707963267948966, 0)
end

function u129:renderAsLaser(a2, a3) -- Line: 562
    self.originPart.CFrame = (CFrame.new(a2, a3)) * CFrame.Angles(0, 1.5707963267948966, 0)
    self.parabola.A = 0
    self.parabola.B = 1e-06
    self.parabola.C = 0
    self.parabola.Range = (a3 - a2).magnitude
end

function u129:renderOffhandLaser(a2, a3) -- Line: 570
    self.originPartOffhand.CFrame = (CFrame.new(a2, a3)) * CFrame.Angles(0, 1.5707963267948966, 0)
    self.parabolaOffhand.Range = (a3 - a2).magnitude
end

function u129.canNavigateTo(a1, a2, a3, a4) -- Line: 575; upvalues: LocalPlayer (ref)
    local Character = LocalPlayer.Character

    if not Character
        or not Character:FindFirstChild("HumanoidRootPart")
        or not a2
        or a4.Y < -1e-06 then
        return false
    end

    return true
end

function u129.checkHeadMountedMode(a1, a2) -- Line: 598; upvalues: u66 (val), GuiService (val)
    if a1:shouldForcePointer() then
        a1:setMode(u66.Pointer)
        return
    end

    local CoreGuiFolder = GuiService.CoreGuiFolder

    if a2 and a2:IsDescendantOf(CoreGuiFolder) then
        a1:setMode(u66.Pointer)
        return
    end

    a1:setMode(u66.Navigation)
end

function u129:setNavigationValidState(a2) -- Line: 612; upvalues: u68 (val)
    if a2 == self.navigationIsValid then
        return
    end

    self.navigationIsValid = a2
    self.lastNavigationValidityChangeTime = tick()

    if not a2 then
        self.parabola.Color3 = u68.ARC_COLOR_BAD
        self.plopAdorn.Visible = false
        self.plopAdorn.Image = u68.PLOP_BAD
        self.plopAdornPulse.Visible = false
        self.plopAdornPulse.Image = u68.PLOP_BAD
        self.plopBall.BrickColor = u68.PLOP_BALL_COLOR_BAD

        return
    end

    self.plopBallBounceStart = tick()
    self.parabola.Color3 = u68.ARC_COLOR_GOOD
    self.plopAdorn.Visible = true
    self.plopAdorn.Image = u68.PLOP_GOOD
    self.plopAdornPulse.Visible = true
    self.plopAdornPulse.Image = u68.PLOP_GOOD
    self.plopBall.BrickColor = u68.PLOP_BALL_COLOR_GOOD
end

function u129:updateNavPlop(a2, a3) -- Line: 637; upvalues: u68 (val), u128 (val), u124 (val)
    local v1, v2
    local v3 = tick() - self.plopBallBounceStart
    local v4 = CFrame.new(a2, a2 + a3)
    local v5 = 0

    if self.navigationIsValid then
        v2 = math.sin(v3 * 2 * 3.141592653589793 / u68.BALL_WAVE_PERIOD)
        local BALL_WAVE_EXP = u68.BALL_WAVE_EXP
        v1 = v2 ^ BALL_WAVE_EXP

        if v1 ~= v1 then
            v1 = math.abs(v2) ^ BALL_WAVE_EXP
        end

        v5 = u68.BALL_WAVE_START + v1 * u68.BALL_WAVE_AMPLITUDE
    end

    self.plopPart.CFrame = v4
    self.plopBall.CFrame = v4 * CFrame.new(0, 0, -v5)
    v1 = v3 % u68.PULSE_PERIOD

    if v1 > 0 then
        v2 = v1 / u68.PULSE_DURATION

        if v2 < 1 then
            self.plopAdornPulse.Visible = true
            local plopAdornPulse = self.plopAdornPulse
            local PULSE_SIZE_0 = u68.PULSE_SIZE_0
            local PULSE_EXP = u68.PULSE_EXP
            local v6 = v2 ^ PULSE_EXP

            if v6 ~= v6 then
                v6 = math.abs(v2) ^ PULSE_EXP
            end

            plopAdornPulse.Size = u128
                * (PULSE_SIZE_0 + v6 * (u68.PULSE_SIZE_1 - u68.PULSE_SIZE_0))
            self.plopAdornPulse.Transparency = 0.5 + v2 * 0.5

            return
        end

        self.plopAdornPulse.Visible = false
        self.plopAdornPulse.Size = u124
        self.pulseStartTime = tick() + u68.PULSE_PERIOD
    end
end

function u129.updateNavigationMode(a1, a2, a3, a4) -- Line: 675
    a1.navHitPoint = a2
    a1.navHitNormal = a3
    a1.navHitPart = a4

    a1:updateNavPlop(a2, a3)
    a1:setNavigationValidState((a1:canNavigateTo(a1.navHitPart, a1.navHitPoint, a1.navHitNormal)))
end

function u129.showHitBallOnLaserPointer(a1, a2)
    -- Line: 684
    -- upvalues: addPartsToGame (val), removePartsFromGame (val)
    if not a2 then
        if a1.showPlopBallOnPointer then
            removePartsFromGame(a1.plopBall)

            a1.showPlopBallOnPointer = false
        end

        return
    end

    if a1.showPlopBallOnPointer then
        return
    end

    a1.showPlopBallOnPointer = true
    addPartsToGame(a1.plopBall)
end

function u129:cursorInputsChanged() -- Line: 698; upvalues: VRService (val), VRUtil (val)
    local DidPointerHit = VRService.DidPointerHit
    self.cursorSurfaceGui.Enabled = DidPointerHit

    if DidPointerHit then
        local PointerHitCFrame = VRService.PointerHitCFrame
        local v1 = 1
        local v2 = (VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head).Position - PointerHitCFrame.Position).magnitude
            * 0.01

        if v2 < 0.05 then
            v1 = v2 / 0.05
            v2 = 0.05
        end

        self.cursorPart.Size = Vector3.new(v2, v2, v2)
        local v3 = CFrame.new(0, 0, v2 * 0.5)
        self.cursorPart.CFrame = PointerHitCFrame * v3
        self.cursorImage.Size = UDim2.new(v1, 0, v1, 0)
    end
end

function u129.updateCursor_DEPRECATED(a1) -- Line: 723; upvalues: VRService (val), VRUtil (val)
    if VRService.DidPointerHit then
        local PointerHitCFrame = VRService.PointerHitCFrame
        local v1 = VRUtil.GetUserCFrameWorldSpace(a1.inputUserCFrame)

        if a1:isHeadMounted() then
            v1 = VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)
        end

        local p = v1.p
        local lookVector_2 = v1.lookVector
        local Position = PointerHitCFrame.Position
        local lookVector = PointerHitCFrame.lookVector
        local v2 = lookVector:Dot(lookVector_2)

        if 0.001 < (math.abs(v2)) then
            PointerHitCFrame = PointerHitCFrame.Rotation
                + (p + (Position - p):Dot(lookVector) / v2 * lookVector_2)
        end

        local v3 = 1
        local v4 = (workspace.CurrentCamera.CFrame.Position - PointerHitCFrame.Position).magnitude
            * 0.01

        if v4 < 0.05 then
            v3 = v4 / 0.05
            v4 = 0.05
        end

        a1.cursorPart.Size = Vector3.new(v4, v4, v4)
        local v5 = CFrame.new(0, 0, v4 * 0.5)
        a1.cursorPart.CFrame = PointerHitCFrame * v5
        a1.cursorImage.Size = UDim2.new(v3, 0, v3, 0)
    end

    a1.cursorSurfaceGui.Enabled = VRService.DidPointerHit
end

function u129.disableComponent(a1) -- Line: 765; upvalues: removePartsFromGame (val), EngineFeature (val)
    removePartsFromGame(a1.parabola, a1.parabolaOffhand, a1.originPart, a1.originPartOffhand, a1.plopPart, a1.plopBall, a1.cursorPart)

    if EngineFeature then
        removePartsFromGame(a1.cursorSurfaceGui)
    end

    a1:setNavigationActionEnabled(false)

    for k, v in pairs(a1.connections) do
        v:Disconnect()
    end

    a1.connections = {}
end

function u129.update(a1, a2) -- Line: 786; upvalues: VRService (val), u103 (val), LocalPlayer (ref), VRUtil (val)
    if VRService.LaserPointer == Enum.VRLaserPointerMode.Disabled then
        return
    end

    a1.parabola.Thickness = u103.ARC_THICKNESS * workspace.CurrentCamera.HeadScale
    a1.parabolaOffhand.Thickness = u103.ARC_THICKNESS * workspace.CurrentCamera.HeadScale

    if not LocalPlayer
        or not LocalPlayer.Character
        or not LocalPlayer.Character:FindFirstChildOfClass("Tool") then
        local parabola = a1.parabola
        local ARC_COLOR_HIT = VRService.DidPointerHit and u103.ARC_COLOR_HIT
            or u103.ARC_COLOR_GOOD
        parabola.Color3 = ARC_COLOR_HIT
    else
        a1.parabola.Color3 = u103.ARC_COLOR_BAD
    end

    local v1 = VRUtil.GetUserCFrameWorldSpace(a1.inputUserCFrame)
    local p = v1.p
    local lookVector = v1.lookVector
    local v2 = if not VRService.DidPointerHit then
        p + lookVector * a1.laserMaxDistance
    else
        p + lookVector * (VRService.PointerHitCFrame.Position - p).magnitude

    if not a1:isHeadMounted() then
        a1.parabola.Visible = true
        a1:renderAsLaser(p, v2)
    else
        a1.parabola.Visible = false
    end

    if VRService.LaserPointer == Enum.VRLaserPointerMode.DualPointer then
        if a1:isHeadMounted() then
            a1.parabolaOffhand.Visible = false
            return
        end

        a1.parabolaOffhand.Visible = true
        local v3 = VRUtil.GetUserCFrameWorldSpace(if a1.inputUserCFrame ~= Enum.UserCFrame.RightHand then Enum.UserCFrame.RightHand else Enum.UserCFrame.LeftHand)
        local p_2 = v3.p

        a1:renderOffhandLaser(p_2, p_2 + v3.lookVector * 3)
    end
end

return u129