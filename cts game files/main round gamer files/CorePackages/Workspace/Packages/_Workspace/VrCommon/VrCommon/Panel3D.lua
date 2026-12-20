-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.Panel3D
-- Decompile time: 78.64 ms

local VrCommon = script:FindFirstAncestor("VrCommon")
local Parent = VrCommon.Parent
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local VRUtil = require(VrCommon.VRUtil)
local Create = require(Parent.AppCommonLib).Create
local u42 = "Panel3DRenderStep-" .. game:GetService("HttpService"):GenerateGUID()
local u46 = Vector2.new(0, 0)
local u51 = CFrame.new(0, -0.5, -5.5)
local u56 = CFrame.new(0, 0, -3)
local u67 = (CFrame.new(0, 0, -0.1)) * CFrame.Angles(0, 3.141592653589793, 0)
local u68 = nil
local u69 = nil
local u70 = (1 / 0)
local u71 = nil
local u72 = u46
local u73 = {}
local u83 = Create("ImageLabel")({
    Image = "rbxasset://textures/Cursors/Gamepad/Pointer.png",
    BackgroundTransparency = 1,
    ZIndex = 1000000000,
    ImageColor3 = Color3.new(0, 1, 0),
})
local u88 = Create("Folder")({Name = "VRCorePanelParts", Archivable = false})
local u93 = Create("Folder")({Name = "VRCoreEffectParts", Archivable = false})

pcall(function() -- Line: 57; upvalues: GuiService (val), u88 (val), u93 (val)
    GuiService.CoreGuiFolder = u88
    GuiService.CoreEffectFolder = u93
end)

local u97 = {
    Type = {
        None = 0,
        Standard = 1,
        Fixed = 2,
        HorizontalFollow = 3,
        FixedToHead = 4,
        NewStandard = 5,
        WristView = 6,
        PositionLocked = 7,
        UIManagerManaged = 8,
    },
}
u97.OnPanelClosed = Create("BindableEvent")({Name = "OnPanelClosed"})

function u97.GetHeadLookXZ(a1) -- Line: 81; upvalues: VRService (val)
    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
    local lookVector = UserCFrame.lookVector
    local v1 = CFrame.Angles(0, math.atan2(-lookVector.Z, lookVector.X) - 1.5707963267948966, 0)

    if a1 then
        v1 = v1 + UserCFrame.p
    end

    return v1
end

function u97.FindContainerOf(a1) -- Line: 93; upvalues: u73 (val)
    local v1 = a1

    for k, v in pairs(u73) do
        if v.gui and v.gui:IsAncestorOf(v1) then
            return v
        end

        for k2, i in pairs(v.subpanels) do
            if i.gui and i.gui:IsAncestorOf(v1) then
                return v
            end
        end
    end

    return nil
end

function u97.SetModalPanel(a1) -- Line: 107; upvalues: u68 (ref), u69 (ref)
    if u68 == a1 then
        return
    end

    if u68 then
        u68:OnModalChanged(false)
    end

    if a1 then
        a1:OnModalChanged(true)
    end

    u69 = u68
    u68 = a1
end

function u97.RaycastOntoPanel(a1, a2, a3, a4) -- Line: 121; upvalues: VRUtil (val)
    local Size = a1.Size
    local Z = Size.Z
    local X = Size.X
    local Y = Size.Y
    local RenderCFrame = a1:GetRenderCFrame()
    local lookVector = RenderCFrame.lookVector
    local v1 = VRUtil.RayPlaneIntersection(a4, lookVector, RenderCFrame.p + lookVector * Z * 0.5)

    if not v1 then
        return nil, nil, nil, false
    end

    local X_2 = a2.AbsoluteSize.X
    local Y_2 = a2.AbsoluteSize.Y
    local v2 = (RenderCFrame:pointToObjectSpace(v1)) * Vector3.new(-1, 1, 1)
        + Vector3.new(X / 2, -Y / 2, 0)
    local v3 = Vector2.new(v2.X / X * X_2, v2.Y / Y * -Y_2)
    local X_3 = v3.X
    local Y_3 = v3.Y
    local X_4 = a3.AbsolutePosition.X
    local Y_4 = a3.AbsolutePosition.Y
    local v4 = false

    if a2.Enabled
        and X_4 <= X_3
        and X_3 <= X_4 + a3.AbsoluteSize.X
        and Y_4 <= Y_3
        and Y_3 <= Y_4 + a3.AbsoluteSize.Y then
        v4 = true
    end

    return v1, v2, v3, v4
end

local u108 = {}
u108.__index = u108

