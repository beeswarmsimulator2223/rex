-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.ObjectViewport
-- Decompile time: 16.54 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local Roact = require(CorePackages.Packages.Roact)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local Progress = Foundation.Progress
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local withStyle = UIBlox.Style.withStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local t = require(CorePackages.Packages.t)
local Images = UIBlox.App.ImageSet.Images
local Constants = require(script.Parent.Parent.Parent.Constants)
local MakeupPreviewUtils = require(script.Parent.Parent.Parent.MakeupPreviewUtils)
local FFlagIECPublishValidationLoadingUI = require(script.Parent.Parent.Parent.Flags.FFlagIECPublishValidationLoadingUI)
local CharacterUtility = require(CorePackages.Packages.Thumbnailing).CharacterUtility
local CameraUtility = require(CorePackages.Packages.Thumbnailing).CameraUtility
local CFrameUtility = require(CorePackages.Packages.Thumbnailing).CFrameUtility
local EmoteUtility = require(CorePackages.Packages.Thumbnailing).EmoteUtility
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local u96 = Images["icons/actions/previewExpand"]
local u97 = Images["component_assets/dropshadow_25"]
local u103 = UDim2.new(0.4, 50, 0.15, 10)
local u109 = UDim2.new(0.5, 0, 1, 0)
local v1 = Roact.PureComponent:extend("ObjectViewport")

local function getReviewingCreationText() -- Line: 47; upvalues: RobloxTranslator (val)
    local success, err = pcall(RobloxTranslator.FormatByKey, RobloxTranslator, "CoreScripts.PublishCommon.ReviewingCreation")

    if success then
        return err
    end

    return "Reviewing your creation..."
end

v1.validateProps = t.strictInterface({
    model = t.optional(t.instanceOf("Model")),
    fieldOfView = t.optional(t.number),
    isLoading = t.optional(t.boolean),
    useFullBodyCameraSettings = t.optional(t.boolean),
    openPreviewView = t.optional(t.callback),
    LayoutOrder = t.optional(t.number),
    isHumanoidModel = t.optional(t.boolean),
    isMakeupPreview = t.optional(t.boolean),
})

function v1:createCamera() -- Line: 64
    local Camera = Instance.new("Camera")
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.Parent = self.worldModelRef:getValue()
    Camera.HeadLocked = true
    Camera.VRTiltAndRollEnabled = true

    return Camera
end

function v1.init(a1) -- Line: 74; upvalues: Roact (val)
    a1.worldModelRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(nil)
    a1.camera = v1
    a1.updateCamera = v2
    a1.isMounted = false
end

local function getCameraDistance(a1, a2) -- Line: 80
    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v1 = math.max(X, Y, Z)
    local v2 = 1 / math.tan((math.rad(a1)) / 2)

    return v1 / 2 * v2 + Z / 2
end

function v1:setupViewportForAsset() -- Line: 88; upvalues: MakeupPreviewUtils (val)
    local CFrame_2, Size, X, Y, Z, fieldOfView, lookVector, v1, v2, v3, v4, v5, v6, v7, v8

    if not self.props.model then
        return
    end

    local v9 = self.props.model:Clone()
    v9.Parent = self.worldModelRef:getValue()

    if not v9:IsA("Model") then
        local MeshPart = v9:FindFirstChildWhichIsA("MeshPart", true)

        if not MeshPart then
            return
        end

        MeshPart.CFrame = CFrame.new(0, 0, 0)
        CFrame_2 = MeshPart.CFrame
        Size = MeshPart.Size
        lookVector = CFrame_2.lookVector
        v5 = self:createCamera()
        fieldOfView = if not self.props.fieldOfView then 30 else self.props.fieldOfView
        X = Size.X
        Y = Size.Y
        Z = Size.Z
        v3 = math.max(X, Y, Z)
        v4 = 1 / math.tan((math.rad(fieldOfView)) / 2)
        v6 = v3 / 2 * v4 + Z / 2
        v7 = Vector2.new(5, 20)
        v1 = math.rad(v7.X)
        v2 = math.rad(v7.Y)
        v8 = (CFrame.fromAxisAngle(Vector3.new(1, 0, 0), v1)):VectorToWorldSpace(lookVector)
        v5.CFrame = CFrame.new(CFrame_2.Position + ((CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v2)):VectorToWorldSpace(v8)) * v6, CFrame_2.Position)
        v5.FieldOfView = fieldOfView

        self.updateCamera(v5)

        return
    end

    v9:MoveTo((Vector3.new(0, 0, 0)))

    local v10 = nil
    v5 = nil

    if self.props.isMakeupPreview then
        local v11
        v11, v6 = MakeupPreviewUtils.getHeadPreviewCameraData(v9)
        v10 = v11
        v5 = v6
    end

    CFrame_2 = v10 or v9:GetModelCFrame()
    Size = v5 or v9:GetExtentsSize()
    lookVector = CFrame_2.lookVector
    v5 = self:createCamera()
    fieldOfView = if not self.props.fieldOfView then 30 else self.props.fieldOfView
    X = Size.X
    Y = Size.Y
    Z = Size.Z
    v3 = math.max(X, Y, Z)
    v4 = 1 / math.tan((math.rad(fieldOfView)) / 2)
    v6 = v3 / 2 * v4 + Z / 2
    v7 = Vector2.new(5, 20)
    v1 = math.rad(v7.X)
    v2 = math.rad(v7.Y)
    v8 = (CFrame.fromAxisAngle(Vector3.new(1, 0, 0), v1)):VectorToWorldSpace(lookVector)
    v5.CFrame = CFrame.new(CFrame_2.Position + ((CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v2)):VectorToWorldSpace(v8)) * v6, CFrame_2.Position)
    v5.FieldOfView = fieldOfView

    self.updateCamera(v5)
