-- Script path: game:GetService("CoreGui").RobloxGui.Modules.UIManager.UIManager
-- Decompile time: 22.34 ms

local v1
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local Parent = script.Parent
local Constants = require(Parent.Constants)
local Utils = require(Parent.Utils)
local PanelType = Constants.PanelType
local SpatialUIType = Constants.SpatialUIType
local createCompatPanel = require(script.Parent.createCompatPanel)
local createUIGroupDragBar = require(script.Parent.createUIGroupDragBar)

require(Parent.DragBar)

local Players = game:GetService("Players")
local u54 = game:DefineFastInt("FIntUIResetDelayInSec", 3)
local v2 = CFrame.Angles(-0.3141592653589793, 0.17453292519943295, 0)
local v3 = CFrame.new(-0.46666666666666673, -0.8, -2.1333333333333333)
local u68 = Vector2.new(2.666666666666667, 1.866666666666667)
local u69 = v3 * v2

local function getZAxisStablizedCFrame(a1) -- Line: 52; types: a1: userdata
    local v1, v2 = a1:ToOrientation()
    return (CFrame.new(a1.Position)) * CFrame.fromOrientation(v1, v2, 0)
end

local function getCameraOffsetFromHeadRotationWithZAxisStabl(a1) -- Line: 57; upvalues: VRService (val)
    local CFrame_2 = workspace.CurrentCamera.CFrame
    local v1 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(a1)
    local v2, v3 = v1:ToOrientation()

    return CFrame_2:ToObjectSpace((CFrame.new(v1.Position)) * (CFrame.fromOrientation(v2, v3, 0)))
end

local function getPanelPart(a1) -- Line: 66; upvalues: SpatialUIType (val)
    if a1.uiType ~= SpatialUIType.SpatialUI and a1.uiType ~= SpatialUIType.SpatialUIRoact then
        if a1.uiType == SpatialUIType.SpatialUIPartOnly then
            return a1.panelObject
        end

        return nil
    end

    return a1.panelObject.Adornee
end

