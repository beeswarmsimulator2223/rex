-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.PlayerListController
-- Decompile time: 53.39 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local StarterGui = game:GetService("StarterGui")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local React = require(CorePackages.Packages.React)
local useEventConnection = require(CorePackages.Packages.ReactUtils).useEventConnection
local Constants = UIBlox.App.Style.Constants
local ApolloClient = require(CoreGui.RobloxGui.Modules.ApolloClient)
local ApolloProvider = require(CorePackages.Packages.ApolloClient).ApolloProvider
local Parent = script.Parent
local Signals = require(CorePackages.Packages.Signals)
local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local Reducer = require(Parent.Reducers.Reducer)
local GlobalConfig = require(Parent.GlobalConfig)
local PlayerListSwitcher = require(Parent.PlayerListSwitcher)
local MakePlayerInfoRequests = require(Parent.Thunks.MakePlayerInfoRequests)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local PlatformLeaderboardsClient = require(CorePackages.Workspace.Packages.PlatformLeaderboardsClient)
local PlayerIconInfoStore_2 = require(CorePackages.Workspace.Packages.PlayerIconInfoStore)
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local Constants_2 = PlayerList.Common.Constants
local PlayerRelationshipStore = PlayerList.PlayerRelationshipStore
local PlayerListPanel = PlayerList.Presentation.PlayerListPanel
local PlayerContextualMenuView = PlayerList.Presentation.PlayerContextualMenuView
local LeaderboardScrim = PlayerList.Presentation.LeaderboardScrim
local SetPlayerListEnabled = require(Parent.Actions.SetPlayerListEnabled)
local SetPlayerListVisibility = require(Parent.Actions.SetPlayerListVisibility)
local SetTempHideKey = require(Parent.Actions.SetTempHideKey)
local SetTenFootInterface = require(Parent.Actions.SetTenFootInterface)
local SetSmallTouchDevice = require(Parent.Actions.SetSmallTouchDevice)
local SetIsUsingGamepad = require(Parent.Actions.SetIsUsingGamepad)
local SetMinimized = require(Parent.Actions.SetMinimized)
local SetSubjectToChinaPolicies = require(Parent.Actions.SetSubjectToChinaPolicies)
local SetSettings = require(Parent.Actions.SetSettings)

if not Players.LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
end

local FStringPlayerListOverrideType = require(Parent.Flags.FStringPlayerListOverrideType)
local FFlagReplacePlayerIconRoduxWithSignal = require(CorePackages.Workspace.Packages.SharedFlags).FFlagReplacePlayerIconRoduxWithSignal
local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
local FFlagLuaSupportMicroGamepadPreferredInput = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local FFlagEnableMobilePlayerListOnGamepad = PlayerList.Flags.FFlagEnableMobilePlayerListOnGamepad
local isReskinConsoleMobileRoute = PlayerList.Common.isReskinConsoleMobileRoute
local FFlagPlatformLeaderboardPersistStoreOnRemount = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPlatformLeaderboardPersistStoreOnRemount
local FFlagPlayerListReskin = PlayerList.Flags.FFlagPlayerListReskin
local FFlagPlayerListContrastingTeamText = PlayerList.Flags.FFlagPlayerListContrastingTeamText
local FFlagPlayerListPersistVisibility = require(Parent.Flags.FFlagPlayerListPersistVisibility)
local PlayerListContainer = PlayerList.Container.PlayerListContainer
local LeaderboardStoreInstanceManager = PlayerList.LeaderboardStoreInstanceManager
local PlayerListVisibilityStore = PlayerList.PlayerListVisibilityStore
local PlayerContextualMenuStore = PlayerList.PlayerContextualMenuStore
local PlayerIconInfoStore = PlayerIconInfoStore_2.PlayerIconInfoStore
local FFlagTopBarSignalizeSetCores = InExperienceTopBar.Flags.FFlagTopBarSignalizeSetCores

local function isUnderTestEZ() -- Line: 90
    return _G.__TESTEZ_RUNNING_TEST__ == true
end

local function isTouchOrGamepadInput(a1) -- Line: 96; upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val)
    local v1 = true

    if a1 ~= Enum.PreferredInput.Touch then
        v1 = true

        if a1 ~= Enum.PreferredInput.Gamepad then
            v1 = FFlagLuaSupportMicroGamepadPreferredInput
                and a1 == Enum.PreferredInput.MicroGamepad
        end
    end

    return v1
end

local function isCurrentReskinConsoleMobileRoute(a1)
    -- Line: 104
    -- upvalues: isReskinConsoleMobileRoute (val), GuiService (val)
    return isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1})
end

local function isLargeConsoleLayout(a1)
    -- Line: 115
    -- upvalues: isReskinConsoleMobileRoute (val), GuiService (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    local v1 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1})

    if not v1 then
        v1 = false

        if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
            v1 = true

            if a1 ~= Enum.PreferredInput.Touch then
                v1 = true

                if a1 ~= Enum.PreferredInput.Gamepad then
                    v1 = FFlagLuaSupportMicroGamepadPreferredInput
                        and a1 == Enum.PreferredInput.MicroGamepad
                end
            end
        end
    end

    return v1
end

local function isSmallTouchScreen(a1)
    -- Line: 120
    -- upvalues: GuiService (val), Utility (val), isReskinConsoleMobileRoute (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), FStringPlayerListOverrideType (val)
    local v1 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
    local v2 = Utility:IsSmallTouchScreen()

    if not v2 then
        v2 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1})

        if not v2 then
            v2 = false

            if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
                v2 = true

                if a1 ~= Enum.PreferredInput.Touch then
                    v2 = true

                    if a1 ~= Enum.PreferredInput.Gamepad then
                        v2 = FFlagLuaSupportMicroGamepadPreferredInput
                            and a1 == Enum.PreferredInput.MicroGamepad
                    end
                end
            end
        end

        if not v2 then
            if not v1 then
                v2 = FStringPlayerListOverrideType == "mobile"
            else
                v2 = true

                if a1 ~= Enum.PreferredInput.Touch then
                    v2 = true

                    if a1 ~= Enum.PreferredInput.Gamepad then
                        v2 = FFlagLuaSupportMicroGamepadPreferredInput
                            and a1 == Enum.PreferredInput.MicroGamepad
                    end
                end

                if not v2 then
                    v2 = FStringPlayerListOverrideType == "mobile"
                end
            end
        end
    end

    return v2