end

function v1:setupViewport()
    -- Line: 151
    -- upvalues: EmoteUtility (val), RunService (val), CFrameUtility (val), CharacterUtility (val), CameraUtility (val)
    local CFrame_2, v1, v2
    local v3 = self.props.model:Clone()

    assert(v3.PrimaryPart, "The Model should have a PrimaryPart for setting up Camera")

    v3.Parent = self.worldModelRef:getValue()
    v3:MoveTo((Vector3.new(0, 0, 0)))

    local useFullBodyCameraSettings = self.props.useFullBodyCameraSettings

    if useFullBodyCameraSettings then
        EmoteUtility.SetPlayerCharacterPoseWithMoodFallback(v3)
        RunService.PostSimulation:Wait()

        if not self.isMounted then
            return
        end
    end

    local v4 = self:createCamera()

    if not useFullBodyCameraSettings then
        CFrame_2 = v3.PrimaryPart.CFrame
    else
        v1 = CFrameUtility.CalculateTargetCFrame(v3.Head.CFrame)
        CFrame_2 = v1 - v1.Position + v3.PrimaryPart.CFrame.Position
    end

    v1, v2 = CharacterUtility.CalculateModelExtents(v3, CFrame_2)
    local v5 = {
        extentScale = 1,
        optFieldOfView = if not self.props.fieldOfView then 30 else self.props.fieldOfView,
        targetCFrame = CFrame_2,
        minExtent = v1,
        maxExtent = v2,
    }

    if not useFullBodyCameraSettings then
        v5.optCameraYRot = 25
    else
        v5.optCameraXRot = CameraUtility.XRotForFullBody
        v5.optCameraDistanceScale = CameraUtility.DistanceScaleForFullBody
        v5.extentScale = CameraUtility.DefaultBodyMarginScale
    end

    CameraUtility.SetupCamera(v4, v5)
    self.updateCamera(v4)
end

function v1.didMount(a1) -- Line: 195
    a1.isMounted = true
    task.spawn(function() -- Line: 197; upvalues: a1 (val)
        if not a1.props.isLoading then
            if a1.props.isHumanoidModel then
                a1:setupViewport()
                return
            end

            a1:setupViewportForAsset()
        end
    end)
end

function v1.didUpdate(a1, a2) -- Line: 208
    local isLoading = a2.isLoading and not a1.props.isLoading

    if isLoading then
        task.spawn(function() -- Line: 211; upvalues: a1 (val)
            if a1.props.isHumanoidModel then
                a1:setupViewport()
                return
            end

            a1:setupViewportForAsset()
        end)
    end
end