function u108.new(a1) -- Line: 169; upvalues: u97 (val), u73 (val), u108 (val)
    local v1 = {
        name = a1,
        part = false,
        gui = false,
        width = 1,
        height = 1,
        isVisible = false,
        isEnabled = false,
        panelType = u97.Type.None,
        pixelScale = 1,
        showCursor = true,
        canFade = true,
        shouldFindLookAtGuiElement = false,
        ignoreModal = false,
        needsPositionUpdate = false,
        alwaysUpdatePosition = false,
        linkedTo = false,
        subpanels = {},
        transparency = 0,
        forceShowUntilLookedAt = false,
        forceShowUntilTick = 0,
        isLookedAt = false,
        isWristHeldUp = false,
        isOffscreen = true,
        lookAtPixel = Vector2.new(-1, -1),
        cursorPos = Vector2.new(-1, -1),
        lookAtDistance = (1 / 0),
        lookAtGuiElement = false,
        isClosest = true,
        localCF = CFrame.new(),
        originCF = CFrame.new(),
        angleFromHorizon = false,
        angleFromForward = false,
        distance = 0,
        lerpTime = 0,
        lerpInitialCF = nil,
        lerpScaleSize = Vector2.new(0, 0),
        lerpInitialSize = Vector2.new(0, 0),
        FollowView = true,
        LastFollowCF = nil,
        LastCameraPos = Vector3.new(0, 0, 0),
        wristTargetPosition = Vector3.new(),
    }

    if u73[a1] then
        error("A panel by the name of " .. a1 .. " already exists.")
    end

    u73[a1] = v1

    return (setmetatable(v1, u108))
end

function u108:GetPart() -- Line: 232; upvalues: Create (val), u88 (val)
    if not self.part then
        self.part = Create("Part")({
            Transparency = 1,
            CanCollide = false,
            CanTouch = false,
            Anchored = true,
            Size = Vector3.new(1, 1, 0.20000000298023224),
            Name = self.name,
            Parent = u88,
        })
    end

    return self.part
end

function u108:GetGUI() -- Line: 250; upvalues: Create (val), CoreGui (val)
    if not self.gui then
        local Part = self:GetPart()
        local SurfaceGui = Create("SurfaceGui")
        local v1 = {
            Archivable = false,
            Active = true,
            ToolPunchThroughDistance = 1000,
            AlwaysOnTop = true,
            Parent = CoreGui,
            Name = self.name,
            Adornee = Part,
        }
        local CanvasSize = self.CanvasSize or Vector2.new(1000, 1000)
        v1.CanvasSize = CanvasSize
        v1.Enabled = self.isEnabled
        self.gui = SurfaceGui(v1)
    end

    return self.gui
end

function u108.FindHoveredGuiElement(a1, a2) -- Line: 268
    local AbsolutePosition, v1
    local X = a1.lookAtPixel.X
    local Y = a1.lookAtPixel.Y

    for k, v in pairs(a2) do
        AbsolutePosition = v.AbsolutePosition
        v1 = v.AbsolutePosition + v.AbsoluteSize

        if AbsolutePosition.X <= X
            and X <= v1.X
            and AbsolutePosition.Y <= Y
            and Y <= v1.Y then
            return v, k
        end
    end
end

function u108:SetPartCFrame(a2) -- Line: 282; upvalues: u67 (val)
    local Part = self:GetPart()
    Part.CFrame = a2 * u67
end

function u108:SetEnabled(a2) -- Line: 286; upvalues: u88 (val)
    if self.isEnabled == a2 then
        return
    end

    self.isEnabled = a2

    if not a2 then
        local Enabled_2
        local Part_2 = self:GetPart()
        Part_2.Parent = nil
        local GUI_2 = self:GetGUI()
        GUI_2.Enabled = false

        for k, v in pairs(self.subpanels) do
            Enabled_2 = v:GetEnabled()
            v:SetEnabled(Enabled_2)
        end
    else
        local Enabled
        local Part = self:GetPart()
        Part.Parent = u88
        local GUI = self:GetGUI()
        GUI.Enabled = true

        for k2, i in pairs(self.subpanels) do
            Enabled = i:GetEnabled()
            i:SetEnabled(Enabled)
        end
    end

    self:OnEnabled(a2)
end

function u108.StartLerp(a1, a2) -- Line: 309; upvalues: u97 (val)
    if a1.panelType == u97.Type.UIManagerManaged then
        return
    end

    a1.lerpInitialCF = a1:GetPart().CFrame * CFrame.new(0, -1.5, 0)
    a1.lerpTime = 1
    a1.lerpInitialSize = Vector2.new(a1.width, a1.height)
    a1.lerpScaleSize = a2 and a2 or Vector2.new(0, 0)
end

