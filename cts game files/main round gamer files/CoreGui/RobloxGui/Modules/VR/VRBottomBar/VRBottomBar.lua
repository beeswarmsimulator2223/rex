-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRBottomBar.VRBottomBar
-- Decompile time: 45.12 ms

local Constants_3, PanelType, UIManager, registerRoactPanel
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

game:GetService("TelemetryService")

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local VRService = game:GetService("VRService")
local Cryo = require(CorePackages.Packages.Cryo)
local Otter = require(CorePackages.Packages.Otter)
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local BaseMenu = UIBlox.App.Menu.BaseMenu
local SystemBar = UIBlox.App.Navigation.SystemBar
local Placement = UIBlox.App.Navigation.Enum.Placement
local Panel3D = UIBlox.Core.VR.Panel3D
local Constants = UIBlox.Core.VR.Constants
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local VRUtil = require(CorePackages.Workspace.Packages.VrCommon).VRUtil
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection

if not require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableUIManagerPackgify then
    local UIManager_2 = RobloxGui:WaitForChild("Modules"):WaitForChild("UIManager")
    PanelType = require(UIManager_2.Constants).PanelType
    registerRoactPanel = require(UIManager_2.registerRoactPanel)
    UIManager = require(UIManager_2.UIManager)
    Constants_3 = require(UIManager_2.Constants)
else
    local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
    Constants_3 = VrSpatialUi.Constants
    PanelType = Constants_3.PanelType
    registerRoactPanel = VrSpatialUi.registerRoactPanel
    UIManager = VrSpatialUi.UIManager
end

local InGameMenuConstants = require(RobloxGui.Modules.InGameMenuConstants)
local GameSettings = UserSettings().GameSettings
local InGameMenuInit = require(RobloxGui.Modules.InGameMenuInit)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local v1 = Roact.PureComponent:extend("TopBarApp")
local VRBarSeparator = require(script.Parent.VRBarSeparator)
local VRBarVoiceIcon = require(script.Parent.VRBarVoiceIcon)
local VRBottomBarAnalytics = require(script.Parent.VRBottomBarAnalytics)
local VRBottomBarType = require(script.Parent.VRBottomBarType)
local EmotesMenuMaster = require(RobloxGui.Modules.EmotesMenu.EmotesMenuMaster)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local Backpack = if not FFlagEnableNewBackpack then
    require(RobloxGui.Modules.BackpackScript)
else
    require(CorePackages.Workspace.Packages.Backpack)
local PlayerListManager = require(RobloxGui.Modules.PlayerList.PlayerListManager)
local StarterPlayer = game:GetService("StarterPlayer")
local EngineFeature = game:GetEngineFeature("EnableVRBottomBarWorksBehindObjects")
local FFlagVRBottomBarDebugPositionConfig = require(RobloxGui.Modules.Flags.FFlagVRBottomBarDebugPositionConfig)
local FIntVRBottomBarPositionOffsetVerticalNumber = require(RobloxGui.Modules.Flags.FIntVRBottomBarPositionOffsetVerticalNumber)
local FIntVRBottomBarPositionOffsetDepthNumber = require(RobloxGui.Modules.Flags.FIntVRBottomBarPositionOffsetDepthNumber)
local IsSpatialRobloxGuiEnabled = require(RobloxGui.Modules.VR.IsSpatialRobloxGuiEnabled)
local SplashScreenManager = require(CorePackages.Workspace.Packages.SplashScreenManager).SplashScreenManager
local u299 = (require(RobloxGui.Modules.Flags.GetFIntVRScaleGuiDistance) or 100)() * 0.01
local u305 = game:DefineFastFlag("FixVRBottomBarAnalytics", false)

local function safeRequire(a1) -- Line: 102
    local success, err = pcall(require, a1)

    if success then
        return err
    end

    warn("Failure to Start CoreScript module " .. a1.Name .. ".\n" .. err)
end

local u307 = {}
u307.Y = FIntVRBottomBarPositionOffsetVerticalNumber / 100
u307.Z = FIntVRBottomBarPositionOffsetDepthNumber / 100
local v2 = 0.2 + u307.Z / 10
local u314 = {Default = {dampingRatio = 1, frequency = 4.5}, Slower = {dampingRatio = 1, frequency = 0.66}}
local u317 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_menu.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_menu.png",
}

function u317.onActivated()
    -- Line: 137
    -- upvalues: VRHub (val), InGameMenuInit (val), InGameMenuConstants (val), u305 (val), VRBottomBarAnalytics (val)
    -- upvalues: VRBottomBarType (val), RbxAnalyticsService (val)
    VRHub:SetShowTopBar(true)

    if InGameMenuInit.getOpen() then
        InGameMenuInit.closeInGameMenu()
    else
        InGameMenuInit.openInGameMenu(InGameMenuConstants.MainPagePageKey)
        VRHub:SetShowMoreMenu(false)
    end

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.MainMenu,
            isToggleOn = InGameMenuInit.getOpen(),
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-MainMenu")
end

