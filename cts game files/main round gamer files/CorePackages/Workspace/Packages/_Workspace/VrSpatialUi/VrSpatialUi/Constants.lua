-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.Constants
-- Decompile time: 37.11 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
local Parent = script:FindFirstAncestor("VrSpatialUi").Parent
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local isInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local v12 = nil

if isInExperienceUIVREnabled then
    v12 = require(Parent.LuauPolyfill)
end

local u22 = Vector2.new(0, 0)
local v13 = CFrame.new(0, 0, 0)
local v14 = (game:DefineFastInt("SpatialUIResolutionScale", 100)) / 100
local v15 = game:DefineFastInt("SpatialUIPanelDragBarDistance", 10)
local u46 = game:DefineFastInt("SpatialUIPanelZOffset", 100)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableInExperienceUIPCVRFix = SharedFlags.FFlagEnableInExperienceUIPCVRFix
local FFlagSpatialUIRobloxGuiPanelTransparent = SharedFlags.FFlagSpatialUIRobloxGuiPanelTransparent
local v16 = game:DefineFastInt("SpatialUIChromeSubMenuHeight", 448)
local v17 = {
    ScreenUI = "ScreenUI",
    SpatialUI = "SpatialUI",
    SpatialUIPartOnly = "SpatialUIPartOnly",
    SpatialUIRoact = "SpatialUIRoact",
}
local v18 = {
    Chat = "Chat",
    RobloxGui = "RobloxGui",
    BottomBar = "BottomBar",
    MoreMenu = "MoreMenu",
    ChromeSubMenu = "ChromeSubMenu",
    ToolTipsContainer = "ToolTipsContainer",
}
local v19 = {
    MainUIGroup = "MainUIGroup",
    MenuUIGroup = "MenuUIGroup",
    ChatUIGroup = "ChatUIGroup",
    ChromeSubMenuUIGroup = "ChromeSubMenuUIGroup",
    WristUIGroup = "WristUIGroup",
}
local u62 = 800 / v14

local function pixelToScaledSize(a1) -- Line: 175; upvalues: u62 (val); types: a1: number
    return a1 / u62
end

local function getScaledResolutionForPart(a1, a2) -- Line: 179; upvalues: u62 (val); types: a1: number, a2: number
    return Vector2.new(a1 / u62, a2 / u62)
end

local function panelDistanceWithSpacing(a1, a2, a3)
    -- Line: 183
    -- upvalues: u62 (val)
    -- types: a1: userdata, a2: userdata, a3: number
    local v1 = a3 / u62
    return Vector2.new(a1.X * 0.5 + a2.X * 0.5 + v1, a1.Y * 0.5 + a2.Y * 0.5 + v1)
end

local function alignPanelLeftToAnchor(a1, a2) -- Line: 190; types: a1: userdata, a2: userdata
    return a2.X * 0.5 - a1.X * 0.5
end

local function alignPanelTopToAnchor(a1, a2) -- Line: 194; types: a1: userdata, a2: userdata
    return a1.Y * 0.5 - a2.Y * 0.5
end

local function alignPanelBottomToAnchor(a1, a2) -- Line: 198; types: a1: userdata, a2: userdata
    return a2.Y * 0.5 - a1.Y * 0.5
end

local function getAdditionalZOffsetIfNeeded() -- Line: 202; upvalues: InExperienceUIVRIXP (val), u46 (val)
    if InExperienceUIVRIXP:isMovePanelToCenter() then
        return u46 / 1000
    end

    return 0
end

local u71 = {
    PANEL_TO_PANEL = 10,
    PANEL_TO_BOTTOMBAR = 10,
    PANEL_TO_CHROME_BOTTOM_OFFSET = 24,
    PANEL_TO_DRAGBAR = v15,
}

local function getPanelAroundLeftOrRightEdgeRotation(a1, a2)
    -- Line: 219
    -- upvalues: u71 (val), u62 (val)
    -- types: a1: userdata, a2: number
    local v1
    local v2 = a1.X * 0.5 + u71.PANEL_TO_PANEL / u62 * 0.5
    local v3 = CFrame.new(if not (a2 > 0) then Vector3.new(-1 * v2, 0, 0) else Vector3.new(v2, 0, 0))
    local v4 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(a2)))
    local v5 = CFrame.new(-v1)

    return v3 * v4 * v5
end

local v20 = if not isInExperienceUIVREnabled then
    Vector2.new(0.532, 0.3395) * 3.3333333333333335
else
    Vector2.new(943 / u62, 640 / u62)
