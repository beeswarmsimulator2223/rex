-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.HumanoidViewport
-- Decompile time: 10.93 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Skeleton = (require(CorePackages.Packages.Foundation)).Skeleton
local Promise = require(CorePackages.Packages.Promise)
local EmptyState = UIBlox.App.Indicator.EmptyState

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u52 = CFrame.fromEulerAnglesXYZ(0.3490658503988659, 0.2617993877991494, 0.6981317007977318)
local u58 = game:DefineFastInt("AXClusterCompositionTimeoutMs", 3000)
local v1 = Roact.PureComponent:extend("HumanoidViewport")
v1.validateProps = t.strictInterface({
    humanoidDescription = t.optional(t.instanceOf("HumanoidDescription")),
    loadingFailed = t.boolean,
    retryLoadDescription = t.callback,
    rigType = t.optional(t.enum(Enum.HumanoidRigType)),
})

function v1.init(a1) -- Line: 34; upvalues: Roact (val)
    a1:setState({loading = true, loadingFailed = false})

    a1.cameraRef = Roact.createRef()
    a1.worldModelRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(CFrame.new())
    a1.cameraCFrameBinding = v1
    a1.updateCameraCFrameBinding = v2
    v1, v2 = Roact.createBinding(CFrame.new())
    a1.cameraFocusBinding = v1
    a1.updateCameraFocusBinding = v2
    a1.humanoidModel = nil
    a1.mounted = false

    function a1.onRetryLoading() -- Line: 50; upvalues: a1 (val)
        a1:setState({loading = true, loadingFailed = false})

        if a1.props.humanoidDescription then
            a1:loadHumanoidModel()
            return
        end

        a1.props.retryLoadDescription()
    end
end

local function rotateLookVector(a1) -- Line: 64; upvalues: u52 (val)
    local v1 = a1
    local unit = if not (0.95 < (math.abs(v1.Y))) then
        Vector3.new(v1.X, 0, v1.Z).unit
    else
        Vector3.new(0, 0, -1)

    return ((CFrame.new(Vector3.new(0, 0, 0), unit)) * u52).lookVector
end

local function getCameraOffset(a1, a2) -- Line: 77
    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v1 = math.max(X, Y)
    local v2 = 1 / math.tan((math.rad(a1)) / 2)

    return v1 / 2 * v2 + Z / 2
end

local function zoomExtents(a1, a2, a3) -- Line: 87
    local p = (a1:GetModelCFrame()).p
    local ExtentsSize = a1:GetExtentsSize()
    local X = ExtentsSize.X
    local Y = ExtentsSize.Y
    local Z = ExtentsSize.Z
    local v1 = ((math.max(X, Y)) / 2 * 1.4281480067421146 + Z / 2) * 1

    return a3 - a3.p + p + a2 * v1
end

function v1:positionCamera() -- Line: 98; upvalues: u52 (val)
    local humanoidModel = self.humanoidModel
    local ModelCFrame = humanoidModel:GetModelCFrame()
    local lookVector = ModelCFrame.lookVector
    local HumanoidRootPart = humanoidModel:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        lookVector = HumanoidRootPart.CFrame.lookVector
    end

    local v1 = lookVector
    local unit = if not (0.95 < (math.abs(v1.Y))) then
        Vector3.new(v1.X, 0, v1.Z).unit
    else
        Vector3.new(0, 0, -1)
    local lookVector_2 = ((CFrame.new(Vector3.new(0, 0, 0), unit)) * u52).lookVector
    local v2 = CFrame.new(ModelCFrame.p + lookVector_2 * 5, ModelCFrame.p)
    local p = (humanoidModel:GetModelCFrame()).p
    local ExtentsSize = humanoidModel:GetExtentsSize()
    local X_2 = ExtentsSize.X
    local Y_2 = ExtentsSize.Y
    local Z_2 = ExtentsSize.Z
    local v3 = ((math.max(X_2, Y_2)) / 2 * 1.4281480067421146 + Z_2 / 2) * 1

    self.updateCameraCFrameBinding(v2 - v2.p + p + lookVector_2 * v3)
    self.updateCameraFocusBinding(ModelCFrame)
end

function v1.loadIdleAnimation(a1, a2) -- Line: 115
    local Humanoid = a2:FindFirstChildOfClass("Humanoid")

    if Humanoid.HumanoidDescription.IdleAnimation == 0 then
        return
    end

    local Animate = a2:FindFirstChild("Animate")

    if not Animate then
        return
    end

    local idle = Animate:FindFirstChild("idle")

    if not idle then
        return
    end

    local Animation = idle:FindFirstChildOfClass("Animation")

    if not Animation then
        return
    end

    local v1 = Humanoid:LoadAnimation(Animation)
    v1.Looped = true

    v1:Play()
