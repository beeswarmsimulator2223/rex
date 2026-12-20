-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.AvatarViewport
-- Decompile time: 12.01 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Colors = require(Parent.Colors)
local CharacterModelPool = require(Parent.CharacterModelPool)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local FFlagEnableNewAvatarViewportProps = require(Parent.Flags.FFlagEnableNewAvatarViewportProps)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local FFlagEnableInExperienceUIPCVRFix = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableInExperienceUIPCVRFix
local FFlagEnableInspectAndBuyV2RootFlag = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local u77 = Roact.PureComponent:extend("AvatarViewport")

function u77.init(a1) -- Line: 30; upvalues: Roact (val)
    a1.viewportFrameRef = Roact.createRef()
    a1.worldModelRef = Roact.createRef()
    a1.connections = {}
    a1.xRotation = 0
    a1.yRotation = 0
    a1.rotationDeltaX = 0
    a1.rotationDeltaY = 0
    a1.mouseOrTouchDown = false
    a1.delta = 0
    a1.keys = {}
    a1.lastPosition = Vector3.new(0, 0, 0)
    a1.viewportCamera = Instance.new("Camera")
    a1.viewportCamera.CameraType = Enum.CameraType.Scriptable
    a1.model = a1.props.model
    a1.lastInputTime = 2
    a1.initialHrpPosition = not (a1.props.model == nil)
        and a1.props.model.HumanoidRootPart.Position
        or nil
end

function u77.didMount(a1) -- Line: 49; upvalues: CharacterModelPool (val)
    if a1.props.humanoidDescription and a1.model then
        a1.viewportCamera.Parent = a1.viewportFrameRef.current
        a1.viewportFrameRef.current.CurrentCamera = a1.viewportCamera

        a1:setRotation()

        a1.characterModelPool = CharacterModelPool.new(a1.worldModelRef, a1.initialHrpPosition, a1.model.Humanoid.RigType)
    end

    a1.isMounted = true
    a1:handleSpin()
    a1:setUpGamepad()
end

function u77.didUpdate(a1, a2, a3) -- Line: 64; upvalues: FFlagEnableNewAvatarViewportProps (val)
    if a1.props.visible
        and a1.props.humanoidDescription ~= a2.humanoidDescription
        and a1.model then
        if FFlagEnableNewAvatarViewportProps and a1.props.resetCameraAndAutoRotationOnModelChange then
            a1.xRotation = 0
            a1.yRotation = 0

            if not a1.props.disableAutoRotation then
                a1.lastInputTime = tick()
            end
        end

        coroutine.wrap(function() -- Line: 75; upvalues: a1 (val)
            a1.characterModelPool:maybeUpdateCharacter(a1.props.humanoidDescription)
        end)()
    end

    a1.gamepadRotating = false
    a1.viewportCamera.Parent = a1.viewportFrameRef.current
    a1.viewportFrameRef.current.CurrentCamera = a1.viewportCamera

    if a1.props.gamepadEnabled ~= a2.gamepadEnabled then
        if a1.props.gamepadEnabled then
            a1:setUpGamepad()
            return
        end

        a1:unbindActions()
    end
end

function u77:setRotation() -- Line: 94; upvalues: FFlagEnableNewAvatarViewportProps (val)
    local model = self.model

    if model then
        local defaultCameraOffset
        local HumanoidRootPart = model.HumanoidRootPart
        local initialHrpPosition = self.initialHrpPosition or HumanoidRootPart.Position

        if not FFlagEnableNewAvatarViewportProps or not self.props.offsetOptions then
            local v1 = self.props.views[self.props.view]
            defaultCameraOffset = v1.DefaultCameraOffset

            if self.model:FindFirstChildOfClass("Tool") then
                defaultCameraOffset = v1.ToolOffset
            end
        else
            defaultCameraOffset = self.props.offsetOptions.defaultCameraOffset

            if self.model:FindFirstChildOfClass("Tool") then
                defaultCameraOffset = self.props.offsetOptions.toolOffset
            end
        end

        local p = ((CFrame.new(initialHrpPosition)) * CFrame.Angles(0, -self.yRotation, 0) * (CFrame.Angles(self.xRotation, 0, 0)) * defaultCameraOffset).p
        self.viewportCamera.CFrame = CFrame.new(p, initialHrpPosition)

        if FFlagEnableNewAvatarViewportProps and self.props.cameraFieldOfView then
            self.viewportCamera.FieldOfView = self.props.cameraFieldOfView
        end
    end
