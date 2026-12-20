-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsoleMaster
-- Decompile time: 16.62 ms

local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local DevConsole = script.Parent.DevConsole
local Constants = require(DevConsole.Constants)
local Components = DevConsole.Components
local DevConsoleWindow = require(Components.DevConsoleWindow)
local DataProvider = require(Components.DataProvider)
local MainViewLog = require(Components.Log.MainViewLog)
local MainViewMemory = require(Components.Memory.MainViewMemory)
local MainViewNetwork = require(Components.Network.MainViewNetwork)
local MainViewScripts = require(Components.Scripts.MainViewScripts)
local MainViewDataStores = require(Components.DataStores.MainViewDataStores)
local MainViewServerStats = require(Components.ServerStats.MainViewServerStats)
local MainViewActionBindings = require(Components.ActionBindings.MainViewActionBindings)
local MainViewServerJobs = require(Components.ServerJobs.MainViewServerJobs)
local MainViewMicroProfiler = require(Components.MicroProfiler.MainViewMicroProfiler)
local MainViewScriptProfiler = require(Components.ScriptProfiler.MainViewScriptProfiler)
local MainViewDebugVisualizations = require(Components.DebugVisualizations.MainViewDebugVisualizations)
local MainViewLuauHeap = require(Components.LuauHeap.MainViewLuauHeap)
local MainViewVoiceChat = require(Components.VoiceChat.MainViewVoiceChat)
local MainViewVoiceDebug = require(Components.VoiceDebug.MainViewVoiceDebug)
local GetFFlagVoiceDebugConsoleV2 = require(Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local IsVoiceDebugTabEngineVersionSupported = require(Components.VoiceDebug.IsVoiceDebugTabEngineVersionSupported)
local GetFFlagDevConsoleVoiceDebugPlayerVisible = require(Components.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugRoleTab = require(Components.VoiceDebug.VoiceDebugRoleTab)
local VoiceDebugRoleConstants = require(Components.VoiceDebug.VoiceDebugRoleConstants)
local MainViewRequestOrchestrator = require(Components.RequestOrchestrator.MainViewRequestOrchestrator)
local RCCProfilerDataCompleteListener = require(Components.MicroProfiler.RCCProfilerDataCompleteListener)
local getClientReplicator = require(DevConsole.Util.getClientReplicator)
local MainView = require(DevConsole.Reducers.MainView)
local DevConsoleReducer = require(DevConsole.Reducers.DevConsoleReducer)
local Actions = DevConsole.Actions
local SetDevConsoleVisibility = require(Actions.SetDevConsoleVisibility)
local SetTabList = require(Actions.SetTabList)
local MiddleWare = DevConsole.MiddleWare
local DevConsoleAnalytics = require(MiddleWare.DevConsoleAnalytics)
local PlayerPermissionsModule = require(CoreGui.RobloxGui.Modules.PlayerPermissionsModule)
local EngineFeature = game:GetEngineFeature("ScriptProfiler")
local u171 = game:DefineFastFlag("DevConsoleRequestOrchestratorTab2", false)
local u177 = game:DefineFastFlag("DevConsoleAdminSeesDevTabs", false)
local EngineFeature_2 = game:GetEngineFeature("InputDebugDevConsole")
local u184 = if not EngineFeature_2 then 0 else 1
local MainViewInputDebug = if not EngineFeature_2 then
    nil
else
    require(Components.InputDebug.MainViewInputDebug)
local default = require(CoreGui.RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u201 = false
local u202 = {Log = {layoutOrder = 1, hasClientServer = true, tab = MainViewLog}}
u202.Memory = {layoutOrder = 2, hasClientServer = true, tab = MainViewMemory}
u202.Network = {layoutOrder = 3, hasClientServer = true, tab = MainViewNetwork}
u202.Scripts = {layoutOrder = 4, tab = MainViewScripts}
u202.DataStores = {layoutOrder = 5, tab = MainViewDataStores}
u202.ServerStats = {layoutOrder = 6, tab = MainViewServerStats}
u202.ActionBindings = {layoutOrder = 7, tab = MainViewActionBindings}
u202.ServerJobs = {layoutOrder = 8, tab = MainViewServerJobs}
u202.MicroProfiler = {layoutOrder = 9, tab = MainViewMicroProfiler}
u202.DebugVisualizations = {layoutOrder = 10, tab = MainViewDebugVisualizations}
u202.ScriptProfiler = if not EngineFeature then nil else {layoutOrder = 11, tab = MainViewScriptProfiler}
u202.LuauHeap = {layoutOrder = 12, tab = MainViewLuauHeap}
u202["Input Debug"] = if not EngineFeature_2 then nil else {layoutOrder = 13, tab = MainViewInputDebug}
local u253 = {Log = {layoutOrder = 1, tab = MainViewLog}}
u253.Memory = {layoutOrder = 2, tab = MainViewMemory}
u253.ScriptProfiler = if not EngineFeature then nil else {layoutOrder = 3, tab = MainViewScriptProfiler}
u253.LuauHeap = {layoutOrder = 4, tab = MainViewLuauHeap}
u253.VoiceChat = if GetFFlagVoiceDebugConsoleV2()
    or not game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)
        or not default or not default:canUseService() then
    nil
else
    {layoutOrder = 5, tab = MainViewVoiceChat}
local u305 = {Log = {layoutOrder = 1, tab = MainViewLog}}
u305.Memory = {layoutOrder = 2, tab = MainViewMemory}
local u314 = {}
u314.VoiceChat = {
    tab = MainViewVoiceChat,
    layoutOrder = u184 + 13,
    isEnabled = function() -- Line: 187; upvalues: GetFFlagVoiceDebugConsoleV2 (val), Constants (val), default (val)
        local EngineFeature_2 = not GetFFlagVoiceDebugConsoleV2()

        if EngineFeature_2 then
            EngineFeature_2 = game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)

            if EngineFeature_2 then
                EngineFeature_2 = false

                if default ~= nil then
                    EngineFeature_2 = default:canUseService()
                end
            end
        end

        return EngineFeature_2
    end,
}
u314.VoiceDebug = {
    tab = MainViewVoiceDebug,
    layoutOrder = u184 + 14,
    playerVisibleLayoutOrder = u184 + 13,
    isEnabled = function() -- Line: 202; upvalues: u201 (ref)
        return u201
    end,
}
u314.RequestOrchestrator = {
    layoutOrder = 100,
    tab = MainViewRequestOrchestrator,
    isEnabled = function() -- Line: 209; upvalues: u171 (val)
        return u171
    end,
}
local u365 = {}
u365.__index = u365
local u366 = {}
u366[Enum.Platform.Windows] = Constants.FormFactor.Large
u366[Enum.Platform.OSX] = Constants.FormFactor.Large
u366[Enum.Platform.IOS] = Constants.FormFactor.Small
u366[Enum.Platform.Android] = Constants.FormFactor.Small
u366[Enum.Platform.XBoxOne] = Constants.FormFactor.Console
u366[Enum.Platform.PS4] = Constants.FormFactor.Console
u366[Enum.Platform.PS3] = Constants.FormFactor.Console
u366[Enum.Platform.XBox360] = Constants.FormFactor.Console
u366[Enum.Platform.WiiU] = Constants.FormFactor.Console
u366[Enum.Platform.NX] = Constants.FormFactor.Console
u366[Enum.Platform.Ouya] = Constants.FormFactor.Console
u366[Enum.Platform.AndroidTV] = Constants.FormFactor.Console
u366[Enum.Platform.Chromecast] = Constants.FormFactor.Console
u366[Enum.Platform.Linux] = Constants.FormFactor.Large
u366[Enum.Platform.SteamOS] = Constants.FormFactor.Console
u366[Enum.Platform.WebOS] = Constants.FormFactor.Large
u366[Enum.Platform.DOS] = Constants.FormFactor.Large
u366[Enum.Platform.BeOS] = Constants.FormFactor.Large
u366[Enum.Platform.UWP] = Constants.FormFactor.Large
u366[Enum.Platform.None] = Constants.FormFactor.Large

local function isAdminAsync() -- Line: 241; upvalues: PlayerPermissionsModule (val), Players (val)
    return PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
end

local function getAdminTabList()
    -- Line: 248
    -- upvalues: u202 (val), u314 (val), GetFFlagDevConsoleVoiceDebugPlayerVisible (val)
    local playerVisibleLayoutOrder, v1
    local v2 = table.clone(u202)

    for k, v in pairs(u314) do
        if v.isEnabled == nil or v.isEnabled() then
            if not GetFFlagDevConsoleVoiceDebugPlayerVisible() then
                v1 = {tab = v.tab, layoutOrder = v.layoutOrder}
            else
                v1 = {tab = v.tab}
                playerVisibleLayoutOrder = v.playerVisibleLayoutOrder or v.layoutOrder
                v1.layoutOrder = playerVisibleLayoutOrder
            end

            v2[k] = v1
        end
    end

    return v2
end

function u365.new() -- Line: 270; upvalues: u365 (val)
    local u0 = {}
    setmetatable(u0, u365)

    u0.init = false
    u0.isDeveloperTabListActive = false
    u0.isEmployee = false
    u0.waitForStart = true
    u0.waitForStartBindable = Instance.new("BindableEvent")

    coroutine.wrap(function() -- Line: 281; upvalues: u0 (val)
        u0:SetupDevConsole()
    end)()

    return u0
end

function u365:SetupDevConsole()
    -- Line: 288
    -- upvalues: UserInputService (val), u366 (val), MainView (val), SetTabList (val), u305 (val)
    -- upvalues: DevConsoleAnalytics (val), Rodux (val), DevConsoleReducer (val), Roact (val), RoactRodux (val)
    -- upvalues: DataProvider (val), DevConsoleWindow (val), Constants (val), RCCProfilerDataCompleteListener (val)
    local v1 = u366[UserInputService:GetPlatform()]
    self.store = Rodux.Store.new(
        DevConsoleReducer,
        {MainView = MainView(nil, SetTabList(u305, "Log"))},
        {DevConsoleAnalytics}
    )
    local isVisible = (self.store:getState()).DisplayOptions.isVisible
    self.root = Roact.createElement(
        RoactRodux.StoreProvider,
        {store = self.store},
        {
            DataProvider = Roact.createElement(
                DataProvider,
                {isDeveloperView = false},
                {
                    App = Roact.createElement(
                        "ScreenGui",
                        {OnTopOfCoreBlur = true, DisplayOrder = 10},
                        {
                            DevConsoleWindow = Roact.createElement(
                                DevConsoleWindow,
                                {
                                    isDeveloperView = false,
                                    isMinimized = false,
                                    formFactor = v1,
                                    isVisible = isVisible,
                                    position = Constants.MainWindowInit.Position,
                                    size = Constants.MainWindowInit.Size,
                                    tabList = u305,
                                    onCloseCallback = function(a1) -- Line: 323; upvalues: self (val)
                                        self:SetServerStatsConnection(a1)
                                    end,
                                }
                            ),
                            RCCProfilerDataCompleteListener = Roact.createElement(RCCProfilerDataCompleteListener),
                        }
                    ),
                }
            ),
        }
    )
    self.waitForStart = false

    self.waitForStartBindable:Fire()
end

local u533 = u365.new()

function u365:refreshTabList()
    -- Line: 342
    -- upvalues: SetTabList (val), getAdminTabList (val), GetFFlagDevConsoleVoiceDebugPlayerVisible (val), u202 (val)
    if self.isEmployee then
        self.store:dispatch((SetTabList(getAdminTabList(), "Log", true)))
        return
    end

    if self.isDeveloperTabListActive then
        if GetFFlagDevConsoleVoiceDebugPlayerVisible() then
            self.store:dispatch((SetTabList(table.clone(u202), "Log", true)))
            return
        end

        self.store:dispatch((SetTabList(u202, "Log", true)))
    end
end

function u365.refreshVoiceDevConsoleAvailability(a1)
    -- Line: 354
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), default (val), IsVoiceDebugTabEngineVersionSupported (val)
    -- upvalues: u201 (ref), GetFFlagDevConsoleVoiceDebugPlayerVisible (val), u202 (val), VoiceDebugRoleTab (val)
    -- upvalues: VoiceDebugRoleConstants (val), u184 (val)
    if not GetFFlagVoiceDebugConsoleV2()
        or not default
        or not IsVoiceDebugTabEngineVersionSupported.get() then
        return
    end

    local function apply()
        -- Line: 373
        -- upvalues: default (upval), u201 (upval), GetFFlagDevConsoleVoiceDebugPlayerVisible (upval), u202 (upval)
        -- upvalues: VoiceDebugRoleTab (upval), VoiceDebugRoleConstants (upval), u184 (upval), a1 (val)
        local v1 = default:VoiceChatAvailable()

        if v1 == u201 then
            return
        end

        if GetFFlagDevConsoleVoiceDebugPlayerVisible() then
            u202.VoiceDebug = if not v1 then
                nil
            else
                {
                    tab = VoiceDebugRoleTab.Creator,
                    layoutOrder = VoiceDebugRoleConstants.CREATOR_TAB_LAYOUT_ORDER + u184,
                }
        end

        a1:refreshTabList()

        if GetFFlagDevConsoleVoiceDebugPlayerVisible() then
            a1:refreshPlayerVoiceDebugTab()
        end
    end

    ;(default:asyncInit():andThen(apply)):catch(apply)