end

local function setupSettings(a1) -- Line: 128; upvalues: SetSettings (val), UserGameSettings (val)
    local function updateSettings() -- Line: 129; upvalues: a1 (val), SetSettings (upval), UserGameSettings (upval)
        a1:dispatch(
            (SetSettings({
                reducedMotion = UserGameSettings.ReducedMotion,
                preferredTransparency = UserGameSettings.PreferredTransparency,
            }))
        )
    end

    a1:dispatch(
        (SetSettings({
            reducedMotion = UserGameSettings.ReducedMotion,
            preferredTransparency = UserGameSettings.PreferredTransparency,
        }))
    )

    ;(UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")):Connect(function()
        -- Line: 138
        -- upvalues: a1 (val), SetSettings (upval), UserGameSettings (upval)
        a1:dispatch(
            (SetSettings({
                reducedMotion = UserGameSettings.ReducedMotion,
                preferredTransparency = UserGameSettings.PreferredTransparency,
            }))
        )
    end)

    ;(UserGameSettings:GetPropertyChangedSignal("ReducedMotion")):Connect(function()
        -- Line: 141
        -- upvalues: a1 (val), SetSettings (upval), UserGameSettings (upval)
        a1:dispatch(
            (SetSettings({
                reducedMotion = UserGameSettings.ReducedMotion,
                preferredTransparency = UserGameSettings.PreferredTransparency,
            }))
        )
    end)
end

local u266 = {}
u266.__index = u266

function u266.new()
    -- Line: 149
    -- upvalues: u266 (val), FFlagPlayerListReskin (val), GlobalConfig (val), Roact (val), Rodux (val), Reducer (val)
    -- upvalues: setupSettings (val), StarterGui (val), SetPlayerListEnabled (val), SetSmallTouchDevice (val)
    -- upvalues: UserInputService (val), GuiService (val), Utility (val), isReskinConsoleMobileRoute (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), FStringPlayerListOverrideType (val)
    -- upvalues: SetTenFootInterface (val), SetSubjectToChinaPolicies (val), CachedPolicyService (val), ColorMode (val)
    -- upvalues: Constants (val), RoactRodux (val), PlayerListSwitcher (val), ApolloProvider (val), ApolloClient (val)
    -- upvalues: SetIsUsingGamepad (val), LeaderboardStoreInstanceManager (val)
    -- upvalues: FFlagReplacePlayerIconRoduxWithSignal (val), PlayerIconInfoStore (val), PlayerListContainer (val)
    -- upvalues: RobloxGui (val), CoreGui (val), FFlagTopBarSignalizeSetCores (val), Signals (val)
    -- upvalues: InExperienceTopBar (val)
    local u3 = setmetatable(
        {},
        u266
    )

    if FFlagPlayerListReskin then
        return u3:_setupReskin()
    end

    if GlobalConfig.propValidation then
        Roact.setGlobalConfig({propValidation = true})
    end

    if GlobalConfig.elementTracing then
        Roact.setGlobalConfig({elementTracing = true})
    end

    u3.layerCollectorRef = Roact.createRef()
    u3.store = Rodux.Store.new(
        Reducer,
        nil,
        {Rodux.thunkMiddleware}
    )

    setupSettings(u3.store)

    if not StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList) then
        u3.store:dispatch((SetPlayerListEnabled(false)))
    end

    coroutine.wrap(function()
        -- Line: 179
        -- upvalues: u3 (val), SetSmallTouchDevice (upval), UserInputService (upval), GuiService (upval)
        -- upvalues: Utility (upval), isReskinConsoleMobileRoute (upval)
        -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (upval), FStringPlayerListOverrideType (upval)
        local store = u3.store
        local v1 = SetSmallTouchDevice
        local PreferredInput = UserInputService.PreferredInput
        local v2 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
        local v3 = Utility:IsSmallTouchScreen()

        if not v3 then
            v3 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = PreferredInput})

            if not v3 then
                v3 = false

                if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
                    v3 = true

                    if PreferredInput ~= Enum.PreferredInput.Touch then
                        v3 = true

                        if PreferredInput ~= Enum.PreferredInput.Gamepad then
                            v3 = FFlagLuaSupportMicroGamepadPreferredInput
                                and PreferredInput == Enum.PreferredInput.MicroGamepad
                        end
                    end
                end
            end

            if not v3 then
                if not v2 then
                    v3 = FStringPlayerListOverrideType == "mobile"
                else
                    v3 = true

                    if PreferredInput ~= Enum.PreferredInput.Touch then
                        v3 = true

                        if PreferredInput ~= Enum.PreferredInput.Gamepad then
                            v3 = FFlagLuaSupportMicroGamepadPreferredInput
                                and PreferredInput == Enum.PreferredInput.MicroGamepad
                        end
                    end

                    if not v3 then
                        v3 = FStringPlayerListOverrideType == "mobile"
                    end
                end
            end
        end

        v1 = v1(v3)
        store:dispatch(v1)
    end)()

    u3.store:dispatch((SetTenFootInterface(false)))

    coroutine.wrap(function()
        -- Line: 185
        -- upvalues: u3 (val), SetSubjectToChinaPolicies (upval), CachedPolicyService (upval)
        u3.store:dispatch((SetSubjectToChinaPolicies((CachedPolicyService:IsSubjectToChinaPolicies()))))
    end)()

    u3:_trackEnabled()

    local v1 = {themeName = ColorMode.Dark, fontName = Constants.FontName.Gotham}
    u3.root = Roact.createElement(
        RoactRodux.StoreProvider,
        {store = u3.store},
        {
            Switcher = Roact.createElement(
                PlayerListSwitcher,
                {
                    appStyleForUiModeStyleProvider = v1,
                    setLayerCollectorEnabled = function(a1) -- Line: 201; upvalues: u3 (val)
                        if not u3.layerCollectorRef.current then
                            return
                        end

                        u3.layerCollectorRef.current.Enabled = a1
                    end,
                }
            ),
        }
    )
    u3.root = Roact.createElement(
        ApolloProvider,
        {client = ApolloClient},
        {StoreProvider = u3.root}
    )

    function u3._setIsUsingGamepad()
        -- Line: 215
        -- upvalues: UserInputService (upval), u3 (val), SetIsUsingGamepad (upval)
        local LastInputType = UserInputService:GetLastInputType()
        local v1 = LastInputType and LastInputType.Name:find("Gamepad")

        u3.store:dispatch((SetIsUsingGamepad(v1 ~= nil)))
    end

    function u3._mountLeaderboardStore() -- Line: 221; upvalues: LeaderboardStoreInstanceManager (upval)
        LeaderboardStoreInstanceManager.createLeaderboardStoreInstance()
    end

    function u3._unmountLeaderboardStore() -- Line: 225; upvalues: LeaderboardStoreInstanceManager (upval)
        LeaderboardStoreInstanceManager.cleanUpInstance()
    end

    u3._unmountPlayerIconInfoStore = if not FFlagReplacePlayerIconRoduxWithSignal then
        nil
    else
        function() -- Line: 230; upvalues: PlayerIconInfoStore (upval)
            PlayerIconInfoStore.cleanUp()
        end

    u3._mountLeaderboardStore()
    u3._setIsUsingGamepad()

    u3.root = Roact.createElement(
        PlayerListContainer,
        {
            leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance,
            TopBarConstants = require(RobloxGui.Modules.TopBar.Constants),
        },
        {PlayerListRoot = u3.root}
    )
    local createElement_5 = Roact.createElement
    local v2 = {
        AutoLocalize = false,
        IgnoreGuiInset = true,
        DisplayOrder = 1,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    v2[Roact.Ref] = u3.layerCollectorRef
    u3.root = createElement_5(
        "ScreenGui",
        v2,
        {PlayerListRoot = u3.root}
    )
    u3.element = Roact.mount(u3.root, CoreGui, "PlayerList")
    u3.topBarEnabled = true
    u3.mounted = true
    u3.coreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)

    u3:_updateMounted()

    u3.SetVisibleChangedEvent = Instance.new("BindableEvent")
    u3.VisibilityChangedEvent = Instance.new("BindableEvent")

    if FFlagTopBarSignalizeSetCores then
        u3.disposeEffect = Signals.createEffect(function(a1)
            -- Line: 265
            -- upvalues: InExperienceTopBar (upval), u3 (val)
            local GetTopBarStore = InExperienceTopBar.Stores.GetTopBarStore

            if GetTopBarStore then
                u3:SetTopBarEnabled(((GetTopBarStore(a1)).getTopBarCoreGuiEnabled(a1)))
            end
        end)
    end

    u3.store.changed:connect(function(a1, a2) -- Line: 273; upvalues: u3 (val)
        if a1.displayOptions.setVisible ~= a2.displayOptions.setVisible then
            u3.SetVisibleChangedEvent:Fire(a1.displayOptions.setVisible)
        end

        if a1.displayOptions.isVisible ~= a2.displayOptions.isVisible then
            u3.VisibilityChangedEvent:Fire(a1.displayOptions.isVisible)
        end
    end)

    return u3