end

function u77.render(a1)
    -- Line: 135
    -- upvalues: Roact (val), Colors (val), FFlagEnableNewAvatarViewportProps (val), UserInputService (val)
    local size = a1.props.size
    local position = a1.props.position
    local visible = a1.props.visible
    local backgroundTransparency = a1.props.backgroundTransparency
    local setScrollingEnabled = a1.props.setScrollingEnabled
    local createElement = Roact.createElement
    local v1 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = position,
        Size = size,
        BackgroundTransparency = backgroundTransparency,
        BackgroundColor3 = Colors.Graphite,
        BorderSizePixel = 0,
        Active = true,
        Visible = visible,
    }
    v1[Roact.Ref] = a1.viewportFrameRef

    v1[Roact.Event.InputBegan] = function(a1_2, a2)
        -- Line: 152
        -- upvalues: a1 (val), FFlagEnableNewAvatarViewportProps (upval), setScrollingEnabled (val)
        -- upvalues: UserInputService (upval)
        if a2.UserInputState == Enum.UserInputState.Begin then
            a1.mouseOrTouchDown = true
            a1.lastPosition = a2.Position

            if not FFlagEnableNewAvatarViewportProps or setScrollingEnabled then
                setScrollingEnabled(false)
            end

            local v1 = UserInputService.InputChanged:connect(function(a1_2, a2) -- Line: 166; upvalues: a1 (upval)
                local v1

                if a1_2.UserInputType ~= Enum.UserInputType.MouseMovement then
                    if a1_2.UserInputType == Enum.UserInputType.Touch then
                        v1 = a1_2.Position - a1.lastPosition
                        a1.lastPosition = a1_2.Position
                        a1.yRotation = a1.yRotation + v1.x * 0.0065
                        a1.xRotation = a1.xRotation + v1.y * 0.0065
                        a1.lastInputTime = tick()
                    end
                elseif a1.mouseOrTouchDown or a1_2.UserInputType == Enum.UserInputType.Touch then
                    v1 = a1_2.Position - a1.lastPosition
                    a1.lastPosition = a1_2.Position
                    a1.yRotation = a1.yRotation + v1.x * 0.0065
                    a1.xRotation = a1.xRotation + v1.y * 0.0065
                    a1.lastInputTime = tick()
                end
            end)
            local v2 = UserInputService.InputEnded:connect(function(a1_2, a2)
                -- Line: 179
                -- upvalues: a1 (upval), FFlagEnableNewAvatarViewportProps (upval), setScrollingEnabled (upval)
                if a1_2.UserInputType ~= Enum.UserInputType.MouseButton1
                    and a1_2.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                if a1.mouseOrTouchDown then
                    a1.mouseOrTouchDown = false
                    a1.lastInputTime = tick()

                    a1:removeConnections()
                end

                if not FFlagEnableNewAvatarViewportProps then
                    setScrollingEnabled(true)
                    return
                end

                if not setScrollingEnabled then
                    return
                end

                setScrollingEnabled(true)
            end)

            table.insert(a1.connections, v1)
            table.insert(a1.connections, v2)
        end
    end

    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {}
    v3[Roact.Ref] = a1.worldModelRef
    v2.WorldModel = createElement_2("WorldModel", v3)

    return createElement("ViewportFrame", v1, v2)
end

