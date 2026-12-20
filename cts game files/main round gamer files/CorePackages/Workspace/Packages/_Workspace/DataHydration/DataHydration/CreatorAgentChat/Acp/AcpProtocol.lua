-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Acp.AcpProtocol
-- Decompile time: 4.79 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset

require(script.Parent.Parent.Types.model)

local u26 = game:DefineFastString("MyStatsExperienceStatsPath", "/my-stats-service/v1")

return {
    ProtocolVersion = 2,
    QueueClientMarker = "v1",
    CapRtnNamespace = "AssistantPlugin",
    acpUrl = function() -- Line: 14; upvalues: UrlBase (val), u26 (val)
        return UrlBase.APIS .. u26
    end,
    ACP_PATH = u26,
    Methods = {
        Initialize = "initialize",
        SessionNew = "session/new",
        SessionList = "session/list",
        SessionLoad = "session/load",
        SessionPrompt = "session/prompt",
        SessionCancel = "session/cancel",
        SessionFindByUniverse = "_roblox/session/find_by_universe",
        SessionDelete = "_roblox/session/delete",
        SessionUpdateInfo = "_roblox/session/update_info",
        SessionReadTasks = "_roblox/session/read_tasks",
        SessionSaveAndPublish = "_roblox/session/save_and_publish",
        UnreadSummary = "_roblox/unread/summary",
        UnreadList = "_roblox/unread/list",
        UnreadAck = "_roblox/unread/ack",
        QueueGet = "_roblox/queue/get",
        QueueApply = "_roblox/queue/apply",
        AdCampaignEligibility = "_roblox/ad_campaign/eligibility",
        AdCampaignCheckFunds = "_roblox/ad_campaign/check_funds",
        AdCampaignCreate = "_roblox/ad_campaign/create",
        AdCampaignToolCallStatus = "_roblox/ad_campaign/tool_call_status",
    },
    Notifications = {SessionUpdate = "session/update"},
    ErrorCodes = {
        ParseError = -32700,
        InvalidRequest = -32600,
        MethodNotFound = -32601,
        InvalidParams = -32602,
        InternalError = -32603,
        Unauthorized = -32000,
        Forbidden = -32001,
        NotFound = -32002,
        Conflict = -32003,
        UpstreamUnavailable = -32004,
        Gone = -32005,
        OutOfCredits = -32006,
        PayloadTooLarge = -32007,
        InsufficientFunds = -32008,
        MissingThumbnail = -32009,
        AdCreditFundedNotCreated = -32010,
    },
    AskTool = {Name = "ask_tool"},
    extractSessionNewProject = function(a1) -- Line: 67
        if typeof(a1) ~= "table" then
            return nil
        end

        local _meta = a1._meta and a1._meta._roblox

        if typeof(_meta) == "table"
            and typeof(_meta.universeId) == "number"
            and typeof(_meta.placeId) == "number" then
            return _meta
        end

        return nil
    end,
    buildSessionNewWireParams = function(a1) -- Line: 78; upvalues: FFlagDataHydrationAccountReset (val); types: a1: table
        local v1 = {universeId = a1.project.universeId, placeId = a1.project.placeId}

        if a1.experiment ~= nil then
            v1.experiment = a1.experiment
        end

        if FFlagDataHydrationAccountReset and a1.model ~= nil then
            v1.model = a1.model
        end

        if a1.application ~= nil then
            v1.application = a1.application
        end

        if a1.chatOpenId ~= nil then
            v1.chatOpenId = a1.chatOpenId
        end

        return {cwd = a1.cwd, mcpServers = a1.mcpServers, _meta = {_roblox = v1}}
    end,
    buildSessionPromptWireParams = function(a1) -- Line: 120; upvalues: FFlagDataHydrationAccountReset (val); types: a1: table
        local v1
        local v2 = {sessionId = a1.sessionId, prompt = a1.prompt}

        if not FFlagDataHydrationAccountReset then
            if a1.experiment ~= nil then
                v1 = {}

                if a1.meta ~= nil and a1.meta._roblox ~= nil then
                    for k, n in a1.meta._roblox do
                        v1[k] = n
                    end
                end

                v1.experiment = a1.experiment
                v2._meta = {_roblox = v1}

                return v2
            end

            if a1.meta ~= nil then
                v2._meta = a1.meta
            end

            return v2
        end

        if a1.model == nil and a1.experiment == nil then
            if a1.experiment == nil then
                if a1.meta ~= nil then
                    v2._meta = a1.meta
                end

                return v2
            end

            v1 = {}

            if a1.meta ~= nil and a1.meta._roblox ~= nil then
                for i, j in a1.meta._roblox do
                    v1[i] = j
                end
            end

            v1.experiment = a1.experiment
            v2._meta = {_roblox = v1}

            return v2
        end

        v1 = if a1.meta == nil then {} else table.clone(a1.meta)
        local v3 = if v1._roblox == nil then {} else table.clone(v1._roblox)

        if a1.model ~= nil then
            v3.model = a1.model
        end

        if a1.experiment ~= nil then
            v3.experiment = a1.experiment
        end

        v1._roblox = v3
        v2._meta = v1

        return v2
    end,
}