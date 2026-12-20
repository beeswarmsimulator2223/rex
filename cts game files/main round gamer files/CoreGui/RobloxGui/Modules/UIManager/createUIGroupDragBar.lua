-- Script path: game:GetService("CoreGui").RobloxGui.Modules.UIManager.createUIGroupDragBar
-- Decompile time: 2.19 ms

local Parent = script.Parent
local DragBar = require(Parent.DragBar)
local Constants = require(Parent.Constants)
local CoreGui = game:GetService("CoreGui")

return function(a1) -- Line: 8; upvalues: CoreGui (val), Constants (val), DragBar (val)
    local Part = Instance.new("Part")
    Part.Size = Vector3.new(0.6000000238418579, 0.11999999731779099, 9.999999747378752e-06)
    Part.Name = a1.name .. "_DragBar"
    Part.Color = Color3.new(1, 1, 1)
    Part.Parent = workspace.CurrentCamera
    Part.Anchored = true
    Part.CanTouch = true
    Part.CanCollide = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Glass
    Part.Transparency = 1
    local DragDetector = Instance.new("DragDetector")
    DragDetector.Enabled = true
    DragDetector.Parent = Part
    DragDetector.DragStyle = Enum.DragDetectorDragStyle.BestForDevice
    local v1 = Instance.new("SurfaceGui", CoreGui)
    v1.Name = "dragBar_SurfaceGui"
    v1.Enabled = true
    v1.CanvasSize = (Vector2.new(Part.Size.X, Part.Size.Y))
        * Constants.VR_PANEL_RESOLUTION_MULTIPLIER
    v1.AlwaysOnTop = true
    v1.Shape = Enum.SurfaceGuiShape.Flat
    v1.HorizontalCurvature = 0
    v1.Active = true
    v1.Adornee = Part
    v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v1.LightInfluence = 0
    v1.ZOffset = 0
    v1.Face = Enum.NormalId.Back
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = "rbxasset://textures/ui/InGameMenu/DragBar_Bright.png"
    ImageLabel.Parent = v1
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1)
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    ImageLabel.Size = UDim2.new(0.5, 0, 0.25, 0)
    ImageLabel.ImageColor3 = Color3.new(1, 1, 1)
    DragDetector.RunLocally = true

    if a1.dragFunction then
        DragDetector.DragContinue:Connect(a1.dragFunction)
    end

    if a1.dragStartFunction then
        DragDetector.DragStart:Connect(a1.dragStartFunction)
    end

    if a1.dragEndFunction then
        DragDetector.DragEnd:Connect(a1.dragEndFunction)
    end

    return (DragBar.new(Part, ImageLabel))
end