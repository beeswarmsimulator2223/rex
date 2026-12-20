-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.ToastVRWrapper
-- Decompile time: 6.35 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local VRConstants = (require(Parent.VrCompatibility)).VRConstants
local Panel3D = UIBlox.Core.VR.Panel3D
local Constants = UIBlox.Core.VR.Constants
local u30 = game:DefineFastFlag("RepositionInExperienceVRToasts", false)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), GuiService (val), VRConstants (val), u30 (val), Constants (val), Panel3D (val)
    local isConfirmModalOpen = a1.isConfirmModalOpen
    local isToastOpen = a1.isToastOpen
    local isCoreScript = a1.isCoreScript
    local ToastComponent = a1.ToastComponent
    local ConfirmationModalComponent = a1.ConfirmationModalComponent
    local v1 = React.useRef(nil)
    local CoreGuiFolder = GuiService.CoreGuiFolder

    if CoreGuiFolder then
        CoreGuiFolder = GuiService.CoreGuiFolder:FindFirstChild(VRConstants.PositionLockedPanelName)
    end

    if not CoreGuiFolder then
        CoreGuiFolder = v1.current
    else
        v1.current = CoreGuiFolder
    end

    local Y = if not CoreGuiFolder then 2.45 else CoreGuiFolder.Size.Y
    local v2 = {
        panelName = "ToastNotifications",
        partSize = VRConstants.ToastSize,
        offset = CFrame.lookAt(VRConstants.ToastPosition, VRConstants.DefaultCameraPosition),
        virtualScreenSize = VRConstants.ToastResolution,
        curvature = VRConstants.ToastCurvature,
        hidden = not isToastOpen,
    }

    if isCoreScript then
        local v3 = {CoreGuiFolder, Y}
        local v4 = React.useCallback(
            function(a1) -- Line: 62; upvalues: CoreGuiFolder (ref), u30 (upval), Y (val)
                if not CoreGuiFolder then
                    return a1.panelCFrame
                end

                if u30 then
                    return CoreGuiFolder.CFrame * CFrame.new(0, Y * -0.53, Y * -0.15)
                        * CFrame.Angles(0.25, 0, 0)
                end

                return CoreGuiFolder.CFrame * CFrame.new(0, Y * -0.45, Y * -0.15)
                    * CFrame.Angles(0.2, 0, 0)
            end,
            v3
        )
        v2 = {
            panelName = "ToastNotifications",
            lerp = false,
            tilt = 0,
            faceCamera = true,
            curvature = 0,
            alwaysOnTop = true,
            partSize = if not u30 then
                Vector3.new(1.2000000476837158, 0.6000000238418579, 0)
            else
                Vector3.new(1, 0.5, 0),
            virtualScreenSize = Vector2.new(300, 150),
            anchoring = Constants.AnchoringTypes.Head,
            parent = GuiService.CoreGuiFolder,
            hidden = not isToastOpen,
            tiltCallback = v4,
        }
    end

    return (React.createElement(
        React.Fragment,
        nil,
        {
            React.createElement(
                Panel3D,
                v2,
                {Toast = ToastComponent}
            ),
            (React.createElement(
                Panel3D,
                {
                    panelName = "ConfirmationModal",
                    partSize = Vector3.new(3, 3, 0),
                    lerp = false,
                    tilt = 0,
                    faceCamera = true,
                    curvature = 0,
                    alwaysOnTop = true,
                    virtualScreenSize = Vector2.new(600, 600),
                    anchoring = Constants.AnchoringTypes.Head,
                    parent = GuiService.CoreGuiFolder,
                    hidden = not isConfirmModalOpen,
                    tiltCallback = React.useCallback(
                        function(a1) -- Line: 93; upvalues: CoreGuiFolder (ref)
                            if CoreGuiFolder then
                                return CoreGuiFolder.CFrame * CFrame.new(0, 0, -0.1)
                            end

                            return a1.panelCFrame
                        end,
                        {CoreGuiFolder}
                    ),
                },
                {DeeplinkConfirmationModal = ConfirmationModalComponent}
            )),
        }
    ))
end