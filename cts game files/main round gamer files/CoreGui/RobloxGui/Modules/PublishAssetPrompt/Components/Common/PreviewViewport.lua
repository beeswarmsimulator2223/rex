-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.PreviewViewport
-- Decompile time: 25.94 ms

local AnimationClipProvider = game:GetService("AnimationClipProvider")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Skeleton = (require(CorePackages.Packages.Foundation)).Skeleton
local EmptyState = UIBlox.App.Indicator.EmptyState
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ShortcutBar = UIBlox.App.Navigation.ShortcutBar
local InputType = UIBlox.Core.Enums.InputType
local getInputGroup = require(CorePackages.Workspace.Packages.InputType).getInputGroup
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local InputTypeConstants = require(CorePackages.Workspace.Packages.InputType).InputTypeConstants
local GamepadUtils = require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local InteractionFrame = require(script.Parent.InteractionFrame)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MakeupPreviewUtils = require(script.Parent.Parent.Parent.MakeupPreviewUtils)
local Images = UIBlox.App.ImageSet.Images
local u120 = Images["icons/actions/previewShrink"]
local u121 = Images["icons/actions/reset"]
local v1 = Roact.PureComponent:extend("PreviewViewport")
v1.validateProps = t.strictInterface({
    asset = t.union(t.instanceOf("Model"), t.instanceIsA("AnimationClip")),
    closePreviewView = t.callback,
    isMakeupPreview = t.optional(t.boolean),
})

local function isGamepadInput(a1) -- Line: 72; upvalues: getInputGroup (val), InputTypeConstants (val)
    return getInputGroup(a1) == InputTypeConstants.Gamepad
end

function v1.init(a1)
    -- Line: 77
    -- upvalues: UserInputService (val), getInputGroup (val), InputTypeConstants (val), Roact (val)
    a1:setState({
        loadingState = "loading",
        cameraMoved = false,
        isGamepad = (getInputGroup((UserInputService:GetLastInputType()))) == InputTypeConstants.Gamepad,
    })

    a1.ref = Roact.createRef()
    a1.zoomFactor = 0.8
    a1.cameraDegreesAngle = Vector2.new(0, 0)
    a1.cameraPanInPixels = Vector2.new(0, 0)
    a1.cameraRef = Roact.createRef()
    a1.worldModelRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(CFrame.new())
    a1.cameraCFrameBinding = v1
    a1.updateCameraCFrameBinding = v2
    v1, v2 = Roact.createBinding(CFrame.new())
    a1.cameraFocusBinding = v1
    a1.updateCameraFocusBinding = v2

    function a1.panByPixels(a1_2) -- Line: 95; upvalues: a1 (val)
        a1.cameraPanInPixels = a1.cameraPanInPixels + a1_2
        a1:clampOffsets()
        a1:updateCameraPosition()

        if not a1.state.cameraMoved then
            a1:setState({cameraMoved = true})
        end
    end

    function a1.rotateByPixels(a1_2) -- Line: 104; upvalues: a1 (val)
        a1.cameraDegreesAngle = Vector2.new(a1.cameraDegreesAngle.X - a1_2.Y, a1.cameraDegreesAngle.Y - a1_2.X)
        a1:clampOffsets()
        a1:updateCameraPosition()

        if not a1.state.cameraMoved then
            a1:setState({cameraMoved = true})
        end
    end

    function a1.storeInput(a1_2, a2, a3) -- Line: 117; upvalues: a1 (val)
        a1.inputState = a2
        a1.inputObject = a3

        return Enum.ContextActionResult.Sink
    end

    function a1.rotateByRadians(a1_2) -- Line: 125; upvalues: a1 (val)
        if not a1.model:FindFirstChild("HumanoidRootPart") then
            return
        end

        local v1 = -a1_2 * 180 / 3.141592653589793
        a1.cameraDegreesAngle = Vector2.new(a1.cameraDegreesAngle.X % 360, (a1.cameraDegreesAngle.Y + v1) % 360)

        a1:updateCameraPosition()

        if not a1.state.cameraMoved then
            a1:setState({cameraMoved = true})
        end
    end

    function a1.setAngularVelocityByPixels(a1) -- Line: 144
    end

    function a1.zoomToPoint(a1_2, a2) -- Line: 147; upvalues: a1 (val); types: a1_2: number, a2: userdata?
        local v1 = 0.9 ^ a1_2
        local v2 = a1.zoomFactor * v1

        if v2 ~= math.clamp(v2, 0.3, 10) then
            return
        end

        a1.zoomFactor = v2

        if a2 then
            local v3 = (a2 - (a1.absolutePosition + a1.absoluteSize / 2))
                * Vector2.new(1, -1)
                * -1
            a1.cameraPanInPixels = v3 - (v3 - a1.cameraPanInPixels) * v1
        end

        a1:clampOffsets()
        a1:updateCameraPosition()

        if not a1.state.cameraMoved then
            a1:setState({cameraMoved = true})
        end
    end

    function a1.onRetryLoading() -- Line: 172; upvalues: a1 (val)
        a1:processAsset()
    end

    function a1.onResetButtonPressed() -- Line: 176; upvalues: a1 (val)
        a1:resetCameraPosition()
    end