function v1.render(a1)
    -- Line: 221
    -- upvalues: withStyle (val), Roact (val), Constants (val), IconButton (val), u96 (val), IconSize (val)
    -- upvalues: ImageSetLabel (val), u109 (val), u97 (val), u103 (val), FFlagIECPublishValidationLoadingUI (val)
    -- upvalues: View (val), Progress (val), ProgressShape (val), ProgressSize (val), Text (val), RobloxTranslator (val)
    -- upvalues: Skeleton (val)
    return withStyle(function(a1_2)
        -- Line: 222
        -- upvalues: a1 (val), Roact (upval), Constants (upval), IconButton (upval), u96 (upval), IconSize (upval)
        -- upvalues: ImageSetLabel (upval), u109 (upval), u97 (upval), u103 (upval)
        -- upvalues: FFlagIECPublishValidationLoadingUI (upval), View (upval), Progress (upval), ProgressShape (upval)
        -- upvalues: ProgressSize (upval), Text (upval), RobloxTranslator (upval), Skeleton (upval)
        local v1, v2, v3
        local Theme = a1_2.Theme

        if not a1.props.isLoading then
            local createElement = Roact.createElement
            v1 = {
                BackgroundTransparency = 0,
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                Size = UDim2.new(1, Constants.PromptSidePadding * 2, 0, 240),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                LayoutOrder = a1.props.LayoutOrder,
            }
            v2 = {}
            local createElement_2 = Roact.createElement
            local v4 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                LightColor = Constants.ViewportLightColor,
                Ambient = Constants.ViewportLightAmbient,
                LightDirection = Constants.ViewportLightDirection,
                CurrentCamera = a1.camera,
            }
            v3 = {}
            local createElement_3 = Roact.createElement
            local v5 = {}
            v5[Roact.Ref] = a1.worldModelRef
            v3.WorldModel = createElement_3("WorldModel", v5)
            v2.ViewportFrame = createElement_2("ViewportFrame", v4, v3)
            local openPreviewView = a1.props.openPreviewView
                and Roact.createElement(
                    IconButton,
                    {
                        position = UDim2.new(1, -Constants.PromptSidePadding, 1, 0),
                        anchorPoint = Vector2.new(1, 1),
                        icon = u96,
                        iconSize = IconSize.Medium,
                        onActivated = a1.props.openPreviewView,
                    }
                )
            v2.ExpandPreviewButton = openPreviewView
            v2.Gradient = Roact.createElement(
                "UIGradient",
                {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Theme.BackgroundMuted.Color),
                        (ColorSequenceKeypoint.new(1, Theme.BackgroundMuted.Color)),
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.7, 0.75),
                        (NumberSequenceKeypoint.new(1, 1)),
                    }),
                }
            )
            v2.DropShadow = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0.5,
                    ZIndex = 0,
                    Position = u109,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Image = u97,
                    Size = u103,
                }
            )

            return createElement("Frame", v1, v2)
        end

        if not FFlagIECPublishValidationLoadingUI then
            return (Roact.createElement(
                Skeleton,
                {
                    Size = UDim2.new(1, Constants.PromptSidePadding * 2, 0, 240),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    LayoutOrder = a1.props.LayoutOrder,
                }
            ))
        end

        local createElement_7 = Roact.createElement
        v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 240),
            LayoutOrder = a1.props.LayoutOrder,
        }
        v2 = {}
        local createElement_8 = Roact.createElement
        v3 = {
            ProgressCircle = Roact.createElement(
                Progress,
                {shape = ProgressShape.Circle, size = ProgressSize.Large}
            ),
        }
        local createElement_10 = Roact.createElement
        local v6 = {}
        local createElement_11 = Roact.createElement
        local v7 = {
            tag = "shrink size-0-full auto-x padding-x-medium text-label-medium text-truncate-end content-action-utility",
        }
        local v8 = RobloxTranslator
        local success, err = pcall(RobloxTranslator.FormatByKey, v8, "CoreScripts.PublishCommon.ReviewingCreation")
        v7.Text = if not success then "Reviewing your creation..." else err
        v6.Text = createElement_11(Text, v7)
        v3.Status = createElement_10(
            View,
            {
                tag = "row align-x-center align-y-center size-0-800 auto-x radius-circle clip bg-action-utility",
                testId = "reviewing-creation-status",
            },
            v6
        )
        v2.Content = createElement_8(
            View,
            {tag = "col align-x-center align-y-center gap-medium size-full"},
            v3
        )

        return (createElement_7("CanvasGroup", v1, v2))
    end)
end

function v1.willUnmount(a1) -- Line: 313
    a1.isMounted = false
end

return v1