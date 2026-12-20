-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.UIGroupHelper
-- Decompile time: 26.77 ms

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local Parent = VrSpatialUi.Parent

require(Parent.AppCommonLib)

local Observable = require(Parent.Observable)
local Constants = require(VrSpatialUi.Constants)
local createUIGroupDragBar = require(VrSpatialUi.createUIGroupDragBar)

require(VrSpatialUi.DragBar)

local UIGroupState = require(VrSpatialUi.UIGroupState)
local PanelManagedAnimatable = require(VrSpatialUi.PanelManagedAnimatable)
local FFlagEnableSpatialUIBottomBarFixPlaceFilter = require(VrSpatialUi.Flags.FFlagEnableSpatialUIBottomBarFixPlaceFilter)
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local v1 = game:DefineFastInt("SpatialUIRepositionDeviationAngle", 10)
local u46 = game:DefineFastFlag("SpatialUIEnableCameraCacheFix", false)
local u49 = math.rad(v1)

function getUIGroupTypeForPanel(a1, a2) -- Line: 46; types: a1: table
    local v1

    if (if not a2 then nil else a1[a2]) == nil then
        return nil
    end

    local panelPositionProps = v1.panelPositionProps

    if panelPositionProps then
        return panelPositionProps.uiGroup
    end

    return nil
end

function getDragBarSafely(a1) -- Line: 62
    if a1 and a1.dragBar and a1.draggable then
        return a1.dragBar
    end

    return nil
end

function isTempPanel(a1) -- Line: 70; upvalues: Constants (val)
    return a1 == Constants.PanelType.ToolTipsContainer
end

function visitAllPanels(a1, a2) -- Line: 74; types: a1: table, a2: function
    for k, v in pairs(a1) do
        a2(k, v)
    end
end

function visitDraggablePanels(a1, a2, a3) -- Line: 83; types: a1: table, a3: function
    visitAllPanels(
        a1,
        function(a1, a2_2) -- Line: 91; upvalues: a2 (val), a3 (val)
            local panelPositionProps = a2_2.panelPositionProps

            if panelPositionProps
                and not isTempPanel(a1)
                and panelPositionProps.cameraFixedPanelProp
                and panelPositionProps.uiGroup == a2 then
                a3(a1, panelPositionProps.cameraFixedPanelProp)
            end
        end
    )
end

function connect(a1, a2) -- Line: 104
    return {value = a1, connection = a1:connect(a2)}
end

function disconnect(a1) -- Line: 112; types: a1: table
    if a1.connection then
        a1.connection:disconnect()

        a1.connection = nil
    end
end

function setPanelParent(a1, a2) -- Line: 119; upvalues: Constants (val); types: a2: userdata?
    local v1 = a2 ~= nil

    if a1.uiType ~= Constants.SpatialUIType.SpatialUI
        and a1.uiType ~= Constants.SpatialUIType.SpatialUIRoact then
        if a1.uiType == Constants.SpatialUIType.SpatialUIPartOnly then
            a1.panelObject.Parent = a2
        end

        return
    end

    local panelObject = a1.panelObject
    panelObject.Enabled = v1
    local Adornee = panelObject.Adornee
    Adornee.CanCollide = false
    Adornee.CanTouch = false
    Adornee.Anchored = true
    Adornee.Parent = a2
end

function setPanelEnabledWithoutReparent(a1, a2) -- Line: 143; upvalues: Constants (val); types: a2: boolean
    if a1.uiType == Constants.SpatialUIType.SpatialUI
        or a1.uiType == Constants.SpatialUIType.SpatialUIRoact then
        local panelObject = a1.panelObject
        panelObject.Enabled = a2
        local Adornee = panelObject.Adornee
        Adornee.CanCollide = false
        Adornee.CanTouch = false
        Adornee.Anchored = true
    end
end