function u108:EvaluatePositioning(a2, a3, a4, a5)
    -- Line: 320
    -- upvalues: u97 (val), u51 (val), VRService (val), u56 (val), VRUtil (val)
    local v1, v2

    if self.panelType == u97.Type.UIManagerManaged then
        return
    end

    if self.panelType == u97.Type.Fixed then
        self:SetPartCFrame(a2 * (self.localCF - self.localCF.p + self.localCF.p * workspace.CurrentCamera.HeadScale))
    elseif self.panelType == u97.Type.HorizontalFollow then
        self:SetPartCFrame(a2 * (CFrame.new(a4.p, a4.p + a4.lookVector * Vector3.new(1, 0, 1)) * self.angleFromForward * self.angleFromHorizon * (CFrame.new(0, 0, workspace.CurrentCamera.HeadScale * -self.distance))))
    elseif self.panelType == u97.Type.FixedToHead then
        self:SetPartCFrame(a3 * (self.localCF - self.localCF.p + self.localCF.p * workspace.CurrentCamera.HeadScale))
    elseif self.panelType == u97.Type.Standard then
        if self.needsPositionUpdate or self.alwaysUpdatePosition then
            self.needsPositionUpdate = false
            self.originCF = (u97.GetHeadLookXZ(true))
                * CFrame.new(u51.Position * workspace.CurrentCamera.HeadScale)
        end

        self:SetPartCFrame(a2 * self.originCF * self.localCF)
    elseif self.panelType == u97.Type.NewStandard then
        if self.needsPositionUpdate or self.alwaysUpdatePosition then
            self.needsPositionUpdate = false
            self.originCF = (VRService:GetUserCFrame(Enum.UserCFrame.Head))
                * CFrame.new(u56.Position * workspace.CurrentCamera.HeadScale)
        end

        self:SetPartCFrame(a2 * self.originCF * self.localCF)
    else
        local v3

        if self.panelType ~= u97.Type.WristView then
            if self.panelType == u97.Type.PositionLocked then
                v1 = VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)

                if not self.LastFollowCF then
                    self.LastFollowCF = v1
                end

                if 0.1 < (self.LastCameraPos - a2.Position).Magnitude then
                    self.LastFollowCF = v1
                end

                self.LastCameraPos = a2.Position

                if (self.LastFollowCF.LookVector:Dot(v1.LookVector)) < 0.85 then
                    self.FollowView = true
                elseif 0.99 < (self.LastFollowCF.LookVector:Dot(v1.LookVector)) then
                    self.FollowView = false
                end

                if self.FollowView then
                    self.LastFollowCF = self.LastFollowCF:Lerp(v1, 0.1)
                end

                v2 = v1.Position
                    + self.LastFollowCF.LookVector
                        * (self.distance * workspace.CurrentCamera.HeadScale + 0.1)
                v2 = Vector3.new(v2.X, v1.Position.Y - 0.5 * workspace.CurrentCamera.HeadScale, v2.Z)
                v3 = CFrame.new(v2, (Vector3.new(v1.Position.x, v2.y, v1.Position.z)))
                self:GetPart().CFrame = v3
            end
        elseif not VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
            self:SetPartCFrame(a2 * (self.localCF - self.localCF.p + self.localCF.p * workspace.CurrentCamera.HeadScale))
        else
            if self.needsPositionUpdate or self.alwaysUpdatePosition then
                self.needsPositionUpdate = false
                self.originCF = CFrame.new(VRService:GetUserCFrame(Enum.UserCFrame.LeftHand).Position * workspace.CurrentCamera.HeadScale)
            end

            v2 = a2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)
            local Position = (a2 * self.originCF).Position

            if 0 < self.distance then
                v3 = Vector3.new(Position.x, v2.Position.y - 0.33, Position.z)
                local v4 = math.clamp((v3 - v2.Position).Magnitude, self.distance - 0.5, self.distance + 0.5)
                Position = v2.Position + (v3 - v2.Position).Unit * v4
            end

            local v5 = CFrame.new(Position, (Vector3.new(v2.Position.x, Position.y, v2.Position.z)))
            self:GetPart().CFrame = v5
        end
    end

    if self.lerpInitialCF and 0 < self.lerpTime then
        local CFrame_2 = (self:GetPart()).CFrame
        self.lerpTime = self.lerpTime - a5 * 4
        v2 = math.clamp(1 - self.lerpTime, 0, 1)
        v1 = self.lerpInitialCF:Lerp(CFrame_2, v2)
        self:GetPart().CFrame = v1

        if 0 < self.lerpScaleSize.x or 0 < self.lerpScaleSize.y then
            local v6 = self.lerpInitialSize:Lerp(self.lerpScaleSize, v2)
            self:ResizeStuds(v6.x, v6.y, self.pixelsPerStud)
        end
    end
end

function u108:SetLookedAt(a2) -- Line: 462
    if not self.isLookedAt and a2 then
        self.isLookedAt = true
        self:OnMouseEnter(self.lookAtPixel.X, self.lookAtPixel.Y)

        if not self.forceShowUntilLookedAt then
            return
        end

        self.forceShowUntilLookedAt = false

        return
    end

    if self.isLookedAt and not a2 then
        self.isLookedAt = false
        self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
    end
end