end

function v1:loadHumanoidModel() -- Line: 143; upvalues: Players (val), Promise (val), u58 (val)
    local humanoidDescription = self.props.humanoidDescription
    local rigType = self.props.rigType

    coroutine.wrap(function()
        -- Line: 147
        -- upvalues: Players (upval), humanoidDescription (val), rigType (val), self (val), Promise (upval), u58 (upval)
        local u0 = nil
        pcall(function()
            -- Line: 149
            -- upvalues: u0 (ref), Players (upval), humanoidDescription (upval), rigType (upval)
            u0 = Players:CreateHumanoidModelFromDescriptionAsync(humanoidDescription, rigType)
        end)

        if not self.mounted
            or self.props.humanoidDescription ~= humanoidDescription
            or self.props.rigType ~= rigType then
            return
        end

        if u0 == nil then
            self:setState({loadingFailed = true})
            return
        end

        self.humanoidModel = u0

        if self.worldModelRef:getValue() then
            self.humanoidModel.Parent = self.worldModelRef:getValue()
        end

        if #humanoidDescription:GetAccessories(false) > 0 then
            Promise.race({
                Promise.fromEvent(u0.Humanoid.ClusterCompositionFinished),
                (Promise.delay(u58 * 0.001)),
            }):await()
        end

        if not self.mounted then
            return
        end

        self:positionCamera()
        self:loadIdleAnimation(u0)
        self:setState({loading = false, loadingFailed = false})
    end)()
end

function v1.render(a1) -- Line: 201; upvalues: Roact (val), Skeleton (val), EmptyState (val), RobloxTranslator (val)
    local loadingFailed = a1.props.loadingFailed or a1.state.loadingFailed
    local loading = not loadingFailed and a1.state.loading
    local v1 = not (loadingFailed or a1.state.loading)
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    local v3 = {
        AspectRatioConstraint = Roact.createElement(
            "UIAspectRatioConstraint",
            {
                AspectRatio = 1,
                AspectType = Enum.AspectType.FitWithinMaxSize,
                DominantAxis = Enum.DominantAxis.Width,
            }
        ),
        ShimmerFrame = loading
            and Roact.createElement(
                Skeleton,
                {
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                }
            ),
        LoadingFailed = loadingFailed
            and Roact.createElement(
                EmptyState,
                {
                    text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.ItemsListLoadingFailed"),
                    size = UDim2.fromScale(1, 1),
                    onActivated = a1.onRetryLoading,
                }
            ),
    }
    local createElement_5 = Roact.createElement
    local v4 = {
        BackgroundTransparency = 1,
        Visible = v1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        LightColor = Color3.fromRGB(240, 240, 240),
        Ambient = Color3.fromRGB(240, 240, 240),
        CurrentCamera = a1.cameraRef,
    }
    local v5 = {}
    local createElement_6 = Roact.createElement
    local v6 = {
        CameraType = Enum.CameraType.Scriptable,
        FieldOfView = 70,
        CFrame = a1.cameraCFrameBinding,
        Focus = a1.cameraFocusBinding,
    }
    v6[Roact.Ref] = a1.cameraRef
    v5.Camera = createElement_6("Camera", v6)
    local createElement_7 = Roact.createElement
    v6 = {}
    v6[Roact.Ref] = a1.worldModelRef
    v5.WorldModel = createElement_7("WorldModel", v6)
    v3.ViewportFrame = createElement_5("ViewportFrame", v4, v5)

    return createElement("Frame", v2, v3)
end

function v1.didMount(a1) -- Line: 257
    a1.mounted = true

    if a1.props.humanoidDescription then
        a1:loadHumanoidModel()
    end
end

function v1.didUpdate(a1, a2) -- Line: 265
    if a1.worldModelRef:getValue() and a1.humanoidModel then
        a1.humanoidModel.Parent = a1.worldModelRef:getValue()
    end

    local v1 = a1.props.humanoidDescription ~= a2.humanoidDescription
    local v2 = a1.props.rigType ~= a2.rigType
    local v3 = false

    if a1.props.rigType ~= nil then
        v3 = false

        if a1.props.humanoidDescription ~= nil then
            v3 = v1 or v2
        end
    end

    if v3 then
        a1:setState({loading = true})

        if a1.props.humanoidDescription ~= nil then
            a1:loadHumanoidModel()
        end
    end
end

function v1.willUnmount(a1) -- Line: 287
    a1.mounted = false
end

return v1