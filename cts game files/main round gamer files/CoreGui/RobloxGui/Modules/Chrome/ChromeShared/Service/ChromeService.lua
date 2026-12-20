-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.ChromeService
-- Decompile time: 42.36 ms

local v1
local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local Chrome = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome.Enums.SideSheetPlacement
local Signal = AppCommonLib.Signal
local FocusUtils = Chrome.FocusUtils
local FocusOnChromeSignal = FocusUtils.FocusOnChromeSignal
local FocusOffChromeSignal = FocusUtils.FocusOffChromeSignal
local ChromeUtils = require(ChromeShared.Service.ChromeUtils)
local LocalStore = require(ChromeShared.Service.LocalStore)
local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local WindowSizeSignal = require(ChromeShared.Service.WindowSizeSignal)
local ObservableValue = ChromeUtils.ObservableValue
local NotifySignal = ChromeUtils.NotifySignal
local AvailabilitySignal = ChromeUtils.AvailabilitySignal
local Constants = require(ChromeShared.Unibar.Constants)
local ShortcutService = require(ChromeShared.Service.ShortcutService)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagIntegrationsChromeShortcutTelemetry = require(ChromeShared.Parent.Flags.FFlagIntegrationsChromeShortcutTelemetry)
local u104 = game:DefineFastFlag("ChromeDeprecateMRUs", false)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableSideSheetWidgets = SharedFlags.FFlagEnableSideSheetWidgets
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetUnifiedMenuOrder = SharedFlags.FFlagSideSheetUnifiedMenuOrder
local FFlagEnableChromeWindowsNotInMenu = require(ChromeShared.Flags).FFlagEnableChromeWindowsNotInMenu
local FFlagChromeNineDotActivityIndicator = require(ChromeShared.Flags).FFlagChromeNineDotActivityIndicator
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local toggleSideSheet = InExperienceSideSheet.toggleSideSheet
local getSideSheetVisibility = InExperienceSideSheet.getSideSheetVisibility
local registerSideSheetIntegrations = InExperienceSideSheet.registerSideSheetIntegrations
local u134 = {}
u134.__index = u134
u134.AvailabilitySignal = ChromeUtils.AvailabilitySignalState
u134.IntegrationStatus = {None = 0, Icon = 1, Window = 2}

function noop() -- Line: 102
end

local u138 = {
    id = "div",
    label = "div",
    hideNotificationCountWhileOpen = false,
    initialAvailability = u134.AvailabilitySignal.Unavailable,
}
u138.availability = AvailabilitySignal.new(u134.AvailabilitySignal.Unavailable)
u138.notification = NotifySignal.new()
u138.components = {}
u138.sideSheetPlacement = if not isSideSheetEnabled then nil else SideSheetPlacement.None

function createUnibarLayoutInfo(a1, a2) -- Line: 252; types: a1: userdata, a2: userdata
    return Rect.new(a1, a1 + a2)
end

