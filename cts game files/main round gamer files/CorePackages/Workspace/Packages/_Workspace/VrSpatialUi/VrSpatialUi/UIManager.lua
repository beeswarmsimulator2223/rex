-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.UIManager
-- Decompile time: 59.68 ms

local v1
local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local Parent = VrSpatialUi.Parent
local Observable = require(Parent.Observable)
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local isInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local VRHub = nil

if not isInExperienceUIVREnabled then
    VRHub = require(Parent.VrCommon).VRHub
end

local Constants = require(VrSpatialUi.Constants)
local Utils = require(VrSpatialUi.Utils)
local PanelType = Constants.PanelType
local SpatialUIType = Constants.SpatialUIType
local createCompatPanel = require(script.Parent.createCompatPanel)
local createUIGroupDragBar = require(script.Parent.createUIGroupDragBar)

require(VrSpatialUi.DragBar)

local u60 = nil
local u64 = nil

if isInExperienceUIVREnabled then
    u60 = require(VrSpatialUi.UIGroupHelper)
    u64 = require(VrSpatialUi.StableCameraCache)
end

local Players = game:GetService("Players")
local u75 = game:DefineFastInt("FIntUIResetDelayInSec", 3)
local v2 = game:DefineFastInt("SpatialUIPanelDistance", 64)
local u87 = game:DefineFastFlag("SpatialUIEnablePanelsRefocusing", false)
local u93 = game:DefineFastFlag("SpatialUIDisableBottomBarFading", false)
local u99 = game:DefineFastFlag("SpatialUIDisableBottomBarInteractionOnAnimating", false)
local u105 = game:DefineFastFlag("VRSpatialUIGuardNilHeadScale", false)
local v3 = if not isInExperienceUIVREnabled then
    CFrame.Angles(-0.3141592653589793, 0.17453292519943295, 0)
else
    CFrame.Angles(0, 0, 0)
local v4 = if not isInExperienceUIVREnabled then
    CFrame.new(-0.46666666666666673, -0.8, -2.1333333333333333)
else
    CFrame.new(0, 0, math.min(math.max(v2, 0), 500) / 100 * -1 * 3.3333333333333335)
local u147 = Vector2.new(2.666666666666667, 1.866666666666667)
local u151 = v4 * v3

local function getZAxisStablizedCFrame(a1) -- Line: 63; types: a1: userdata
    local v1, v2 = a1:ToOrientation()
    return (CFrame.new(a1.Position)) * CFrame.fromOrientation(v1, v2, 0)
end

local function getCameraOffsetFromHeadRotationWithZAxisStabl(a1, a2)
    -- Line: 68
    -- upvalues: VRService (val)
    -- types: a2: userdata?
    local CFrame_2 = a2 or workspace.CurrentCamera.CFrame
    local v1 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(a1)
    local v2, v3 = v1:ToOrientation()

    return CFrame_2:ToObjectSpace((CFrame.new(v1.Position)) * (CFrame.fromOrientation(v2, v3, 0)))
end

local function getPanelPart(a1) -- Line: 77; upvalues: SpatialUIType (val)
    if a1.uiType ~= SpatialUIType.SpatialUI and a1.uiType ~= SpatialUIType.SpatialUIRoact then
        if a1.uiType == SpatialUIType.SpatialUIPartOnly then
            return a1.panelObject
        end

        return nil
    end

    return a1.panelObject.Adornee
end