end

function u266:_updateMounted() -- Line: 285; upvalues: Roact (val), CoreGui (val)
    local coreGuiEnabled = self.coreGuiEnabled and self.topBarEnabled

    if coreGuiEnabled and not self.mounted then
        self._mountLeaderboardStore()
        self._setIsUsingGamepad()

        self.element = Roact.mount(self.root, CoreGui, "PlayerList")
        self.mounted = true

        return
    end

    if not coreGuiEnabled and self.mounted then
        Roact.unmount(self.element)
        self._unmountLeaderboardStore()

        if self._unmountPlayerIconInfoStore then
            self._unmountPlayerIconInfoStore()
        end

        self.mounted = false

        if self.inspector then
            self.inspector:destroy()

            self.inspector = nil
        end
    end
end

function u266._trackEnabled(a1)
    -- Line: 306
    -- upvalues: StarterGui (val), SetPlayerListEnabled (val), GuiService (val), Constants_2 (val)
    StarterGui.CoreGuiChangedSignal:Connect(function(a1_2, a2)
        -- Line: 307
        -- upvalues: a1 (val), SetPlayerListEnabled (upval), GuiService (upval), Constants_2 (upval)
        if a1_2 == Enum.CoreGuiType.All or a1_2 == Enum.CoreGuiType.PlayerList then
            a1.coreGuiEnabled = a2
            a1:_updateMounted()
            a1.store:dispatch((SetPlayerListEnabled(a2)))

            if not a2 then
                GuiService:SetMenuIsOpen(false, Constants_2.PLAYER_LIST_MENU)
            end
        end
    end)
end

function u266.GetIsModal(a1)
    -- Line: 319
    -- upvalues: FFlagPlayerListReskin (val), UserInputService (val), GuiService (val), Utility (val)
    -- upvalues: isReskinConsoleMobileRoute (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    -- upvalues: FStringPlayerListOverrideType (val)
    if not FFlagPlayerListReskin then
        return a1.store:getState().displayOptions.isSmallTouchDevice
    end

    local PreferredInput = UserInputService.PreferredInput
    local v1 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
    local v2 = Utility:IsSmallTouchScreen()

    if not v2 then
        v2 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = PreferredInput})

        if not v2 then
            v2 = false

            if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
                v2 = true

                if PreferredInput ~= Enum.PreferredInput.Touch then
                    v2 = true

                    if PreferredInput ~= Enum.PreferredInput.Gamepad then
                        v2 = FFlagLuaSupportMicroGamepadPreferredInput
                            and PreferredInput == Enum.PreferredInput.MicroGamepad
                    end
                end
            end
        end

        if not v2 then
            if not v1 then
                v2 = FStringPlayerListOverrideType == "mobile"
            else
                v2 = true

                if PreferredInput ~= Enum.PreferredInput.Touch then
                    v2 = true

                    if PreferredInput ~= Enum.PreferredInput.Gamepad then
                        v2 = FFlagLuaSupportMicroGamepadPreferredInput
                            and PreferredInput == Enum.PreferredInput.MicroGamepad
                    end
                end

                if not v2 then
                    v2 = FStringPlayerListOverrideType == "mobile"
                end
            end
        end
    end

    return v2