end

function v1:setLoadingState(a2) -- Line: 181
    self:setState({loadingState = a2})
end

function v1:clampOffsets() -- Line: 187
    self.zoomFactor = math.clamp(self.zoomFactor, 0.3, 10)
    local v1 = -80

    if self.props.asset and self.props.asset:IsA("AnimationClip") then
        v1 = self:angleToMakeBasePlateParallel()
    end

    self.cameraDegreesAngle = Vector2.new(math.clamp(self.cameraDegreesAngle.X, v1, 80), self.cameraDegreesAngle.Y)
    local v2 = math.max(self.zoomFactor * self.modelExtentsSize.X / 2 / self:pointsToPixelsFactor(), self.absoluteSize.X / 2)
    local v3 = math.max(self.zoomFactor * self.modelExtentsSize.Y / 2 / self:pointsToPixelsFactor(), self.absoluteSize.Y / 2)
    self.cameraPanInPixels = Vector2.new(math.clamp(self.cameraPanInPixels.X, -v2, v2), (math.clamp(self.cameraPanInPixels.Y, -v3, v3)))
end

function v1:angleToMakeBasePlateParallel() -- Line: 213
    local v1 = self.cameraDistance / self.zoomFactor
    local v2 = (self:pointsToPixelsFactor()) / self.zoomFactor * self.cameraPanInPixels.Y

    return -math.deg((math.asin((math.clamp((self.modelExtentsSize.Y / 2 + v2) / v1, -0.99, 0.99)))))
end

function v1:processAsset() -- Line: 232; upvalues: Players (val), AnimationClipProvider (val)
    local asset = self.props.asset

    if not asset then
        return
    end

    if asset:IsA("AnimationClip") then
        self:setLoadingState("loading")

        task.spawn(function()
            -- Line: 241
            -- upvalues: Players (upval), self (val), asset (val), AnimationClipProvider (upval)
            local success, err = pcall(function() -- Line: 242; upvalues: Players (upval)
                return (Players:GetHumanoidDescriptionFromOutfitIdAsync(1342485078))
            end)
            local v1 = nil

            if success then
                v1 = Players:CreateHumanoidModelFromDescriptionAsync(err, Enum.HumanoidRigType.R15)
            end

            if self.isMounted and asset == self.props.asset then
                if not v1 then
                    self:setLoadingState("failedToLoad")
                    return
                end

                self.model = v1
                self:addModelToViewportIfNeeded()

                local v2 = AnimationClipProvider:RegisterActiveAnimationClip(asset)
                self.animation = Instance.new("Animation")
                self.animation.AnimationId = v2
                local Humanoid = self.model:FindFirstChildWhichIsA("Humanoid")

                if Humanoid then
                    Humanoid:LoadAnimation(self.animation):Play()
                end

                self:setLoadingState("successfullyLoaded")
            end
        end)

        return
    end

    if asset:IsA("Model") or asset:IsA("Accessory") then
        if not asset:IsA("Accessory") then
            self.model = asset:Clone()
        else
            local Model = Instance.new("Model")
            asset:Clone().Parent = Model
            self.model = Model
        end

        self.model.Parent = nil
        self:addModelToViewportIfNeeded()
        self:setLoadingState("successfullyLoaded")
    end
end

