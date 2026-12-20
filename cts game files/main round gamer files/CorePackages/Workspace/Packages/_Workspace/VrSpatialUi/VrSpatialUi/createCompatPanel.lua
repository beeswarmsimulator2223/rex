-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.createCompatPanel
-- Decompile time: 12.97 ms

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local Parent = VrSpatialUi.Parent
local CoreGui = game:GetService("CoreGui")
local EngineFeature = game:GetEngineFeature("CurvedSurfaceGuisEnabled")
local Constants = require(VrSpatialUi.Constants)
local SpatialUIType = Constants.SpatialUIType
local Object = (require(Parent.LuauPolyfill)).Object
local VRService = game:GetService("VRService")
local u29 = {type = SpatialUIType.ScreenUI}
local u31 = {Name = "ScreenGui", ResetOnSpawn = false, DisplayOrder = 0}
local u32 = {
    name = "",
    alwaysOnTop = true,
    hidden = false,
    curvature = 1,
    transparency = 1,
    partSize = Constants.DEFAULT_VR_PANEL_SIZE,
}
u32.virtualScreenSize = Constants.DEFAULT_VR_PANEL_SIZE * Constants.VR_PANEL_RESOLUTION_MULTIPLIER
u32.cframe = CFrame.new(0, 0, 0)

local function createPanelPart(a1) -- Line: 36
    local Part = Instance.new("Part")
    Part.Name = a1.name .. "_Part"
    Part.CFrame = a1.cframe
    Part.CastShadow = false
    Part.Size = Vector3.new(a1.partSize.X, a1.partSize.Y, 0.002)
    Part.Transparency = if not a1.transparency then 1 else a1.transparency
    Part.Color = Color3.new(0, 0, 0)
    Part.CanCollide = false
    Part.CanTouch = false
    Part.Anchored = true
    Part.Parent = workspace

    return Part
end

local function createPanel(a1)
    -- Line: 51
    -- upvalues: Object (val), u29 (val), SpatialUIType (val), u32 (val), createPanelPart (val), CoreGui (val)
    -- upvalues: EngineFeature (val), u31 (val)
    local v1, v2
    local v3 = Object.assign(
        {},
        u29,
        a1
    )

    if v3.type == SpatialUIType.SpatialUIPartOnly then
        v2 = createPanelPart(
            (Object.assign(
                {},
                u32,
                v3.spatialPanelProps
            ))
        )
        v2.CanQuery = false

        return {type = v3.type, panelObject = v2}
    end

    if v3.type ~= SpatialUIType.SpatialUI then
        if v3.type == SpatialUIType.ScreenUI then
            v1 = Object.assign(
                {},
                u31,
                v3.screenGuiProps
            )
            local ScreenGui = Instance.new("ScreenGui")
            ScreenGui.Parent = CoreGui
            ScreenGui.Name = v1.Name
            ScreenGui.ResetOnSpawn = v1.ResetOnSpawn
            ScreenGui.DisplayOrder = v1.DisplayOrder

            if v1.ZIndexBehavior then
                ScreenGui.ZIndexBehavior = v1.ZIndexBehavior
            end

            return {type = v3.type, panelObject = ScreenGui}
        end

        print("Invalid panel type: " .. tostring(v3.type))

        return nil
    end

    v1 = Object.assign(
        {},
        u32,
        v3.spatialPanelProps
    )
    v2 = createPanelPart(v1)
    local SurfaceGui = Instance.new("SurfaceGui")
    SurfaceGui.Parent = CoreGui
    SurfaceGui.Name = v1.name .. "_SurfaceGui"
    SurfaceGui.Enabled = not v1.hidden
    SurfaceGui.CanvasSize = v1.virtualScreenSize
    SurfaceGui.AlwaysOnTop = v1.alwaysOnTop
    SurfaceGui.Shape = if not EngineFeature then
        Enum.SurfaceGuiShape.Flat
    else
        if v1.curvature == 0 then
            Enum.SurfaceGuiShape.Flat
        else
            Enum.SurfaceGuiShape.CurvedHorizontally
    SurfaceGui.HorizontalCurvature = if not EngineFeature then 0 else v1.curvature
    SurfaceGui.Active = true
    SurfaceGui.Adornee = v2
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    SurfaceGui.LightInfluence = 0
    SurfaceGui.ZOffset = 0
    SurfaceGui.Face = Enum.NormalId.Back

    return {type = v3.type, panelObject = SurfaceGui}
end

return function(a1) -- Line: 106; upvalues: VRService (val), createPanel (val), Constants (val), SpatialUIType (val)
    local v1

    if VRService.VREnabled then
        v1 = createPanel(Constants.COMPAT_PANEL_PROPS_MAP[a1.panelType])

        if v1 == nil then
            return nil
        end

        return {
            headScale = 1,
            panelObject = v1.panelObject,
            uiType = v1.type,
            panelType = a1.panelType,
            panelPositionProps = Constants.SPATIAL_PANEL_POSITION_PROPS_MAP[a1.panelType],
        }
    end

    v1 = createPanel({type = SpatialUIType.ScreenUI, screenGuiProps = a1.screenGuiProps})

    if v1 == nil then
        return nil
    end

    return {panelObject = v1.panelObject, uiType = v1.type, panelType = a1.panelType}
end