end

local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")

local function ReskinElement(a1)
    -- Line: 327
    -- upvalues: FFlagPlayerListContrastingTeamText (val), React (val), UserGameSettings (val), useEventConnection (val)
    -- upvalues: PropertyChangedSignal (val), LeaderboardScrim (val), Foundation (val), PlayerListContainer (val)
    -- upvalues: LeaderboardStoreInstanceManager (val), PlayerListPanel (val), PlayerContextualMenuView (val)
    -- upvalues: FoundationProvider (val), ColorMode (val)
    assert(FFlagPlayerListContrastingTeamText, "ReskinElement is only supported when FFlagPlayerListContrastingTeamText is on")

    local v1, u10 = React.useState(UserGameSettings.PreferredTransparency)
    local v2 = {PropertyChangedSignal}

    useEventConnection(
        PropertyChangedSignal,
        function() -- Line: 334; upvalues: u10 (val), UserGameSettings (upval)
            u10(UserGameSettings.PreferredTransparency)
        end,
        v2
    )

    return React.createElement(
        FoundationProvider,
        {
            colorMode = ColorMode.Dark,
            device = a1.foundationDevice,
            preferences = {preferredTransparency = v1},
        },
        {
            Scrim = React.createElement(
                LeaderboardScrim,
                {isSmallTouchDevice = a1.isSmallTouchDevice}
            ),
            Container = React.createElement(
                Foundation.View,
                a1.resolveContainerProps(),
                {
                    ReskinContainer = React.createElement(
                        PlayerListContainer,
                        {
                            leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance,
                            TopBarConstants = a1.TopBarConstants,
                        },
                        {
                            PlayerListPanel = React.createElement(
                                PlayerListPanel,
                                {
                                    isSmallTouchDevice = a1.isSmallTouchDevice,
                                    title = a1.leaderboardTitle,
                                }
                            ),
                        }
                    ),
                }
            ),
            ContextMenu = React.createElement(
                PlayerContextualMenuView,
                {isSmallTouchDevice = a1.isSmallTouchDevice}
            ),
        }
    )
end

local function createReskinElement(a1) -- Line: 371; upvalues: React (val), ReskinElement (val)
    return React.createElement(ReskinElement, a1)
end