local function panelExistsInSpace(a1) -- Line: 77; upvalues: SpatialUIType (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.panelObject ~= nil then
            v1 = a1.uiType ~= SpatialUIType.ScreenUI
        end
    end

    return v1
end

local u74 = {}
local u75 = nil
u74.__index = u74

function u74.removeRoactPanel(a1, a2) -- Line: 97
    a1.uiElements[a2] = nil
end

function u74.registerRoactPanel(a1, a2, a3) -- Line: 101
    a1.uiElements[a2] = a3
    a1:rescaleUIForCurrentHeadScale()
    a1:updateUIGroupsForCurHeadCFrame()
end

function u74.createUI(a1, a2) -- Line: 113; upvalues: createCompatPanel (val)
    local v1 = createCompatPanel(a2)

    if v1 == nil then
        return nil
    end

    a1.uiElements[a2.panelType] = v1
    a1:updatePanelForCurHeadCFrame(a2.panelType)

    return {type = v1.uiType, panelObject = v1.panelObject}
end

function u74:updateUIGroupForCurHeadCFrame(a2, a3) -- Line: 126; upvalues: VRService (val); types: a3: boolean?
    local v1 = self.uiGroups[a2]
    local uiGroupHeadRotation = v1.positionProps.uiGroupHeadRotation
    local CFrame_2 = workspace.CurrentCamera.CFrame
    local v2 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(uiGroupHeadRotation)
    local v3, v4 = v2:ToOrientation()
    local v5 = CFrame_2:ToObjectSpace((CFrame.new(v2.Position)) * (CFrame.fromOrientation(v3, v4, 0)))
    v1.positionProps.uiGroupCameraOffSet = v5

    if v1.draggable and v1.dragBar and not a3 and true then
        v1.dragBar:setCFrame(workspace.CurrentCamera.CFrame * (v5:ToWorldSpace(v1.dragBarOffset)))
    end

    self:updatePanelsInUIGroupForCurHeadCFrame(a2)
end

function u74:updateUIGroupsForCurHeadCFrame() -- Line: 147
    for k, v in pairs(self.uiGroups) do
        self:updateUIGroupForCurHeadCFrame(k)
    end
end

function u74:updatePanelForCurHeadCFrame(a2) -- Line: 153; upvalues: SpatialUIType (val), VRService (val)
    local v1 = self.uiElements[a2]
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1.panelObject ~= nil then
            v2 = v1.uiType ~= SpatialUIType.ScreenUI
        end
    end

    if v2 and v1.panelPositionProps and v1.panelPositionProps.cameraFixedPanelProp then
        local panelObject
        local panelPositionProps = v1.panelPositionProps
        local cameraFixedPanelProp = panelPositionProps.cameraFixedPanelProp
        local uiGroupHeadRotation = self.uiGroups[panelPositionProps.uiGroup].positionProps.uiGroupHeadRotation
        local CFrame_2 = workspace.CurrentCamera.CFrame
        local v3 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(uiGroupHeadRotation)
        local v4, v5 = v3:ToOrientation()
        local v6 = CFrame_2:ToObjectSpace((CFrame.new(v3.Position)) * (CFrame.fromOrientation(v4, v5, 0)))

        if (if v1.uiType == SpatialUIType.SpatialUI then
            v1.panelObject.Adornee
        else
            if v1.uiType ~= SpatialUIType.SpatialUIRoact then
                if v1.uiType ~= SpatialUIType.SpatialUIPartOnly then nil else v1.panelObject
            else
                v1.panelObject.Adornee)
            == nil then
            return
        end

        panelObject.CFrame = workspace.CurrentCamera.CFrame * v6
        panelObject.CFrame = panelObject.CFrame:ToWorldSpace(cameraFixedPanelProp.uiGroupElementOffset)
    end
end

function u74:updatePanelsInUIGroupForCurHeadCFrame(a2) -- Line: 175
    for k, v in pairs(self.uiElements) do
        if v.panelPositionProps and v.panelPositionProps.uiGroup == a2 then
            self:updatePanelForCurHeadCFrame(k)
        end
    end
end

function u74.updatePanelsForCurHeadCFrame(a1) -- Line: 189
    for k, v in pairs(a1.uiElements) do
        a1:updatePanelForCurHeadCFrame(k)
    end
end

function u74:dragUiGroupStart(a2) -- Line: 195
    if self.uiGroups[a2].draggable == false then
        return
    end

    local dragBar = self.uiGroups[a2].dragBar
    local v1 = workspace.CurrentCamera.CFrame:ToWorldSpace(self.uiGroups[a2].positionProps.uiGroupCameraOffSet)

    dragBar:startDrag((dragBar:getCFrame():ToObjectSpace(v1)))
end

function u74:dragUiGroupEnd(a2) -- Line: 207
    if self.uiGroups[a2].draggable == false then
        return
    end

    self.uiGroups[a2].dragBar:dragEnd()
end

function u74:dragUiGroupStep(a2) -- Line: 215; upvalues: VRService (val)
    local v1

    if self.uiGroups[a2].draggable == false then
        return
    end

    local dragBar = self.uiGroups[a2].dragBar
    local v2 = workspace.CurrentCamera.CFrame
        * VRService:GetUserCFrame(Enum.UserCFrame.Head)
    local v3 = dragBar:getCFrame()
    local v4, v5 = ((CFrame.lookAt(v3.Position, (Vector3.new(v2.Position.X, v2.Position.Y - 0.6666666666666667, v2.Position.Z)))) * CFrame.Angles(0, 3.141592653589793, 0)):ToEulerAnglesXYZ()
    _, _, v1 = v3:ToEulerAnglesXYZ()
    local v6 = (CFrame.new(v3.Position)) * CFrame.Angles(v4, v5, v1)
    local v7, v8 = v6:ToOrientation()

    dragBar:setCFrame((CFrame.new(v6.Position)) * (CFrame.fromOrientation(v7, v8, 0)))

    local v9 = (dragBar:getCFrame()):ToWorldSpace(dragBar.uiGroupOffSet)
    self.uiGroups[a2].positionProps.uiGroupHeadRotation = v2:ToObjectSpace(v9)

    self:updateUIGroupForCurHeadCFrame(a2, true)
end

function u74:setUpUiGroups()
    -- Line: 247
    -- upvalues: createUIGroupDragBar (val), Constants (val), u69 (val), VRService (val), u68 (val), PanelType (val)
    local v1 = createUIGroupDragBar({
        name = "MainUIGroup",
        dragFunction = function(a1, a2, a3, a4, a5) -- Line: 251; upvalues: self (val), Constants (upval)
            self:dragUiGroupStep(Constants.SpatialUIGroupType.MainUIGroup)
        end,
        dragStartFunction = function(a1, a2, a3, a4, a5, a6, a7) -- Line: 254; upvalues: self (val), Constants (upval)
            self:dragUiGroupStart(Constants.SpatialUIGroupType.MainUIGroup)
        end,
        dragEndFunction = function(a1) -- Line: 257; upvalues: self (val), Constants (upval)
            self:dragUiGroupEnd(Constants.SpatialUIGroupType.MainUIGroup)
        end,
    })
    local v2 = {draggable = true, headScale = 1}
    local v3 = {uiGroupHeadRotation = u69}
    local CFrame_2 = workspace.CurrentCamera.CFrame
    local v4 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(u69)
    local v5, v6 = v4:ToOrientation()
    v3.uiGroupCameraOffSet = CFrame_2:ToObjectSpace((CFrame.new(v4.Position)) * (CFrame.fromOrientation(v5, v6, 0)))
    v3.defaultGroupHeadRotation = u69
    v2.positionProps = v3
    v2.uiContainerSize = u68
    v2.dragBar = v1
    v2.dragBarOffset = CFrame.new(0, Constants.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[PanelType.BottomBar].Y - 0.075 - 0.06666666666666667, 0)
    self.uiGroups[Constants.SpatialUIGroupType.MainUIGroup] = v2
end

function u74:step() -- Line: 282; upvalues: VRService (val), SpatialUIType (val), PanelType (val), u54 (val)
    local Adornee, v1, v2, v3, v4, v5

    if not VRService.VREnabled then
        return
    end

    for k, v in pairs(self.uiElements) do
        v3 = false

        if v ~= nil then
            v3 = false

            if v.panelObject ~= nil then
                v3 = v.uiType ~= SpatialUIType.ScreenUI
            end
        end

        if v3 and k == PanelType.RobloxGui then
            Adornee = if v.uiType ~= SpatialUIType.SpatialUI then
                v.panelObject
            else
                v.panelObject.Adornee
            v4, v5 = Adornee.CFrame:ToOrientation()
            v1, v2 = (workspace.CurrentCamera.CFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToOrientation()

            if 1.7453292519943295 < (math.abs(v5 - v2)) then
                if not v6.uiGroupsOutOfViewTimeStamp then
                    v6.uiGroupsOutOfViewTimeStamp = os.clock()
                elseif u54 <= os.clock() - v6.uiGroupsOutOfViewTimeStamp then
                    v6:updateUIGroupsForCurHeadCFrame()

                    v6.uiGroupsOutOfViewTimeStamp = nil
                end
            elseif not (1.7453292519943295 < (math.abs(v4 - v1))) then
                v6.uiGroupsOutOfViewTimeStamp = nil
            elseif not v6.uiGroupsOutOfViewTimeStamp then
                v6.uiGroupsOutOfViewTimeStamp = os.clock()
            elseif u54 <= os.clock() - v6.uiGroupsOutOfViewTimeStamp then
                v6:updateUIGroupsForCurHeadCFrame()

                v6.uiGroupsOutOfViewTimeStamp = nil
            end
        end
    end
end

function u74:onShowTopBarChanged() -- Line: 321; upvalues: VRService (val), VRHub (val), SpatialUIType (val)
    local panelObject_2

    if not VRService.VREnabled then
        return
    end

    if VRHub.ShowTopBar then
        local panelObject

        for k3, j in pairs(self.uiGroups) do
            if j.draggable and j.dragBar then
                j.dragBar:show()
            end
        end

        for k4, k5 in pairs(self.uiElements) do
            if k5.uiType == SpatialUIType.SpatialUI
                or k5.uiType == SpatialUIType.SpatialUIRoact then
                panelObject = k5.panelObject
                panelObject.Enabled = true
                panelObject.Adornee.Parent = workspace
            elseif k5.uiType == SpatialUIType.SpatialUIPartOnly then
                k5.panelObject.Parent = workspace
            end
        end

        return
    end

    for k, v in pairs(self.uiGroups) do
        if v.draggable and v.dragBar then
            v.dragBar:hide()
        end
    end

    for k2, i in pairs(self.uiElements) do
        if i.uiType == SpatialUIType.SpatialUI
            or i.uiType == SpatialUIType.SpatialUIRoact then
            panelObject_2 = i.panelObject
            panelObject_2.Enabled = false
            panelObject_2.Adornee.Parent = nil
        elseif i.uiType == SpatialUIType.SpatialUIPartOnly then
            i.panelObject.Parent = nil
        end
    end
end

function u74:updateUIGroupsForCurCamera() -- Line: 362; upvalues: VRService (val), SpatialUIType (val)
    local cameraFixedPanelProp, panelObject, panelPositionProps, v1, v2

    if not VRService.VREnabled then
        return
    end

    for k, v in pairs(self.uiGroups) do
        if v.draggable then
            v.dragBar:setCFrame(workspace.CurrentCamera.CFrame * (v.positionProps.uiGroupCameraOffSet:ToWorldSpace(v.dragBarOffset)))
        end
    end

    for k2, i in pairs(self.uiElements) do
        v2 = false

        if i ~= nil then
            v2 = false

            if i.panelObject ~= nil then
                v2 = i.uiType ~= SpatialUIType.ScreenUI
            end
        end

        if v2 and i.panelPositionProps and i.panelPositionProps.cameraFixedPanelProp then
            panelPositionProps = i.panelPositionProps
            cameraFixedPanelProp = panelPositionProps.cameraFixedPanelProp

            if (if i.uiType == SpatialUIType.SpatialUI then
                i.panelObject.Adornee
            else
                if i.uiType ~= SpatialUIType.SpatialUIRoact then
                    if i.uiType ~= SpatialUIType.SpatialUIPartOnly then nil else i.panelObject
                else
                    i.panelObject.Adornee)
                == nil then
                return
            end

            panelObject.CFrame = workspace.CurrentCamera.CFrame
                * v1.uiGroups[panelPositionProps.uiGroup].positionProps.uiGroupCameraOffSet:ToWorldSpace(cameraFixedPanelProp.uiGroupElementOffset)
        end
    end
end

function u74:onMouseTargetChanged(a2) -- Line: 398; types: a2: userdata?
    local v1 = a2

    for k, v in pairs(self.uiGroups) do
        if v.draggable then
            if not v.dragBar then
                if v.dragBar and v.dragBar.part ~= v1 then
                    v.dragBar:hoverEnd()
                end
            elseif v.dragBar.part == v1 then
                v.dragBar:startHover()
            elseif v.dragBar and v.dragBar.part ~= v1 then
                v.dragBar:hoverEnd()
            end
        end
    end
end

function u74:rescaleUIForCurrentHeadScale() -- Line: 410; upvalues: Utils (val), SpatialUIType (val)
    local panelObject, panelPositionProps, v1
    local HeadScale = workspace.CurrentCamera.HeadScale

    for k, v in pairs(self.uiGroups) do
        v1 = HeadScale / v.headScale
        v.positionProps.uiGroupHeadRotation = Utils.rescaleCFramePosition(v.positionProps.uiGroupHeadRotation, v1)
        v.positionProps.uiGroupCameraOffSet = Utils.rescaleCFramePosition(v.positionProps.uiGroupCameraOffSet, v1)
        v.positionProps.defaultGroupHeadRotation = Utils.rescaleCFramePosition(v.positionProps.defaultGroupHeadRotation, v1)

        if v.draggable then
            v.dragBarOffset = Utils.rescaleCFramePosition(v.dragBarOffset, v1)
            v.dragBar:rescale(v1)
        end

        v.headScale = HeadScale
    end

    for k2, i in pairs(self.uiElements) do
        v1 = HeadScale / i.headScale

        if i.uiType ~= SpatialUIType.SpatialUIRoact then
            panelObject = if i.uiType == SpatialUIType.SpatialUI then
                i.panelObject.Adornee
            else
                if i.uiType ~= SpatialUIType.SpatialUIRoact then
                    if i.uiType ~= SpatialUIType.SpatialUIPartOnly then nil else i.panelObject
                else
                    i.panelObject.Adornee

            if panelObject ~= nil then
                panelObject.Size = panelObject.Size * v1
            end
        end

        panelPositionProps = i.panelPositionProps

        if panelPositionProps and panelPositionProps.cameraFixedPanelProp then
            panelPositionProps.cameraFixedPanelProp.uiGroupElementOffset = Utils.rescaleCFramePosition(panelPositionProps.cameraFixedPanelProp.uiGroupElementOffset, v1)
        end

        i.headScale = HeadScale
    end
end

function u74.new() -- Line: 450; upvalues: u74 (val), RunService (val), VRHub (val), Players (val)
    local u0 = {uiElements = {}, uiGroups = {}}
    setmetatable(u0, u74)
    u0:setUpUiGroups()
    u0:rescaleUIForCurrentHeadScale()
    u0:updateUIGroupsForCurCamera()

    RunService:BindToRenderStep(
        "UIManagerRenderStep",
        Enum.RenderPriority.Last.Value,
        function() -- Line: 465; upvalues: u0 (val)
            u0:step()
        end
    )

    VRHub.ShowTopBarChanged.Event:connect(function() -- Line: 469; upvalues: u0 (val)
        u0:onShowTopBarChanged()
    end)

    local CurrentCamera = workspace.CurrentCamera
    ;(CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(function() -- Line: 474; upvalues: u0 (val)
        u0:updateUIGroupsForCurCamera()
    end)

    ;(CurrentCamera:GetPropertyChangedSignal("HeadScale")):Connect(function() -- Line: 478; upvalues: u0 (val)
        u0:rescaleUIForCurrentHeadScale()
        u0:updateUIGroupsForCurHeadCFrame()
    end)

    local Mouse = Players.LocalPlayer:GetMouse()

    if Mouse then
        Mouse.Move:Connect(function() -- Line: 486; upvalues: Players (upval), u0 (val)
            local Mouse = Players.LocalPlayer:GetMouse()

            if Mouse.Target ~= u0.currentMouseTarget then
                u0:onMouseTargetChanged(Mouse.Target)

                u0.currentMouseTarget = Mouse.Target
            end
        end)
    end

    return u0
end

function u74.getInstance() -- Line: 499; upvalues: u75 (ref), u74 (val)
    if u75 == nil then
        u75 = u74.new()
    end

    return u75
end

return u74