local function panelExistsInSpace(a1) -- Line: 88; upvalues: SpatialUIType (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.panelObject ~= nil then
            v1 = a1.uiType ~= SpatialUIType.ScreenUI
        end
    end

    return v1
end

function createUIGroup(a1, a2, a3)
    -- Line: 92
    -- upvalues: u147 (val), u151 (val), VRService (val)
    -- types: a3: boolean?
    local uiGroupHelper = a1.uiGroupHelper
    local v1 = {uiGroupHeadRotation = u151}
    local CFrame_2 = workspace.CurrentCamera.CFrame
    local v2 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(u151)
    local v3, v4 = v2:ToOrientation()
    v1.uiGroupCameraOffSet = CFrame_2:ToObjectSpace((CFrame.new(v2.Position)) * (CFrame.fromOrientation(v3, v4, 0)))
    v1.defaultGroupHeadRotation = u151
    local v5 = uiGroupHelper:createUIGroup(a1, a2, u147, v1, a1.uiElements, a3)
    a1.uiGroups[a2] = v5
end

local u164 = {}
local u165 = nil
u164.__index = u164

function u164.removeRoactPanel(a1, a2) -- Line: 126; upvalues: isInExperienceUIVREnabled (val)
    if isInExperienceUIVREnabled then
        a1:disconnectPanelVisibility(a2)
    end

    a1.uiElements[a2] = nil
end

function u164.registerRoactPanel(a1, a2, a3, a4)
    -- Line: 133
    -- upvalues: isInExperienceUIVREnabled (val), InExperienceUIVRIXP (val), Observable (val)
    a1.uiElements[a2] = a3

    if not isInExperienceUIVREnabled then
        a1:rescaleUIForCurrentHeadScale()
        a1:updateUIGroupsForCurHeadCFrame()
    else
        local v1 = a1.uiGroupHelper:checkAndGetUIGroupTypeForTempPanel(a2, a1.uiElements)

        if v1 == nil then
            a1:rescaleUIForCurrentHeadScale()
            a1:updateUIGroupsForCurHeadCFrame()
        else
            a1:rescaleUIForCurrentHeadScale(v1, a2)

            if not InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then
                a1:updateUIGroupsForCurCamera(a2)
            else
                a1:updateUIGroupsForCurCamera(a2, (a1.stableCameraCache:getCurrentStableCameraCFrame()))
            end
        end
    end

    if isInExperienceUIVREnabled then
        a1:connectPanelVisibility(a2, if not a4 then Observable.ObservableValue.new(true) else a4)

        if a3.keepVisibleWhenTopBarHidden ~= nil then
            a1.uiGroupHelper:updateAllElements(a1.uiElements, a1.uiGroups)
        end
    end
end

function u164.createUI(a1, a2) -- Line: 174; upvalues: createCompatPanel (val)
    local v1 = createCompatPanel(a2)

    if v1 == nil then
        return nil
    end

    a1.uiElements[a2.panelType] = v1
    a1:updatePanelForCurHeadCFrame(a2.panelType)

    return {type = v1.uiType, panelObject = v1.panelObject}
end

function u164.getPanelObject(a1, a2) -- Line: 187
    local v1 = a1.uiElements[a2]

    if v1 then
        return v1.panelObject
    end

    return nil
end

function u164.getPanelSizeInPixel(a1, a2) -- Line: 196; upvalues: Constants (val)
    return (a1:getScaledPartSizeInPixel(a2)) * Constants.VR_PANEL_RESOLUTION_MULTIPLIER
end

function u164.getScaledPartSizeInPixel(a1, a2) -- Line: 201; upvalues: PanelType (val), Constants (val)
    if a2 == PanelType.BottomBar then
        return Constants.BOTTOM_BAR_SIZE
    end

    local spatialPanelProps = Constants.COMPAT_PANEL_PROPS_MAP[a2].spatialPanelProps

    if not spatialPanelProps then
        return Vector2.new(0, 0)
    end

    local partSize = spatialPanelProps.partSize

    return Vector2.new(partSize.X, partSize.Y)
end

function u164.connectTopBarVisibility(a1, a2) -- Line: 213
    a1.uiGroupHelper:setTopBarVisible(
        a2,
        function() -- Line: 214; upvalues: a1 (val)
            a1.uiGroupHelper:updateAllElements(a1.uiElements, a1.uiGroups)
        end
    )
end

function u164:connectPanelVisibility(a2, a3) -- Line: 219
    self.uiGroupHelper:connectPanelVisibility(a2, a3, self.uiElements, self.uiGroups)
end

function u164:disconnectPanelVisibility(a2) -- Line: 227
    self.uiGroupHelper:disconnectPanelVisibility(a2, self.uiElements, self.uiGroups)
end

function u164:updateUIGroupForCurHeadCFrame(a2, a3) -- Line: 231; upvalues: VRService (val); types: a3: boolean?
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

function u164:updateUIGroupsForCurHeadCFrame() -- Line: 252
    for k, v in pairs(self.uiGroups) do
        self:updateUIGroupForCurHeadCFrame(k)
    end
end

function u164:updatePanelForCurHeadCFrame(a2) -- Line: 258; upvalues: SpatialUIType (val), VRService (val)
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

function u164:updatePanelsInUIGroupForCurHeadCFrame(a2) -- Line: 280
    for k, v in pairs(self.uiElements) do
        if v.panelPositionProps and v.panelPositionProps.uiGroup == a2 then
            self:updatePanelForCurHeadCFrame(k)
        end
    end
end

function u164.updatePanelsForCurHeadCFrame(a1) -- Line: 294
    for k, v in pairs(a1.uiElements) do
        a1:updatePanelForCurHeadCFrame(k)
    end
end

function u164:dragUiGroupStart(a2) -- Line: 300
    if self.uiGroups[a2].draggable == false then
        return
    end

    local dragBar = self.uiGroups[a2].dragBar
    local v1 = workspace.CurrentCamera.CFrame:ToWorldSpace(self.uiGroups[a2].positionProps.uiGroupCameraOffSet)

    dragBar:startDrag((dragBar:getCFrame():ToObjectSpace(v1)))
end

function u164:dragUiGroupEnd(a2) -- Line: 312
    if self.uiGroups[a2].draggable == false then
        return
    end

    self.uiGroups[a2].dragBar:dragEnd()
end

function u164:dragUiGroupStep(a2) -- Line: 320; upvalues: VRService (val)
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

function u164:setUpUiGroups(a2)
    -- Line: 352
    -- upvalues: isInExperienceUIVREnabled (val), Constants (val), createUIGroupDragBar (val), u151 (val)
    -- upvalues: VRService (val), u147 (val), PanelType (val)
    -- types: a2: boolean?
    if isInExperienceUIVREnabled then
        createUIGroup(self, Constants.SpatialUIGroupType.MainUIGroup, a2)
        createUIGroup(self, Constants.SpatialUIGroupType.MenuUIGroup, a2)
        createUIGroup(self, Constants.SpatialUIGroupType.ChatUIGroup, a2)
        createUIGroup(self, Constants.SpatialUIGroupType.ChromeSubMenuUIGroup, a2)
        self.uiGroupHelper:updateAllDragBar(self.uiElements, self.uiGroups)

        return
    end

    local v1 = createUIGroupDragBar({
        name = "MainUIGroup",
        dragFunction = function(a1, a2, a3, a4, a5) -- Line: 364; upvalues: self (val), Constants (upval)
            self:dragUiGroupStep(Constants.SpatialUIGroupType.MainUIGroup)
        end,
        dragStartFunction = function(a1, a2, a3, a4, a5, a6, a7) -- Line: 367; upvalues: self (val), Constants (upval)
            self:dragUiGroupStart(Constants.SpatialUIGroupType.MainUIGroup)
        end,
        dragEndFunction = function(a1) -- Line: 370; upvalues: self (val), Constants (upval)
            self:dragUiGroupEnd(Constants.SpatialUIGroupType.MainUIGroup)
        end,
    })
    local v2 = {draggable = true, headScale = 1}
    local v3 = {uiGroupHeadRotation = u151}
    local CFrame_2 = workspace.CurrentCamera.CFrame
    local v4 = (CFrame_2 * VRService:GetUserCFrame(Enum.UserCFrame.Head)):ToWorldSpace(u151)
    local v5, v6 = v4:ToOrientation()
    v3.uiGroupCameraOffSet = CFrame_2:ToObjectSpace((CFrame.new(v4.Position)) * (CFrame.fromOrientation(v5, v6, 0)))
    v3.defaultGroupHeadRotation = u151
    v2.positionProps = v3
    v2.uiContainerSize = u147
    v2.dragBar = v1
    v2.dragBarOffset = CFrame.new(0, Constants.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[PanelType.BottomBar].Y - 0.075 - 0.06666666666666667, 0)
    self.uiGroups[Constants.SpatialUIGroupType.MainUIGroup] = v2
end

function u164:step()
    -- Line: 395
    -- upvalues: VRService (val), SpatialUIType (val), PanelType (val), isInExperienceUIVREnabled (val), u93 (val)
    -- upvalues: u87 (val), u75 (val)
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

            if isInExperienceUIVREnabled and not u93 and v6.uiGroupHelper then
                v6.uiGroupHelper:animateBottomBarOnHeadMoveIfNeeded(v6.uiElements, Vector2.new(v4, v5), (Vector2.new(v1, v2)))
            end

            if not isInExperienceUIVREnabled or not u87 then
                v6.uiGroupsOutOfViewTimeStamp = nil
            elseif 1.7453292519943295 < (math.abs(v5 - v2)) then
                if not v6.uiGroupsOutOfViewTimeStamp then
                    v6.uiGroupsOutOfViewTimeStamp = os.clock()
                elseif u75 <= os.clock() - v6.uiGroupsOutOfViewTimeStamp then
                    v6:updateUIGroupsForCurHeadCFrame()

                    v6.uiGroupsOutOfViewTimeStamp = nil
                end
            elseif not (1.7453292519943295 < (math.abs(v4 - v1))) then
                v6.uiGroupsOutOfViewTimeStamp = nil
            elseif not v6.uiGroupsOutOfViewTimeStamp then
                v6.uiGroupsOutOfViewTimeStamp = os.clock()
            elseif u75 <= os.clock() - v6.uiGroupsOutOfViewTimeStamp then
                v6:updateUIGroupsForCurHeadCFrame()

                v6.uiGroupsOutOfViewTimeStamp = nil
            end
        end
    end
end

function u164:prepareGuiToggleAnimationState() -- Line: 446
    if self.uiGroupHelper:isTopBarVisible() then
        self.uiGroupHelper:prepareGuiToggleAnimationState(self.uiElements)
    end
end

function u164:onShowTopBarChanged()
    -- Line: 452
    -- upvalues: isInExperienceUIVREnabled (val), VRService (val), VRHub (ref), SpatialUIType (val)
    local panelObject_2

    if isInExperienceUIVREnabled or not VRService.VREnabled then
        return
    end

    if VRHub and VRHub.ShowTopBar then
        local panelObject

        for k, v in pairs(self.uiGroups) do
            if v.draggable and v.dragBar then
                v.dragBar:show()
            end
        end

        for k2, i in pairs(self.uiElements) do
            if i.uiType == SpatialUIType.SpatialUI
                or i.uiType == SpatialUIType.SpatialUIRoact then
                panelObject = i.panelObject
                panelObject.Enabled = true
                panelObject.Adornee.Parent = workspace
            elseif i.uiType == SpatialUIType.SpatialUIPartOnly then
                i.panelObject.Parent = workspace
            end
        end

        return
    end

    for k3, j in pairs(self.uiGroups) do
        if j.draggable and j.dragBar then
            j.dragBar:hide()
        end
    end

    for k4, k5 in pairs(self.uiElements) do
        if k5.uiType == SpatialUIType.SpatialUI
            or k5.uiType == SpatialUIType.SpatialUIRoact then
            panelObject_2 = k5.panelObject
            panelObject_2.Enabled = false
            panelObject_2.Adornee.Parent = nil
        elseif k5.uiType == SpatialUIType.SpatialUIPartOnly then
            k5.panelObject.Parent = nil
        end
    end
end

function u164:updateUIGroupsForCurCamera(a2, a3)
    -- Line: 496
    -- upvalues: VRService (val), SpatialUIType (val), isInExperienceUIVREnabled (val), InExperienceUIVRIXP (val)
    -- types: a3: userdata?
    local CFrame_2, cameraFixedPanelProp, panelObject, panelPositionProps, uiElements, uiGroupHelper, v1

    if not VRService.VREnabled then
        return
    end

    local v2, v3, v4 = self, a2, a3

    for k, v in pairs(self.uiGroups) do
        if v3 == nil and v.draggable then
            v.dragBar:setCFrame((v4 or workspace.CurrentCamera.CFrame) * (v.positionProps.uiGroupCameraOffSet:ToWorldSpace(v.dragBarOffset)))
        end
    end

    for k2, i in pairs(v2.uiElements) do
        if v3 ~= nil and v3 ~= k2 then
            continue
        end

        v1 = false

        if i ~= nil then
            v1 = false

            if i.panelObject ~= nil then
                v1 = i.uiType ~= SpatialUIType.ScreenUI
            end
        end

        if v1 and i.panelPositionProps and i.panelPositionProps.cameraFixedPanelProp then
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

            CFrame_2 = v4 or workspace.CurrentCamera.CFrame

            if isInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then
                uiGroupHelper = v2.uiGroupHelper
                uiElements = v2.uiElements
                CFrame_2 = uiGroupHelper:getGroupCameraCFrameIfPossible(k2, uiElements)
            end

            panelObject.CFrame = CFrame_2
                * v2.uiGroups[panelPositionProps.uiGroup].positionProps.uiGroupCameraOffSet:ToWorldSpace(cameraFixedPanelProp.uiGroupElementOffset)
        end
    end
end

function u164:onMouseTargetChanged(a2) -- Line: 544; types: a2: userdata?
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

function u164.resetDragAndDrop(a1) -- Line: 556
    for k, v in pairs(a1.uiGroups) do
        if v.draggable and v.dragBar then
            v.dragBar:hide()
        end
    end

    a1:setUpUiGroups(true)
    a1:rescaleUIForCurrentHeadScale()
    a1:updateUIGroupsForCurCamera()
end

function u164.getAdditionalCameraScaleIfNeeded(a1) -- Line: 569; upvalues: VRService (val)
    if VRService.VREnabled then
        return workspace.CurrentCamera.HeadScale
    end

    return 1
end

function u164:rescaleUIForCurrentHeadScale(a2, a3)
    -- Line: 573
    -- upvalues: isInExperienceUIVREnabled (val), u105 (val), Utils (val), SpatialUIType (val)
    local panelObject, panelPositionProps, v1
    local HeadScale = if not isInExperienceUIVREnabled then
        workspace.CurrentCamera.HeadScale
    else
        self:getAdditionalCameraScaleIfNeeded()
    local v2, v3, v4 = self, a3, a2

    for k, v in pairs(self.uiGroups) do
        if v4 == nil then
            v1 = HeadScale / (if not u105 then v.headScale else v.headScale or HeadScale)
            v.positionProps.uiGroupHeadRotation = Utils.rescaleCFramePosition(v.positionProps.uiGroupHeadRotation, v1)
            v.positionProps.uiGroupCameraOffSet = Utils.rescaleCFramePosition(v.positionProps.uiGroupCameraOffSet, v1)
            v.positionProps.defaultGroupHeadRotation = Utils.rescaleCFramePosition(v.positionProps.defaultGroupHeadRotation, v1)

            if v.draggable then
                v.dragBarOffset = Utils.rescaleCFramePosition(v.dragBarOffset, v1)
                v.dragBar:rescale(v1)
            end

            v.headScale = HeadScale

            if isInExperienceUIVREnabled then
                v.lastCameraCFrame = workspace.CurrentCamera.CFrame
            end
        end
    end

    for k2, i in pairs(v2.uiElements) do
        if v3 == nil or v3 == k2 then
            v1 = HeadScale / (if not u105 then i.headScale else i.headScale or HeadScale)

            if i.uiType ~= SpatialUIType.SpatialUIRoact then
                panelObject = if i.uiType == SpatialUIType.SpatialUI then
                    i.panelObject.Adornee
                else
                    if i.uiType ~= SpatialUIType.SpatialUIRoact then
                        if i.uiType ~= SpatialUIType.SpatialUIPartOnly then
                            nil
                        else
                            i.panelObject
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
end

function u164.new()
    -- Line: 637
    -- upvalues: isInExperienceUIVREnabled (val), u60 (ref), u64 (ref), u164 (val), RunService (val), VRHub (ref)
    -- upvalues: InExperienceUIVRIXP (val), Players (val)
    local u0 = {uiElements = {}, uiGroups = {}, uiGroupHelper = {}, stableCameraCache = {}}

    if isInExperienceUIVREnabled then
        u0.uiGroupHelper = u60.new(false)
        u0.stableCameraCache = u64.new()
    end

    setmetatable(u0, u164)
    u0:setUpUiGroups()
    u0:rescaleUIForCurrentHeadScale()
    u0:updateUIGroupsForCurCamera()

    RunService:BindToRenderStep(
        "UIManagerRenderStep",
        Enum.RenderPriority.Last.Value,
        function() -- Line: 657; upvalues: u0 (val)
            u0:step()
        end
    )

    if not isInExperienceUIVREnabled and VRHub then
        VRHub.ShowTopBarChanged.Event:connect(function() -- Line: 663; upvalues: u0 (val)
            u0:onShowTopBarChanged()
        end)
    end

    local CurrentCamera = workspace.CurrentCamera
    ;(CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(function()
        -- Line: 670
        -- upvalues: isInExperienceUIVREnabled (upval), InExperienceUIVRIXP (upval), u0 (val)
        if isInExperienceUIVREnabled and InExperienceUIVRIXP:isSpatialUICameraTypeFixEnabled() then
            if not u0.stableCameraCache:updateAndCheckCameraMoved() then
                return
            end

            u0:updateUIGroupsForCurCamera(nil, (u0.stableCameraCache:getCurrentStableCameraCFrame()))

            return
        end

        u0:updateUIGroupsForCurCamera()
    end)

    ;(CurrentCamera:GetPropertyChangedSignal("HeadScale")):Connect(function() -- Line: 681; upvalues: u0 (val)
        u0:rescaleUIForCurrentHeadScale()
        u0:updateUIGroupsForCurHeadCFrame()
    end)

    local Mouse = Players.LocalPlayer:GetMouse()

    if Mouse then
        Mouse.Move:Connect(function() -- Line: 689; upvalues: Players (upval), u0 (val)
            local Mouse = Players.LocalPlayer:GetMouse()

            if Mouse.Target ~= u0.currentMouseTarget then
                u0:onMouseTargetChanged(Mouse.Target)

                u0.currentMouseTarget = Mouse.Target
            end
        end)
    end

    return u0
end

function u164:getBottomBarVisibility() -- Line: 702; upvalues: u99 (val)
    if u99 then
        return nil
    end

    return self.uiGroupHelper:getBottomBarVisibility()
end

function u164.isBottomBarInteractionOnAnimationSupported(a1) -- Line: 709; upvalues: u99 (val)
    if u99 then
        return false
    end

    return (a1.uiGroupHelper:getBottomBarVisibility():get())
end

function u164.getInstance() -- Line: 716; upvalues: u165 (ref), u164 (val)
    if u165 == nil then
        u165 = u164.new()
    end

    return u165
end

return u164