function u266:_setupReskin()
    -- Line: 376
    -- upvalues: CorePackages (val), RobloxGui (val), Parent (val), UserInputService (val), GuiService (val)
    -- upvalues: Utility (val), isReskinConsoleMobileRoute (val), FFlagLuaSupportMicroGamepadPreferredInput (val)
    -- upvalues: FStringPlayerListOverrideType (val), PlayerContextualMenuStore (val), PlayerListVisibilityStore (val)
    -- upvalues: FFlagPlatformLeaderboardPersistStoreOnRemount (val), PlatformLeaderboardsClient (val)
    -- upvalues: FFlagPlayerListPersistVisibility (val), Signals (val), Constants_2 (val), UserGameSettings (val)
    -- upvalues: LeaderboardScrim (val), PlayerListContainer (val), LeaderboardStoreInstanceManager (val)
    -- upvalues: PlayerListPanel (val), PlayerContextualMenuView (val), Players (val), PlayerRelationshipStore (val)
    -- upvalues: MakePlayerInfoRequests (val), PlayerIconInfoStore (val), BlockingUtility (val)
    -- upvalues: FFlagBadgeVisibilitySettingEnabled (val), RobloxReplicatedStorage (val), CoreGui (val)
    -- upvalues: FFlagPlayerListContrastingTeamText (val), React (val), ReskinElement (val), StarterGui (val)
    -- upvalues: FFlagEnableMobilePlayerListOnGamepad (val), ContextActionService (val)
    -- upvalues: FFlagTopBarSignalizeSetCores (val), InExperienceTopBar (val)
    local React_2 = require(CorePackages.Packages.React)
    local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
    local Constants = require(RobloxGui.Modules.TopBar.Constants)
    local Foundation = require(CorePackages.Packages.Foundation)
    local FoundationProvider = Foundation.FoundationProvider
    local ColorMode = Foundation.Enums.ColorMode
    local Device = Foundation.Enums.Device
    local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
    local ContextMenuController = require(Parent.ContextMenuController)

    local function translate(a1, a2) -- Line: 387; upvalues: RobloxTranslator (val)
        local success, err = pcall(function() -- Line: 388; upvalues: RobloxTranslator (upval), a1 (val)
            return RobloxTranslator:FormatByKey(a1)
        end)

        if success and err and err ~= "" then
            return err
        end

        return a2
    end

    local u38 = "InGame.PlayerList.Leaderboard"
    local success, err = pcall(function() -- Line: 388; upvalues: RobloxTranslator (val), u38 (val)
        return RobloxTranslator:FormatByKey(u38)
    end)
    local u44 = if not success then
        "Leaderboard"
    else
        if not err then "Leaderboard" else if err == "" then "Leaderboard" else err
    local PreferredInput = UserInputService.PreferredInput
    local v1 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
    local u91 = Utility:IsSmallTouchScreen()

    if not u91 then
        u91 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = PreferredInput})

        if not u91 then
            u91 = false

            if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
                u91 = true

                if PreferredInput ~= Enum.PreferredInput.Touch then
                    u91 = true

                    if PreferredInput ~= Enum.PreferredInput.Gamepad then
                        u91 = FFlagLuaSupportMicroGamepadPreferredInput

                        if u91 then
                            u91 = PreferredInput == Enum.PreferredInput.MicroGamepad
                        end
                    end
                end
            end
        end

        if not u91 then
            if not v1 then
                u91 = FStringPlayerListOverrideType == "mobile"
            else
                u91 = true

                if PreferredInput ~= Enum.PreferredInput.Touch then
                    u91 = true

                    if PreferredInput ~= Enum.PreferredInput.Gamepad then
                        u91 = FFlagLuaSupportMicroGamepadPreferredInput

                        if u91 then
                            u91 = PreferredInput == Enum.PreferredInput.MicroGamepad
                        end
                    end
                end

                if not u91 then
                    u91 = FStringPlayerListOverrideType == "mobile"
                end
            end
        end
    end

    local v2 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = PreferredInput})

    if not v2 then
        v2 = false

        if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
            v2 = true

            if PreferredInput ~= Enum.PreferredInput.Touch then
                v2 = true

                if PreferredInput ~= Enum.PreferredInput.Gamepad then
                    v2 = FFlagLuaSupportMicroGamepadPreferredInput
                        and PreferredInput == Enum.PreferredInput.MicroGamepad
                end
            end
        end
    end

    local Console = if not v2 then Device.Unknown else Device.Console

    local function restoreVisibilityOnDismiss()
        -- Line: 409
        -- upvalues: PlayerContextualMenuStore (upval), PlayerListVisibilityStore (upval)
        if PlayerContextualMenuStore.takeSuppressNextDismissRestore() then
            return
        end

        PlayerListVisibilityStore.setVisible(true)
    end

    if u91 then
        PlayerContextualMenuStore.setOnDismiss(restoreVisibilityOnDismiss)
    end

    PlayerContextualMenuStore.setContextMenuOpener(function(a1, a2, a3, a4)
        -- Line: 420
        -- upvalues: ContextMenuController (val), PlayerContextualMenuStore (upval), u91 (ref)
        task.spawn(function()
            -- Line: 421
            -- upvalues: ContextMenuController (upval), a1 (val), PlayerContextualMenuStore (upval), u91 (upval)
            -- upvalues: a4 (val), a2 (val), a3 (val)
            local v1 = ContextMenuController.buildMenuData(a1, PlayerContextualMenuStore.closeContextMenu, u91, a4)

            if a1.Parent == nil then
                return
            end

            v1.anchorPosition = a2
            PlayerContextualMenuStore.setMenuDataIfCurrent(v1, a3)
        end)
    end)

    local PlayerListInitialVisibleState = require(Parent.PlayerListInitialVisibleState)
    PlayerListVisibilityStore.reset()

    if FFlagPlatformLeaderboardPersistStoreOnRemount then
        PlatformLeaderboardsClient.reset()
    end

    local function setStorePersistVisibility()
        -- Line: 444
        -- upvalues: PlayerListVisibilityStore (upval), FFlagPlayerListPersistVisibility (upval), u91 (ref)
        local v1 = FFlagPlayerListPersistVisibility and not u91
        PlayerListVisibilityStore.setShouldPersistVisibility(v1)
    end

    local v3 = FFlagPlayerListPersistVisibility and not u91

    PlayerListVisibilityStore.setShouldPersistVisibility(v3)
    PlayerListVisibilityStore.setVisible(PlayerListInitialVisibleState())

    self.SetVisibleChangedEvent = Instance.new("BindableEvent")
    self.VisibilityChangedEvent = Instance.new("BindableEvent")

    local function setupVisibilityEffect()
        -- Line: 455
        -- upvalues: self (val), Signals (upval), PlayerListVisibilityStore (upval)
        local u0 = false
        self._reskinSetVisibleEffect = Signals.createEffect(function(a1)
            -- Line: 457
            -- upvalues: PlayerListVisibilityStore (upval), u0 (ref), self (upval)
            local v1 = PlayerListVisibilityStore.getVisible(a1)

            if u0 then
                self.SetVisibleChangedEvent:Fire(v1)
                return
            end

            u0 = true
        end)
        local u6 = false
        self._reskinVisibilityEffect = Signals.createEffect(function(a1)
            -- Line: 467
            -- upvalues: PlayerListVisibilityStore (upval), u6 (ref), self (upval)
            local v1 = PlayerListVisibilityStore.getEffectiveVisible(a1)

            if u6 then
                self.VisibilityChangedEvent:Fire(v1)
                return
            end

            u6 = true
        end)
    end

    local TopBarHeight = Constants.TopBarHeight

    local function computeMobileTopInset() -- Line: 480; upvalues: Constants_2 (upval), Constants (val)
        local MOBILE_EDGE_GAP = Constants_2.MOBILE_EDGE_GAP
        return (math.max(MOBILE_EDGE_GAP, (Constants.ApplyDisplayScale(MOBILE_EDGE_GAP))))
    end

    local function computeMobilePosition()
        -- Line: 484
        -- upvalues: TopBarHeight (val), Constants_2 (upval), Constants (val)
        local new = UDim2.new
        local MOBILE_EDGE_GAP = Constants_2.MOBILE_EDGE_GAP

        return new(0.5, 0, 0, TopBarHeight + math.max(MOBILE_EDGE_GAP, (Constants.ApplyDisplayScale(MOBILE_EDGE_GAP))))
    end

    local u222, u223 = React_2.createBinding(computeMobilePosition())

    local function resolveContainerProps()
        -- Line: 488
        -- upvalues: u91 (ref), u222 (val), Constants (val), TopBarHeight (val)
        if u91 then
            return {
                tag = "auto-xy",
                AnchorPoint = Vector2.new(0.5, 0),
                Position = u222,
                Size = UDim2.fromOffset(0, 0),
            }
        end

        local v1 = math.max(4, (Constants.ApplyDisplayScale(4)))

        return {
            tag = "auto-xy",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -v1, 0, v1 + TopBarHeight),
            Size = UDim2.fromOffset(0, 0),
        }
    end

    local function buildReskinElement()
        -- Line: 508
        -- upvalues: React_2 (val), FoundationProvider (val), ColorMode (val), Console (ref), UserGameSettings (upval)
        -- upvalues: LeaderboardScrim (upval), u91 (ref), Foundation (val), resolveContainerProps (val)
        -- upvalues: PlayerListContainer (upval), LeaderboardStoreInstanceManager (upval), Constants (val)
        -- upvalues: PlayerListPanel (upval), u44 (val), PlayerContextualMenuView (upval)
        return React_2.createElement(
            FoundationProvider,
            {
                colorMode = ColorMode.Dark,
                device = Console,
                preferences = {preferredTransparency = UserGameSettings.PreferredTransparency},
            },
            {
                Scrim = React_2.createElement(
                    LeaderboardScrim,
                    {isSmallTouchDevice = u91}
                ),
                Container = React_2.createElement(
                    Foundation.View,
                    resolveContainerProps(),
                    {
                        ReskinContainer = React_2.createElement(
                            PlayerListContainer,
                            {
                                leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance,
                                TopBarConstants = Constants,
                            },
                            {
                                PlayerListPanel = React_2.createElement(
                                    PlayerListPanel,
                                    {isSmallTouchDevice = u91, title = u44}
                                ),
                            }
                        ),
                    }
                ),
                ContextMenu = React_2.createElement(
                    PlayerContextualMenuView,
                    {isSmallTouchDevice = u91}
                ),
            }
        )
    end

    local function setupPlayerInfoRequests()
        -- Line: 542
        -- upvalues: Players (upval), PlayerRelationshipStore (upval), MakePlayerInfoRequests (upval), self (val)
        -- upvalues: PlayerIconInfoStore (upval), PlayerContextualMenuStore (upval), BlockingUtility (upval)
        -- upvalues: FFlagBadgeVisibilitySettingEnabled (upval), RobloxReplicatedStorage (upval)
        local u0 = {}

        function u0.getState() -- Line: 544; upvalues: Players (upval)
            return {players = Players:GetPlayers()}
        end

        function u0.dispatch(a1, a2) -- Line: 547; upvalues: PlayerRelationshipStore (upval)
            if type(a2) ~= "table" then
                return
            end

            if a2.type == "SetPlayerIsBlocked" and a2.userId then
                PlayerRelationshipStore.patchPlayerRelationship(
                    a2.userId,
                    {isBlocked = a2.isBlocked}
                )
                return
            end

            if a2.type == "SetPlayerFriendStatus" and a2.userId then
                PlayerRelationshipStore.patchPlayerRelationship(
                    a2.userId,
                    {friendStatus = a2.friendStatus}
                )
            end
        end

        for i, v in ipairs(Players:GetPlayers()) do
            MakePlayerInfoRequests(v)(u0)
        end

        self._reskinPlayerAddedConn = Players.PlayerAdded:Connect(function(a1)
            -- Line: 562
            -- upvalues: MakePlayerInfoRequests (upval), u0 (val)
            MakePlayerInfoRequests(a1)(u0)
        end)
        self._reskinPlayerRemovingConn = Players.PlayerRemoving:Connect(function(a1)
            -- Line: 569
            -- upvalues: PlayerIconInfoStore (upval), PlayerRelationshipStore (upval)
            PlayerIconInfoStore.removePlayer(a1.UserId)
            PlayerRelationshipStore.removePlayer(a1.UserId)
        end)

        local function refreshOpenMenuForPlayer(a1, a2) -- Line: 573; upvalues: PlayerContextualMenuStore (upval)
            local v1 = PlayerContextualMenuStore.getMenuData(false)

            if v1 ~= nil and v1.player == a1 then
                PlayerContextualMenuStore.openContextMenu(a1, v1.anchorPosition, a2)
            end
        end

        self._reskinBlockedStatusConn = (BlockingUtility:GetBlockedStatusChangedEvent()):Connect(function(a1, a2)
            -- Line: 581
            -- upvalues: PlayerRelationshipStore (upval)
            local v1 = tonumber(a1)

            if v1 then
                PlayerRelationshipStore.patchPlayerRelationship(
                    v1,
                    {isBlocked = a2}
                )
            end
        end)
        self._reskinFriendStatusConn = Players.LocalPlayer.FriendStatusChanged:Connect(function(a1, a2)
            -- Line: 587
            -- upvalues: PlayerRelationshipStore (upval), PlayerContextualMenuStore (upval)
            PlayerRelationshipStore.patchPlayerRelationship(
                a1.UserId,
                {friendStatus = a2}
            )

            local v1 = PlayerContextualMenuStore.getMenuData(false)

            if v1 ~= nil and v1.player == a1 then
                PlayerContextualMenuStore.openContextMenu(a1, v1.anchorPosition, a2)
            end
        end)

        if FFlagBadgeVisibilitySettingEnabled then
            task.spawn(function()
                -- Line: 594
                -- upvalues: RobloxReplicatedStorage (upval), self (upval), Players (upval)
                -- upvalues: MakePlayerInfoRequests (upval), u0 (val)
                local SendPlayerProfileSettings = RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", (1 / 0))
                self._reskinProfileSettingsConn = SendPlayerProfileSettings.OnClientEvent:Connect(function(a1)
                    -- Line: 597
                    -- upvalues: Players (upval), MakePlayerInfoRequests (upval), u0 (upval)
                    local PlayerByUserId = Players:GetPlayerByUserId((tonumber(a1)))

                    if PlayerByUserId then
                        MakePlayerInfoRequests(PlayerByUserId)(u0)
                    end
                end)
            end)
        end
    end

    local function teardownPlayerInfoRequests() -- Line: 607; upvalues: self (val), PlayerRelationshipStore (upval)
        if self._reskinPlayerAddedConn then
            self._reskinPlayerAddedConn:Disconnect()

            self._reskinPlayerAddedConn = nil
        end

        if self._reskinPlayerRemovingConn then
            self._reskinPlayerRemovingConn:Disconnect()

            self._reskinPlayerRemovingConn = nil
        end

        if self._reskinBlockedStatusConn then
            self._reskinBlockedStatusConn:Disconnect()

            self._reskinBlockedStatusConn = nil
        end

        if self._reskinFriendStatusConn then
            self._reskinFriendStatusConn:Disconnect()

            self._reskinFriendStatusConn = nil
        end

        if self._reskinProfileSettingsConn then
            self._reskinProfileSettingsConn:Disconnect()

            self._reskinProfileSettingsConn = nil
        end

        PlayerRelationshipStore.cleanUp()
    end

    local function mountReskin()
        -- Line: 631
        -- upvalues: PlayerListVisibilityStore (upval), FFlagPlayerListPersistVisibility (upval), u91 (ref)
        -- upvalues: CoreGui (upval), ReactRoblox (val), FFlagPlayerListContrastingTeamText (upval), Console (ref)
        -- upvalues: u44 (val), Constants (val), resolveContainerProps (val), React (upval), ReskinElement (upval)
        -- upvalues: buildReskinElement (val), self (val), u223 (val), computeMobilePosition (val)
        -- upvalues: setupPlayerInfoRequests (val)
        local v1
        local v2 = FFlagPlayerListPersistVisibility and not u91

        PlayerListVisibilityStore.setShouldPersistVisibility(v2)

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "PlayerListReskin"
        ScreenGui.AutoLocalize = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.DisplayOrder = if not (_G.__TESTEZ_RUNNING_TEST__ == true) then 1 else -1
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.Parent = CoreGui
        v2 = ReactRoblox.createRoot(ScreenGui)

        if not FFlagPlayerListContrastingTeamText then
            v1 = buildReskinElement()
        else
            local v3 = {
                isSmallTouchDevice = u91,
                foundationDevice = Console,
                leaderboardTitle = u44,
                TopBarConstants = Constants,
                resolveContainerProps = resolveContainerProps,
            }
            v1 = React.createElement(ReskinElement, v3)
        end

        v2:render(v1)

        self._reskinRoot = v2
        self._reskinScreenGui = ScreenGui

        if u91 then
            local function connectViewport(a1)
                -- Line: 657
                -- upvalues: self (upval), u223 (upval), computeMobilePosition (upval)
                if self._reskinViewportConn then
                    self._reskinViewportConn:Disconnect()

                    self._reskinViewportConn = nil
                end

                if a1 then
                    self._reskinViewportConn = (a1:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                        -- Line: 663
                        -- upvalues: u223 (upval), computeMobilePosition (upval)
                        u223(computeMobilePosition())
                    end)
                    u223(computeMobilePosition())
                end
            end

            self._reskinCameraConn = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
                -- Line: 669
                -- upvalues: connectViewport (val)
                connectViewport(workspace.CurrentCamera)
            end)

            connectViewport(workspace.CurrentCamera)
        end

        setupPlayerInfoRequests()
    end

    local function unmountReskin()
        -- Line: 677
        -- upvalues: PlayerListVisibilityStore (upval), teardownPlayerInfoRequests (val), self (val)
        PlayerListVisibilityStore.setShouldPersistVisibility(false)
        teardownPlayerInfoRequests()

        if self._reskinCameraConn then
            self._reskinCameraConn:Disconnect()

            self._reskinCameraConn = nil
        end

        if self._reskinViewportConn then
            self._reskinViewportConn:Disconnect()

            self._reskinViewportConn = nil
        end

        if self._reskinRoot then
            self._reskinRoot:unmount()

            self._reskinRoot = nil
        end

        if self._reskinScreenGui then
            self._reskinScreenGui:Destroy()

            self._reskinScreenGui = nil
        end

        if self._reskinVisibilityEffect then
            self._reskinVisibilityEffect()

            self._reskinVisibilityEffect = nil
        end

        if self._reskinSetVisibleEffect then
            self._reskinSetVisibleEffect()

            self._reskinSetVisibleEffect = nil
        end
    end

    self.topBarEnabled = true
    self.coreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
    self._reskin = {
        mountReskin = mountReskin,
        unmountReskin = unmountReskin,
        setupVisibilityEffect = setupVisibilityEffect,
    }

    if not self.coreGuiEnabled then
        self.mounted = false
    else
        LeaderboardStoreInstanceManager.createLeaderboardStoreInstance()
        setupVisibilityEffect()
        mountReskin()

        self.mounted = true
    end

    if FFlagEnableMobilePlayerListOnGamepad then
        local function onPreferredInputChanged(a1)
            -- Line: 727
            -- upvalues: GuiService (upval), Utility (upval), isReskinConsoleMobileRoute (upval)
            -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (upval), FStringPlayerListOverrideType (upval)
            -- upvalues: u91 (ref), PlayerContextualMenuStore (upval), Console (ref), Device (val)
            -- upvalues: restoreVisibilityOnDismiss (val), self (val), unmountReskin (val), setupVisibilityEffect (val)
            -- upvalues: mountReskin (val), PlayerListVisibilityStore (upval), FFlagPlayerListPersistVisibility (upval)
            -- upvalues: PlayerListInitialVisibleState (val)
            local v1 = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
            local v2 = Utility:IsSmallTouchScreen()

            if not v2 then
                v2 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1})

                if not v2 then
                    v2 = false

                    if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
                        v2 = true

                        if a1 ~= Enum.PreferredInput.Touch then
                            v2 = true

                            if a1 ~= Enum.PreferredInput.Gamepad then
                                v2 = FFlagLuaSupportMicroGamepadPreferredInput
                                    and a1 == Enum.PreferredInput.MicroGamepad
                            end
                        end
                    end
                end

                if not v2 then
                    if not v1 then
                        v2 = FStringPlayerListOverrideType == "mobile"
                    else
                        v2 = true

                        if a1 ~= Enum.PreferredInput.Touch then
                            v2 = true

                            if a1 ~= Enum.PreferredInput.Gamepad then
                                v2 = FFlagLuaSupportMicroGamepadPreferredInput
                                    and a1 == Enum.PreferredInput.MicroGamepad
                            end
                        end

                        if not v2 then
                            v2 = FStringPlayerListOverrideType == "mobile"
                        end
                    end
                end
            end

            if v2 == u91 then
                return
            end

            if PlayerContextualMenuStore.getMenuData(false) ~= nil then
                PlayerContextualMenuStore.closeContextMenu()
            end

            u91 = v2
            local v3 = isReskinConsoleMobileRoute({displaySize = GuiService.ViewportDisplaySize, preferredInput = a1})

            if not v3 then
                v3 = false

                if GuiService.ViewportDisplaySize == Enum.DisplaySize.Large then
                    v3 = true

                    if a1 ~= Enum.PreferredInput.Touch then
                        v3 = true

                        if a1 ~= Enum.PreferredInput.Gamepad then
                            v3 = FFlagLuaSupportMicroGamepadPreferredInput
                                and a1 == Enum.PreferredInput.MicroGamepad
                        end
                    end
                end
            end

            Console = if not v3 then Device.Unknown else Device.Console
            v3 = if not u91 then nil else restoreVisibilityOnDismiss

            PlayerContextualMenuStore.setOnDismiss(v3)

            if self.mounted then
                unmountReskin()
                setupVisibilityEffect()
                mountReskin()
            end

            v3 = FFlagPlayerListPersistVisibility and not u91
            PlayerListVisibilityStore.setShouldPersistVisibility(v3)

            v1 = PlayerListInitialVisibleState(a1)
            PlayerListVisibilityStore.setVisible(v1)
            PlayerListVisibilityStore.setTempHideSnapshot(v1)
        end

        self._onPreferredInputChanged = onPreferredInputChanged
        self._reskinPreferredInputConn = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 753
            -- upvalues: onPreferredInputChanged (val), UserInputService (upval)
            onPreferredInputChanged(UserInputService.PreferredInput)
        end)
    end

    self._reskinCoreGuiConn = StarterGui.CoreGuiChangedSignal:Connect(function(a1, a2)
        -- Line: 758
        -- upvalues: self (val)
        if a1 == Enum.CoreGuiType.All or a1 == Enum.CoreGuiType.PlayerList then
            self.coreGuiEnabled = a2
            self:SetTopBarEnabled(self.topBarEnabled)
        end
    end)
    local Tab = Enum.KeyCode.Tab

    ContextActionService:BindCoreAction(
        "RbxPlayerListToggle",
        function(a1, a2, a3) -- Line: 765; upvalues: self (val), u91 (ref), GuiService (upval)
            if not self.mounted
                or u91
                or GuiService.MenuIsOpen
                or a2 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            self:SetVisibility(not (self:GetVisibility()))

            return Enum.ContextActionResult.Sink
        end,
        false,
        Tab
    )

    if FFlagTopBarSignalizeSetCores then
        self._reskinTopBarEffect = Signals.createEffect(function(a1)
            -- Line: 783
            -- upvalues: InExperienceTopBar (upval), self (val)
            local GetTopBarStore = InExperienceTopBar.Stores.GetTopBarStore

            if GetTopBarStore then
                self:SetTopBarEnabled(((GetTopBarStore(a1)).getTopBarCoreGuiEnabled(a1)))
            end
        end)
    end

    return self