function v1:addModelToViewportIfNeeded() -- Line: 295
    if self.model ~= nil and self.model.Parent ~= nil then
        return
    end

    if self.worldModelRef:getValue() and self.model ~= nil then
        self.model.Parent = self.worldModelRef:getValue()
        self:resetCameraPosition()

        if self.props.asset and self.props.asset:IsA("AnimationClip") then
            self.baseplate = Instance.new("Part")
            self.baseplate.Size = Vector3.new(8, 0.5, 8)
            self.baseplate.Transparency = 0.6
            self.baseplate.Parent = self.worldModelRef:getValue()
            local v1 = self.modelCFrame.Position
                + Vector3.new(0, -self.modelExtentsSize.Y / 2, 0)
            self.baseplate.Position = v1 + Vector3.new(0, -0.25, 0)
        end
    end
end

local function getCameraDistance(a1, a2) -- Line: 317
    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v1 = math.max(X, Y)
    local v2 = 1 / math.tan((math.rad(a1)) / 2)

    return v1 / 2 * v2 + Z / 2
end

local function rotateVectorAround(a1, a2, a3) -- Line: 327
    return (CFrame.fromAxisAngle(a3, a2)):VectorToWorldSpace(a1)
end

function v1:resetCameraPosition() -- Line: 331; upvalues: MakeupPreviewUtils (val)
    if not self.model then
        return
    end

    local v1 = nil
    local v2 = nil

    if self.props.isMakeupPreview then
        local v3, v4 = MakeupPreviewUtils.getHeadPreviewCameraData(self.model)
        v1 = v3
        v2 = v4
    end

    self.modelCFrame = v1 or self.model:GetModelCFrame()
    self.initialLookVector = self.modelCFrame.lookVector
    local HumanoidRootPart = self.model:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        self.initialLookVector = HumanoidRootPart.CFrame.lookVector
    end

    self.modelExtentsSize = v2 or self.model:GetExtentsSize()
    local modelExtentsSize = self.modelExtentsSize
    self.cameraDistance = math.max(modelExtentsSize.X, modelExtentsSize.Y) / 2
        * 3.7320508075688776
        + modelExtentsSize.Z / 2

    if not self.props.asset or not self.props.asset:IsA("AnimationClip") then
        self.cameraDegreesAngle = Vector2.new(5, 20)
        self.zoomFactor = 0.8
    else
        self.cameraDegreesAngle = Vector2.new(0, 0)
        self.zoomFactor = 0.75
    end

    self.cameraPanInPixels = Vector2.new(0, 0)
    self:updateCameraPosition()

    if self.state.cameraMoved then
        self:setState({cameraMoved = false})
    end
end

function v1:pointsToPixelsFactor() -- Line: 370
    if self.absoluteSize ~= nil
        and self.modelExtentsSize ~= nil
        and self.absoluteSize.Y ~= 0
        and self.modelExtentsSize.Y ~= 0
        and self.modelExtentsSize.X ~= 0 then
        return (math.max(self.modelExtentsSize.X, self.modelExtentsSize.Y))
            / self.absoluteSize.Y
    end

    return 1
end

function v1:updateCameraPosition() -- Line: 385
    if self.absoluteSize ~= nil and self.cameraDistance ~= nil then
        local v1 = self.cameraDistance / self.zoomFactor
        local initialLookVector = self.initialLookVector
        local v2 = math.rad(self.cameraDegreesAngle.X)
        local v3 = math.rad(self.cameraDegreesAngle.Y)

        ;(CFrame.fromAxisAngle(Vector3.new(1, 0, 0), v2)):VectorToWorldSpace(initialLookVector)

        local v4 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v3)
        v4 = v4:VectorToWorldSpace(v4)
        local new = CFrame.new
        v4 = self.modelCFrame.p + v4 * v1
        local v5 = new(v4, self.modelCFrame.p)
        v4 = (self:pointsToPixelsFactor()) / self.zoomFactor
        v5 = v5 + v5.UpVector * v4 * self.cameraPanInPixels.Y
            + v5.RightVector * v4 * self.cameraPanInPixels.X

        self.updateCameraCFrameBinding(v5)
        self.updateCameraFocusBinding(self.modelCFrame)
    end
end

local u155 = {}
u155.resetViewButtonText = RobloxTranslator:FormatByKey("CoreScripts.AssetPreviewView.Action.ResetView")
u155.loadingFailedText = RobloxTranslator:FormatByKey("CoreScripts.AssetPreviewView.Label.LoadingFailed")