local v21 = if not isInExperienceUIVREnabled then
    Vector2.new(0.1365, 0.1995) * 3.3333333333333335
else
    Vector2.new(434 / u62, 264 / u62)
local v22 = if not isInExperienceUIVREnabled then
    Vector2.new(0.532, 0.3395) * 3.3333333333333335
else
    Vector2.new(800 / u62, 640 / u62)

if not isInExperienceUIVREnabled then
    v1 = u22
else
    v2 = if not FFlagEnableInExperienceUIPCVRFix then 292 else v16
    v1 = Vector2.new(317 / u62, v2 / u62)
end

v2 = if not isInExperienceUIVREnabled then u22 else Vector2.new(943 / u62, 64 / u62)
local v23 = if not isInExperienceUIVREnabled then u22 else Vector2.new(v2.X, 120 / u62)
local u152 = if not isInExperienceUIVREnabled then u22 else Vector2.new(296 / u62, 40 / u62)

if not isInExperienceUIVREnabled then
    v3 = {}
else
    v3 = {}
    local MenuUIGroup = v19.MenuUIGroup
    v3[MenuUIGroup] = (getPanelAroundLeftOrRightEdgeRotation(v22, if not InExperienceUIVRIXP:isMovePanelToCenter() then 15 else 0))
    local ChatUIGroup = v19.ChatUIGroup
    v3[ChatUIGroup] = (getPanelAroundLeftOrRightEdgeRotation(v21, if not InExperienceUIVRIXP:isMovePanelToCenter() then -15 else 0))
end

if not isInExperienceUIVREnabled then
    v4 = (CFrame.new(0.4, -0.36, 0)) * CFrame.Angles(0, 3.141592653589793, 0)
else
    local new = CFrame.new

    if not InExperienceUIVRIXP:isMovePanelToCenter() then
        v9 = u71.PANEL_TO_PANEL / u62
        v6 = -1
            * Vector2.new(v20.X * 0.5 + v22.X * 0.5 + v9, v20.Y * 0.5 + v22.Y * 0.5 + v9).X
    else
        v6 = 0
    end

    v7 = v20.Y * 0.5 - v22.Y * 0.5
    v4 = (new(v6, v7, if not InExperienceUIVRIXP:isMovePanelToCenter() then 0 else u46 / 1000))
        * v3[v19.MenuUIGroup]
end

if not isInExperienceUIVREnabled then
    v5 = CFrame.new(v20.X * 0.5 + v21.X * 0.5 + 0.06666666666666667, (v20.Y - v21.Y) / 2, 0)
else
    local X
    local new_2 = CFrame.new

    if not InExperienceUIVRIXP:isMovePanelToCenter() then
        v8 = u71.PANEL_TO_PANEL / u62
        X = Vector2.new(v20.X * 0.5 + v21.X * 0.5 + v8, v20.Y * 0.5 + v21.Y * 0.5 + v8).X
    else
        X = v21.X * 0.5 - v20.X * 0.5
    end

    local v24 = v20.Y * 0.5 - v21.Y * 0.5
    v5 = (new_2(X, v24, if not InExperienceUIVRIXP:isMovePanelToCenter() then 0 else u46 / 1000))
        * v3[v19.ChatUIGroup]
end

if not isInExperienceUIVREnabled then
    v6 = v13
else
    local new_4 = CFrame.new
    v8 = v1.Y * 0.5 - v20.Y * 0.5 + u71.PANEL_TO_CHROME_BOTTOM_OFFSET / u62
    v6 = (new_4(0, v8, if not InExperienceUIVRIXP:isMovePanelToCenter() then 0 else u46 / 1000))
        * CFrame.Angles(0, 3.141592653589793, 0)
end

if not isInExperienceUIVREnabled then
    v7 = v13
else
    local new_5 = CFrame.new
    v9 = v23.Y * 0.5 - v20.Y * 0.5 - u71.PANEL_TO_BOTTOMBAR / u62
    v7 = (new_5(0, v9, if not InExperienceUIVRIXP:isMovePanelToCenter() then 0 else u46 / 1000))
        * CFrame.Angles(0, 3.141592653589793, 0)
end

local u714 = {}
local Chat = v18.Chat
v9 = {
    type = v17.SpatialUI,
    spatialPanelProps = {
        name = "ExperienceChat",
        faceCamera = true,
        lerp = true,
        partSize = v21,
        virtualScreenSize = v21 * u62,
    },
}
u714[Chat] = v9
local RobloxGui = v18.RobloxGui
v9 = {type = v17.SpatialUIPartOnly}
local v25 = {
    name = "RobloxGuiPanel-PartOnly",
    faceCamera = true,
    lerp = true,
    partSize = v20,
    transparency = if not FFlagSpatialUIRobloxGuiPanelTransparent then 0.5 else 1,
}
v9.spatialPanelProps = v25
u714[RobloxGui] = v9