function u108:EvaluateGaze(a2, a3, a4, a5, a6)
    -- Line: 475
    -- upvalues: u46 (val), u97 (val), u72 (ref), u71 (ref), VRService (val), u70 (ref)
    local v1, v2, v3, v4, v5, v6
    self.isClosest = false
    self.lookAtPixel = u46
    self.lookAtDistance = (1 / 0)
    local v7 = nil
    local depthOffset = 0

    for k, v in pairs(self.subpanels) do
        if v.part and v.guiElement then
            v3, _, v4, v5 = u97.RaycastOntoPanel(v.part, v.gui, v.guiElement, a6)

            if v3 then
                v.lookAtPixel = v4
                v.cursorPos = v4

                if v5 and depthOffset < v.depthOffset then
                    v7 = v
                    depthOffset = v.depthOffset
                end
            end
        end
    end

    if v7 and 0 < v7.depthOffset then
        u72 = v7.cursorPos
        u71 = v7

        for k2, i in pairs(self.subpanels) do
            if i ~= v7 then
                i:SetLookedAt(false)
            end
        end

        v7:SetLookedAt(true)
    end

    if self.panelType == u97.Type.WristView then
        self.isWristHeldUp = false
        local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.LeftHand)
        local v8 = a2
            * CFrame.new(UserCFrame.Position * workspace.CurrentCamera.HeadScale)

        if self.distance ~= 0 then
            local UserCFrame_2 = VRService:GetUserCFrame(Enum.UserCFrame.RightHand)

            if (UserCFrame.Position - (UserCFrame_2.Position + UserCFrame_2.LookVector * (UserCFrame_2.LookVector:Dot(UserCFrame.Position - UserCFrame_2.Position)))).Magnitude
                < 0.5 then
                self.isWristHeldUp = true
            end
        else
            v2 = a2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)
            local Position = v8.Position
            v3 = Vector3.new(Position.x, v2.Position.y - 0.33, Position.z)
            local v9 = math.clamp((v3 - v2.Position).Magnitude, 0.5, 1)
            self.isWristHeldUp = (v2.Position + (v3 - v2.Position).Unit * v9 - v8.Position).Magnitude
                < 0.25
        end
    end

    local GUI = self:GetGUI()
    v6, _, v1, v2 = u97.RaycastOntoPanel(self:GetPart(), GUI, GUI, a6)

    if not v6 then
        self.isOffscreen = true

        if self.lookedAt then
            self.lookedAt = false
            self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
        end

        return
    end

    self.isOffscreen = false
    self.lookAtPixel = v1
    self.cursorPos = v1

    self:SetLookedAt(v2)

    self.lookAtDistance = (v6 - a3.p).magnitude

    if self.isLookedAt and self.lookAtDistance < u70 and self.showCursor then
        u70 = self.lookAtDistance
        u71 = self

        if not v7 then
            u72 = self.cursorPos
        end
    end
end

function u108:EvaluateTransparency() -- Line: 581; upvalues: u97 (val)
    if self.panelType == u97.Type.UIManagerManaged then
        self.transparency = 1
        return
    end

    if not self.forceShowUntilLookedAt and self.canFade then
        local forceShowUntilTick = self.forceShowUntilTick

        if not (tick() < forceShowUntilTick) then
            if self.isLookedAt then
                self.transparency = 0
                return
            end

            if self.isOffscreen then
                self.transparency = 1
                return
            end

            self.transparency = self:CalculateTransparency()

            return
        end
    end

    self.transparency = 0
end

function u108:Update(a2, a3, a4, a5, a6, a7) -- Line: 607; upvalues: u68 (ref)
    if not self.forceShowUntilLookedAt then
        local forceShowUntilTick = self.forceShowUntilTick

        if tick() < forceShowUntilTick and not self.part then
            self:GetPart()
            self:GetGUI()
        end
    elseif not self.part then
        self:GetPart()
        self:GetGUI()
    end

    if not self.part then
        return
    end

    local v1 = u68 == self

    if not v1 and self.linkedTo and self.linkedTo == u68 then
        v1 = true
    end

    if u68 and not v1 then
        self:SetEnabled(false)
        return
    end

    self:PreUpdate(a2, a3, a4, a5, a7)

    if not self.isVisible then
        if self.alwaysUpdatePosition then
            self:EvaluatePositioning(a2, a3, a4, a7)
        end

        return
    end

    self:EvaluatePositioning(a2, a3, a4, a7)

    for k, v in pairs(self.subpanels) do
        v:Update()
    end

    self:EvaluateGaze(a2, a3, a4, a5, a6)
    self:EvaluateTransparency(a2, a3)
end

function u108.PreUpdate(a1, a2, a3, a4, a5, a6) -- Line: 644
end

function u108.OnUpdate(a1, a2) -- Line: 647
end

function u108.OnMouseEnter(a1, a2, a3) -- Line: 650
end

function u108.OnMouseLeave(a1, a2, a3) -- Line: 653
end

function u108.OnEnabled(a1, a2) -- Line: 656
end

function u108.OnModalChanged(a1, a2) -- Line: 659
end

function u108.OnVisibilityChanged(a1, a2) -- Line: 662
end

