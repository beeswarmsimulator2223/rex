-- Script path: game:GetService("CoreGui").RobloxGui.Modules.UIManager.createCompatPanel
-- Decompile time: 3.85 ms

local CorePackages = game:GetService("CorePackages")
local EngineFeature = game:GetEngineFeature("CurvedSurfaceGuisEnabled")
local CoreGui = game:GetService("CoreGui")
local Constants = require(script.Parent.Constants)
local SpatialUIType = Constants.SpatialUIType
local Object = (require(CorePackages.Packages.LuauPolyfill)).Object
local VRService = game:GetService("VRService")
local u31 = {type = SpatialUIType.ScreenUI}
local u33 = {Name = "ScreenGui", ResetOnSpawn = false, DisplayOrder = 0}
local u34 = {
    name = "",
    alwaysOnTop = true,
    hidden = false,
    curvature = 1,
    transparency = 1,
    partSize = Constants.DEFAULT_VR_PANEL_SIZE,
}
u34.virtualScreenSize = Constants.DEFAULT_VR_PANEL_SIZE * Constants.VR_PANEL_RESOLUTION_MULTIPLIER
u34.cframe = CFrame.new(0, 0, 0)

local function createPanelPart(a1) -- Line: 35
    local Part = Instance.new("Part")
    Part.Parent = workspace.CurrentCamera
    Part.Name = a1.name .. "_Part"
    Part.CFrame = a1.cframe
    Part.CastShadow = false
    Part.Size = Vector3.new(a1.partSize.X, a1.partSize.Y, 0.002)
    Part.Transparency = if not a1.transparency then 1 else a1.transparency
    Part.Color = Color3.new(0, 0, 0)
    Part.CanCollide = false
    Part.CanTouch = false
    Part.Anchored = true

    return Part
end

local function createPanel(a1)
    -- Line: 50
    -- upvalues: Object (val), u31 (val), SpatialUIType (val), u34 (val), createPanelPart (val), CoreGui (val)
    -- upvalues: EngineFeature (val), u33 (val)
    local v1, v2
    local v3 = Object.assign(
        {},
        u31,
        a1
    )

    if v3.type == SpatialUIType.SpatialUIPartOnly then
        return {
            type = v3.type,
            panelObject = createPanelPart(
                (Object.assign(
                    {},
                    u34,
                    v3.spatialPanelProps
                ))
            ),
        }
    end

    if v3.type ~= SpatialUIType.SpatialUI then
        if v3.type == SpatialUIType.ScreenUI then
            v1 = Object.assign(
                {},
                u33,
                v3.screenGuiProps
            )
            v2 = Instance.new("ScreenGui", CoreGui)
            v2.Name = v1.Name
            v2.ResetOnSpawn = v1.ResetOnSpawn
            v2.DisplayOrder = v1.DisplayOrder

            if v1.ZIndexBehavior then
                v2.ZIndexBehavior = v1.ZIndexBehavior
            end

            return {type = v3.type, panelObject = v2}
        end

        print("Invalid panel type: " .. tostring(v3.type))

        return nil
    end

    v1 = Object.assign(
        {},
        u34,
        v3.spatialPanelProps
    )
    v2 = createPanelPart(v1)
    local v4 = Instance.new("SurfaceGui", CoreGui)
    v4.Name = v1.name .. "_SurfaceGui"
    v4.Enabled = not v1.hidden
    v4.CanvasSize = v1.virtualScreenSize
    v4.AlwaysOnTop = v1.alwaysOnTop
    v4.Shape = if not EngineFeature then
        Enum.SurfaceGuiShape.Flat
    else
        if v1.curvature == 0 then
            Enum.SurfaceGuiShape.Flat
        else
            Enum.SurfaceGuiShape.CurvedHorizontally
    v4.HorizontalCurvature = if not EngineFeature then 0 else v1.curvature
    v4.Active = true
    v4.Adornee = v2
    v4.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v4.LightInfluence = 0
    v4.ZOffset = 0
    v4.Face = Enum.NormalId.Back

    return {type = v3.type, panelObject = v4}
end

return function(a1) -- Line: 102; upvalues: VRService (val), createPanel (val), Constants (val), SpatialUIType (val)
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