function v1.render(a1)
    -- Line: 419
    -- upvalues: InputType (val), Images (val), RobloxTranslator (val), Roact (val), GuiService (val)
    -- upvalues: ExternalEventConnection (val), UserInputService (val), getInputGroup (val), InputTypeConstants (val)
    -- upvalues: Button (val), ButtonType (val), u121 (val), u120 (val), ShortcutBar (val), Skeleton (val)
    -- upvalues: EmptyState (val), u155 (val), InteractionFrame (val), Constants (val)
    local loadingState = a1.state.loadingState
    local v1 = {}
    local v2 = {}
    local v3 = {}
    v3[InputType.MouseAndKeyboard] = Images["icons/controls/mouse/scroll"]
    v3[InputType.Gamepad] = Images["icons/controls/keys/xboxRSVertical"]
    v2.icon = v3
    v2.text = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.Zoom")
    v3 = {}
    local v4 = {}
    v4[InputType.MouseAndKeyboard] = Images["icons/controls/mouse/clickLeft"]
    v4[InputType.Gamepad] = Images["icons/controls/keys/xboxRSHorizontal"]
    v3.icon = v4
    v3.text = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.Rotate")
    v4 = {}
    local v5 = {}
    v5[InputType.MouseAndKeyboard] = Images["icons/controls/mouse/clickRight"]
    v4.icon = v5
    v4.text = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.Pan")
    v5 = {}
    local v6 = {}
    v6[InputType.Gamepad] = Images["icons/controls/keys/xboxY"]
    v5.icon = v6
    v5.text = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.ResetView")
    v6 = {}
    local v7 = {}
    v7[InputType.Gamepad] = Images["icons/controls/keys/xboxB"]
    v6.icon = v7
    v6.text = RobloxTranslator:FormatByKey("CoreScripts.PublishAvatarPrompt.Close")
    v1[1] = v2
    v1[2] = v3
    v1[3] = v4
    v1[4] = v5
    v1[5] = v6
    local cameraMoved = a1.state.cameraMoved and not a1.state.isGamepad
    local createElement = Roact.createElement
    v5 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    v5[Roact.Ref] = a1.ref

    v5[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 464; upvalues: a1 (val)
        a1.absoluteSize = a1_2.AbsoluteSize
        a1:updateCameraPosition()
    end

    v5[Roact.Change.AbsolutePosition] = function(a1_2) -- Line: 468; upvalues: GuiService (upval), a1 (val)
        a1.absolutePosition = a1_2.absolutePosition + (GuiService:GetGuiInset())
    end

    v6 = {
        LastInputTypeConnection = Roact.createElement(
            ExternalEventConnection,
            {
                event = UserInputService.LastInputTypeChanged,
                callback = function(a1_2) -- Line: 475; upvalues: a1 (val), getInputGroup (upval), InputTypeConstants (upval)
                    a1:setState({isGamepad = (getInputGroup(a1_2)) == InputTypeConstants.Gamepad})
                end,
            }
        )
            or nil,
        ButtonFrame = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0, 0),
            },
            {
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = UDim.new(0, 24),
                        PaddingLeft = UDim.new(0, 24),
                        PaddingRight = UDim.new(0, 24),
                    }
                ),
                ResetViewButton = if not cameraMoved then
                    nil
                else
                    Roact.createElement(
                        Button,
                        {
                            buttonType = ButtonType.Secondary,
                            size = UDim2.fromOffset(36, 36),
                            position = UDim2.fromScale(0, 1),
                            anchorPoint = Vector2.new(0, 1),
                            icon = u121,
                            onActivated = a1.onResetButtonPressed,
                        }
                    ),
                ShrinkPreviewButton = Roact.createElement(
                    Button,
                    {
                        buttonType = ButtonType.PrimarySystem,
                        size = UDim2.fromOffset(36, 36),
                        icon = u120,
                        position = UDim2.fromScale(1, 1),
                        anchorPoint = Vector2.new(1, 1),
                        onActivated = a1.props.closePreviewView,
                    }
                ),
            }
        ),
        TooltipHint = if not a1.props.asset:IsA("Model") then
            nil
        else
            Roact.createElement(
                ShortcutBar,
                {
                    transitionDelaySeconds = 2,
                    position = UDim2.fromScale(0.5, 0.9),
                    anchorPoint = Vector2.new(0.5, 1),
                    items = v1,
                }
            ),
    }
    v7 = false

    if loadingState == "loading" then
        v7 = Roact.createElement(
            Skeleton,
            {
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            }
        )
    end

    v6.ShimmerFrame = v7
    v7 = false

    if loadingState == "failedToLoad" then
        v7 = Roact.createElement(
            EmptyState,
            {
                text = u155.loadingFailedText,
                size = UDim2.fromScale(1, 1),
                onActivated = a1.onRetryLoading,
            }
        )
    end

    v6.LoadingFailed = v7
    local createElement_10 = Roact.createElement
    local v8 = {
        ZIndex = -1,
        Size = UDim2.fromScale(1, 1),
        Visible = loadingState == "successfullyLoaded",
        panByPixels = a1.panByPixels,
        rotateByPixels = a1.rotateByPixels,
        setAngularVelocityByPixels = a1.setAngularVelocityByPixels,
        zoomToPoint = a1.zoomToPoint,
    }
    local v9 = {}
    local createElement_11 = Roact.createElement
    local v10 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        LightColor = Constants.ViewportLightColor,
        Ambient = Constants.ViewportLightAmbient,
        LightDirection = Constants.ViewportLightDirection,
        CurrentCamera = a1.cameraRef,
    }
    local v11 = {}
    local createElement_12 = Roact.createElement
    local v12 = {
        CameraType = Enum.CameraType.Scriptable,
        FieldOfView = 30,
        HeadLocked = true,
        VRTiltAndRollEnabled = true,
        CFrame = a1.cameraCFrameBinding,
        Focus = a1.cameraFocusBinding,
    }
    v12[Roact.Ref] = a1.cameraRef
    v11.Camera = createElement_12("Camera", v12)
    local createElement_13 = Roact.createElement
    v12 = {}
    v12[Roact.Ref] = a1.worldModelRef
    v11.WorldModel = createElement_13("WorldModel", v12)
    v9.ViewportFrame = createElement_11("ViewportFrame", v10, v11)
    v6.InteractionFrame = createElement_10(InteractionFrame, v8, v9)

    return createElement("Frame", v5, v6)
