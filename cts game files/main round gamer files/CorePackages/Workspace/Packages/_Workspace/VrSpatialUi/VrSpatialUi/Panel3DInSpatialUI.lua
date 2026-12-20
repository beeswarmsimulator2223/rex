-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.Panel3DInSpatialUI
-- Decompile time: 10.41 ms

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local GuiService = game:GetService("GuiService")
local Parent = VrSpatialUi.Parent
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local __subscribeToBinding = React.__subscribeToBinding
local Constants = UIBlox.Core.VR.Constants
local Panel3D = UIBlox.Core.VR.Panel3D
local UIManager = require(VrSpatialUi.UIManager)

require(VrSpatialUi.Constants)

local registerRoactPanel = require(VrSpatialUi.registerRoactPanel)
local useHeadScale = require(VrSpatialUi.Hooks.useHeadScale)
local InExperienceUIVRIXP = (require(Parent.SharedExperimentDefinition)).InExperienceUIVRIXP

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: UIManager (val), InExperienceUIVRIXP (val), React (val), useHeadScale (val), Panel3D (val)
    -- upvalues: Constants (val), GuiService (val), registerRoactPanel (val), __subscribeToBinding (val)
    -- types: a1: table
    local v1
    local v2 = (UIManager.getInstance()):getScaledPartSizeInPixel(a1.panelType)
    local v3 = (UIManager.getInstance()):getPanelSizeInPixel(a1.panelType)
    local v4 = useHeadScale(if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then nil else React.useRef(nil), v2)
    local u31 = nil
    local createElement = React.createElement
    local v5 = {
        lerp = true,
        tilt = 0,
        faceCamera = true,
        curvature = 0,
        panelName = a1.panelType,
        partRef = v1,
    }
    v5.partSize = if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then v2 * v4 else v2
    v5.virtualScreenSize = if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then v3 * v4 else v3
    v5.offset = CFrame.new(0, 0, 0)
    v5.anchoring = Constants.AnchoringTypes.PanelManaged
    v5.parent = GuiService.CoreGuiFolder

    function v5.connectPanelManagerFunction(a1_2)
        -- Line: 47
        -- upvalues: registerRoactPanel (upval), a1 (val), __subscribeToBinding (upval), u31 (ref), UIManager (upval)
        if not a1_2 then
            if u31 then
                u31()

                u31 = nil
            end

            ;(UIManager.getInstance()):removeRoactPanel(a1.panelType)

            return
        end

        registerRoactPanel(a1_2, a1.panelType, a1.visibilityObservable, a1.keepVisibleWhenTopBarHidden)

        if a1.keepVisibleWhenTopBarHidden and a1.controlsVisible and a1_2.current then
            local current = a1_2.current
            local Adornee = current.Adornee
            local Active = current.Active
            local CanQuery = Adornee.CanQuery
            local u24 = __subscribeToBinding(
                a1.controlsVisible,
                function(a1)
                    -- Line: 59
                    -- upvalues: current (val), Active (val), Adornee (val), CanQuery (val)
                    -- types: a1: boolean
                    current.Active = Active and a1
                    Adornee.CanQuery = CanQuery and a1
                end
            )
            local v1 = a1.controlsVisible:getValue()
            current.Active = Active and v1
            Adornee.CanQuery = CanQuery and v1

            function u31()
                -- Line: 66
                -- upvalues: u24 (val), current (val), Adornee (val), Active (val), CanQuery (val)
                u24()

                current.Active = Active
                Adornee.CanQuery = CanQuery
            end
        end
    end

    v5.zOffset = a1.zOffset or 1
    local v6 = {}
    local v7 = if not a1.requireCanvasGroup then
        a1.renderFunction(if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then v3 * v4 else v3)
    else
        React.createElement(
            "CanvasGroup",
            {
                BackgroundTransparency = 1,
                Name = "AnimatablePanelManagedContent",
                BorderSizePixel = 0,
                GroupTransparency = 0,
                Size = UDim2.new(1, 0, 1, 0),
            },
            {
                Content = a1.renderFunction(if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then v3 * v4 else v3),
            }
        )
    v6.ContentContainer = v7

    return (createElement(Panel3D, v5, v6))
end)