if isInExperienceUIVREnabled then
    local assign = v12.Object.assign
    v25 = {}
    v25[v18.MoreMenu] = {
        type = v17.SpatialUI,
        spatialPanelProps = {
            name = "MoreMenu",
            faceCamera = true,
            lerp = true,
            partSize = v22,
            virtualScreenSize = v22 * u62,
        },
    }
    v25[v18.ChromeSubMenu] = {
        type = v17.SpatialUI,
        spatialPanelProps = {
            name = "ChromeSubMenu",
            faceCamera = true,
            lerp = true,
            partSize = v1,
            virtualScreenSize = v1 * u62,
        },
    }
    v25[v18.ToolTipsContainer] = {
        type = v17.SpatialUI,
        spatialPanelProps = {
            name = "ToolTipsContainer",
            faceCamera = true,
            lerp = true,
            partSize = v23,
            virtualScreenSize = v23 * u62,
        },
    }
    u714 = assign(u714, v25)
end

v8 = {}
local Chat_2 = v18.Chat
v25 = {}
local ChatUIGroup_2 = if not isInExperienceUIVREnabled then v19.MainUIGroup else v19.ChatUIGroup
v25.uiGroup = ChatUIGroup_2
v25.cameraFixedPanelProp = {uiGroupElementOffset = v5}
v8[Chat_2] = v25
local RobloxGui_2 = v18.RobloxGui
v25 = {uiGroup = v19.MainUIGroup}
local v26 = {uiGroupElementOffset = CFrame.new(0, 0, 0)}
v25.cameraFixedPanelProp = v26
v8[RobloxGui_2] = v25

if isInExperienceUIVREnabled then
    local assign_2 = v12.Object.assign
    v26 = {}
    v26[v18.MoreMenu] = {uiGroup = v19.MenuUIGroup, cameraFixedPanelProp = {uiGroupElementOffset = v4}}
    v26[v18.ChromeSubMenu] = {uiGroup = v19.ChromeSubMenuUIGroup, cameraFixedPanelProp = {uiGroupElementOffset = v6}}
    v26[v18.ToolTipsContainer] = {uiGroup = v19.MainUIGroup, cameraFixedPanelProp = {uiGroupElementOffset = v7}}
    v8 = assign_2(v8, v26)
end

if not isInExperienceUIVREnabled then
    v9 = (CFrame.new(0, -v20.Y * 0.5 - 0.075 - 0.03333333333333333, 0))
        * CFrame.Angles(0, 3.141592653589793, 0)
else
    local new_6 = CFrame.new
    v11 = u71.PANEL_TO_BOTTOMBAR / u62
    v9 = (new_6(0, -1 * Vector2.new(v20.X * 0.5 + v2.X * 0.5 + v11, v20.Y * 0.5 + v2.Y * 0.5 + v11).Y, 0))
        * CFrame.Angles(0, 3.141592653589793, 0)
end

v25 = {}
v25[v18.BottomBar] = v19.MainUIGroup
local MoreMenu_3 = v18.MoreMenu
local MenuUIGroup_2 = if not isInExperienceUIVREnabled then v19.MainUIGroup else v19.MenuUIGroup
v25[MoreMenu_3] = MenuUIGroup_2

if isInExperienceUIVREnabled then
    local assign_3 = v12.Object.assign
    v10 = {}
    v10[v18.Chat] = v19.ChatUIGroup
    v10[v18.ChromeSubMenu] = v19.ChromeSubMenuUIGroup
    v10[v18.ToolTipsContainer] = v19.MainUIGroup
    v25 = assign_3(v25, v10)
end

local u940 = {[v18.BottomBar] = v9, [v18.MoreMenu] = v4}

if isInExperienceUIVREnabled then
    local assign_4 = v12.Object.assign
    local v27 = {[v18.Chat] = v5, [v18.ChromeSubMenu] = v6, [v18.ToolTipsContainer] = v7}
    u940 = assign_4(u940, v27)
end