end

function v1:setUpGamepad() -- Line: 575; upvalues: ContextActionService (val), RunService (val), GamepadUtils (val)
    ContextActionService:UnbindCoreAction("PreviewViewportClose")
    ContextActionService:UnbindCoreAction("PreviewViewportReset")
    ContextActionService:UnbindCoreAction("PreviewViewportRotateAndZoom")
    ContextActionService:BindCoreAction("PreviewViewportClose", self.props.closePreviewView, false, Enum.KeyCode.ButtonB)

    local ButtonY = Enum.KeyCode.ButtonY
    ContextActionService:BindCoreAction(
        "PreviewViewportReset",
        function() -- Line: 586; upvalues: self (val)
            self:resetCameraPosition()
        end,
        false,
        ButtonY
    )

    ContextActionService:BindCoreAction("PreviewViewportRotateAndZoom", self.storeInput, false, Enum.KeyCode.Thumbstick2)

    self.gamePadConnection = RunService.RenderStepped:Connect(function(a1)
        -- Line: 596
        -- upvalues: self (val), GamepadUtils (upval)
        if self.inputState == Enum.UserInputState.Change and self.inputObject then
            GamepadUtils.rotateAndZoom(self.inputObject, a1, self.setAngularVelocityByPixels, self.rotateByRadians, self.zoomToPoint)
        end
    end)
end

function v1.didMount(a1) -- Line: 609; upvalues: GuiService (val)
    local GuiInset = GuiService:GetGuiInset()
    a1.isMounted = true
    a1.absolutePosition = a1.ref.current.AbsolutePosition + GuiInset

    a1:processAsset()
    a1:setUpGamepad()
end

function v1:cleanupGamepad() -- Line: 617; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("PreviewViewportClose")
    ContextActionService:UnbindCoreAction("PreviewViewportReset")
    ContextActionService:UnbindCoreAction("PreviewViewportRotateAndZoom")

    if self.gamePadConnection then
        self.gamePadConnection:Disconnect()
    end
end

function v1.willUnmount(a1) -- Line: 626
    a1.isMounted = false
    a1:cleanupGamepad()
end

function v1.didUpdate(a1, a2) -- Line: 631
    if a1.props.asset ~= a2.asset then
        if a1.model ~= nil then
            a1.model.Parent = nil
            a1.model = nil
        end

        if a1.baseplate ~= nil then
            a1.baseplate.Parent = nil
            a1.baseplate:Destroy()
        end

        a1:processAsset()
    end
end

return v1