function u108:CalculateTransparency() -- Line: 665
    if not self.canFade then
        return 0
    end

    local X = self.gui.AbsoluteSize.X
    local Y = self.gui.AbsoluteSize.Y
    local X_2 = self.lookAtPixel.X
    local Y_2 = self.lookAtPixel.Y
    local v1 = X_2 < 0 and -X_2 or X_2 - X
    local v2 = Y_2 < 0 and -Y_2 or Y_2 - Y

    if X_2 > 0 and X_2 < X then
        v1 = 0
    end

    if Y_2 > 0 and Y_2 < Y then
        v2 = 0
    end

    return (math.max(0, (math.min(1, ((math.sqrt(v1 ^ 2 + v2 ^ 2)) - 10) / 20))))
end

function u108:ResizeStuds(a2, a3, a4) -- Line: 695; upvalues: u97 (val)
    if self.panelType == u97.Type.UIManagerManaged then
        return
    end

    local v1 = a4 or 64
    self.width = a2
    self.height = a3
    self.pixelScale = v1 / 64
    local Part = self:GetPart()
    Part.Size = Vector3.new(self.width * workspace.CurrentCamera.HeadScale, self.height * workspace.CurrentCamera.HeadScale, 0.2)
    local GUI = self:GetGUI()
    GUI.CanvasSize = Vector2.new(v1 * self.width, v1 * self.height)

    for k, v in pairs(self.subpanels) do
        if v.part then
            v.part.Size = Part.Size
        end

        if v.gui then
            v.gui.CanvasSize = GUI.CanvasSize
        end
    end
end

function u108.ResizePixels(a1, a2, a3, a4) -- Line: 726
    local v1 = a4 or 64
    a1:ResizeStuds(a2 / v1, a3 / v1, v1)
end

function u108:OnHeadScaleChanged() -- Line: 734
    self:ResizeStuds(self.width, self.height, self.pixelScale * 64)
end

function u108.SetType(a1, a2, a3) -- Line: 739; upvalues: u97 (val)
    a1.panelType = a2
    a1.localCF = CFrame.new()
    a1.angleFromHorizon = false
    a1.angleFromForward = false
    a1.distance = 0

    if not a3 then
        a3 = {}
    end

    if a2 == u97.Type.None then
        return
    end

    if a2 == u97.Type.Standard then
        local CFrame_2 = a3.CFrame or CFrame.new()
        a1.localCF = CFrame_2

        return
    end

    if a2 == u97.Type.Fixed then
        local CFrame_3 = a3.CFrame or CFrame.new()
        a1.localCF = CFrame_3

        return
    end

    if a2 == u97.Type.HorizontalFollow then
        a1.angleFromHorizon = CFrame.Angles(a3.angleFromHorizon or 0, 0, 0)
        a1.angleFromForward = CFrame.Angles(0, a3.angleFromForward or 0, 0)
        a1.distance = a3.distance or 5

        return
    end

    if a2 == u97.Type.FixedToHead then
        local CFrame_4 = a3.CFrame or CFrame.new()
        a1.localCF = CFrame_4

        return
    end

    if a2 == u97.Type.NewStandard then
        local CFrame_5 = a3.CFrame or CFrame.new()
        a1.localCF = CFrame_5

        return
    end

    if a2 == u97.Type.WristView then
        local CFrame_6 = a3.CFrame or CFrame.new()
        a1.localCF = CFrame_6
        a1.distance = 0

        return
    end

    if a2 == u97.Type.PositionLocked then
        local CFrame_7 = a3.CFrame or CFrame.new()
        a1.localCF = CFrame_7

        return
    end

    if a2 == u97.Type.UIManagerManaged then
        a1.part = a3.uiManagerPanelPart
        return
    end

    error("Invalid Panel type")
end

function u108.IsUIManagerManagedType(a1) -- Line: 781; upvalues: u97 (val)
    return a1.panelType == u97.Type.UIManagerManaged
end

function u108.IsPositionLockedType(a1) -- Line: 785; upvalues: u97 (val)
    return a1.panelType == u97.Type.PositionLocked
end

function u108:SetVisible(a2, a3) -- Line: 789; upvalues: u97 (val), VRService (val), u56 (val), u68 (ref), u69 (ref)
    if a2 ~= self.isVisible then
        self:OnVisibilityChanged(a2)

        if a2 then
            self.needsPositionUpdate = true

            if self.panelType == u97.Type.WristView then
                self.originCF = (VRService:GetUserCFrame(Enum.UserCFrame.Head)) * u56
            end
        else
            u97.OnPanelClosed:Fire(self.name)
        end
    end

    self.isVisible = a2
    self:SetEnabled(a2)

    if a2 and a3 then
        u97.SetModalPanel(self)
    end

    if not a2 and u68 == self then
        if not a3 then
            u97.SetModalPanel(nil)

            if u69 == self then
                u69 = nil
            end
        else
            u97.SetModalPanel(u69)
        end
    end

    if not a2 and self.forceShowUntilLookedAt then
        self.forceShowUntilLookedAt = false
    end
