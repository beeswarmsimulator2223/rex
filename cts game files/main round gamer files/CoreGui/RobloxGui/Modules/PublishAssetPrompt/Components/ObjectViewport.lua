-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.ObjectViewport
-- Decompile time: 6.38 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local RunService = game:GetService("RunService")
local v1 = Roact.PureComponent:extend("ObjectViewport")
v1.validateProps = t.strictInterface({model = t.instanceOf("Model")})

local function getCameraDistance(a1, a2) -- Line: 23
    local X = a2.X
    local Y = a2.Y
    local Z = a2.Z
    local v1 = math.max(X, Y, Z)
    local v2 = 1 / math.tan((math.rad(a1)) / 2)

    return v1 / 2 * v2 + Z / 2
end

local function rotateVectorAround(a1, a2, a3) -- Line: 33
    return (CFrame.fromAxisAngle(a3, a2)):VectorToWorldSpace(a1)
end

function v1.init(a1) -- Line: 37; upvalues: Roact (val)
    a1.cameraRef = Roact.createRef()
    a1.worldModelRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(CFrame.new())
    a1.cameraCFrameBinding = v1
    a1.updateCameraCFrameBinding = v2
    v1, v2 = Roact.createBinding(0)
    a1.cameraRotationBinding = v1
    a1.updateCameraRotationBinding = v2
    v1, v2 = Roact.createBinding(CFrame.new())
    a1.cameraFocusBinding = v1
    a1.updateCameraFocusBinding = v2

    a1:OnModelChanged()
end

function v1:OnModelChanged() -- Line: 49
    if self.props.model ~= nil then
        self.modelCFrame = self.props.model:GetModelCFrame()
        self.initialLookVector = self.modelCFrame.lookVector
        self.modelExtentsSize = self.props.model:GetExtentsSize()
        local modelExtentsSize = self.modelExtentsSize
        local X = modelExtentsSize.X
        local Y = modelExtentsSize.Y
        local Z = modelExtentsSize.Z
        self.cameraDistance = math.max(X, Y, Z) / 2 * 1.4281480067421146 + Z / 2
    end
end

function v1.render(a1) -- Line: 58; upvalues: Roact (val), ExternalEventConnection (val), RunService (val)
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.fromScale(1, 1),
    }
    local v2 = {
        AspectRatioConstraint = Roact.createElement(
            "UIAspectRatioConstraint",
            {
                AspectRatio = 1,
                AspectType = Enum.AspectType.FitWithinMaxSize,
                DominantAxis = Enum.DominantAxis.Width,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 0,
        LightDirection = Vector3.new(1, 1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        LightColor = Color3.fromRGB(240, 240, 240),
        Ambient = Color3.fromRGB(240, 240, 240),
        CurrentCamera = a1.cameraRef,
    }
    local v4 = {}
    local createElement_4 = Roact.createElement
    local v5 = {
        CameraType = Enum.CameraType.Scriptable,
        FieldOfView = 70,
        CFrame = a1.cameraCFrameBinding,
        Focus = a1.cameraFocusBinding,
    }
    v5[Roact.Ref] = a1.cameraRef
    v4.Camera = createElement_4("Camera", v5)
    local createElement_5 = Roact.createElement
    v5 = {}
    v5[Roact.Ref] = a1.worldModelRef
    v4.WorldModel = createElement_5("WorldModel", v5)
    v4.RenderSteppedConnection = Roact.createElement(
        ExternalEventConnection,
        {
            event = RunService.RenderStepped,
            callback = function() -- Line: 99; upvalues: a1 (val)
                a1.updateCameraRotationBinding(a1.cameraRotationBinding:getValue() + 0.01)

                local initialLookVector = a1.initialLookVector
                local v1 = a1.cameraRotationBinding:getValue()

                a1.updateCameraCFrameBinding((CFrame.new(a1.modelCFrame.p + ((CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v1)):VectorToWorldSpace(initialLookVector)) * a1.cameraDistance, a1.modelCFrame.p)))
            end,
        }
    )
    v2.ViewportFrame = createElement_3("ViewportFrame", v3, v4)

    return createElement("Frame", v1, v2)
end

function v1.didMount(a1) -- Line: 112
    if a1.worldModelRef:getValue() and a1.props.model ~= nil then
        a1.props.model.Parent = a1.worldModelRef:getValue()
    end
end

function v1.willUnmount(a1) -- Line: 118
    if a1.props.model then
        a1.props.model.Parent = nil
    end
end

function v1.didUpdate(a1, a2) -- Line: 124
    if a1.props.model ~= a2.model then
        if a2.model ~= nil then
            a2.model.Parent = nil
        end

        if a1.props.model ~= nil then
            a1.props.model.Parent = a1.worldModelRef:getValue()
        end

        a1:OnModelChanged()
    end
end

return v1