local function getDragBarOffsetForPanel(a1, a2, a3, a4)
    -- Line: 453
    -- upvalues: u714 (ref), u22 (val), u71 (val), u940 (ref), u152 (val), u62 (val)
    -- types: a1: string, a2: userdata?, a3: boolean?, a4: number?
    local partSize

    if not a2 then
        local spatialPanelProps = u714[a1].spatialPanelProps
        partSize = if not spatialPanelProps then u22 else spatialPanelProps.partSize
    else
        partSize = a2
    end

    local PANEL_TO_DRAGBAR = u71.PANEL_TO_DRAGBAR

    if a4 then
        PANEL_TO_DRAGBAR = PANEL_TO_DRAGBAR + a4
    end

    local v1 = u940[a1]

    if a3 == true then
        v1 = v1 * CFrame.Angles(0, -3.141592653589793, 0)
    end

    local new = CFrame.new
    local v2 = PANEL_TO_DRAGBAR / u62

    return v1
        * new(0, -1 * Vector2.new(partSize.X * 0.5 + u152.X * 0.5 + v2, partSize.Y * 0.5 + u152.Y * 0.5 + v2).Y, 0)
end

v10 = {}
v10[v19.MainUIGroup] = (CFrame.new(0, u940[v18.BottomBar].Y - 0.075 - 0.06666666666666667, 0))

if isInExperienceUIVREnabled then
    local assign_5 = v12.Object.assign
    v11 = {}
    v11[v19.MainUIGroup] = (getDragBarOffsetForPanel(v18.BottomBar, v2, true))
    local ChatUIGroup_3 = v19.ChatUIGroup
    local Chat_3 = v18.Chat
    local spatialPanelProps = u714[Chat_3].spatialPanelProps
    local partSize = if not spatialPanelProps then u22 else spatialPanelProps.partSize
    local PANEL_TO_DRAGBAR = u71.PANEL_TO_DRAGBAR
    local v28 = u940[Chat_3]
    local new_9 = CFrame.new
    local v29 = PANEL_TO_DRAGBAR / u62
    v11[ChatUIGroup_3] = v28
        * new_9(0, -1 * Vector2.new(partSize.X * 0.5 + u152.X * 0.5 + v29, partSize.Y * 0.5 + u152.Y * 0.5 + v29).Y, 0)
    local MenuUIGroup_3 = v19.MenuUIGroup
    local MoreMenu_4 = v18.MoreMenu
    local spatialPanelProps_2 = u714[MoreMenu_4].spatialPanelProps
    local partSize_2 = if not spatialPanelProps_2 then u22 else spatialPanelProps_2.partSize
    local PANEL_TO_DRAGBAR_2 = u71.PANEL_TO_DRAGBAR
    v28 = u940[MoreMenu_4]
    local new_10 = CFrame.new
    v29 = PANEL_TO_DRAGBAR_2 / u62
    v11[MenuUIGroup_3] = v28
        * new_10(0, -1 * Vector2.new(partSize_2.X * 0.5 + u152.X * 0.5 + v29, partSize_2.Y * 0.5 + u152.Y * 0.5 + v29).Y, 0)
    local ChromeSubMenuUIGroup = v19.ChromeSubMenuUIGroup
    local ChromeSubMenu_3 = v18.ChromeSubMenu
    local spatialPanelProps_3 = u714[ChromeSubMenu_3].spatialPanelProps
    local partSize_3 = if not spatialPanelProps_3 then u22 else spatialPanelProps_3.partSize
    local PANEL_TO_DRAGBAR_3 = u71.PANEL_TO_DRAGBAR
    v28 = u940[ChromeSubMenu_3] * CFrame.Angles(0, -3.141592653589793, 0)
    local new_11 = CFrame.new
    v29 = PANEL_TO_DRAGBAR_3 / u62
    v11[ChromeSubMenuUIGroup] = v28
        * new_11(0, -1 * Vector2.new(partSize_3.X * 0.5 + u152.X * 0.5 + v29, partSize_3.Y * 0.5 + u152.Y * 0.5 + v29).Y, 0)
    v10 = assign_5(v10, v11)
end

return {
    BOTTOM_BAR_BASE_PART_SIZE = 0.15,
    SPATIAL_TOOLTIP_SPACING = 2,
    SpatialUIType = v17,
    SpatialUIGroupType = v19,
    PanelType = v18,
    DEFAULT_VR_PANEL_SIZE = Vector2.new(10, 10),
    VR_PANEL_RESOLUTION_MULTIPLIER = u62,
    COMPAT_PANEL_PROPS_MAP = u714,
    SPATIAL_PANEL_POSITION_PROPS_MAP = v8,
    ROACT_PANEL_UIGROUP_MAP = v25,
    ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP = u940,
    UIGROUP_DRAGBAR_OFFSET_MAP = v10,
    UIGROUP_INITITIAL_ROTATION_MAP = v3,
    DRAG_BAR_SIZE = u152,
    BOTTOM_BAR_SIZE = v2,
}