-- Script path: game:GetService("CoreGui").RobloxGui.Modules.UIManager.Constants
-- Decompile time: 2.08 ms

local CorePackages = game:GetService("CorePackages")
local FFlagSpatialUIRobloxGuiPanelTransparent = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagSpatialUIRobloxGuiPanelTransparent
local v1 = {
    ScreenUI = "ScreenUI",
    SpatialUI = "SpatialUI",
    SpatialUIPartOnly = "SpatialUIPartOnly",
    SpatialUIRoact = "SpatialUIRoact",
}
local v2 = {Chat = "Chat", RobloxGui = "RobloxGui", BottomBar = "BottomBar", MoreMenu = "MoreMenu"}
local v3 = {MainUIGroup = "MainUIGroup", WristUIGroup = "WristUIGroup"}
local v4 = Vector2.new(0.1365, 0.1995) * 3.3333333333333335
local v5 = Vector2.new(0.532, 0.3395) * 3.3333333333333335
local v6 = CFrame.new(v5.X * 0.5 + v4.X * 0.5 + 0.06666666666666667, (v5.Y - v4.Y) / 2, 0)
local v7 = {}
v7[v2.Chat] = {
    type = v1.SpatialUI,
    spatialPanelProps = {
        name = "ExperienceChat",
        faceCamera = true,
        lerp = true,
        partSize = v4,
        virtualScreenSize = v4 * 800,
    },
}
local RobloxGui = v2.RobloxGui
v7[RobloxGui] = {
    type = v1.SpatialUIPartOnly,
    spatialPanelProps = {
        name = "RobloxGuiPanel-PartOnly",
        faceCamera = true,
        lerp = true,
        partSize = v5,
        transparency = if not FFlagSpatialUIRobloxGuiPanelTransparent then 0.5 else 1,
    },
}
local v8 = {}
v8[v2.Chat] = {uiGroup = v3.MainUIGroup, cameraFixedPanelProp = {uiGroupElementOffset = v6}}
v8[v2.RobloxGui] = {
    uiGroup = v3.MainUIGroup,
    cameraFixedPanelProp = {uiGroupElementOffset = CFrame.new(0, 0, 0)},
}
local v9 = (CFrame.new(0, -v5.Y * 0.5 - 0.075 - 0.03333333333333333, 0))
    * CFrame.Angles(0, 3.141592653589793, 0)
local v10 = (CFrame.new(0.4, -0.36, 0)) * CFrame.Angles(0, 3.141592653589793, 0)
local v11 = {}
v11[v2.BottomBar] = v3.MainUIGroup
v11[v2.MoreMenu] = v3.MainUIGroup
local v12 = {[v2.BottomBar] = v9, [v2.MoreMenu] = v10}

return {
    VR_PANEL_RESOLUTION_MULTIPLIER = 800,
    BOTTOM_BAR_BASE_PART_SIZE = 0.15,
    SpatialUIType = v1,
    SpatialUIGroupType = v3,
    PanelType = v2,
    DEFAULT_VR_PANEL_SIZE = Vector2.new(10, 10),
    COMPAT_PANEL_PROPS_MAP = v7,
    SPATIAL_PANEL_POSITION_PROPS_MAP = v8,
    ROACT_PANEL_UIGROUP_MAP = v11,
    ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP = v12,
}