local u333 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_maximize.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_minimize.png",
}

function u333.onActivated()
    -- Line: 161
    -- upvalues: VRHub (val), InGameMenuInit (val), u305 (val), VRBottomBarAnalytics (val), VRBottomBarType (val)
    -- upvalues: RbxAnalyticsService (val)
    if VRHub.ShowTopBar then
        VRHub:SetShowTopBar(false)
        InGameMenuInit.closeInGameMenu()
    else
        VRHub:SetShowTopBar(false)
        VRHub:SetShowTopBar(true)
    end

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.ToggleGui,
            isToggleOn = VRHub.ShowTopBar,
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-ToggleGui")
end

local u335 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon__backpack.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon__backpack.png",
}

function u335.onActivated()
    -- Line: 186
    -- upvalues: FFlagEnableNewBackpack (val), VRHub (val), Features (val), u305 (val), VRBottomBarAnalytics (val)
    -- upvalues: VRBottomBarType (val), Backpack (val), RbxAnalyticsService (val)
    if not FFlagEnableNewBackpack then
        if VRHub.ShowTopBar then
            Backpack.OpenClose()
        else
            VRHub:SetShowTopBar(true)

            if not Backpack.IsOpen then
                Backpack.OpenClose()
            end
        end

        if u305 then
            VRBottomBarAnalytics.sendEventToTelemetryV2({
                integrationId = VRBottomBarType.ButtomName.Inventory,
                isToggleOn = Backpack.IsOpen,
                source = VRBottomBarType.Source.MoreSubMenu,
            })
        end
    else
        if VRHub.ShowTopBar then
            Features.toggleVisibility(Features.FeatureName.Backpack)
        else
            VRHub:SetShowTopBar(true)
            Features.setVisibility(Features.FeatureName.Backpack, true)
        end

        if u305 then
            VRBottomBarAnalytics.sendEventToTelemetryV2({
                integrationId = VRBottomBarType.ButtomName.Inventory,
                isToggleOn = Features.getVisibility(Features.FeatureName.Backpack),
                source = VRBottomBarType.Source.MoreSubMenu,
            })
        end
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-Backpack")
end

local u341 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_leaderboard.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_leaderboard.png",
}

function u341.onActivated()
    -- Line: 226
    -- upvalues: VRHub (val), PlayerListManager (val), u305 (val), VRBottomBarAnalytics (val), VRBottomBarType (val)
    -- upvalues: RbxAnalyticsService (val)
    if VRHub.ShowTopBar then
        PlayerListManager:SetVisibility(not (PlayerListManager:GetSetVisible()))
    else
        VRHub:SetShowTopBar(true)

        if not PlayerListManager:GetSetVisible() then
            PlayerListManager:SetVisibility(true)
        end
    end

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.Leaderboard,
            isToggleOn = PlayerListManager:GetSetVisible(),
            source = VRBottomBarType.Source.MoreSubMenu,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-PlayerList")
end

local u343 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_emote.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_emote.png",
}

function u343.onActivated()
    -- Line: 252
    -- upvalues: VRHub (val), EmotesMenuMaster (val), u305 (val), VRBottomBarAnalytics (val), VRBottomBarType (val)
    -- upvalues: RbxAnalyticsService (val)
    if not VRHub.ShowTopBar then
        VRHub:SetShowTopBar(true)

        if not EmotesMenuMaster:isOpen() then
            EmotesMenuMaster:open()
        end
    elseif not EmotesMenuMaster:isOpen() then
        EmotesMenuMaster:open()
    else
        EmotesMenuMaster:close()
    end

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.Emotes,
            isToggleOn = EmotesMenuMaster:isOpen(),
            source = VRBottomBarType.Source.MoreSubMenu,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-Emotes")
end

local u347 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_chat.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_chat.png",
}

function u347.onActivated()
    -- Line: 282
    -- upvalues: VRHub (val), ChatSelector (val), GameSettings (val), u305 (val), VRBottomBarAnalytics (val)
    -- upvalues: VRBottomBarType (val), RbxAnalyticsService (val)
    if VRHub.ShowTopBar then
        ChatSelector:ToggleVisibility()

        GameSettings.ChatVisible = ChatSelector:GetVisibility()
    else
        VRHub:SetShowTopBar(true)

        if not ChatSelector:GetVisibility() then
            ChatSelector:ToggleVisibility()

            GameSettings.ChatVisible = ChatSelector:GetVisibility()
        end
    end

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.Chat,
            isToggleOn = GameSettings.ChatVisible,
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-Chat")
end

local u353 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_safety_on.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_safety_on.png",
}

function u353.onActivated()
    -- Line: 310
    -- upvalues: VRHub (val), u305 (val), VRBottomBarAnalytics (val), VRBottomBarType (val), RbxAnalyticsService (val)
    VRHub:ToggleSafetyBubble()

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.Safety,
            isToggleOn = VRHub.SafetyBubble.enabled,
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-Safety")
end

local u355 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_safety_off.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_safety_off.png",
}