end

function u365:refreshPlayerVoiceDebugTab()
    -- Line: 404
    -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (val), GetFFlagVoiceDebugConsoleV2 (val), default (val)
    -- upvalues: u201 (ref), u305 (val), VoiceDebugRoleTab (val), VoiceDebugRoleConstants (val)
    -- upvalues: MainViewVoiceDebug (val), SetTabList (val)
    if not GetFFlagDevConsoleVoiceDebugPlayerVisible() then
        return
    end

    local v1 = GetFFlagVoiceDebugConsoleV2() and default and u201
    u305.VoiceDebug = nil

    if v1 then
        if not GetFFlagDevConsoleVoiceDebugPlayerVisible() then
            u305.VoiceDebug = {layoutOrder = 3, tab = MainViewVoiceDebug}
        else
            u305.VoiceDebug = {
                tab = VoiceDebugRoleTab.Player,
                layoutOrder = VoiceDebugRoleConstants.PLAYER_TAB_LAYOUT_ORDER,
            }
        end
    end

    if not self.isEmployee and not self.isDeveloperTabListActive and not self.isLegacyAdmin then
        if GetFFlagDevConsoleVoiceDebugPlayerVisible() then
            self.store:dispatch((SetTabList(table.clone(u305), "Log", false)))
            return
        end

        self.store:dispatch((SetTabList(u305, "Log", false)))
    end