function u134.new()
    -- Line: 256
    -- upvalues: LocalizationService (val), FFlagEnableConsoleExpControls (val), ShortcutService (val)
    -- upvalues: ChromeUtils (val), ObservableValue (val), NotifySignal (val), Localization (val)
    -- upvalues: FFlagChromeNineDotActivityIndicator (val), Signal (val), isInExperienceUIVREnabled (val), u134 (val)
    -- upvalues: ViewportUtil (val), u104 (val), FocusOnChromeSignal (val), FocusOffChromeSignal (val)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local u2 = {}
    u2._shortcutService = if not FFlagEnableConsoleExpControls then nil else ShortcutService.new()
    u2._layout = ChromeUtils.ObservableValue.new(createUnibarLayoutInfo(Vector2.zero, Vector2.zero))
    u2._menuAbsolutePosition = Vector2.zero
    u2._menuAbsoluteSizeOpen = Vector2.zero
    u2._currentSubMenu = ChromeUtils.ObservableValue.new(nil)
    u2._selectedItem = ChromeUtils.ObservableValue.new(nil)
    u2._selectedItemIdx = 0
    u2._integrations = {}
    u2._integrationsConnections = {}
    u2._integrationsStatus = {}
    u2._menuConfig = {}
    u2._subMenuConfig = {}
    u2._subMenuNotifications = {}
    u2._menuList = ObservableValue.new({})
    u2._windowList = ObservableValue.new({})
    u2._dragConnection = {}
    u2._windowPositions = ObservableValue.new({})
    u2._totalNotifications = NotifySignal.new(true)
    u2._mostRecentlyUsedAndPinnedLimit = -1
    u2._localization = Localization.new(RobloxLocaleId)
    u2._localizedLabelKeys = {}
    u2._currentShortcutBar = ObservableValue.new(nil)
    u2._notificationIndicator = ObservableValue.new(nil)
    u2._nineDotActivityIndicatorVisible = if not FFlagChromeNineDotActivityIndicator then
        nil
    else
        ObservableValue.new(false)
    u2._nineDotActivityIndicatorKeys = if not FFlagChromeNineDotActivityIndicator then nil else {}
    u2._orderAlignment = ObservableValue.new(Enum.HorizontalAlignment.Left)
    u2._onIntegrationRegistered = Signal.new()
    u2._onIntegrationActivated = Signal.new()
    u2._onIntegrationStatusChanged = Signal.new()
    u2._onIntegrationHovered = Signal.new()
    u2._triggerMenuIcon = Signal.new()
    u2._triggerVRToggleButton = if not isInExperienceUIVREnabled then nil else Signal.new()
    u2._topBarVisibility = if not isInExperienceUIVREnabled then nil else ObservableValue.new(nil)
    u2._inFocusNav = ObservableValue.new(false)
    local u123 = setmetatable(u2, u134)

    ViewportUtil.viewport:connect(
        function(a1) -- Line: 303; upvalues: u104 (upval), u123 (val)
            if u104 then
                u123:updateWindowSizeSignals()
                return
            end

            u123:updateScreenSize(a1.size, a1.isMobileDevice, a1.portraitOrientation, a1.tinyPortrait)
        end,
        true
    )

    if FFlagEnableConsoleExpControls then
        u2._shortcutService.onShortcutBarChanged:connect(function(a1) -- Line: 317; upvalues: u123 (val)
            u123._currentShortcutBar:set(a1)
        end)
    end

    if FFlagChromeNineDotActivityIndicator then
        u2._currentSubMenu:connect(function() -- Line: 323; upvalues: u123 (val)
            u123:updateNineDotActivityIndicatorVisible()
        end)
    end

    FocusOnChromeSignal:connect(function(a1) -- Line: 328; upvalues: u2 (val), u123 (val)
        if a1 and not u2._subMenuConfig.nine_dot[a1] then
            u123:setSelected(a1)
        end

        u123:enableFocusNav()
    end)

    FocusOffChromeSignal:connect(function() -- Line: 335; upvalues: u123 (val), FFlagEnableConsoleExpControls (upval)
        u123:disableFocusNav()

        if FFlagEnableConsoleExpControls then
            u123:setShortcutBar(nil)
        end
    end)

    return u123
end

function u134.storeChromeInteracted(a1) -- Line: 347; upvalues: LocalStore (val)
    if LocalStore.isEnabled() then
        LocalStore.storeForLocalPlayer("ChromeInteracted3", true)
    end
end

function u134:updateScreenSize(a2, a3, a4, a5)
    -- Line: 353
    -- upvalues: Constants (val)
    -- types: self: table, a2: userdata, a3: boolean, a4: boolean, a5: boolean
    local v1 = if not a3 then
        Constants.NON_MOBILE_SLOTS - Constants.CORE_SLOTS
    else
        if not a5 then
            if not a4 then
                Constants.MOBILE_LANDSCAPE_SLOTS - Constants.CORE_SLOTS
            else
                Constants.MOBILE_PORTRAIT_SLOTS - Constants.CORE_SLOTS
        else
            Constants.MOBILE_TINY_PORTRAIT_SLOTS - Constants.CORE_SLOTS

    if v1 ~= self._mostRecentlyUsedAndPinnedLimit then
        self._mostRecentlyUsedAndPinnedLimit = v1
        self:updateMenuList()
        self:updateNotificationTotals()
    end

    self:updateWindowSizeSignals()
end

function u134:updateWindowSizeSignals() -- Line: 389
    for i, j in self._integrations do
        if j.windowSize then
            j.windowSize:updateConstraints()
        end
    end
end

function u134.notificationIndicator(a1) -- Line: 397
    return a1._notificationIndicator
end

function u134.nineDotActivityIndicatorVisible(a1) -- Line: 401
    return a1._nineDotActivityIndicatorVisible
end

function u134.setNineDotActivityIndicatorVisible(a1, a2, a3) -- Line: 405; types: a1: table, a2: string, a3: boolean
    local v1 = if not a3 then nil else true
    a1._nineDotActivityIndicatorKeys[a2] = v1

    a1:updateNineDotActivityIndicatorVisible()
end

function u134:updateNineDotActivityIndicatorVisible() -- Line: 412
    local v1 = next(self._nineDotActivityIndicatorKeys) ~= nil

    if self._currentSubMenu:get() == "nine_dot" then
        v1 = false
    end

    self._nineDotActivityIndicatorVisible:set(v1)
end

function u134:toggleSubMenu(a2) -- Line: 424; upvalues: isSideSheetEnabled (val), toggleSideSheet (ref)
    if isSideSheetEnabled and toggleSideSheet then
        toggleSideSheet(true)
        return
    end

    if not self._subMenuConfig[a2] then
        warn("Not a valid subMenuId:" .. a2)
        return
    end

    if self._currentSubMenu:get() == a2 then
        self._currentSubMenu:set(nil)
        return
    end

    self._currentSubMenu:set(a2)