end

function u108.IsVisible(a1) -- Line: 829
    return a1.isVisible
end

function u108.LinkTo(a1, a2) -- Line: 833; upvalues: u97 (val)
    if type(a2) == "string" then
        a1.linkedTo = u97.Get(a2)
        return
    end

    a1.linkedTo = a2
end

function u108.ForceShowUntilLookedAt(a1, a2) -- Line: 841
    a1:GetPart()
    a1:GetGUI()
    a1:SetVisible(true, a2)
    a1:RequestPositionUpdate()

    a1.forceShowUntilLookedAt = true
end

function u108.ForceShowForSeconds(a1, a2) -- Line: 851
    a1:GetPart()
    a1:GetGUI()
    a1:SetVisible(true)

    if a1.forceShowUntilTick < tick() then
        a1:RequestPositionUpdate()
    end

    a1.forceShowUntilTick = tick() + a2
end

function u108.SetCanFade(a1, a2) -- Line: 862
    a1.canFade = a2
end

function u108:RequestPositionUpdate() -- Line: 866
    self.needsPositionUpdate = true
end

function u108.ForcePositionUpdate(a1, a2) -- Line: 870
    a1.alwaysUpdatePosition = a2
end

function u108.GetGuiPositionInPanelSpace(a1, a2) -- Line: 874
    local v1 = Vector2.new(a1.part.Size.X, a1.part.Size.Y)
    local AbsoluteSize = a1.gui.AbsoluteSize
    local v2 = (a2 - AbsoluteSize / 2) / AbsoluteSize * v1

    return (Vector3.new(v2.X, v2.Y, 0.1))
end

function u108.GetCFrameInCameraSpace(a1) -- Line: 885; upvalues: u97 (val)
    if a1.panelType ~= u97.Type.Standard
        and a1.panelType ~= u97.Type.NewStandard then
        return a1.localCF or CFrame.new()
    end

    return a1.originCF * a1.localCF
end

local u145 = {}
u145.__index = u145

function u145.new(a1, a2) -- Line: 896; upvalues: u145 (val)
    local ancestryCallback
    local u2 = {
        parentPanel = a1,
        guiElement = a2,
        lastParent = a2.Parent,
        ancestryConn = nil,
        changedConn = nil,
    }
    u2.lookAtPixel = Vector2.new(-1, -1)
    u2.cursorPos = Vector2.new(-1, -1)
    u2.lookedAt = false
    u2.isEnabled = true
    u2.part = nil
    u2.gui = nil
    u2.guiSurrogate = nil
    u2.depthOffset = 0

    setmetatable(u2, u145)
    u2:GetGUI()
    u2:UpdateSurrogate()
    u2:WatchParent(u2.lastParent)

    a2.Parent = u2.guiSurrogate

    function ancestryCallback(a1, a2_2) -- Line: 924; upvalues: u2 (val), a2 (val), ancestryCallback (val)
        local GUI = u2:GetGUI()
        GUI.Enabled = (u2.parentPanel:GetGUI()):IsAncestorOf(u2.lastParent)

        if u2:GetGUI().Enabled then
            local Part_2 = u2:GetPart()
            Part_2.Parent = workspace.CurrentCamera
        else
            local Part = u2:GetPart()
            Part.Parent = nil
        end

        if a2_2 == a2 then
            u2.ancestryConn:disconnect()

            u2.lastParent = a2.Parent
            a2.Parent = u2.guiSurrogate

            u2:WatchParent(u2.lastParent)

            u2.ancestryConn = a2.AncestryChanged:connect(ancestryCallback)
        end
    end

    u2.ancestryConn = a2.AncestryChanged:connect(ancestryCallback)

    return u2
end

function u145:Cleanup() -- Line: 948
    self.guiElement.Parent = self.lastParent

    if self.part then
        self.part:Destroy()

        self.part = nil
    end

    spawn(function() -- Line: 954; upvalues: self (val)
        wait()

        if self.gui then
            self.gui:Destroy()

            self.gui = nil
        end
    end)

    if self.ancestryConn then
        self.ancestryConn:disconnect()

        self.ancestryConn = nil
    end

    if self.changedConn then
        self.changedConn:disconnect()

        self.changedConn = nil
    end

    self.lastParent = nil
    self.parentPanel = nil
    self.guiElement = nil
    self.guiSurrogate = nil
end

function u145.OnMouseEnter(a1, a2, a3) -- Line: 975
end

function u145.OnMouseLeave(a1, a2, a3) -- Line: 976
end

function u145:SetLookedAt(a2) -- Line: 978
    if not a2 then
        if not a2 and self.lookedAt then
            self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
        end
    elseif not self.lookedAt then
        self:OnMouseEnter(self.lookAtPixel.X, self.lookAtPixel.Y)
    elseif not a2 and self.lookedAt then
        self:OnMouseLeave(self.lookAtPixel.X, self.lookAtPixel.Y)
    end

    self.lookedAt = a2