end

function u365:Start()
    -- Line: 437
    -- upvalues: Roact (val), CoreGui (val), getClientReplicator (val), u177 (val), PlayerPermissionsModule (val)
    -- upvalues: Players (val), GetFFlagDevConsoleVoiceDebugPlayerVisible (val), SetTabList (val), u253 (val)
    -- upvalues: u202 (val)
    if not self.init then
        if self.waitForStart then
            self.waitForStartBindable.Event:Wait()
        end

        self.init = true
        self.element = Roact.mount(self.root, CoreGui, "DevConsoleMaster")
        local v1 = getClientReplicator()

        task.spawn(function()
            -- Line: 447
            -- upvalues: u177 (upval), PlayerPermissionsModule (upval), Players (upval), self (val)
            -- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisible (upval), SetTabList (upval), u253 (upval)
            if u177 then
                if not PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer) then
                    return
                end

                self.isEmployee = true
                self:refreshTabList()

                return
            end

            if PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
                and not self.isDeveloperTabListActive then
                if GetFFlagDevConsoleVoiceDebugPlayerVisible() then
                    self.isLegacyAdmin = true
                end

                self.store:dispatch((SetTabList(u253, "Log", false)))
            end
        end)

        task.spawn(function() -- Line: 464; upvalues: self (val)
            self:refreshVoiceDevConsoleAvailability()
        end)

        if v1 then
            self._statsConnector = v1.StatsReceived:connect(function(a1)
                -- Line: 469
                -- upvalues: self (val), u177 (upval), SetTabList (upval), u202 (upval)
                if not self._statsConnector then
                    return
                end

                self._statsConnector:Disconnect()

                self._statsConnector = nil
                self.isDeveloperTabListActive = true

                if u177 then
                    self:refreshTabList()
                    return
                end

                self.store:dispatch((SetTabList(u202, "Log", true)))
            end)
            self:SetServerStatsConnection(true)
        end
    end