function u355.onActivated()
    -- Line: 328
    -- upvalues: VRHub (val), u305 (val), VRBottomBarAnalytics (val), VRBottomBarType (val), RbxAnalyticsService (val)
    VRHub:ToggleSafetyBubble()

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.Safety,
            isToggleOn = VRHub.SafetyBubble.enabled,
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-Safety")
end

local u357 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_leave.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_leave.png",
}

function u357.onActivated()
    -- Line: 346
    -- upvalues: VRHub (val), InGameMenuInit (val), InGameMenuConstants (val), u305 (val), VRBottomBarAnalytics (val)
    -- upvalues: VRBottomBarType (val), RbxAnalyticsService (val)
    VRHub:SetShowTopBar(true)
    VRHub:SetShowMoreMenu(false)

    if InGameMenuInit then
        if not InGameMenuInit.getOpen() then
            InGameMenuInit.openInGameMenu(InGameMenuConstants.MainPagePageKey)
        end

        InGameMenuInit.openGameLeavePage()
    end

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.Leave,
            isToggleOn = InGameMenuInit.getOpen(),
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-LeaveGame")
end

local u359 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_leave_highlighted.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_leave_highlighted.png",
    onActivated = u357.onActivated,
}
local u361 = {
    iconOn = "rbxasset://textures/ui/MenuBar/icon_more.png",
    iconOff = "rbxasset://textures/ui/MenuBar/icon_more.png",
}

function u361.onActivated()
    -- Line: 378
    -- upvalues: VRHub (val), u305 (val), VRBottomBarAnalytics (val), VRBottomBarType (val), RbxAnalyticsService (val)
    VRHub:SetShowTopBar(true)
    VRHub:SetShowMoreMenu(not VRHub.ShowMoreMenu)

    if u305 then
        VRBottomBarAnalytics.sendEventToTelemetryV2({
            integrationId = VRBottomBarType.ButtomName.MoreSubMenu,
            isToggleOn = VRHub.ShowMoreMenu,
            source = VRBottomBarType.Source.VRBottomBar,
        })
    end

    RbxAnalyticsService:ReportCounter("VR-BottomBar-More")
end

local u363 = {iconComponent = VRBarSeparator}
u363.itemSize = UDim2.new(0, 28, 0, 44)
local u372 = {icon = "rbxasset://textures/ui/MenuBar/icon_emote.png"}
u372.text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Emotes")

function u372.onActivated() -- Line: 402; upvalues: u343 (val), RbxAnalyticsService (val)
    u343.onActivated()
    RbxAnalyticsService:ReportCounter("VR-BottomBar-MoreMenu-Emotes")
end

local u381 = {icon = "rbxasset://textures/ui/MenuBar/icon_leaderboard.png"}
u381.text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Leaderboard")

function u381.onActivated() -- Line: 411; upvalues: u341 (val), RbxAnalyticsService (val)
    u341.onActivated()
    RbxAnalyticsService:ReportCounter("VR-BottomBar-MoreMenu-PlayerList")
end

local u387 = {icon = "rbxasset://textures/ui/MenuBar/icon__backpack.png"}
u387.text = RobloxTranslator:FormatByKey("CoreScripts.TopBar.Inventory")

function u387.onActivated() -- Line: 420; upvalues: u335 (val), RbxAnalyticsService (val)
    u335.onActivated()
    RbxAnalyticsService:ReportCounter("VR-BottomBar-MoreMenu-Backpack")
end

local u393 = {
    text = "Join Voice",
    iconOn = Images["icons/controls/publicAudioJoin"],
    iconOff = Images["icons/controls/publicAudioJoin"],
}

function u393.onActivated()
    -- Line: 430
    -- upvalues: default (val), Constants_2 (val), VRBottomBarAnalytics (val), VRBottomBarType (val)
    default.pendingConnectionSource = Constants_2.VOICE_CONNECTION_SOURCE.IN_EXPERIENCE
    default:JoinVoice()

    VRBottomBarAnalytics.sendEventToTelemetryV2({
        integrationId = VRBottomBarType.ButtomName.JoinVoice,
        isToggleOn = default:ShouldShowJoinVoice(),
        source = VRBottomBarType.Source.VRBottomBar,
    })
end

local function roundOffset(a1) -- Line: 443
    return a1 >= 0 and math.floor(a1 * 10 + 0.5) / 10
        or math.ceil(a1 * 10 - 0.5) / 10
end