end

function u134.currentSubMenu(a1) -- Line: 444
    return a1._currentSubMenu
end

function u134.inFocusNav(a1) -- Line: 448
    return a1._inFocusNav
end

function u134:enableFocusNav()
    -- Line: 452
    -- upvalues: GamepadService (val), FFlagEnableConsoleExpControls (val), Constants (val)
    if GamepadService.GamepadCursorEnabled then
        return
    end

    if not self._inFocusNav:get() then
        self._inFocusNav:set(true)
    end

    if FFlagEnableConsoleExpControls then
        self:setShortcutBar(Constants.UNIBAR_SHORTCUTBAR_ID)
    end
end

function u134:disableFocusNav() -- Line: 465; upvalues: GamepadService (val)
    if GamepadService.GamepadCursorEnabled then
        return
    end

    if self._inFocusNav:get() then
        self._inFocusNav:set(false)
        self._selectedItem:set(nil)
        self._currentSubMenu:set(nil)
    end
end

function u134:toggleWindow(a2) -- Line: 477; upvalues: u134 (val), LocalStore (val)
    if self._integrations[a2].components.Window then
        if not self._integrationsStatus[a2]
            or self._integrationsStatus[a2] == u134.IntegrationStatus.None then
            self._integrationsStatus[a2] = u134.IntegrationStatus.Window
        elseif self._integrationsStatus[a2] ~= u134.IntegrationStatus.Icon then
            self._integrationsStatus[a2] = u134.IntegrationStatus.Icon
        else
            self._integrationsStatus[a2] = u134.IntegrationStatus.Window
        end

        self._onIntegrationStatusChanged:fire(a2, self._integrationsStatus[a2])
    end

    if LocalStore.isEnabled()
        and self._integrations[a2]
        and self._integrations[a2].persistWindowState then
        local ChromeWindowStatus = LocalStore.loadForLocalPlayer("ChromeWindowStatus") or {}
        ChromeWindowStatus[a2] = self._integrationsStatus[a2] == u134.IntegrationStatus.Window

        LocalStore.storeForLocalPlayer("ChromeWindowStatus", ChromeWindowStatus)
    end

    self:updateMenuList()
end

function u134:isWindowOpen(a2) -- Line: 503; upvalues: u134 (val)
    return self._integrations[a2].components.Window
        and self._integrationsStatus[a2] == u134.IntegrationStatus.Window
end

function u134.menuList(a1) -- Line: 507
    return a1._menuList
end

function u134.windowList(a1) -- Line: 511
    return a1._windowList
end

function u134.dragConnection(a1, a2) -- Line: 515
    if a1._integrations[a2] then
        return a1._dragConnection[a2]
    end

    return nil
end

function u134:updateLocalization(a2) -- Line: 523
    self._localizedLabelKeys[a2.id] = {}
    local v1 = self._localizedLabelKeys[a2.id]
    v1.label = a2.label
    local label = a2.label
    local success, err = pcall(function() -- Line: 534; upvalues: label (ref), self (val)
        label = self._localization:Format(label)
    end)

    if not success then
        label = a2.label
        warn(err)
    end

    a2.label = label

    if a2.secondaryAction then
        local v2 = self._localizedLabelKeys[a2.id]
        v2.secondaryActionLabel = a2.secondaryAction.label
        local label_2 = a2.secondaryAction.label
        local success_2, err_2 = pcall(function() -- Line: 548; upvalues: label_2 (ref), self (val)
            label_2 = self._localization:Format(label_2)
        end)

        if not success_2 then
            label_2 = a2.secondaryAction.label
            warn(err_2)
        end

        a2.secondaryAction.label = label_2
    end

    return a2
end