end

function u266:GetVisibility() -- Line: 794; upvalues: FFlagPlayerListReskin (val), PlayerListVisibilityStore (val)
    if FFlagPlayerListReskin then
        return PlayerListVisibilityStore.getEffectiveVisible(false)
    end

    return self.store:getState().displayOptions.isVisible
end

function u266.GetVisibilityChangedEvent(a1) -- Line: 801
    return a1.VisibilityChangedEvent
end

function u266.GetSetVisible(a1) -- Line: 805; upvalues: FFlagPlayerListReskin (val), PlayerListVisibilityStore (val)
    if FFlagPlayerListReskin then
        return PlayerListVisibilityStore.getVisible(false)
    end

    return a1.store:getState().displayOptions.setVisible
end

function u266.GetSetVisibleChangedEvent(a1) -- Line: 812
    return a1.SetVisibleChangedEvent
end

function u266:SetVisibility(a2)
    -- Line: 816
    -- upvalues: FFlagPlayerListReskin (val), PlayerContextualMenuStore (val), PlayerListVisibilityStore (val)
    -- upvalues: SetPlayerListVisibility (val)
    if not FFlagPlayerListReskin then
        self.store:dispatch((SetPlayerListVisibility(a2)))
        return
    end

    if not a2 then
        PlayerContextualMenuStore.closeContextMenu()
    end

    PlayerListVisibilityStore.setVisible(a2)