function setPanelVisibleState(a1, a2, a3)
    -- Line: 158
    -- upvalues: FFlagEnableSpatialUIBottomBarFixPlaceFilter (val), Constants (val)
    -- types: a3: boolean
    if FFlagEnableSpatialUIBottomBarFixPlaceFilter and a2 == Constants.PanelType.BottomBar then
        setPanelEnabledWithoutReparent(a1, a3)
        return
    end

    setPanelParent(a1, if not a3 then nil else workspace)
end

local u60 = {}
u60.__index = u60

function u60.setTopBarVisible(a1, a2, a3) -- Line: 182
    a1.topBarVisibleValue = connect(a2, a3)
end

function u60:isTopBarVisible() -- Line: 186
    return self.topBarVisibleValue.value:get()
end

function u60.prepareGuiToggleAnimationState(a1, a2) -- Line: 190; upvalues: UIGroupState (val); types: a2: table
    a1:setUIGroupState(UIGroupState.GuiToggleAnimation)
end

function u60:setUIGroupState(a2) -- Line: 197
    self.uiGroupState = a2
end

function u60.animateBottomBarOnHeadMoveIfNeeded(a1, a2, a3, a4)
    -- Line: 201
    -- upvalues: UIGroupState (val), u49 (val)
    -- types: a2: table, a3: userdata, a4: userdata
    if a1.uiGroupState == UIGroupState.GuiToggleAnimation
        and a1.currentBottomBarAnimatable ~= nil then
        local X_2 = a3.X
        local Y_2 = a3.Y
        local X = a4.X
        local Y = a4.Y
        local v1 = math.abs(X_2 - X)
        local v2 = math.abs(Y_2 - Y)
        local v3 = true

        if not (u49 < v1) then
            v3 = u49 < v2
        end

        if v3 then
            a1.currentBottomBarAnimatable:animateHideIfNeeded(false)
            return
        end

        a1.currentBottomBarAnimatable:animateShowIfNeeded()
    end
end

function u60:isGroupVisibleForPanel(a2, a3) -- Line: 222; types: a3: table
    local v1 = getUIGroupTypeForPanel(a3, a2)
    local v2 = if not v1 then nil else self.uiGroupVisibilityMap[v1]

    if v2 then
        return v2.value:get()
    end

    return true
end

function u60:applyGroupPanelsEnabled(a2, a3, a4) -- Line: 237; types: a3: table, a4: boolean?
    local v1 = self.uiGroupVisibilityMap[a2]
    local v2 = if not v1 then true else v1.value:get()
    local u16 = self:isTopBarVisible() and v2

    if a4 and u16 then
        return
    end

    visitAllPanels(
        a3,
        function(a1, a2_2) -- Line: 249; upvalues: a3 (val), a2 (val), u16 (val)
            if not isTempPanel(a1) and (getUIGroupTypeForPanel(a3, a1)) == a2 then
                setPanelVisibleState(a2_2, a1, u16)
            end
        end
    )
end