function u134.register(a1, a2)
    -- Line: 563
    -- upvalues: isSideSheetEnabled (val), SideSheetPlacement (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: SideSheetOpenBehavior (val), u134 (val), AvailabilitySignal (val), NotifySignal (val)
    -- upvalues: WindowSizeSignal (val), Constants (val), FFlagEnableConsoleExpControls (val), GamepadService (val)
    if a1._integrations[a2.id] then
        warn(string.format(a2.id .. "already registered", debug.traceback()))

        for i, j in a1._integrationsConnections[a2.id] do
            j:disconnect()
        end
    end

    a1._integrationsConnections[a2.id] = {}
    local v1 = a1._integrationsConnections[a2.id]

    if isSideSheetEnabled then
        if a2.sideSheetPlacement == nil then
            a2.sideSheetPlacement = SideSheetPlacement.BelowFold
        end

        if FFlagKeepSideSheetOpenBesideMenu and a2.sideSheetOpenBehavior == nil then
            a2.sideSheetOpenBehavior = SideSheetOpenBehavior.CloseSheet
        end
    end

    if a2.initialAvailability == nil then
        a2.initialAvailability = u134.AvailabilitySignal.Unavailable
    end

    if a2.availability == nil then
        a2.availability = AvailabilitySignal.new(a2.initialAvailability or u134.AvailabilitySignal.Unavailable)
    end

    if a2.notification == nil then
        a2.notification = NotifySignal.new()
    end

    if a2.components == nil then
        a2.components = {}
    end

    if a2.availability then
        v1[#v1 + 1] = (a2.availability:connect(function() -- Line: 601; upvalues: a1 (val), a2 (ref)
            a1:availabilityChanged(a2)
        end))
    end

    if a2.notification and not a2.notification:excludeFromTotalCounts() then
        v1[#v1 + 1] = (a2.notification:connect(function() -- Line: 607; upvalues: a1 (val)
            a1:updateNotificationTotals()
        end))
    end

    if a2.windowSize == nil and a2.components and a2.components.Window then
        a2.windowSize = WindowSizeSignal.new()
    end

    if not u134:getWindowStatusFromStore(a2.id) then
        if a2.windowDefaultOpen then
            a1._integrationsStatus[a2.id] = u134.IntegrationStatus.Window
            a1._onIntegrationStatusChanged:fire(a2.id, a1._integrationsStatus[a2.id])
        end
    elseif a2.persistWindowState or a2.windowDefaultOpen then
        a1._integrationsStatus[a2.id] = u134.IntegrationStatus.Window
        a1._onIntegrationStatusChanged:fire(a2.id, a1._integrationsStatus[a2.id])
    end

    local startingWindowPosition_2 = UDim2.fromOffset(Constants.MENU_ICON_SCREEN_SIDE_OFFSET, Constants.WINDOW_DEFAULT_PADDING)

    if a2.startingWindowPosition then
        startingWindowPosition_2 = a2.persistWindowState and a1:getWindowPositionFromStore(a2.id)
            or a2.startingWindowPosition
    end

    a1._windowPositions[a2.id] = startingWindowPosition_2
    a2 = a1:updateLocalization(a2)
    local u176 = a2
    a1._integrations[a2.id] = u176

    if FFlagEnableConsoleExpControls and a2.selected then
        v1[#v1 + 1] = ((a1:selectedItem()):connect(function(a1)
            -- Line: 641
            -- upvalues: u176 (val), GamepadService (upval), a2 (ref)
            if u176.id == a1 then
                if GamepadService.GamepadCursorEnabled then
                    return
                end

                a2.selected(u176)
            end
        end))
    end

    return u176
end

function u134:createIconProps(a2, a3) -- Line: 654; upvalues: u138 (val); types: self: table, a3: number?
    local v1 = a3 or 0

    if self._integrations[a2] then
        return {
            isDivider = false,
            id = a2,
            children = {},
            order = v1,
            component = self._integrations[a2].components.Icon,
            integration = self._integrations[a2],
            activated = function() -- Line: 664; upvalues: self (val), a2 (val)
                self:activate(a2)
            end,
        }
    end

    return {
        id = a2,
        children = {},
        order = v1,
        activated = noop,
        integration = u138,
    }
end

function u134:createWidgetProps(a2, a3) -- Line: 679; types: self: table, a3: number?
    local v1 = self._integrations[a2]

    if v1 and v1.components.Widget then
        return {
            id = a2,
            children = {},
            order = a3 or 0,
            component = v1.components.Widget,
            integration = v1,
            activated = noop,
        }
    end

    return nil
end

function u134:isIntegrationValid(a2) -- Line: 695; upvalues: u134 (val)
    local v1 = self._integrations[a2]

    if not v1 then
        return false
    end

    local availability = v1.availability

    return availability and (availability:get()) ~= u134.AvailabilitySignal.Unavailable
end