end

function u266.HideTemp(a1, a2, a3)
    -- Line: 827
    -- upvalues: FFlagPlayerListReskin (val), PlayerContextualMenuStore (val), PlayerListVisibilityStore (val)
    -- upvalues: SetTempHideKey (val)
    if not FFlagPlayerListReskin then
        if a3 == false then
            a3 = nil
        end

        a1.store:dispatch((SetTempHideKey(a2, a3)))

        return
    end

    if a3 and PlayerContextualMenuStore.getMenuData(false) ~= nil then
        PlayerContextualMenuStore.closeContextMenu()
    end

    PlayerListVisibilityStore.setTempHide(a2, a3)
end

function u266:SetTopBarEnabled(a2)
    -- Line: 846
    -- upvalues: FFlagPlayerListReskin (val), LeaderboardStoreInstanceManager (val)
    if not FFlagPlayerListReskin then
        self.topBarEnabled = a2
        self:_updateMounted()

        return
    end

    self.topBarEnabled = a2
    local v1 = self.coreGuiEnabled and a2

    if v1 and not self.mounted then
        LeaderboardStoreInstanceManager.createLeaderboardStoreInstance()
        self._reskin.setupVisibilityEffect()
        self._reskin.mountReskin()

        self.mounted = true

        return
    end

    if not v1 and self.mounted then
        self._reskin.unmountReskin()
        LeaderboardStoreInstanceManager.cleanUpInstance()

        self.mounted = false
    end
end

function u266.SetMinimized(a1, a2) -- Line: 866; upvalues: FFlagPlayerListReskin (val), SetMinimized (val)
    if FFlagPlayerListReskin then
        return
    end

    a1.store:dispatch((SetMinimized(a2)))
end

return u266