function u60.updateAllElements(a1, a2, a3)
    -- Line: 256
    -- upvalues: UIGroupState (val), Constants (val), FFlagEnableSpatialUIBottomBarFixPlaceFilter (val)
    -- upvalues: PanelManagedAnimatable (val)
    -- types: a2: table, a3: table
    local u5 = a1:isTopBarVisible()

    if u5 then
        a1:setUIGroupState(UIGroupState.Default)

        if a1.currentBottomBarAnimatable then
            a1.currentBottomBarAnimatable:reset()

            a1.currentBottomBarAnimatable = nil
        end
    end

    a1:updateAllDragBar(a2, a3)

    visitAllPanels(
        a2,
        function(a1_2, a2_2)
            -- Line: 270
            -- upvalues: Constants (upval), u5 (val), a1 (val), a2 (val)
            -- upvalues: FFlagEnableSpatialUIBottomBarFixPlaceFilter (upval), UIGroupState (upval)
            -- upvalues: PanelManagedAnimatable (upval)
            local v1 = a1_2 == Constants.PanelType.BottomBar

            if u5 then
                if not a1:isGroupVisibleForPanel(a1_2, a2) then
                    setPanelVisibleState(a2_2, a1_2, false)
                    return
                end

                if FFlagEnableSpatialUIBottomBarFixPlaceFilter and v1 then
                    setPanelEnabledWithoutReparent(a2_2, true)
                    return
                end

                setPanelParent(a2_2, workspace)

                return
            end

            if not v1 then
                if FFlagEnableSpatialUIBottomBarFixPlaceFilter and v1 then
                    setPanelEnabledWithoutReparent(a2_2, false)
                    return
                end

                setPanelParent(a2_2, nil)

                return
            end

            if a1.uiGroupState ~= UIGroupState.GuiToggleAnimation
                and not a2_2.keepVisibleWhenTopBarHidden then
                if FFlagEnableSpatialUIBottomBarFixPlaceFilter and v1 then
                    setPanelEnabledWithoutReparent(a2_2, false)
                    return
                end

                setPanelParent(a2_2, nil)

                return
            end

            if not a1.currentBottomBarAnimatable then
                local keepVisibleWhenTopBarHidden = a2_2.keepVisibleWhenTopBarHidden
                    and a1.uiGroupState ~= UIGroupState.GuiToggleAnimation
                a1.currentBottomBarAnimatable = PanelManagedAnimatable.create(a2_2.panelObject, a1.bottomBarVisibility, keepVisibleWhenTopBarHidden)

                if a1.currentBottomBarAnimatable then
                    a1.currentBottomBarAnimatable:hideAndBlockAnimationUntilLookBackAgain()
                end
            end

            if not a2_2.keepVisibleWhenTopBarHidden then
                return
            end

            if FFlagEnableSpatialUIBottomBarFixPlaceFilter then
                setPanelEnabledWithoutReparent(a2_2, true)
                return
            end

            setPanelParent(a2_2, workspace)
        end
    )
end

function u60.connectPanelVisibility(a1, a2, a3, a4, a5) -- Line: 314; types: a4: table, a5: table
    if isTempPanel(a2) then
        return
    end

    a1:disconnectPanelVisibility(a2, a4, a5)

    local u17 = getUIGroupTypeForPanel(a4, a2)

    if not u17 then
        return
    end

    a1.uiGroupVisibilityMap[u17] = (connect(
        a3,
        function() -- Line: 329; upvalues: a1 (val), a2 (val), a4 (val), a5 (val), u17 (val)
            a1:updateDragBar(a2, a4, a5)
            a1:applyGroupPanelsEnabled(u17, a4)
        end
    ))
    a1:updateDragBar(a2, a4, a5)
    a1:applyGroupPanelsEnabled(u17, a4, true)
end

function u60:disconnectPanelVisibility(a2, a3, a4) -- Line: 337; types: a3: table, a4: table
    if isTempPanel(a2) then
        return
    end

    local v1 = getUIGroupTypeForPanel(a3, a2)
    local v2 = if not v1 then nil else self.uiGroupVisibilityMap[v1]

    if v2 then
        disconnect(v2)

        self.uiGroupVisibilityMap[v1] = nil
        self:updateDragBar(a2, a3, a4)
    end
end

function u60:updateDragBar(a2, a3, a4) -- Line: 357; types: a3: table, a4: table
    local v1 = getUIGroupTypeForPanel(a3, a2)
    local v2 = if not v1 then nil else a4[v1]

    if v2 and v2.dragBar and v2.draggable and not isTempPanel(a2) then
        local v3 = self:isTopBarVisible()
        local v4 = self.uiGroupVisibilityMap[v1]
        v3 = if not v4 then false else v3 and v4.value:get()

        if v3 then
            v2.dragBar:show()
            return
        end

        v2.dragBar:hide()
    end
end

function u60:updateAllDragBar(a2, a3) -- Line: 382; types: a2: table, a3: table
    for k, v in pairs(a2) do
        self:updateDragBar(k, a2, a3)
    end
