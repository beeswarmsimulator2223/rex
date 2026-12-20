-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.UserGui
-- Decompile time: 16.31 ms

local PanelType, UIManager, u228
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local VRService = game:GetService("VRService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")

game:GetService("GamepadService")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui.RobloxGui
local Modules = RobloxGui:WaitForChild("Modules")
local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local VirtualKeyboard = require(RobloxGui.Modules.VR.VirtualKeyboard)
local InGameMenuConstants = require(RobloxGui.Modules.InGameMenuConstants)
local IsSpatialRobloxGuiEnabled = require(RobloxGui.Modules.VR.IsSpatialRobloxGuiEnabled)
local CorePackages_2 = game:GetService("CorePackages")
local VRConstants = require(CorePackages_2.Workspace.Packages.VrCompatibility).VRConstants

game:GetService("UserInputService")
game:GetService("RunService")

local isInExperienceUIVREnabled = require(CorePackages_2.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled

if not require(CorePackages_2.Workspace.Packages.SharedFlags).FFlagEnableUIManagerPackgify then
    local UIManager_2 = Modules:WaitForChild("UIManager")
    PanelType = require(UIManager_2.Constants).PanelType
    UIManager = require(UIManager_2.UIManager)
else
    local VrSpatialUi = require(CorePackages_2.Workspace.Packages.VrSpatialUi)
    PanelType = VrSpatialUi.Constants.PanelType
    UIManager = VrSpatialUi.UIManager
end

local u130 = (require(RobloxGui.Modules.Flags.GetFIntVRScaleGuiDistance) or 100)() * 0.01
local v1 = game:DefineFastFlag("FixVRActionBinding", false)
local u142 = game:DefineFastFlag("FixUserGuiRenderingAfterVRDisabled", false)

if not VRService.VREnabled then
    warn("UserGui should not be required while not in VR")
    return nil
end

VRService.QuestDisplayRefreshRate = 90
local u150 = {
    ModuleName = "UserGui",
    KeepVRTopbarOpen = false,
    VRIsExclusive = false,
    VRClosesNonExclusive = false,
    SetVisible = nil,
}

VRHub:RegisterModule(u150)
Vector2.new(4, 3)

local u170 = Vector2.new(2.66 * u130, 2 * u130)
local u171 = false
local u175 = Panel3D.Get(u150.ModuleName)

u175:SetType(Panel3D.Type.NewStandard)

local Part = u175:GetPart()
Part.CanQuery = false
local v2 = Vector2.new(2.7978, 2.09835)

u175:ResizeStuds(v2.x, v2.y, 128)
u175:SetVisible(false)

if not IsSpatialRobloxGuiEnabled then
    u228 = Panel3D.Get(VRConstants.PositionLockedPanelName)
    local PositionLocked = Panel3D.Type.PositionLocked

    u228:SetType(PositionLocked)
else
    u228 = Panel3D.Get(VRConstants.PositionLockedPanelName)
    config = {}
    local v3 = {panelType = PanelType.RobloxGui}
    local _config = config
    _config.uiManagerPanelPart = (UIManager.getInstance()):createUI(v3).panelObject
    local UIManagerManaged = Panel3D.Type.UIManagerManaged
    local _config_2 = config

    u228:SetType(UIManagerManaged, _config_2)
end

local Part_2 = u228:GetPart()
Part_2.CanQuery = false
local x_2 = u170.x
local y_2 = u170.y

u228:ResizeStuds(x_2, y_2, 128)
u228:SetVisible(false)

u228.showCursor = true
VRHub.ModuleOpened.Event:connect(function(a1) -- Line: 106; upvalues: u150 (val), VRHub (val), u175 (val)
    if a1 ~= u150.ModuleName
        and VRHub:GetModule(a1).VRClosesNonExclusive
        and u175:IsVisible() then
        u150:SetVisible(false, nil)
    end
end)

local u260 = false
local u261 = false

function u150.SetVisible(a1, a2, a3)
    -- Line: 118
    -- upvalues: u261 (ref), VRHub (val), u150 (val), u260 (ref), IsSpatialRobloxGuiEnabled (val), CoreGui (val)
    u261 = a2

    if a3 then
        a3:SetVisible(u261)
    end

    if not u261 then
        VRHub:FireModuleClosed(u150.ModuleName)
    else
        VRHub:FireModuleOpened(u150.ModuleName)
    end

    local v1 = u261 and not u260

    if IsSpatialRobloxGuiEnabled then
        local Back = Enum.NormalId.Back
        CoreGui:SetUserGuiRendering(true, v1 and a3 and a3:GetPart() or nil, Back)

        return
    end

    local Front = Enum.NormalId.Front
    CoreGui:SetUserGuiRendering(true, v1 and a3 and a3:GetPart() or nil, Front)
end

function u150.IsVisible(a1) -- Line: 139; upvalues: u261 (ref)
    return u261
end

function u150:Update() -- Line: 143; upvalues: u261 (ref)
    self:SetVisible(u261)
end

local function onGuiSelection()
    -- Line: 148
    -- upvalues: u142 (val), VRService (val), VRHub (val), u150 (val), u228 (ref), u130 (val), u171 (ref), u170 (val)
    -- upvalues: GuiService (val)
    if u142 and not VRService.VREnabled then
        return
    end

    VRHub.LaserPointer:updateInputUserCFrame()

    if not VRHub.ShowTopBar then
        u228:StartLerp(u170 * 0.25)
        u150:SetVisible(false, u228)

        GuiService.SelectedObject = nil
        u171 = false

        return
    end

    u150:SetVisible(true, u228)

    u228.initialCFLerp = 1
    u228:ForcePositionUpdate(true)

    u228.distance = 2.5 * u130

    if u171 then
        return
    end

    u228:StartLerp(u170)

    u171 = true
end

VRHub.ShowTopBarChanged.Event:connect(onGuiSelection)
;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(onGuiSelection)
VRService.UserCFrameEnabled:Connect(onGuiSelection)

GuiService.PurchasePromptShown:Connect(function() -- Line: 181; upvalues: VRHub (val)
    if not VRHub.ShowTopBar then
        VRHub:SetShowTopBar(true)
    end
end)

local function onGuiSelectedObjectChanged(a1) -- Line: 188; upvalues: GuiService (val), VRHub (val)
    if GuiService.SelectedObject then
        if not VRHub.ShowTopBar then
            VRHub:SetShowTopBar(true)
        end
    elseif GuiService.SelectedCoreObject and not VRHub.ShowTopBar then
        VRHub:SetShowTopBar(true)
    end

    GuiService.SelectedObject = nil
    GuiService.SelectedCoreObject = nil
end

;(GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(onGuiSelectedObjectChanged)
;(GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(onGuiSelectedObjectChanged)

local InGameMenu = require(RobloxGui.Modules.InGameMenu)

local function onVRMenuClicked(a1)
    -- Line: 201
    -- upvalues: VRHub (val), RbxAnalyticsService (val), InGameMenu (val), InGameMenuConstants (val)
    if a1 == "OpenVRMenu" then
        if VRHub.ShowTopBar then
            VRHub:SetShowTopBar(false)
            InGameMenu.closeInGameMenu()
            RbxAnalyticsService:ReportCounter("VR-BindAction-ToggleGui-Off")
        else
            VRHub:SetShowTopBar(true)
            RbxAnalyticsService:ReportCounter("VR-BindAction-ToggleGui-On")
        end
    end

    if a1 == "OpenIGMenu" then
        if not VRHub.ShowTopBar then
            VRHub:SetShowTopBar(true)
        end

        if not InGameMenu.getOpen() then
            InGameMenu.openInGameMenu(InGameMenuConstants.MainPagePageKey)
        end
    end
end

local function handleAction(a1, a2, a3) -- Line: 226; upvalues: onVRMenuClicked (val)
    if a2 == Enum.UserInputState.Begin then
        onVRMenuClicked(a1)
    end
end

if isInExperienceUIVREnabled then
    local InputHandlers = require(CorePackages_2.Packages.InputHandlers)
    local u335 = false
    local u336 = false

    function u150.isInputNeededForOpenVRMenu(a1, a2) -- Line: 237
        return a2.KeyCode == Enum.KeyCode.ButtonSelect
    end

    function u150.getOpenVRMenuHandler(a1)
        -- Line: 241
        -- upvalues: InputHandlers (val), u335 (ref), u336 (ref), UIManager (ref), VRHub (val)
        -- upvalues: RbxAnalyticsService (val), InGameMenu (val)
        local u8 = InputHandlers.handleInput({
            onPress = function() -- Line: 243; upvalues: u335 (upval), u336 (upval)
                u335 = true
                u336 = false
            end,
            hold = {
                durationSeconds = 1,
                allowReleaseAfterHold = true,
                onComplete = function() -- Line: 249; upvalues: u336 (upval), UIManager (upval)
                    u336 = true
                    UIManager.getInstance():resetDragAndDrop()
                end,
            },
            onRelease = function()
                -- Line: 255
                -- upvalues: u336 (upval), VRHub (upval), RbxAnalyticsService (upval), InGameMenu (upval), u335 (upval)
                if not u336 then
                    if VRHub.ShowTopBar then
                        VRHub:SetShowTopBar(false)
                        InGameMenu.closeInGameMenu()
                        RbxAnalyticsService:ReportCounter("VR-BindAction-ToggleGui-Off")
                    else
                        VRHub:SetShowTopBar(true)
                        RbxAnalyticsService:ReportCounter("VR-BindAction-ToggleGui-On")
                    end
                end

                u335 = false
                u336 = false
            end,
        })
        return function(a1, a2, a3) -- Line: 263; upvalues: u8 (val)
            u8({eventData = {UserInputState = a2}})
        end
    end
end

if v1 then
    if not isInExperienceUIVREnabled then
        ContextActionService:BindCoreAction("OpenVRMenu", handleAction, false, Enum.KeyCode.ButtonSelect)
    else
        ContextActionService:BindCoreAction("OpenVRMenu", u150:getOpenVRMenuHandler(), false, Enum.KeyCode.ButtonSelect)
    end
elseif not isInExperienceUIVREnabled then
    ContextActionService:BindAction("OpenVRMenu", handleAction, false, Enum.KeyCode.ButtonSelect)
elseif not isInExperienceUIVREnabled then
    ContextActionService:BindCoreAction("OpenVRMenu", handleAction, false, Enum.KeyCode.ButtonSelect)
else
    ContextActionService:BindCoreAction("OpenVRMenu", u150:getOpenVRMenuHandler(), false, Enum.KeyCode.ButtonSelect)
end

ContextActionService:BindAction("OpenIGMenu", handleAction, false, Enum.KeyCode.ButtonStart)

local function OnVREnabledChanged()
    -- Line: 290
    -- upvalues: VRService (val), u175 (val), CoreGui (val), u150 (val), u228 (ref), VRHub (val)
    if not VRService.VREnabled then
        u175:SetVisible(false)
        CoreGui:SetUserGuiRendering(false, nil, Enum.NormalId.Front)

        return
    end

    u150:SetVisible(false, u175)
    u150:SetVisible(true, u228)
    VRHub:SetShowTopBar(true)
end

;(VRService:GetPropertyChangedSignal("VREnabled")):connect(OnVREnabledChanged)
OnVREnabledChanged()

VirtualKeyboard.OpenedEvent:connect(function() -- Line: 303; upvalues: u260 (ref), u150 (val)
    u260 = true
    u150:Update()
end)

VirtualKeyboard.ClosedEvent:connect(function() -- Line: 308; upvalues: u260 (ref), u150 (val)
    u260 = false
    u150:Update()
end)

VRHub:SetShowTopBar(true)
onGuiSelection()

function u150.getPanel(a1) -- Line: 316; upvalues: u228 (ref)
    return u228
end

return u150