end

function u145:WatchParent(a2) -- Line: 987
    if self.changedConn then
        self.changedConn:disconnect()
    end

    self.changedConn = a2.Changed:connect(function(a1) -- Line: 991; upvalues: self (val)
        if a1 == "AbsolutePosition" or a1 == "AbsoluteSize" or a1 == "Parent" then
            self:UpdateSurrogate()
        end
    end)
end

function u145:UpdateSurrogate() -- Line: 998
    local lastParent = self.lastParent
    self.guiSurrogate.Position = UDim2.new(0, lastParent.AbsolutePosition.X, 0, lastParent.AbsolutePosition.Y)
    self.guiSurrogate.Size = UDim2.new(0, lastParent.AbsoluteSize.X, 0, lastParent.AbsoluteSize.Y)
end

function u145:GetPart() -- Line: 1004; upvalues: u88 (val)
    if self.part then
        return self.part
    end

    self.part = self.parentPanel:GetPart():Clone()
    self.part.Parent = u88

    return self.part
end

function u145:GetGUI() -- Line: 1014; upvalues: Create (val), CoreGui (val)
    if self.gui then
        return self.gui
    end

    self.gui = Create("SurfaceGui")({
        Active = true,
        ToolPunchThroughDistance = 1000,
        AlwaysOnTop = true,
        Parent = CoreGui,
        Adornee = self:GetPart(),
        CanvasSize = self.parentPanel:GetGUI().CanvasSize,
        Enabled = self.parentPanel.isEnabled,
    })
    self.guiSurrogate = Create("Frame")({
        Active = false,
        BackgroundTransparency = 1,
        Parent = self.gui,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
    })

    return self.gui
end

function u145:SetDepthOffset(a2) -- Line: 1041
    self.depthOffset = a2
end

function u145:Update() -- Line: 1045
    local Part = self:GetPart()
    local Part_2 = self.parentPanel:GetPart()

    if Part and Part_2 then
        Part.CFrame = Part_2.CFrame * CFrame.new(0, 0, -self.depthOffset)
    end
end

function u145:SetEnabled(a2) -- Line: 1054; upvalues: u88 (val)
    self.isEnabled = a2

    if a2 and self.parentPanel.isEnabled then
        local Part = self:GetPart()
        Part.Parent = u88
        local GUI = self:GetGUI()
        GUI.Enabled = true

        return
    end

    local Part_2 = self:GetPart()
    Part_2.Parent = nil
    local GUI_2 = self:GetGUI()
    GUI_2.Enabled = false
end

function u145:GetEnabled() -- Line: 1067
    return self.isEnabled
end

function u145:GetPixelScale() -- Line: 1071
    return self.parentPanel:GetPixelScale()
end

function u108:GetPixelScale() -- Line: 1074
    return self.pixelScale
end

function u108:AddSubpanel(a2) -- Line: 1078; upvalues: u145 (val)
    local v1 = u145.new(self, a2)
    self.subpanels[a2] = v1

    return v1
end

function u108:RemoveSubpanel(a2) -- Line: 1084
    local v1 = self.subpanels[a2]

    if v1 then
        v1:Cleanup()
    end

    self.subpanels[a2] = nil
end

function u108.SetSubpanelDepth(a1, a2, a3) -- Line: 1092
    local v1 = a1.subpanels[a2]

    if a3 == 0 then
        if v1 then
            a1:RemoveSubpanel(a2)
        end

        return nil
    end

    if not v1 then
        v1 = a1:AddSubpanel(a2)
    end

    v1:SetDepthOffset(a3)

    return v1
end

function u97.Get(a1) -- Line: 1114; upvalues: u73 (val), u108 (val)
    local v1 = u73[a1]

    if not u73[a1] then
        u73[a1] = (u108.new(a1))
        v1 = u73[a1]
    end

    return v1
end

local u166 = tick()

