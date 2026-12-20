-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAvatarPrompt.AvatarParts.AvatarPartViewport
-- Decompile time: 5.08 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local withStyle = require(CorePackages.Packages.UIBlox).Style.withStyle
local CameraUtility = require(CorePackages.Packages.Thumbnailing).CameraUtility
local MannequinUtility = require(CorePackages.Packages.Thumbnailing).MannequinUtility
local Constants = require(script.Parent.Parent.Parent.Parent.Constants)
local MakeupPreviewUtils = require(script.Parent.Parent.Parent.Parent.MakeupPreviewUtils)
local v1 = Roact.PureComponent:extend("AvatarPartViewport")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.optional(t.number),
    asset = t.union(t.table, t.instanceOf("MeshPart"), t.instanceOf("Accessory"), t.instanceIsA("Decal")),
    assetType = t.optional(t.EnumItem),
    viewportSize = t.optional(t.Vector2),
})

function v1.init(a1) -- Line: 36; upvalues: Roact (val)
    a1.camera = nil
    a1.modelRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(nil)
    a1.camera = v1
    a1.updateCamera = v2
end

function v1:createViewportCamera() -- Line: 42
    local Camera = Instance.new("Camera")
    Camera.Parent = self.modelRef:getValue()
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.HeadLocked = true
    Camera.VRTiltAndRollEnabled = true

    return Camera
end

function v1:addBodyPartMannequinToViewport() -- Line: 53; upvalues: MannequinUtility (val), CameraUtility (val)
    local v1, v2, v3 = MannequinUtility.CreateBodyPartMannequin(self.props.asset, false)
    local v4, v5 = MannequinUtility.SetupBodyPartMannequin(v1, v2, v3, self.props.asset)
    v3.Parent = self.modelRef:getValue()
    local v6 = self:createViewportCamera()

    CameraUtility.SetupBodyPartCamera(v3, v4, v5, v6)
    self.updateCamera(v6)
end

function v1:addHeadModelToViewport() -- Line: 65; upvalues: MannequinUtility (val), CameraUtility (val)
    local v1 = MannequinUtility.CreateHeadModel(self.props.asset)
    v1.Parent = self.modelRef:getValue()
    local v2 = self:createViewportCamera()

    CameraUtility.SetupHeadCamera(v1, v2)
    self.updateCamera(v2)
end

function v1:addAccessoryToViewport() -- Line: 74; upvalues: CameraUtility (val)
    local asset = self.props.asset
    local Model = Instance.new("Model")
    asset.Parent = Model
    Model.Parent = self.modelRef:getValue()
    local v1 = self:createViewportCamera()

    CameraUtility.SetupAccessoryCamera(Model, v1)
    self.updateCamera(v1)
end

function v1:addMakeupDecalToViewport() -- Line: 84; upvalues: MakeupPreviewUtils (val)
    local v1 = MakeupPreviewUtils.createMakeupThumbnailPreview(self.props.asset, self.props.assetType)

    if not v1 then
        return
    end

    v1.Parent = self.modelRef:getValue()
    local v2 = self:createViewportCamera()

    if MakeupPreviewUtils.setupMakeupThumbnailCamera(v1, v2, self.props.assetType) then
        self.updateCamera(v2)
    end
end

function v1.didMount(a1) -- Line: 97; upvalues: MakeupPreviewUtils (val)
    local asset = a1.props.asset

    if typeof(asset) ~= "Instance" then
        a1:addBodyPartMannequinToViewport()
        return
    end

    if asset:IsA("MeshPart") then
        a1:addHeadModelToViewport()
        return
    end

    if asset:IsA("Decal") then
        a1:addMakeupDecalToViewport()
        return
    end

    if a1.props.assetType and MakeupPreviewUtils.isMakeupAssetType(a1.props.assetType) then
        a1:addMakeupDecalToViewport()
        return
    end

    a1:addAccessoryToViewport()
end

function v1.render(a1) -- Line: 115; upvalues: withStyle (val), Constants (val), Roact (val)
    return withStyle(function(a1_2) -- Line: 116; upvalues: a1 (val), Constants (upval), Roact (upval)
        local Theme = a1_2.Theme
        local viewportSize = if not a1.props.viewportSize then
            Constants.ItemCardWidthLandscape
        else
            a1.props.viewportSize
        local createElement = Roact.createElement
        local v1 = {
            BorderSizePixel = 0,
            ZIndex = 0,
            LayoutOrder = a1.props.LayoutOrder,
            BackgroundColor3 = Theme.PlaceHolder.Color,
            BackgroundTransparency = Theme.PlaceHolder.Transparency,
            Size = UDim2.fromOffset(viewportSize, viewportSize),
        }
        local v2 = {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 10)}
            ),
            AspectRatioConstraint = Roact.createElement(
                "UIAspectRatioConstraint",
                {
                    AspectRatio = 1,
                    AspectType = Enum.AspectType.FitWithinMaxSize,
                    DominantAxis = Enum.DominantAxis.Width,
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v3 = {
            ImageTransparency = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            LightColor = Constants.ViewportLightColor,
            Ambient = Constants.ViewportLightAmbient,
            LightDirection = Constants.ViewportLightDirection,
            CurrentCamera = a1.camera,
        }
        local v4 = {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 10)}
            ),
        }
        local createElement_6 = Roact.createElement
        local v5 = {}
        v5[Roact.Ref] = a1.modelRef
        v4.WorldModel = createElement_6("WorldModel", v5)
        v2.ViewportFrame = createElement_4("ViewportFrame", v3, v4)

        return createElement("Frame", v1, v2)
    end)
end

return v1