end

function u60.createUIGroup(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 392
    -- upvalues: Constants (val), createUIGroupDragBar (val), InExperienceUIVRIXP (val)
    -- types: a4: userdata, a6: table, a7: boolean?
    local u9 = Constants.UIGROUP_INITITIAL_ROTATION_MAP[a3]
    local u11 = a1.uiGroups[a3]
    local v1 = getDragBarSafely(u11)

    if a7 and u9 and v1 and v1:isEverDragged() then
        visitDraggablePanels(
            a6,
            a3,
            function(a1, a2) -- Line: 408; upvalues: u11 (val), u9 (val)
                u11.dragBarOffset = u11.dragBarOffset * u9
                a2.uiGroupElementOffset = a2.uiGroupElementOffset * u9
            end
        )
    end

    local u23 = nil
    local u24 = nil
    u24 = createUIGroupDragBar({
        name = a3,
        dragFunction = function(a1, a2_2, a3_2, a4, a5) -- Line: 417; upvalues: a2 (val), a3 (val)
            a2:dragUiGroupStep(a3)
        end,
        dragStartFunction = function(a1, a2_2, a3_2, a4, a5, a6_2, a7)
            -- Line: 420
            -- upvalues: u9 (val), u23 (ref), u24 (ref), a6 (val), a3 (val), a2 (val)
            if u9 and u23 and u24 and not u24:isEverDragged() then
                u24:setCFrame((u24:getCFrame()) * (u9:Inverse()))

                u23.dragBarOffset = u23.dragBarOffset * u9:Inverse()
                visitDraggablePanels(
                    a6,
                    a3,
                    function(a1, a2) -- Line: 429; upvalues: u9 (upval)
                        a2.uiGroupElementOffset = a2.uiGroupElementOffset * u9:Inverse()
                    end
                )
            end

            a2:dragUiGroupStart(a3)
        end,
        dragEndFunction = function(a1) -- Line: 437; upvalues: a2 (val), a3 (val)
            a2:dragUiGroupEnd(a3)
        end,
        dragBarPartSize = Constants.DRAG_BAR_SIZE,
    })

    u24:hide()

    u23 = {
        headScale = 1,
        positionProps = a5,
        uiContainerSize = a4,
        draggable = InExperienceUIVRIXP:isDraggingAllowed(),
        dragBar = u24,
        dragBarOffset = Constants.UIGROUP_DRAGBAR_OFFSET_MAP[a3],
    }
    a1.uiGroups[a3] = u23

    return u23
end

function u60.checkAndGetUIGroupTypeForTempPanel(a1, a2, a3) -- Line: 455; types: a3: table
    if isTempPanel(a2) then
        return (getUIGroupTypeForPanel(a3, a2))
    end

    return nil
end

function u60.getGroupCameraCFrameIfPossible(a1, a2, a3) -- Line: 466; upvalues: u46 (val); types: a3: table
    local CFrame = workspace.CurrentCamera.CFrame

    if u46 and isTempPanel(a2) then
        local v1 = getUIGroupTypeForPanel(a3, a2)

        if v1 ~= nil and a1.uiGroups[v1].lastCameraCFrame then
            CFrame = a1.uiGroups[v1].lastCameraCFrame
        end
    end

    return CFrame
end

function u60.getBottomBarVisibility(a1) -- Line: 482
    return a1.bottomBarVisibility
end

function u60.new(a1) -- Line: 486; upvalues: Observable (val), UIGroupState (val), u60 (val); types: a1: boolean
    local v1 = {
        uiGroupVisibilityMap = {},
        topBarVisibleValue = {value = Observable.ObservableValue.new(a1)},
        uiGroups = {},
        uiGroupState = UIGroupState.Default,
        bottomBarVisibility = Observable.ObservableValue.new(true),
    }
    setmetatable(v1, u60)

    return v1
end

return u60