-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat
-- Decompile time: 5.46 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local SharedFlags = require(Parent.SharedFlags)
local types = require(script.types)
local createUnreadStore = require(script.createUnreadStore)
local requestBuildSuggestions = require(script.BuildSuggestions.requestBuildSuggestions)
local StudioAskUserTool = require(script.StudioAskUserTool)
local StudioProposePlanTool = require(script.StudioProposePlanTool)
local SubagentTasks = require(script.SubagentTasks)
local StudioClientLogsTool = require(script.StudioClientLogsTool)
local StudioClientDataModelTools = require(script.StudioClientDataModelTools)
local StudioManageDevProductTool = require(script.StudioManageDevProductTool)
local FFlagBuildExperienceManageGamePass = SharedFlags.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlags.FFlagBuildExperienceManageSubscription
local FFlagBuildExperienceManageMonetizationTool = SharedFlags.FFlagBuildExperienceManageMonetizationTool
local PreviewSpecs = require(script.PreviewSpecs)

require(script.Queue.serverQueueStoreTypes)
require(script.Queue.mockQueueServerTypes)

return {
    FFlagBuildAgentAdCampaignCard = require(script.FFlagBuildAgentAdCampaignCard),
    FFlagBuildExperienceThoughtStatus = require(script.FFlagBuildExperienceThoughtStatus),
    FFlagBuildExperiencePromptQueue = require(script.FFlagBuildExperiencePromptQueue),
    FFlagBuildExperienceGameListLiveHeader = require(script.FFlagBuildExperienceGameListLiveHeader),
    FFlagBuildExperienceGameListSaveTitle = require(script.FFlagBuildExperienceGameListSaveTitle),
    getCreatorAgentChatStore = require(script.getCreatorAgentChatStore),
    getUnreadStore = require(script.getUnreadStore),
    unreadGameDots = require(script.unreadGameDots),
    setUnreadStoreReporter = function(a1) -- Line: 198
        require(script.unreadStoreTelemetry).setReporter(a1)
    end,
    createUnreadStore = createUnreadStore,
    createCreatorAgentChatStore = require(script.createCreatorAgentChatStore),
    createMockStore = require(script.createMockStore),
    TurnStateReducer = require(script.turnState),
    PublishToolUtils = require(script.publishToolUtils),
    ResumeNotification = require(script.ResumeNotification),
    StudioAskUserTool = StudioAskUserTool,
    StudioProposePlanTool = StudioProposePlanTool,
    SubagentTasks = SubagentTasks,
    SubagentTaskStatus = types.SubagentTaskStatus,
    SubagentTaskCategory = types.SubagentTaskCategory,
    RequestFailureKind = types.RequestFailureKind,
    StudioClientLogsTool = StudioClientLogsTool,
    StudioClientDataModelTools = StudioClientDataModelTools,
    StudioManageDevProductTool = StudioManageDevProductTool,
    StudioManageGamePassTool = if not FFlagBuildExperienceManageGamePass then nil else require(script.StudioManageGamePassTool),
    StudioManageSubscriptionTool = if not FFlagBuildExperienceManageSubscription then
        nil
    else
        require(script.StudioManageSubscriptionTool),
    StudioManageMonetizationTool = if not FFlagBuildExperienceManageMonetizationTool then
        nil
    else
        require(script.StudioManageMonetizationTool),
    ClientToolItems = require(script.ClientToolItems),
    decodeAdCampaignEligibilityResult = require(script.decodeAdCampaignEligibilityResult),
    classifyAdCampaignFailure = require(script.classifyAdCampaignFailure),
    requestBuildSuggestions = requestBuildSuggestions,
    debug = require(script.debug),
    experimentOverride = require(script.experimentOverride),
    chatOpenTelemetry = require(script.chatOpenTelemetry),
    captureSendConfiguration = require(script.sendConfiguration).capture,
    PreviewSpecs = PreviewSpecs,
    ServerQueue = {
        createServerQueueStore = function(a1) -- Line: 237
            return require(script.Queue.createServerQueueStore)(a1)
        end,
        createQueueTransport = function(a1, a2) -- Line: 242
            return require(script.Queue.createQueueTransport)(a1, a2)
        end,
        createMockQueueServer = function(a1) -- Line: 249; types: a1: table?
            return require(script.Queue.createMockQueueServer)(a1)
        end,
        serverQueueMode = require(script.Queue.serverQueueMode),
        QUEUE_CLIENT_MARKER = require(script.Acp.AcpProtocol).QueueClientMarker,
    },
    ErrorCodes = require(script.Acp.AcpProtocol).ErrorCodes,
    resolveCreatorAgentAcp = require(script.Env.resolveAcpUrl).resolveCreatorAgentAcp,
}