function v1.init(a1)
    -- Line: 448
    -- upvalues: u307 (val), u299 (val), VRService (val), RobloxGui (val), Roact (val), SplashScreenManager (val)
    -- upvalues: React (val), VRBarVoiceIcon (val), Cryo (val), Players (val), u305 (val), VRBottomBarAnalytics (val)
    -- upvalues: VRBottomBarType (val), RbxAnalyticsService (val), u317 (val), u363 (val), u333 (val), u357 (val)
    -- upvalues: IsSpatialRobloxGuiEnabled (val), VRHub (val), VRUtil (val), Otter (val), u314 (val)
    -- upvalues: FFlagVRBottomBarDebugPositionConfig (val)
    local None
    local v1 = {
        moreMenuOpen = false,
        vrMenuOpen = true,
        lookAway = false,
        yOffset = u307.Y * u299,
        zOffset = u307.Z * u299,
    }

    if not VRService.VREnabled then
        None = Roact.None
    else
        local UserGui = RobloxGui.Modules.VR.UserGui
        local success, err = pcall(require, UserGui)

        if not success then
            warn("Failure to Start CoreScript module " .. UserGui.Name .. ".\n" .. err)

            None = nil
        else
            None = err
        end

        if not None then
            None = Roact.None
        end
    end

    v1.userGui = None
    v1.hidden = not SplashScreenManager.isFPSAtTarget()

    a1:setState(v1)

    a1.backpackHasItems = false
    a1.emotesLoaded = false

    function a1.onTargetFPSSTateChange(a1_2) -- Line: 462; upvalues: a1 (val)
        a1:setState({hidden = not a1_2})
    end

    SplashScreenManager.addStatusChangeListener(a1.onTargetFPSSTateChange)

    function a1.getVoiceIcon()
        -- Line: 467
        -- upvalues: React (upval), VRBarVoiceIcon (upval), Cryo (upval), Players (upval), a1 (val), u305 (upval)
        -- upvalues: VRBottomBarAnalytics (upval), VRBottomBarType (upval), RbxAnalyticsService (upval)
        return {
            iconImageComponent = function(a1) -- Line: 469; upvalues: React (upval), VRBarVoiceIcon (upval), Cryo (upval), Players (upval)
                return React.createElement(
                    VRBarVoiceIcon,
                    Cryo.Dictionary.join(
                        a1,
                        {
                            iconStyle = "MicLight",
                            userId = tostring(Players.LocalPlayer.UserId),
                        }
                    )
                )
            end,
            onActivated = function()
                -- Line: 478
                -- upvalues: a1 (upval), u305 (upval), VRBottomBarAnalytics (upval), VRBottomBarType (upval)
                -- upvalues: RbxAnalyticsService (upval)
                if a1.props.voiceState ~= Enum.VoiceChatState.Failed then
                    a1.props.voiceChatServiceManager:ToggleMic("VRBottomBar")
                else
                    a1.props.voiceChatServiceManager:RejoinPreviousChannel()
                end

                if u305 then
                    local v1 = false

                    if a1.props.voiceState == Enum.VoiceChatState.Joined then
                        v1 = true
                    end

                    VRBottomBarAnalytics.sendEventToTelemetryV2({
                        integrationId = VRBottomBarType.ButtomName.Voice,
                        isToggleOn = v1,
                        source = VRBottomBarType.Source.VRBottomBar,
                    })
                end

                RbxAnalyticsService:ReportCounter("VR-BottomBar-Voice")
            end,
        }
    end

    function a1.getDebugYOffsetUp() -- Line: 503; upvalues: a1 (val)
        return {
            iconOn = "rbxasset://textures/ui/MenuBar/arrow_up.png",
            iconOff = "rbxasset://textures/ui/MenuBar/arrow_up.png",
            onActivated = function() -- Line: 507; upvalues: a1 (upval)
                a1:setState({yOffset = a1.state.yOffset + 0.1})
            end,
        }
    end

    function a1.getDebugYOffsetDown() -- Line: 516; upvalues: a1 (val)
        return {
            iconOn = "rbxasset://textures/ui/MenuBar/arrow_down.png",
            iconOff = "rbxasset://textures/ui/MenuBar/arrow_down.png",
            onActivated = function() -- Line: 520; upvalues: a1 (upval)
                a1:setState({yOffset = a1.state.yOffset - 0.1})
            end,
        }
    end

    function a1.getDebugZOffsetUp() -- Line: 529; upvalues: a1 (val)
        return {
            iconOn = "rbxasset://textures/ui/MenuBar/arrow_left.png",
            iconOff = "rbxasset://textures/ui/MenuBar/arrow_left.png",
            onActivated = function() -- Line: 533; upvalues: a1 (upval)
                a1:setState({zOffset = a1.state.zOffset + 0.1})
            end,
        }
    end

    function a1.getDebugZOffsetDown() -- Line: 542; upvalues: a1 (val)
        return {
            iconOn = "rbxasset://textures/ui/MenuBar/arrow_right.png",
            iconOff = "rbxasset://textures/ui/MenuBar/arrow_right.png",
            onActivated = function() -- Line: 546; upvalues: a1 (upval)
                a1:setState({zOffset = a1.state.zOffset - 0.1})
            end,
        }
    end

    function a1.getDebugTextLabel() -- Line: 555; upvalues: a1 (val), Roact (upval)
        return {
            iconComponent = function(a1_2) -- Line: 557; upvalues: a1 (upval), Roact (upval)
                local yOffset = a1.state.yOffset
                local v1 = yOffset >= 0 and math.floor(yOffset * 10 + 0.5) / 10
                    or math.ceil(yOffset * 10 - 0.5) / 10
                local zOffset = a1.state.zOffset
                local v2 = zOffset >= 0 and math.floor(zOffset * 10 + 0.5) / 10
                    or math.ceil(zOffset * 10 - 0.5) / 10
                local v3 = "Y " .. v1 .. ", Z " .. v2
                local createElement = Roact.createElement
                local v4 = {
                    BackgroundTransparency = 1,
                    Text = v3,
                    TextColor3 = Color3.new(1, 1, 1),
                    TextWrapped = true,
                    TextScaled = true,
                    Size = UDim2.fromScale(1, 1),
                }
                v4[Roact.Children] = a1_2[Roact.Children]

                return createElement("TextLabel", v4)
            end,
            itemSize = UDim2.new(0, 44, 0, 44),
        }
    end

    a1:setState({itemList = {u317, u363, u333, u363, u357}, moreItemList = {}})

    function a1.onShowTopBarChanged()
        -- Line: 580
        -- upvalues: IsSpatialRobloxGuiEnabled (upval), VRHub (upval), a1 (val)
        if IsSpatialRobloxGuiEnabled then
            return
        end

        if not VRHub.ShowTopBar then
            VRHub:SetShowMoreMenu(false)
        end

        a1:setState({vrMenuOpen = VRHub.ShowTopBar})
    end

    function a1.onShowMoreMenuChanged() -- Line: 592; upvalues: a1 (val), VRHub (upval)
        a1:setState({moreMenuOpen = VRHub.ShowMoreMenu})
    end

    function a1.updateItemListState() -- Line: 598; upvalues: a1 (val)
        local v1, v2 = a1:updateItems()
        a1:setState({itemList = v1, moreItemList = v2})
    end

    function a1.onBackpackItemAdded() -- Line: 606; upvalues: a1 (val)
        if not a1.backpackHasItems then
            a1.backpackHasItems = true
            a1.updateItemListState()
        end
    end

    function a1.onBackpackEmpty() -- Line: 613; upvalues: a1 (val)
        if a1.backpackHasItems then
            a1.backpackHasItems = false
            a1.updateItemListState()
        end
    end

    function a1.onEmotesLoaded(a1_2) -- Line: 620; upvalues: a1 (val)
        if a1_2 ~= a1.emotesLoaded then
            a1.emotesLoaded = a1_2
            a1.updateItemListState()
        end
    end

    function a1.onVREnabledChanged()
        -- Line: 627
        -- upvalues: a1 (val), VRService (upval), RobloxGui (upval), Roact (upval)
        local None
        local v1 = {}

        if not VRService.VREnabled then
            None = Roact.None
        else
            local UserGui = RobloxGui.Modules.VR.UserGui
            local success, err = pcall(require, UserGui)

            if not success then
                warn("Failure to Start CoreScript module " .. UserGui.Name .. ".\n" .. err)

                None = nil
            else
                None = err
            end

            if not None then
                None = Roact.None
            end
        end

        v1.userGui = None
        a1:setState(v1)
    end

    function a1.onRenderStepped() -- Line: 633; upvalues: VRUtil (upval), a1 (val)
        local v1 = -0.2
            < VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head).LookVector.Y

        if a1.state.lookAway ~= v1 then
            a1:setState({lookAway = v1})
        end
    end

    local v2, v3 = Roact.createBinding(0)
    a1.fadeTransparency = v2
    a1.setFadeTransparency = v3
    a1.fadeTransparencyMotor = Otter.createSingleMotor(a1.fadeTransparency:getValue())

    a1.fadeTransparencyMotor:onStep(a1.setFadeTransparency)
    a1.fadeTransparencyMotor:setGoal((Otter.spring(0, u314.Default)))

    function a1.getAlignedPanelPart() -- Line: 648; upvalues: a1 (val)
        local v1 = if not a1.state.userGui then nil else a1.state.userGui:getPanel()
        local Part = v1 and v1:GetPart()

        if Part
            and (if v1:IsPositionLockedType() then
                v1:IsVisible() or v1.alwaysUpdatePosition
            else
                v1:IsUIManagerManagedType() and (v1:IsVisible() or v1.alwaysUpdatePosition)) then
            return Part
        end
    end

    function a1.bottomBarPanelOffsetCallback(a1_2) -- Line: 659; upvalues: a1 (val), VRUtil (upval)
        local finalPosition = a1_2.finalPosition
        local cameraHeadScale = a1_2.cameraHeadScale
        local v1 = a1.getAlignedPanelPart()

        if v1 then
            local yOffset = a1.state.yOffset
            local zOffset = a1.state.zOffset
            local v2 = VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)
            local v3 = v1.CFrame:ToWorldSpace((CFrame.new(0, 0, zOffset * cameraHeadScale - v1.Size.Z * 0.5)))
            finalPosition = Vector3.new(v3.Position.X, v2.Position.Y + yOffset * cameraHeadScale, v3.Position.Z)
        end

        return finalPosition
    end

    function a1.moreMenuPanelOffsetCallback(a1_2)
        -- Line: 682
        -- upvalues: a1 (val), VRUtil (upval), u299 (upval), FFlagVRBottomBarDebugPositionConfig (upval)
        local finalPosition = a1_2.finalPosition
        local cameraHeadScale = a1_2.cameraHeadScale
        local v1 = a1.getAlignedPanelPart()

        if v1 then
            local v2 = CFrame.new(a1.bottomBarPanelOffsetCallback(a1_2), (VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)).Position)
            local v3 = (0.2 + a1.state.zOffset / 10) * u299
            local v4 = FFlagVRBottomBarDebugPositionConfig and (#a1.state.itemList - 3) / 2 * v3
                or (#a1.state.itemList - 2.5) / 2 * v3
            finalPosition = ((CFrame.new((v2:ToWorldSpace((CFrame.new(-v4 * cameraHeadScale, v3 / 2 * cameraHeadScale, -0.025)))).Position)) * v1.CFrame.Rotation):ToWorldSpace((CFrame.new(0, #a1.state.moreItemList * v3 / 2 * cameraHeadScale, 0.025))).Position
        end

        return finalPosition
    end

    function a1.moreMenuPanelTiltCallback(a1_2) -- Line: 711; upvalues: a1 (val)
        local panelCFrame = a1_2.panelCFrame
        local v1 = a1.getAlignedPanelPart()

        if v1 then
            panelCFrame = (CFrame.new(panelCFrame.Position)) * v1.CFrame.Rotation
        end

        return panelCFrame
    end
end

function v1.didMount(a1) -- Line: 722; upvalues: EmotesMenuMaster (val), Backpack (val)
    a1.emotesLoaded = EmotesMenuMaster:isEmotesLoaded()
    a1.backpackHasItems = Backpack.IsInventoryEmpty()

    a1.updateItemListState()
end

function v1:updateItems()
    -- Line: 729
    -- upvalues: StarterGui (val), IsSpatialRobloxGuiEnabled (val), u317 (val), u363 (val)
    -- upvalues: FFlagVRBottomBarDebugPositionConfig (val), u333 (val), StarterPlayer (val), u347 (val), default (val)
    -- upvalues: u393 (val), VRHub (val), u353 (val), u355 (val), u359 (val), u357 (val), u372 (val), u381 (val)
    -- upvalues: u387 (val), u361 (val)
    local v1
    local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack)
    local CoreGuiEnabled_2 = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu)
    local CoreGuiEnabled_3 = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
    local CoreGuiEnabled_4 = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)

    if not IsSpatialRobloxGuiEnabled then
        v1 = {u317, u363, u333}

        if FFlagVRBottomBarDebugPositionConfig then
            v1 = {
                self.getDebugYOffsetUp(),
                self.getDebugYOffsetDown(),
                self.getDebugZOffsetUp(),
                self.getDebugZOffsetDown(),
                self.getDebugTextLabel(),
                u363,
                u317,
                u363,
                u333,
            }
        end
    else
        v1 = {u317, u363}

        if FFlagVRBottomBarDebugPositionConfig then
            v1 = {
                self.getDebugYOffsetUp(),
                self.getDebugYOffsetDown(),
                self.getDebugZOffsetUp(),
                self.getDebugZOffsetDown(),
                self.getDebugTextLabel(),
                u363,
                u317,
                u363,
            }
        end
    end

    local v2 = CoreGuiEnabled_2

    if v2 then
        local UserEmotesEnabled = StarterPlayer.UserEmotesEnabled and self.emotesLoaded == false
        v2 = not UserEmotesEnabled
    end

    local backpackHasItems = CoreGuiEnabled and self.backpackHasItems

    if CoreGuiEnabled_3 then
        table.insert(v1, u347)
    end

    if default:ShouldShowJoinVoiceOnDisconnect() or default:ShouldShowJoinVoice() then
        table.insert(v1, u393)
    end

    if self.props.voiceEnabled then
        table.insert(v1, (self.getVoiceIcon()))
    end

    table.insert(v1, u363)

    if not VRHub.SafetyBubble or not VRHub.SafetyBubble.enabled then
        table.insert(v1, u355)
    else
        table.insert(v1, u353)
    end

    if not VRHub.ShowHighlightedLeaveGameIcon then
        table.insert(v1, u357)
    else
        table.insert(v1, u359)
    end

    local v3 = {}

    if v2 then
        table.insert(v3, u372)
    end

    if CoreGuiEnabled_4 then
        table.insert(v3, u381)
    end

    if backpackHasItems then
        table.insert(v3, u387)
    end

    if #v3 > 0 then
        table.insert(v1, u361)
    end

    return v1, v3
end

function v1:renderWithStyle(a2)
    -- Line: 819
    -- upvalues: u299 (val), FFlagVRBottomBarDebugPositionConfig (val), Roact (val), Panel3D (val)
    -- upvalues: IsSpatialRobloxGuiEnabled (val), Constants_3 (ref), Constants (val), EngineFeature (val)
    -- upvalues: GuiService (val), registerRoactPanel (ref), PanelType (ref), UIManager (ref), SystemBar (val)
    -- upvalues: Placement (val), BaseMenu (val), ImageSetLabel (val), ExternalEventConnection (val), VRHub (val)
    -- upvalues: StarterGui (val), Backpack (val), EmotesMenuMaster (val), RunService (val), VRService (val)
    local v1 = (0.2 + self.state.zOffset / 10) * u299
    local itemList = self.state.itemList
    local moreItemList = self.state.moreItemList
    local v2 = if not FFlagVRBottomBarDebugPositionConfig then 1 else 7

    if not self.state.vrMenuOpen then
        v2 = if not FFlagVRBottomBarDebugPositionConfig then 3 else 9
    elseif self.state.moreMenuOpen and #moreItemList > 0 then
        v2 = #itemList
    end

    local createFragment = Roact.createFragment
    local v3 = {}
    local createElement = Roact.createElement
    local v4 = {
        panelName = "BottomBar",
        lerp = true,
        tilt = 0,
        faceCamera = true,
        curvature = 0,
        zOffset = 1,
    }
    local v5 = if not IsSpatialRobloxGuiEnabled then
        Vector2.new((#itemList - 1) * v1, v1)
    else
        Vector2.new((#itemList - 1) * Constants_3.BOTTOM_BAR_BASE_PART_SIZE * workspace.CurrentCamera.HeadScale, Constants_3.BOTTOM_BAR_BASE_PART_SIZE * workspace.CurrentCamera.HeadScale)
    v4.partSize = v5
    v4.virtualScreenSize = Vector2.new((#itemList - 1) * 50, 50)
    v5 = self.state.vrMenuOpen and CFrame.new(0, 0, 0) or CFrame.new(0, -0.5, 0)
    v4.offset = v5
    v4.offsetCallback = self.bottomBarPanelOffsetCallback
    local PanelManaged = if not IsSpatialRobloxGuiEnabled then
        Constants.AnchoringTypes.Head
    else
        Constants.AnchoringTypes.PanelManaged
    v4.anchoring = PanelManaged
    v4.alwaysOnTop = if not EngineFeature then nil else true
    v4.parent = EngineFeature and GuiService.CoreGuiFolder or nil
    v4.connectPanelManagerFunction = if not IsSpatialRobloxGuiEnabled then
        nil
    else
        function(a1) -- Line: 856; upvalues: registerRoactPanel (upval), PanelType (upval), UIManager (upval)
            if a1 then
                registerRoactPanel(a1, PanelType.BottomBar)
                return
            end

            ;(UIManager.getInstance()):removeRoactPanel(PanelType.BottomBar)
        end
    v5 = {
        CanvasGroup = Roact.createElement(
            "CanvasGroup",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                GroupTransparency = self.fadeTransparency,
                Size = UDim2.new(1, 0, 1, 0),
            },
            {
                SystemBar = Roact.createElement(
                    SystemBar,
                    {
                        layoutOrder = 1,
                        roundCorners = true,
                        buttonStroke = true,
                        bgTransparency = 0,
                        itemList = itemList,
                        selection = v2,
                        placement = Placement.Bottom,
                        hidden = self.state.hidden,
                        onSafeAreaChanged = function() -- Line: 876
                        end,
                        size = UDim2.new(1, 0, 1, 0),
                        position = UDim2.new(),
                        sortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            }
        ),
    }
    v3.BottomBarPanel3D = createElement(Panel3D, v4, v5)
    local moreMenuOpen = self.state.moreMenuOpen

    if moreMenuOpen then
        local createElement_4 = Roact.createElement
        v4 = {
            panelName = "MoreMenu",
            lerp = true,
            tilt = 0,
            faceCamera = true,
            zOffset = 2,
        }
        v5 = if not IsSpatialRobloxGuiEnabled then
            Vector2.new(5 * v1, #moreItemList * v1)
        else
            Vector2.new(5 * Constants_3.BOTTOM_BAR_BASE_PART_SIZE * workspace.CurrentCamera.HeadScale, #moreItemList * Constants_3.BOTTOM_BAR_BASE_PART_SIZE * workspace.CurrentCamera.HeadScale)
        v4.partSize = v5
        v4.virtualScreenSize = Vector2.new(250, #moreItemList * 56 + 8)
        v5 = self.state.vrMenuOpen and CFrame.new(0, 0, 0) or CFrame.new(0, -0.5, 0)
        v4.offset = v5
        v4.offsetCallback = self.moreMenuPanelOffsetCallback
        v4.tiltCallback = self.moreMenuPanelTiltCallback
        local PanelManaged_2 = if not IsSpatialRobloxGuiEnabled then
            Constants.AnchoringTypes.Head
        else
            Constants.AnchoringTypes.PanelManaged
        v4.anchoring = PanelManaged_2
        v4.alwaysOnTop = if not EngineFeature then nil else true
        v4.parent = EngineFeature and GuiService.CoreGuiFolder or nil
        v4.connectPanelManagerFunction = if not IsSpatialRobloxGuiEnabled then
            nil
        else
            function(a1) -- Line: 908; upvalues: registerRoactPanel (upval), PanelType (upval), UIManager (upval)
                if a1 then
                    registerRoactPanel(a1, PanelType.MoreMenu)
                    return
                end

                ;(UIManager.getInstance()):removeRoactPanel(PanelType.MoreMenu)
            end
        moreMenuOpen = createElement_4(
            Panel3D,
            v4,
            {
                Content = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    {
                        MoreMenu = Roact.createElement(
                            BaseMenu,
                            {
                                anchorPoint = Vector2.new(0.5, 1),
                                buttonProps = moreItemList,
                                position = UDim2.new(0.5, 0, 1, -8),
                                background = a2.Theme.BackgroundContrast,
                            }
                        ),
                        Caret = Roact.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                Image = "rbxasset://textures/ui/MenuBar/dropdown-arrow.png",
                                AnchorPoint = Vector2.new(0.5, 1),
                                ImageColor3 = Color3.fromRGB(25, 27, 29),
                                Position = UDim2.new(0.5, 0, 1, 0),
                                Size = UDim2.new(0, 24, 0, 10),
                            }
                        ),
                    }
                ),
            }
        )
    end

    v3.MoreMenuPanel3D = moreMenuOpen
    v3.ShowHighlightedLeaveGameIconToggled = Roact.createElement(
        ExternalEventConnection,
        {
            event = VRHub.ShowHighlightedLeaveGameIconToggled.Event,
            callback = self.updateItemListState,
        }
    )
    v3.ShowTopBarChanged = Roact.createElement(
        ExternalEventConnection,
        {event = VRHub.ShowTopBarChanged.Event, callback = self.onShowTopBarChanged}
    )
    v3.ShowMoreMenuChanged = Roact.createElement(
        ExternalEventConnection,
        {
            event = VRHub.ShowMoreMenuChanged.Event,
            callback = self.onShowMoreMenuChanged,
        }
    )
    v3.CoreGuiChanged = Roact.createElement(
        ExternalEventConnection,
        {event = StarterGui.CoreGuiChangedSignal, callback = self.updateItemListState}
    )
    local SafetyBubble = VRHub.SafetyBubble
        and Roact.createElement(
            ExternalEventConnection,
            {
                event = VRHub.SafetyBubble.Toggled.Event,
                callback = self.updateItemListState,
            }
        )
    v3.SafetyBubbleToggled = SafetyBubble
    v3.BackpackItemAdded = Roact.createElement(
        ExternalEventConnection,
        {
            event = Backpack.BackpackItemAdded.Event,
            callback = self.onBackpackItemAdded,
        }
    )
    v3.BackpackEmpty = Roact.createElement(
        ExternalEventConnection,
        {event = Backpack.BackpackEmpty.Event, callback = self.onBackpackEmpty}
    )
    v3.EmotesLoaded = Roact.createElement(
        ExternalEventConnection,
        {event = EmotesMenuMaster.EmotesLoaded.Event, callback = self.onEmotesLoaded}
    )
    v3.RenderStepped = Roact.createElement(
        ExternalEventConnection,
        {event = RunService.RenderStepped, callback = self.onRenderStepped}
    )
    v3.VREnabled = Roact.createElement(
        ExternalEventConnection,
        {
            event = VRService:GetPropertyChangedSignal("VREnabled"),
            callback = self.onVREnabledChanged,
        }
    )

    return createFragment(v3)
end

function v1.render(a1) -- Line: 982; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 983; upvalues: a1 (val)
        return a1:renderWithStyle(a1_2)
    end)
end

function v1.didUpdate(a1, a2, a3) -- Line: 988; upvalues: Otter (val), u314 (val), VRHub (val)
    if a3.lookAway ~= a1.state.lookAway or a3.vrMenuOpen ~= a1.state.vrMenuOpen then
        if a1.state.vrMenuOpen or not a1.state.lookAway then
            a1.fadeTransparencyMotor:setGoal((Otter.spring(0, u314.Default)))
        else
            a1.fadeTransparencyMotor:setGoal((Otter.spring(1, u314.Slower)))
        end
    end

    if a1.state.moreMenuOpen and #a1.state.moreItemList == 0 then
        VRHub:SetShowMoreMenu(false)
    end

    if a2.voiceEnabled ~= a1.props.voiceEnabled then
        a1.updateItemListState()
        return
    end

    if a3.yOffset ~= a1.state.yOffset or a3.zOffset ~= a1.state.zOffset then
        a1.updateItemListState()
    end
end

function v1.willUnmount(a1) -- Line: 1010
    a1.fadeTransparencyMotor:stop()
end

return (RoactRodux.UNSTABLE_connect2(nil, nil)(v1))