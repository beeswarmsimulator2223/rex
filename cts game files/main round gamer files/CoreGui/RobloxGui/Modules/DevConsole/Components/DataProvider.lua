-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DataProvider
-- Decompile time: 5.03 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Components
local Constants = require(script.Parent.Parent.Constants)
local LogData = require(Components.Log.LogData)
local ClientMemoryData = require(Components.Memory.ClientMemoryData)
local ServerMemoryData = require(Components.Memory.ServerMemoryData)
local NetworkData = require(Components.Network.NetworkData)
local ServerScriptsData = require(Components.Scripts.ServerScriptsData)
local DataStoresData = require(Components.DataStores.DataStoresData)
local ServerStatsData = require(Components.ServerStats.ServerStatsData)
local ActionBindingsData = require(Components.ActionBindings.ActionBindingsData)
local ServerJobsData = require(Components.ServerJobs.ServerJobsData)
local DebugVisualizationsData = require(Components.DebugVisualizations.DebugVisualizationsData)
local LuauHeapData = require(Components.LuauHeap.LuauHeapData)
local VoiceChatData = require(Components.VoiceChat.VoiceChatData)
local VoiceDebugData = require(Components.VoiceDebug.VoiceDebugData)
local GetFFlagVoiceDebugConsoleV2 = require(Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local DataContext = require(Components.DataContext)
local v1 = Roact.Component:extend("DataProvider")
local EngineFeature = game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)
local u98 = game:DefineFastFlag("DevConsoleStartDataOnMount", false)

function v1.init(a1)
    -- Line: 29
    -- upvalues: LogData (val), ClientMemoryData (val), ServerMemoryData (val), NetworkData (val)
    -- upvalues: ServerScriptsData (val), DataStoresData (val), ServerStatsData (val), ActionBindingsData (val)
    -- upvalues: ServerJobsData (val), DebugVisualizationsData (val), LuauHeapData (val), EngineFeature (val)
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), VoiceChatData (val), VoiceDebugData (val)
    local v1 = {}
    local v2 = {
        ClientLogData = LogData.new(true),
        ServerLogData = LogData.new(false),
        ClientMemoryData = ClientMemoryData.new(),
        ServerMemoryData = ServerMemoryData.new(),
        ClientNetworkData = NetworkData.new(true),
        ServerNetworkData = NetworkData.new(false),
        ServerScriptsData = ServerScriptsData.new(),
        DataStoresData = DataStoresData.new(),
        ServerStatsData = ServerStatsData.new(),
        ActionBindingsData = ActionBindingsData.new(),
        ServerJobsData = ServerJobsData.new(),
        DebugVisualizationsData = DebugVisualizationsData.new(),
        LuauHeapData = LuauHeapData.new(),
    }
    v2.VoiceChatData = if not EngineFeature then
        nil
    else
        if GetFFlagVoiceDebugConsoleV2() then nil else VoiceChatData.new()
    v2.VoiceDebugData = if not GetFFlagVoiceDebugConsoleV2() then nil else VoiceDebugData.new()
    v1.DevConsoleData = v2

    a1:setState(v1)
end

function v1.didMount(a1) -- Line: 53; upvalues: GetFFlagVoiceDebugConsoleV2 (val), EngineFeature (val), u98 (val)
    a1.state.DevConsoleData.ClientLogData:start()
    a1.state.DevConsoleData.ClientMemoryData:start()

    if GetFFlagVoiceDebugConsoleV2() then
        a1.state.DevConsoleData.VoiceDebugData:start()

        if not a1.props.isVisible then
            a1.state.DevConsoleData.VoiceDebugData:pausePartyPoll()
        end
    elseif EngineFeature then
        a1.state.DevConsoleData.VoiceChatData:start()
    end

    if u98 and a1.props.isDeveloperView then
        for k, v in pairs(a1.state.DevConsoleData) do
            if not v:isRunning() then
                v:start()
            end
        end
    end
end

function v1.didUpdate(a1, a2) -- Line: 75; upvalues: GetFFlagVoiceDebugConsoleV2 (val)
    if GetFFlagVoiceDebugConsoleV2() and a1.props.isVisible ~= a2.isVisible then
        local VoiceDebugData = a1.state.DevConsoleData.VoiceDebugData

        if a1.props.isVisible then
            VoiceDebugData:resumePartyPoll()
            return
        end

        VoiceDebugData:pausePartyPoll()
    end
end

function v1.willUnmount(a1) -- Line: 86; upvalues: GetFFlagVoiceDebugConsoleV2 (val)
    if GetFFlagVoiceDebugConsoleV2() then
        a1.state.DevConsoleData.VoiceDebugData:stop()
    end
end

function v1.willUpdate(a1, a2, a3) -- Line: 92
    if a2.isDeveloperView and not a1.props.isDeveloperView then
        for k, v in pairs(a1.state.DevConsoleData) do
            if not v:isRunning() then
                v:start()
            end
        end
    end
end

function v1.render(a1) -- Line: 102; upvalues: Roact (val), DataContext (val)
    return Roact.createElement(
        DataContext.Provider,
        {value = a1.state.DevConsoleData},
        Roact.oneChild(a1.props[Roact.Children])
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 108
        return {
            isDeveloperView = a1.MainView.isDeveloperView,
            isVisible = if not a1.DisplayOptions then true else a1.DisplayOptions.isVisible,
        }
    end,
    nil
)(v1)