end

function u365.ToggleVisibility(a1) -- Line: 490; upvalues: GetFFlagVoiceDebugConsoleV2 (val), u533 (val)
    if not a1.init then
        if not GetFFlagVoiceDebugConsoleV2() then
            u533:Start()
        else
            a1:Start()
        end
    end

    a1:SetVisibility(not (a1.store:getState()).DisplayOptions.isVisible)
end

function u365:GetVisibility() -- Line: 503
    if not self.init then
        return false
    end

    local v1 = self.store:getState()

    if v1 and v1.DisplayOptions then
        return v1.DisplayOptions.isVisible and not v1.DisplayOptions.isMinimized
    end

    return false
end

function u365.SetServerStatsConnection(a1, a2) -- Line: 518; upvalues: getClientReplicator (val)
    local v1 = getClientReplicator()

    if v1 then
        v1:RequestServerStats(a2)
    end
end

function u365:SetVisibility(a2)
    -- Line: 525
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), u533 (val), SetDevConsoleVisibility (val)
    if type(a2) == "boolean" then
        if self.init or not a2 then
            if GetFFlagVoiceDebugConsoleV2() and a2 then
                self:refreshVoiceDevConsoleAvailability()
            end
        elseif not GetFFlagVoiceDebugConsoleV2() then
            u533:Start()
        else
            self:Start()
        end

        self:SetServerStatsConnection(a2)
        self.store:dispatch((SetDevConsoleVisibility(a2)))
    end
end

StarterGui:RegisterGetCore(
    "DevConsoleVisible",
    function() -- Line: 543; upvalues: u533 (val)
        return u533:GetVisibility()
    end
)

StarterGui:RegisterSetCore(
    "DevConsoleVisible",
    function(a1) -- Line: 547; upvalues: u533 (val)
        if type(a1) ~= "boolean" then
            error("DevConsoleVisible must be given a boolean value.")
        end

        u533:SetVisibility(a1)
    end
)

if GetFFlagVoiceDebugConsoleV2() then
    u533.Klass = u365
end

return u533