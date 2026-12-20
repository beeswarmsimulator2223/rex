-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.SettingsUIDelegate
-- Decompile time: 14.40 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Observable = require(CorePackages.Workspace.Packages.Observable)
local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
local PanelType = VrSpatialUi.Constants.PanelType
local UIManager = VrSpatialUi.UIManager
local Theme = require(script.Parent.Theme)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local InGameMenu = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.InGameMenu

require(CorePackages.Packages.UIBlox)

local GetStyleTokens = require(RobloxGui.Modules.Chrome.ChromeShared.Utility.GetStyleTokens)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local EngineFeature = game:GetEngineFeature("CoreScriptVersionEnabled")
local u70 = game:DefineFastInt("SpatialUIDarkenBackgroundTransparency", 0)
local u76 = game:DefineFastInt("SpatialUIVersionTextSizeScaled", 1400)
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local FFlagSpatialUIFixMenuPanelChatExclusive = require(RobloxGui.Modules.Settings.Flags.FFlagSpatialUIFixMenuPanelChatExclusive)
local u94 = game:DefineFastFlag("SpatialUIFixGameInviteChatExclusive", false)
local u95 = {HUB_BAR_WIDTH = InGameMenu.HubBarWidth}
u95.ASPECT_RATIO = InGameMenu.HubBarWidth / InGameMenu.PageMaxHeight
local u100 = nil

local function v1() -- Line: 34; upvalues: u100 (ref), GetStyleTokens (val)
    if u100 == nil then
        u100 = GetStyleTokens()
    end

    return u100
end

local function setFieldWithBackup(a1, a2, a3, a4) -- Line: 41; types: a1: table, a2: table?, a3: string
    if a2 ~= nil then
        a2[a3] = a1[a3]
        a1[a3] = a4
    end
end

local function restoreFieldFromBackup(a1, a2, a3) -- Line: 54; types: a1: table, a2: table?, a3: string
    if a2 ~= nil then
        a1[a3] = a2[a3]
    end
end

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 63; upvalues: u104 (val)
    local v1 = {
        _vrEnabled = false,
        _settingsHub = a1,
        _windowsVisibilityValues = {},
        _windowsDisconnectCallbacks = {},
        _originalVersionTextSizes = {},
    }
    setmetatable(v1, u104)

    return v1
end