function u134:updateMenuList()
    -- Line: 708
    -- upvalues: u138 (val), isSideSheetEnabled (val), FFlagEnableChromeWindowsNotInMenu (val)
    local collectMenu
    local u1 = 0
    local u2 = 0

    local function iconProps(a1) -- Line: 712; upvalues: u2 (ref), self (val)
        u2 = u2 + 1
        return self:createIconProps(a1, u2)
    end

    local function windowProps(a1) -- Line: 717; upvalues: u2 (ref), self (val), u138 (upval)
        u2 = u2 + 1

        if self._integrations[a1] then
            return {
                id = a1,
                children = {},
                order = u2,
                component = self._integrations[a1].components.Window,
                activated = noop,
                integration = self._integrations[a1],
            }
        end

        return {
            id = a1,
            children = {},
            order = u2,
            activated = noop,
            integration = u138,
        }
    end

    local function divider(a1) -- Line: 739; upvalues: u1 (ref), u2 (ref), u138 (upval)
        u1 = u1 + 1
        u2 = u2 + 1

        return {
            isDivider = true,
            id = "DIV" .. u1,
            order = u2,
            children = {},
            activated = noop,
            integration = u138,
        }
    end

    function collectMenu(a1, a2, a3)
        -- Line: 752
        -- upvalues: divider (val), u1 (ref), collectMenu (val), isSideSheetEnabled (upval), self (val), u2 (ref)
        -- upvalues: windowProps (val), iconProps (val)
        local v1, v2
        local v3 = 0
        local v4 = a2

        for k, v in pairs(a1) do
            if type(v) ~= "table" then
                if typeof(v) ~= "string" then
                    error((("Only tables or strings should be passed into the items list, received %* (at key %*)"):format(v, k)))
                end

                if isSideSheetEnabled or not self._subMenuConfig[v] then
                    if self:isIntegrationValid(v) then
                        if self:isWindowOpen(v) then
                            v1 = windowProps(v)
                            table.insert(v5, v1)
                        end

                        table.insert(v4.children, (iconProps(v)))

                        v3 = v3 + 1
                    end
                elseif self:isIntegrationValid(v) then
                    u2 = u2 + 1
                    v2 = self:createIconProps(v, u2)
                    v3 = v3 + 1

                    collectMenu(self._subMenuConfig[v], v2, v5)

                    if #v2.children > 0 then
                        table.insert(v4.children, v2)
                    end
                end
            else
                if not #v4.children then
                    table.insert(v4.children, (divider(u1)))
                end

                if 0 < (collectMenu(v, v4, v5)) then
                    table.insert(v4.children, (divider(u1)))
                end
            end
        end

        return v3
    end

    local v1 = {children = {}}
    local v2 = {}

    collectMenu(self._menuConfig, v1, v2)

    if #v1.children
        and v1.children[#v1.children]
        and v1.children[#v1.children].isDivider then
        table.remove(v1.children, #v1.children)
    end

    if FFlagEnableChromeWindowsNotInMenu then
        local v3 = {}

        for i, j in v2 do
            v3[j.id] = true
        end

        for k, n in self._integrations do
            if self:isWindowOpen(k) and not v3[k] then
                table.insert(v2, (windowProps(k)))
            end
        end
    end

    self._menuList:set(v1.children)
    self._windowList:set(v2)
    self:repairSelected()
end

if isSideSheetEnabled then
    function u134:updateSideSheet()
        -- Line: 826
        -- upvalues: SideSheetPlacement (val), FFlagSideSheetUnifiedMenuOrder (val), FFlagEnableSideSheetWidgets (val)
        -- upvalues: isPioneerLaunch (val), registerSideSheetIntegrations (ref)
        local u96 = 0
        local u86 = {}
        local u87 = {}
        local u88 = {}
        local u89 = {}
        local u90 = {}
        local u91 = {}

        local function addIntegration(a1)
            -- Line: 835
            -- upvalues: self (val), SideSheetPlacement (upval), u87 (val), u96 (ref)
            -- upvalues: FFlagSideSheetUnifiedMenuOrder (upval), u88 (val), u86 (val), u89 (val)
            -- upvalues: FFlagEnableSideSheetWidgets (upval), isPioneerLaunch (upval), u90 (val), u91 (val)
            local v1 = self._integrations[a1]

            if v1
                and v1.sideSheetPlacement ~= SideSheetPlacement.None
                and self:isIntegrationValid(a1) then
                local v2

                if v1.sideSheetPlacement == SideSheetPlacement.Unibar then
                    table.insert(u87, (self:createIconProps(a1, u96)))
                    return
                end

                if v1.sideSheetPlacement == SideSheetPlacement.BelowFold then
                    table.insert(u88, (self:createIconProps(a1, u96)))
                    return
                end

                if FFlagSideSheetUnifiedMenuOrder
                    and v1.sideSheetPlacement == SideSheetPlacement.AboveFold then
                    table.insert(u88, (self:createIconProps(a1, u96)))
                    return
                end

                if v1.sideSheetPlacement == SideSheetPlacement.AboveFold then
                    table.insert(u86, (self:createIconProps(a1, u96)))
                    return
                end

                if v1.sideSheetPlacement == SideSheetPlacement.SessionAction then
                    table.insert(u89, (self:createIconProps(a1, u96)))
                    return
                end

                if v1.sideSheetPlacement == SideSheetPlacement.ScrollableContentTop then
                    if not FFlagEnableSideSheetWidgets and not isPioneerLaunch() then
                        return
                    end

                    v2 = self:createWidgetProps(a1, u96)

                    if not v2 then
                        return
                    end

                    table.insert(u90, v2)

                    return
                end

                if v1.sideSheetPlacement == SideSheetPlacement.ScrollableContentBottom then
                    if FFlagEnableSideSheetWidgets or isPioneerLaunch() then
                        v2 = self:createWidgetProps(a1, u96)

                        if v2 then
                            table.insert(u91, v2)
                        end
                    end
                end
            end
        end

        local v1 = nil
        local v2 = nil

        for i, j in self._menuConfig, v1, v2 do
            for k, n in j do
                u96 = u96 + 1
                addIntegration(n)
            end
        end

        v1 = nil
        v2 = nil

        for m, i5 in self._subMenuConfig, v1, v2 do
            for i6, i7 in i5 do
                u96 = u96 + 1
                addIntegration(i7)
            end
        end

        registerSideSheetIntegrations({
            unibarIntegrations = u87,
            aboveFoldIntegrations = u86,
            belowFoldIntegrations = u88,
            sessionActionIntegrations = u89,
            scrollableContentTopWidgetIntegrations = u90,
            scrollableContentBottomWidgetIntegrations = u91,
        })
    end
end

function u134:availabilityChanged(a2) -- Line: 899; upvalues: isSideSheetEnabled (val)
    self:updateNotificationTotals()
    self:updateMenuList()

    if isSideSheetEnabled then
        self:updateSideSheet()
    end
end

function u134.subMenuNotifications(a1, a2) -- Line: 907; upvalues: NotifySignal (val)
    if not a1._subMenuNotifications[a2] then
        a1._subMenuNotifications[a2] = (NotifySignal.new(true))
    end

    return a1._subMenuNotifications[a2]
end

function u134.totalNotifications(a1) -- Line: 914
    return a1._totalNotifications
end

function u134.onIntegrationRegistered(a1) -- Line: 918
    return a1._onIntegrationRegistered
end

function u134.onIntegrationActivated(a1) -- Line: 922
    return a1._onIntegrationActivated
end

function u134.onIntegrationHovered(a1) -- Line: 926
    return a1._onIntegrationHovered
end

function u134.onIntegrationStatusChanged(a1) -- Line: 930
    return a1._onIntegrationStatusChanged
end

function u134.integrations(a1) -- Line: 934
    return a1._integrations
end

function u134:updateNotificationTotals() -- Line: 938; upvalues: u134 (val)
    local v1, v2, v3, v4
    local v5 = 0
    local v6 = nil
    local v7 = nil
    local v8 = self

    for i, j in self._integrations, v6, v7 do
        v3 = j.availability:get()

        if v3 ~= u134.AvailabilitySignal.Unavailable then
            v3 = j.availability:get()

            if v3 ~= u134.AvailabilitySignal.Pinned
                and not j.notification:excludeFromTotalCounts() then
                v3 = j.notification:get()

                if v3 and v3.type == "count" then
                    assert(typeof(v3.value) == "number", "Expected count value to be number")

                    v5 = v5 + v3.value
                end
            end
        end
    end

    v8._totalNotifications:fireCount(v5)

    v6 = nil
    v7 = nil

    for k, n in v8._subMenuNotifications, v6, v7 do
        v3 = v8:withinCurrentTopLevelMenu(k)
        v5 = 0

        if v3 then
            v4 = nil
            v1 = nil

            for m, i5 in v3.children, v4, v1 do
                if not v8:withinCurrentTopLevelMenu(i5.id) then
                    v2 = i5.integration.availability:get()

                    if v2 ~= u134.AvailabilitySignal.Unavailable
                        and not i5.integration.notification:excludeFromTotalCounts() then
                        v2 = i5.integration.notification:get()

                        if v2 and v2.type == "count" then
                            assert(typeof(v2.value) == "number", "Expected count value to be number")

                            v5 = v5 + v2.value
                        end
                    end
                end
            end

            n:fireCount(v5)
        end
    end
end

function u134.configureMenu(a1, a2) -- Line: 982
    a1._menuConfig = a2
    a1:updateNotificationTotals()
    a1:updateMenuList()
end

function u134.configureSubMenu(a1, a2, a3) -- Line: 988; upvalues: NotifySignal (val), isSideSheetEnabled (val)
    a1._subMenuConfig[a2] = a3

    if not a1._subMenuNotifications[a2] then
        a1._subMenuNotifications[a2] = (NotifySignal.new(true))
    end

    a1:updateNotificationTotals()
    a1:updateMenuList()

    if isSideSheetEnabled then
        a1:updateSideSheet()
    end
end

if FFlagEnableConsoleExpControls then
    function u134:registerShortcut(a2) -- Line: 1001; upvalues: u134 (val)
        self._shortcutService:registerShortcut(a2)

        local u11 = self._shortcutService:getShortcut(a2.id)

        if u11.integration and self._integrations[u11.integration] then
            local u18 = self._integrations[u11.integration]

            if (u18.availability:get()) == u134.AvailabilitySignal.Unavailable then
                u11.availability:unavailable()
            end

            u18.availability:connect(function() -- Line: 1009; upvalues: u18 (val), u134 (upval), u11 (val)
                local v1 = u18.availability:get()

                if v1 == u134.AvailabilitySignal.Unavailable then
                    u11.availability:unavailable()
                    return
                end

                if v1 == u134.AvailabilitySignal.Available
                    or v1 == u134.AvailabilitySignal.Pinned then
                    u11.availability:available()
                end
            end)
        end
    end

    function u134:activateShortcut(a2) -- Line: 1023; upvalues: FFlagIntegrationsChromeShortcutTelemetry (val)
        local v1 = self._shortcutService:getShortcut(a2)

        if not v1.integration then
            self._shortcutService:activateShortcut(a2)
            return
        end

        if v1.activated then
            if not FFlagIntegrationsChromeShortcutTelemetry then
                return
            end

            self._shortcutService:activateShortcut(a2)

            self._onIntegrationActivated:fire(
                v1.integration,
                {fromShortcut = true}
            )

            return
        end

        if FFlagIntegrationsChromeShortcutTelemetry then
            self:activate(
                v1.integration,
                {fromShortcut = true}
            )
            return
        end

        self:activate(v1.integration)
    end

    function u134:configureShortcutBar(a2, a3) -- Line: 1043
        self._shortcutService:configureShortcutBar(a2, a3)
    end

    function u134:setShortcutBar(a2) -- Line: 1047
        self._shortcutService:setShortcutBar(a2)
    end

    function u134.getCurrentShortcutBar(a1) -- Line: 1051
        return a1._currentShortcutBar
    end

    function u134:getShortcutsFromBar(a2) -- Line: 1055
        return self._shortcutService:getShortcutsFromBar(a2, self._integrations)
    end

    function u134.getCurrentShortcuts(a1) -- Line: 1059
        return a1:getShortcutsFromBar((a1._currentShortcutBar:get()))
    end

    function u134.onShortcutBarChanged(a1) -- Line: 1063
        return a1._shortcutService.onShortcutBarChanged
    end

    function u134.selectMenuIcon(a1) -- Line: 1067
        a1._triggerMenuIcon:fire()
    end

    function u134.onTriggerMenuIcon(a1) -- Line: 1071
        return a1._triggerMenuIcon
    end

    function u134:setHideShortcutBar(a2, a3) -- Line: 1075; types: self: table, a3: boolean?
        self._shortcutService:setHideShortcutBar(a2, a3)
    end

    function u134:getHideShortcutBar() -- Line: 1079
        return self._shortcutService:getHideShortcutBar()
    end
end

if isInExperienceUIVREnabled then
    function u134.onTriggerVRToggleButton(a1) -- Line: 1085
        return a1._triggerVRToggleButton
    end

    function u134.showTopBar(a1) -- Line: 1089
        return a1._topBarVisibility:get()
    end

    function u134.getTopBarVisibiity(a1) -- Line: 1093
        return a1._topBarVisibility
    end

    function u134.connectTopBarVisibility(a1, a2) -- Line: 1097
        a1._topBarVisibility = a2
    end
end

function u134.gesture(a1, a2, a3, a4) -- Line: 1102; types: a1: table, a3: table?, a4: userdata?
    if a1._integrations[a2] then
        a1._dragConnection[a2] = {connection = a3, inputObject = a4}
    end
end

function u134:withinCurrentTopLevelMenu(a2) -- Line: 1115
    for i, j in (self._menuList:get()) do
        if j.id == a2 then
            return j, i
        end
    end

    return nil, 0
end

function u134.withinCurrentSubmenu(a1, a2) -- Line: 1125
    local v1 = a1._currentSubMenu:get()

    if not v1 then
        return false
    end

    local children = nil

    for i, j in (a1._menuList:get()) do
        if j.id == v1 then
            children = j.children
            break
        end
    end

    if not children then
        return false
    end

    for k, n in children do
        if n.id == a2 then
            return true
        end
    end

    return false
end

if isSideSheetEnabled then
    function u134.withinOpenSideSheet(a1, a2)
        -- Line: 1155
        -- upvalues: getSideSheetVisibility (ref), SideSheetPlacement (val)
        if not getSideSheetVisibility() then
            return false
        end

        for i, j in a1._integrations do
            if j.id == a2 and j.sideSheetPlacement ~= SideSheetPlacement.None then
                return true
            end
        end

        return false
    end
end

function u134.windowPosition(a1, a2) -- Line: 1170
    return a1._windowPositions[a2]
end

function u134.updateWindowPosition(a1, a2, a3)
    -- Line: 1174
    -- upvalues: LocalStore (val)
    -- types: a1: table, a3: Vector2
    if LocalStore.isEnabled()
        and a1._integrations[a2]
        and a1._integrations[a2].persistWindowState then
        local ChromeWindowPosition = LocalStore.loadForLocalPlayer("ChromeWindowPosition") or {}
        ChromeWindowPosition[a2] = {
            a3.X.Scale,
            a3.X.Offset,
            a3.Y.Scale,
            a3.Y.Offset,
        }

        LocalStore.storeForLocalPlayer("ChromeWindowPosition", ChromeWindowPosition)
    end

    a1._windowPositions[a2] = a3
end

function u134.getWindowStatusFromStore(a1, a2) -- Line: 1187; upvalues: LocalStore (val)
    if not LocalStore.isEnabled() then
        return nil
    end

    local ChromeWindowStatus = LocalStore.loadForLocalPlayer("ChromeWindowStatus") or {}

    return ChromeWindowStatus[a2] or false
end

function u134.getWindowPositionFromStore(a1, a2) -- Line: 1197; upvalues: LocalStore (val)
    if not LocalStore.isEnabled() then
        return nil
    end

    local ChromeWindowPosition = LocalStore.loadForLocalPlayer("ChromeWindowPosition") or {}
    local v1 = ChromeWindowPosition[a2] or nil

    if v1 then
        return (UDim2.new(v1[1], v1[2], v1[3], v1[4]))
    end

    return nil
end

function u134:activate(a2, a3)
    -- Line: 1208
    -- upvalues: FFlagAllowGrayUnsupportedFeatures (val), FFlagIntegrationsChromeShortcutTelemetry (val)
    -- upvalues: FFlagEnableConsoleExpControls (val)
    local v1 = nil

    if self._integrations[a2] then
        local v2 = self._integrations[a2]

        if FFlagAllowGrayUnsupportedFeatures and v2.isDisabled then
            if v2.disabledActivated then
                v2.disabledActivated(v2)
            end

            return
        end

        local activated = self._integrations[a2].activated

        if not FFlagIntegrationsChromeShortcutTelemetry then
            self._onIntegrationActivated:fire(a2)
        else
            self._onIntegrationActivated:fire(a2, a3)
        end

        self:storeChromeInteracted()

        if not activated then
            if self._subMenuConfig[a2] then
                self:toggleSubMenu(a2)
            end

            self:toggleWindow(a2)
        else
            local success, err = pcall(function()
                -- Line: 1232
                -- upvalues: activated (val), self (val), a2 (val), FFlagEnableConsoleExpControls (upval)
                activated(self._integrations[a2])

                if not FFlagEnableConsoleExpControls then
                    self:disableFocusNav()
                end
            end)

            if not success then
                warn("ChromeService: activate error thrown for " .. a2)

                v1 = err
            end
        end

        if self._currentSubMenu:get() ~= a2 then
            self._currentSubMenu:set(nil)
        end
    end

    if v1 then
        error(v1)
    end
end

function u134:selectedItem() -- Line: 1260
    return self._selectedItem
end

function u134:setSelected(a2) -- Line: 1264; upvalues: UserInputService (val)
    local v1, v2 = self:withinCurrentTopLevelMenu(a2 or "")

    if not v1 then
        return
    end

    local LastInputType = UserInputService:GetLastInputType()
    local v3 = true

    if LastInputType ~= Enum.UserInputType.MouseButton1 then
        v3 = LastInputType == Enum.UserInputType.Touch
    end

    local v4 = self._currentSubMenu:get()

    if v4 and v4 ~= a2 and not v3 then
        self:toggleSubMenu(v4)
    end

    self._selectedItemIdx = v2
    self._selectedItem:set(a2)
end

function u134.setSelectedByOffset(a1, a2) -- Line: 1282; types: a1: table, a2: number
    local v1
    local v2 = a1._menuList:get()
    _, v1 = a1:withinCurrentTopLevelMenu((a1._selectedItem:get()) or "")

    if v1 > 0 then
        a1:setSelected(v2[(math.clamp(v1 + a2, 1, #v2))].id)
    end
end

function u134:repairSelected() -- Line: 1292
    if self._selectedItem:get() then
        local _selectedItemIdx
        _, _selectedItemIdx = self:withinCurrentTopLevelMenu((self._selectedItem:get()) or "")

        if _selectedItemIdx == 0 then
            _selectedItemIdx = self._selectedItemIdx
        end

        local v1 = self._menuList:get()
        self:setSelected(v1[(math.clamp(_selectedItemIdx, 1, #v1))].id)
    end
end

function u134.configureOrderAlignment(a1, a2) -- Line: 1306
    if a1._orderAlignment:get() ~= a2 then
        a1._orderAlignment:set(a2)
        a1:updateMenuList()
    end
end

function u134.orderAlignment(a1) -- Line: 1313
    return a1._orderAlignment
end

function u134.setMenuAbsolutePosition(a1, a2) -- Line: 1317; types: a1: table, a2: userdata
    if a2 ~= a1._menuAbsolutePosition then
        a1._menuAbsolutePosition = a2
        a1._layout:set((createUnibarLayoutInfo(a2, a1._menuAbsoluteSizeOpen)))
    end
end

function u134.setMenuAbsoluteSize(a1, a2) -- Line: 1324; types: a1: table, a2: userdata
    if a2 ~= a1._menuAbsoluteSizeOpen then
        a1._menuAbsoluteSizeOpen = a2
        a1._layout:set((createUnibarLayoutInfo(a1._menuAbsolutePosition, a2)))
    end
end

function u134.layout(a1) -- Line: 1331
    return a1._layout
end

return u134