function u77.handleSpin(a1) -- Line: 214; upvalues: FFlagEnableNewAvatarViewportProps (val), RunService (val)
    local u1 = false
    spawn(function()
        -- Line: 216
        -- upvalues: a1 (val), FFlagEnableNewAvatarViewportProps (upval), u1 (ref), RunService (upval)
        local returnToDefaultPosition, v1, v2

        while a1.isMounted do
            if not (2 < tick() - a1.lastInputTime)
                or a1.mouseOrTouchDown
                or a1.gamepadRotating then
                u1 = false
            elseif not FFlagEnableNewAvatarViewportProps or not a1.props.disableAutoRotation then
                u1 = true
            end

            function returnToDefaultPosition(a1, a2) -- Line: 231
                local v1 = a1 % 6.283185307179586

                if v1 > 3.141592653589793 then
                    v1 = v1 + a2

                    if v1 > 6.283185307179586 then
                        return 0
                    end

                    return v1
                end

                v1 = v1 - a2

                if v1 < 0 then
                    return 0
                end

                return v1
            end

            if u1 then
                v2 = a1.xRotation % 6.283185307179586

                if not (v2 > 3.141592653589793) then
                    v2 = v2 - 0.03490658503988659
                    v1 = if not (v2 < 0) then v2 else 0
                else
                    v2 = v2 + 0.03490658503988659
                    v1 = if not (v2 > 6.283185307179586) then v2 else 0
                end

                a1.xRotation = v1
                a1.yRotation = a1.yRotation + 0.012217304763960306
            elseif a1.gamepadRotating then
                a1.yRotation = a1.yRotation + a1.delta * a1.rotationDeltaY
                a1.xRotation = a1.xRotation + a1.delta * a1.rotationDeltaX
            end

            a1:setRotation()

            a1.delta = RunService.RenderStepped:wait()
        end
    end)
end

function u77.setUpGamepad(a1)
    -- Line: 261
    -- upvalues: isInExperienceUIVREnabled (val), FFlagEnableInExperienceUIPCVRFix (val), isSpatial (val)
    -- upvalues: FFlagEnableInspectAndBuyV2RootFlag (val), UserInputService (val), ContextActionService (val)
    if isInExperienceUIVREnabled
        and FFlagEnableInExperienceUIPCVRFix
        and isSpatial()
        and FFlagEnableInspectAndBuyV2RootFlag then
        return
    end

    if UserInputService.GamepadEnabled then
        local u11 = Vector2.new(0, 0)
        ContextActionService:UnbindCoreAction("RotateModel")

        local Thumbstick2 = Enum.KeyCode.Thumbstick2
        local ButtonA = Enum.KeyCode.ButtonA

        ContextActionService:BindCoreAction(
            "RotateModel",
            function(a1_2, a2, a3) -- Line: 277; upvalues: u11 (ref), a1 (val)
                if a2 == Enum.UserInputState.Change then
                    u11 = a3.Position or u11
                    u11 = Vector2.new(u11.X, u11.Y)

                    if 0.2 < (math.abs(u11.X)) then
                        a1.lastInputTime = tick()
                        a1.gamepadRotating = true
                        a1.rotationDeltaY = 3 * u11.X
                        a1.rotationDeltaX = 3 * u11.Y
                    elseif not (0.2 < (math.abs(u11.Y))) then
                        a1.gamepadRotating = false
                    else
                        a1.lastInputTime = tick()
                        a1.gamepadRotating = true
                        a1.rotationDeltaY = 3 * u11.X
                        a1.rotationDeltaX = 3 * u11.Y
                    end
                end

                return Enum.ContextActionResult.Sink
            end,
            false,
            Thumbstick2,
            ButtonA
        )
    end
end

function u77.unbindActions(a1) -- Line: 296; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("RotateModel")
end

function u77:removeConnections() -- Line: 300
    for k, v in pairs(self.connections) do
        v:disconnect()
    end
end

function u77.willUnmount(a1) -- Line: 306
    a1.isMounted = false

    if a1.characterModelPool then
        a1.characterModelPool:onDestroy()
    end

    a1:unbindActions()
    a1:removeConnections()
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 325
    return {
        view = a1.view,
        tryingOnInfo = a1.tryingOnInfo,
        gamepadEnabled = a1.gamepadEnabled,
    }
end)(function(a1) -- Line: 316; upvalues: Roact (val), InspectAndBuyContext (val), Cryo (val), u77 (val)
    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1_2) -- Line: 318; upvalues: Cryo (upval), a1 (val), Roact (upval), u77 (upval)
                return Roact.createElement(
                    u77,
                    (Cryo.Dictionary.join(
                        a1,
                        {views = a1_2}
                    ))
                )
            end,
        }
    )
end)