local function onRenderStep()
    -- Line: 1126
    -- upvalues: VRService (val), u166 (ref), u71 (ref), u70 (ref), u73 (val), u68 (ref), u72 (ref), u83 (val)
    local isVisible, v1

    if not VRService.VREnabled then
        return
    end

    local v2 = tick()
    local v3 = v2 - u166
    u166 = v2
    u71 = nil
    u70 = (1 / 0)
    local CurrentCamera = workspace.CurrentCamera
    local CFrame_2 = CurrentCamera.CFrame
    local RenderCFrame = CurrentCamera:GetRenderCFrame()
    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
    local v4 = Ray.new(RenderCFrame.p, RenderCFrame.lookVector)
    local v5 = CFrame_2 * VRService:GetUserCFrame(VRService.GuiInputUserCFrame)
    local v6 = Ray.new(v5.p, v5.lookVector)

    for k, v in pairs(u73) do
        v:Update(CFrame_2, RenderCFrame, UserCFrame, v4, v6, v3)
    end

    local v7 = {}

    for k2, i in pairs(u73) do
        if not v7[i] and i.linkedTo and i.isVisible and i.linkedTo.isVisible then
            v7[i] = true
            v7[i.linkedTo] = true
            v1 = math.min(i.transparency, i.linkedTo.transparency)
            i.transparency = v1
            i.linkedTo.transparency = v1
        end
    end

    for k3, j in pairs(u73) do
        if j.part and j.gui then
            v1 = u68 == j

            if not v1 and j.linkedTo and j.linkedTo == u68 then
                v1 = true
            end

            isVisible = j.isVisible

            if not v1 and u68 then
                isVisible = false
            end

            if 1 <= j.transparency then
                isVisible = false
            end

            if j.forceShowUntilLookedAt then
                isVisible = true
            end

            if not j.canFade and j.isVisible then
                isVisible = true
            end

            j:SetEnabled(isVisible)
        end

        j:OnUpdate(v3)
    end

    if not u71 then
        u83.Parent = nil
        return
    end

    local X = u72.X
    local Y = u72.Y
    local PixelScale = u71:GetPixelScale()
    u83.Size = UDim2.new(0, 3 * PixelScale, 0, 3 * PixelScale)
    u83.Position = UDim2.new(0, X - u83.AbsoluteSize.x * 0.5, 0, Y - u83.AbsoluteSize.y * 0.5)
end

local u168 = true

local function putFoldersIn(a1) -- Line: 1212; upvalues: u88 (val), u93 (val)
    u88.Parent = a1
    u93.Parent = a1
end

local u170 = nil

local function onHeadScaleChanged() -- Line: 1218; upvalues: u73 (val)
    for k, v in pairs(u73) do
        v:OnHeadScaleChanged()
    end
end

local u172 = nil

local function onCameraCFrameChanged() -- Line: 1225; upvalues: VRService (val), u73 (val)
    local CurrentCamera = workspace.CurrentCamera
    local CFrame_2 = CurrentCamera.CFrame
    local RenderCFrame = CurrentCamera:GetRenderCFrame()
    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
    local v1 = Ray.new(RenderCFrame.p, RenderCFrame.lookVector)
    local v2 = CFrame_2 * VRService:GetUserCFrame(VRService.GuiInputUserCFrame)
    local v3 = Ray.new(v2.p, v2.lookVector)

    for k, v in pairs(u73) do
        v:Update(CFrame_2, RenderCFrame, UserCFrame, v1, v3, 0)
    end
end

local function onCurrentCameraChanged()
    -- Line: 1241
    -- upvalues: u73 (val), u170 (ref), onHeadScaleChanged (val), u172 (ref), onCameraCFrameChanged (val)
    -- upvalues: VRService (val), u168 (ref), u88 (val), u93 (val)
    for k, v in pairs(u73) do
        v:OnHeadScaleChanged()
    end

    if u170 then
        u170:disconnect()
    end

    u170 = (workspace.CurrentCamera:GetPropertyChangedSignal("HeadScale")):Connect(onHeadScaleChanged)

    if u172 then
        u172:disconnect()
    end

    u172 = (workspace.CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(onCameraCFrameChanged)

    if VRService.VREnabled and u168 then
        local CurrentCamera = workspace.CurrentCamera
        u88.Parent = CurrentCamera
        u93.Parent = CurrentCamera
    end
end

local u175 = nil
local u176 = false

local function onVREnabledChanged()
    -- Line: 1264
    -- upvalues: VRService (val), u168 (ref), onCurrentCameraChanged (val), u175 (ref), u88 (val), u93 (val), u176 (ref)
    -- upvalues: RunService (val), u42 (val), onRenderStep (val)
    if not VRService.VREnabled then
        if u175 then
            u175:disconnect()

            u175 = nil
        end

        u88.Parent = nil
        u93.Parent = nil

        if u176 then
            RunService:UnbindFromRenderStep(u42)

            u176 = false
        end

        return
    end

    while not u168 do
        wait()
    end

    if workspace.CurrentCamera then
        onCurrentCameraChanged()
    end

    u175 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(onCurrentCameraChanged)
    local CurrentCamera = workspace.CurrentCamera
    u88.Parent = CurrentCamera
    u93.Parent = CurrentCamera

    if u176 then
        return
    end

    RunService:BindToRenderStep(u42, Enum.RenderPriority.Last.Value, onRenderStep)

    u176 = true
end

;(VRService:GetPropertyChangedSignal("VREnabled")):connect(onVREnabledChanged)
spawn(onVREnabledChanged)

coroutine.wrap(function() -- Line: 1297; upvalues: u168 (ref)
    while true do
        if not workspace.CurrentCamera then
            wait()
            continue
        end

        if workspace.CurrentCamera.CameraSubject ~= nil
            or workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            break
        end

        workspace.CurrentCamera.Changed:Wait()
    end

    u168 = true
end)()

return u97