function u104.enableVR(a1)
    -- Line: 81
    -- upvalues: PanelType (val), UIManager (val), Observable (val), Create (val), Theme (val), CorePackages (val)
    -- upvalues: RobloxGui (val)
    local v1 = {
        panelType = PanelType.MoreMenu,
        screenGuiProps = {
            Name = "MoreMenu",
            ResetOnSpawn = false,
            DisplayOrder = -1,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
    }
    local v2 = UIManager.getInstance():createUI(v1)

    if v2 == nil then
        return
    end

    local panelObject = v2.panelObject
    local u19 = Observable.ObservableValue.new(a1._settingsHub.Visible)
    a1._surfaceGuiEnabledConnection = u19:connect(function() -- Line: 97; upvalues: panelObject (val), u19 (val)
        panelObject.Enabled = u19:get()
    end)

    a1:connectWindowsVisibility(u19)
    ;(UIManager.getInstance()):connectPanelVisibility(PanelType.MoreMenu, u19)

    a1._originalShieldConfig = {}
    local ClippingShield = a1._settingsHub.ClippingShield
    local _originalShieldConfig = a1._originalShieldConfig

    if _originalShieldConfig ~= nil then
        _originalShieldConfig.Parent = ClippingShield.Parent
        ClippingShield.Parent = panelObject
    end

    local ClippingShield_2 = a1._settingsHub.ClippingShield
    local _originalShieldConfig_2 = a1._originalShieldConfig
    local v3 = UDim2.new(1, 0, 1, 0)

    if _originalShieldConfig_2 ~= nil then
        _originalShieldConfig_2.Size = ClippingShield_2.Size
        ClippingShield_2.Size = v3
    end

    local ClippingShield_3 = a1._settingsHub.ClippingShield
    local _originalShieldConfig_3 = a1._originalShieldConfig
    v3 = UDim2.new(0, 0, 0, 0)

    if _originalShieldConfig_3 ~= nil then
        _originalShieldConfig_3.Position = ClippingShield_3.Position
        ClippingShield_3.Position = v3
    end

    if a1._settingsHub.DarkenBackground then
        a1._backgroundUICorner = Create("UICorner")({
            CornerRadius = Theme.MenuContainerCornerRadius,
            Parent = a1._settingsHub.DarkenBackground,
        })
    end

    a1._vrEnabled = true

    if a1._topBarConnection == nil then
        local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
        local u90 = Observable.ObservableValue.new(VRHub.ShowTopBar)
        a1._topBarConnection = VRHub.ShowTopBarChanged.Event:connect(function()
            -- Line: 118
            -- upvalues: u90 (val), VRHub (val)
            u90:set(VRHub.ShowTopBar)
        end)

        UIManager.getInstance():connectTopBarVisibility(u90)

        local Chrome = RobloxGui.Modules.Chrome
        local Service = require(Chrome.ChromeShared.Service)

        ;(Service:onTriggerVRToggleButton()):connect(function(a1) -- Line: 125; upvalues: VRHub (val)
            VRHub:SetShowTopBar(a1)
        end)

        Service:connectTopBarVisibility(u90)
    end

    a1:setVersionTextSize()
end

function u104.isInputEventNeededBySettings(a1, a2, a3, a4) -- Line: 133; upvalues: RobloxGui (val)
    if a1._vrEnabled then
        if a1._userGui == nil then
            a1._userGui = require(RobloxGui.Modules.VR.UserGui)
        end

        if a1._userGui:isInputNeededForOpenVRMenu(a4) then
            if a1._openVRMenuHandler == nil then
                a1._openVRMenuHandler = a1._userGui:getOpenVRMenuHandler()
            end

            a1._openVRMenuHandler(a2, a3, a4)

            return false
        end

        if a4.KeyCode == Enum.KeyCode.Thumbstick2 then
            return true
        end
    end

    return false
end

function u104.disableVR(a1) -- Line: 154; upvalues: UIManager (val), PanelType (val)
    if not a1._vrEnabled then
        return
    end

    local ClippingShield = a1._settingsHub.ClippingShield
    local _originalShieldConfig = a1._originalShieldConfig

    if _originalShieldConfig ~= nil then
        ClippingShield.Parent = _originalShieldConfig.Parent
    end

    local ClippingShield_2 = a1._settingsHub.ClippingShield
    local _originalShieldConfig_2 = a1._originalShieldConfig

    if _originalShieldConfig_2 ~= nil then
        ClippingShield_2.Size = _originalShieldConfig_2.Size
    end

    local ClippingShield_3 = a1._settingsHub.ClippingShield
    local _originalShieldConfig_3 = a1._originalShieldConfig

    if _originalShieldConfig_3 ~= nil then
        ClippingShield_3.Position = _originalShieldConfig_3.Position
    end

    a1._originalShieldConfig = nil

    if a1._backgroundUICorner then
        a1._backgroundUICorner.Parent = nil
        a1._backgroundUICorner = nil
    end

    if a1._surfaceGuiEnabledConnection ~= nil then
        a1._surfaceGuiEnabledConnection:disconnect()
    end

    a1._openVRMenuHandler = nil
    a1:disconnectWindowsVisibility()
    ;(UIManager.getInstance()):disconnectPanelVisibility(PanelType.MoreMenu)
    a1:restoreVersionTextSize()

    a1._vrEnabled = false
end

function u104.getAspectRatio(a1) -- Line: 176; upvalues: UIManager (val), PanelType (val), u95 (val)
    if not a1._vrEnabled then
        return u95.ASPECT_RATIO
    end

    local v1 = (UIManager.getInstance()):getPanelSizeInPixel(PanelType.MoreMenu)

    return v1.X / v1.Y
end

function u104.getHubBarSize(a1) -- Line: 185; upvalues: Theme (val), UIManager (val), PanelType (val), u95 (val)
    if not a1._vrEnabled then
        return u95.HUB_BAR_WIDTH
    end

    local v1 = Theme.HubPadding()
    local v2 = 0

    if v1 and v1.PaddingLeft then
        v2 = v2 + v1.PaddingLeft.Offset
    end

    if v1 and v1.PaddingRight then
        v2 = v2 + v1.PaddingRight.Offset
    end

    return (UIManager.getInstance()):getPanelSizeInPixel(PanelType.MoreMenu).X - v2
end

function u104.getMenuContainerPositionOverride(a1) -- Line: 202
    if a1._vrEnabled then
        return {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
        }
    end

    return nil
end

function u104.getFullScreenSize(a1) -- Line: 215; upvalues: UIManager (val), PanelType (val), RobloxGui (val)
    if a1._vrEnabled then
        return (UIManager.getInstance()):getPanelSizeInPixel(PanelType.MoreMenu).Y
    end

    return RobloxGui.AbsoluteSize.y
end

function u104.getDarkBackgroundTheme(a1)
    -- Line: 224
    -- upvalues: u100 (ref), GetStyleTokens (val), u70 (val), Theme (val)
    if not a1._vrEnabled then
        return {
            Color = Theme.color("DarkenBackground"),
            Transparency = Theme.transparency("DarkenBackground"),
        }
    end

    if u100 == nil then
        u100 = GetStyleTokens()
    end

    return {
        Color = u100.Color.OverMedia.OverMedia_100.Color3,
        Transparency = math.min(math.max(u70, 0), 100) / 100,
    }
end

function u104:updatePanelVisibility(a2)
    -- Line: 240
    -- upvalues: InExperienceUIVRIXP (val), FFlagSpatialUIFixMenuPanelChatExclusive (val), ChatSelector (val)
    -- upvalues: PanelType (val)
    for i, j in self._windowsVisibilityValues do
        if j then
            if InExperienceUIVRIXP:isMovePanelToCenter() and FFlagSpatialUIFixMenuPanelChatExclusive then
                ChatSelector:HideTemp(PanelType.MoreMenu, true)
            end

            a2:set(true)

            return
        end
    end

    if InExperienceUIVRIXP:isMovePanelToCenter() and FFlagSpatialUIFixMenuPanelChatExclusive then
        ChatSelector:HideTemp(PanelType.MoreMenu, false)
    end

    a2:set(false)
end

local function u115(a1)
    -- Line: 257
    -- upvalues: CorePackages (val), InExperienceUIVRIXP (val), u94 (val), ChatSelector (val)
    local u13 = (require(CorePackages.Workspace.Packages.GameInvite)).GameInviteModalManager.ToggleGameInviteModalEvent.Event:Connect(function(a1_2)
        -- Line: 260
        -- upvalues: a1 (val), InExperienceUIVRIXP (upval), u94 (upval), ChatSelector (upval)
        a1("GameInvite", a1_2)

        if InExperienceUIVRIXP:isMovePanelToCenter() and u94 then
            if a1_2 then
                ChatSelector:HideTemp("SettingsMenu", true)
                return
            end

            ChatSelector:HideTemp("SettingsMenu", false)
        end
    end)
    return function() -- Line: 272; upvalues: u13 (ref)
        if u13 then
            u13:Disconnect()

            u13 = nil
        end
    end
end

local function u116(a1) -- Line: 280
    local GuiService = game:GetService("GuiService")
    local u10 = GuiService.InspectPlayerFromUserIdWithCtxRequest:Connect(function() -- Line: 283; upvalues: a1 (val)
        a1("InspectAndBuy", true)
    end)
    local u15 = GuiService.CloseInspectMenuRequest:Connect(function() -- Line: 286; upvalues: a1 (val)
        a1("InspectAndBuy", false)
    end)
    local u20 = GuiService.InspectMenuEnabledChangedSignal:Connect(function(a1_2) -- Line: 289; upvalues: a1 (val)
        if not a1_2 then
            a1("InspectAndBuy", false)
        end
    end)

    return function() -- Line: 295; upvalues: u10 (ref), u15 (ref), u20 (ref)
        if u10 then
            u10:Disconnect()

            u10 = nil
        end

        if u15 then
            u15:Disconnect()

            u15 = nil
        end

        if u20 then
            u20:Disconnect()

            u20 = nil
        end
    end
end

function u104:connectWindowsVisibility(a2) -- Line: 311; upvalues: u115 (val), u116 (val)
    for i, j in {
        function(a1) -- Line: 317; upvalues: self (val)
            local u7 = self._settingsHub.SettingsShowSignal:connect(function(a1_2) -- Line: 318; upvalues: a1 (val)
                a1("SettingsHub", a1_2)
            end)
            return function() -- Line: 322; upvalues: u7 (ref)
                if u7 then
                    u7:Disconnect()

                    u7 = nil
                end
            end
        end,
        u115,
        u116,
    } do
        table.insert(
            self._windowsDisconnectCallbacks,
            (j(function(a1, a2_2) -- Line: 312; upvalues: self (val), a2 (val); types: a1: string, a2_2: boolean
                self._windowsVisibilityValues[a1] = a2_2
                self:updatePanelVisibility(a2)
            end))
        )
    end
end

function u104:disconnectWindowsVisibility() -- Line: 342
    for i, j in self._windowsDisconnectCallbacks do
        j()
    end

    self._windowsDisconnectCallbacks = {}
    self._windowsVisibilityValues = {}
end

function u104.isOpenCloseAnimationAllowed(a1) -- Line: 350
    if a1._vrEnabled then
        return false
    end

    return true
end

function u104.getMenuContainerExtraSpace(a1) -- Line: 358
    if not a1._vrEnabled then
        return 0
    end

    local MenuContainerPadding = a1._settingsHub.MenuContainerPadding

    return MenuContainerPadding.PaddingTop.Offset + MenuContainerPadding.PaddingBottom.Offset
end

local function refreshVersionTextLabelSize(a1) -- Line: 367; upvalues: EngineFeature (val); types: a1: userdata
    local v1 = UDim2.new(0.2, -6, 1, 0)
    a1.Size = if not EngineFeature then v1 else UDim2.new(0, a1.TextBounds.X + 6, 1, 0)
end

function u104:setVersionTextSize() -- Line: 373; upvalues: Theme (val), u76 (val), EngineFeature (val)
    local v1, v2
    local v3 = self._settingsHub.VersionContainer:GetChildren()
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        if j:IsA("TextLabel") then
            self._originalVersionTextSizes[j] = j.TextSize
            j.TextSize = Theme.textSize(u76 / 100)
            v1 = UDim2.new(0.2, -6, 1, 0)
            v2 = if not EngineFeature then v1 else UDim2.new(0, j.TextBounds.X + 6, 1, 0)
            j.Size = v2
        end
    end
end

function u104:restoreVersionTextSize() -- Line: 384; upvalues: EngineFeature (val)
    local v1, v2
    local v3 = self._settingsHub.VersionContainer:GetChildren()
    local v4 = nil
    local v5 = nil
    local v6 = self

    for i, j in v3, v4, v5 do
        if j:IsA("TextLabel") and v6._originalVersionTextSizes[j] then
            j.TextSize = v6._originalVersionTextSizes[j]
            v1 = UDim2.new(0.2, -6, 1, 0)
            v2 = if not EngineFeature then v1 else UDim2.new(0, j.TextBounds.X + 6, 1, 0)
            j.Size = v2
            v6._originalVersionTextSizes[j] = nil
        end
    end

    v6._originalVersionTextSizes = {}
end

return u104