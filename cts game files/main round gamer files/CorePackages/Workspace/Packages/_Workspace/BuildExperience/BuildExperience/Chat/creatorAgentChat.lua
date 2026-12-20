-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.creatorAgentChat
-- Decompile time: 55.74 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagSendTemplateContextWithPrompt = require(BuildExperience.Flags.FFlagSendTemplateContextWithPrompt)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceManageGamePass = SharedFlags.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlags.FFlagBuildExperienceManageSubscription

require(script.Parent.chatTypes)

local chatConstants = require(script.Parent.chatConstants)
require(script.Parent.beginBuildModelSend)

local askUserController = require(script.Parent.askUserController)
local clientDataModelController = require(script.Parent.clientDataModelController)
local clientLogsController = require(script.Parent.clientLogsController)
local localToolOverlay = require(script.Parent.localToolOverlay)

require(script.Parent.ftuxChipSelection)

local isWaitingOnUserInput = require(script.Parent.isWaitingOnUserInput)
local proposePlanController = require(script.Parent.proposePlanController)
local askManageDevProductController = if not FFlagBuildExperienceManageDevProduct then
    nil
else
    require(script.Parent.askManageDevProductController)
local u97 = FFlagBuildExperienceManageGamePass and FFlagBuildExperienceManageDevProduct
local askManageGamePassController = if not u97 then
    nil
else
    require(script.Parent.askManageGamePassController)
local u107 = FFlagBuildExperienceManageSubscription and FFlagBuildExperienceManageDevProduct
local u109 = u97 or u107
local askManageSubscriptionController = if not u107 then
    nil
else
    require(script.Parent.askManageSubscriptionController)
local unifiedMonetizationTool = require(script.Parent.unifiedMonetizationTool)
local createPromptLifecycleTelemetry = require(BuildExperience.Telemetry.createPromptLifecycleTelemetry)

require(BuildExperience.Telemetry.getAttachmentEventParameters)

local FFlagBuildChatPromptAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHistoryPollTelemetry = SharedFlags.FFlagBuildExperienceHistoryPollTelemetry
local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperiencePaywallBlockTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)
local FFlagBuildExperiencePromptIsInExperienceTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local StudioAskUserTool = CreatorAgentChat.StudioAskUserTool
local StudioClientDataModelTools = CreatorAgentChat.StudioClientDataModelTools
local StudioClientLogsTool = CreatorAgentChat.StudioClientLogsTool
local StudioProposePlanTool = CreatorAgentChat.StudioProposePlanTool
local StudioManageDevProductTool = CreatorAgentChat.StudioManageDevProductTool
local StudioManageGamePassTool = CreatorAgentChat.StudioManageGamePassTool
local StudioManageSubscriptionTool = CreatorAgentChat.StudioManageSubscriptionTool
local debug = CreatorAgentChat.debug
local TurnStateReducer = CreatorAgentChat.TurnStateReducer
local ErrorCodes = CreatorAgentChat.ErrorCodes
local Forbidden = ErrorCodes.Forbidden
local u170 = {
    FreeTrialExhausted = "FreeTrialExhausted",
    DailyLimitReached = "DailyLimitReached",
    InsufficientRobuxBalance = "InsufficientRobuxBalance",
}
local u171 = {}
u171[ErrorCodes.InvalidParams] = LocalizationStrings.CHAT_ERROR_INVALID_PARAMS
u171[ErrorCodes.Unauthorized] = LocalizationStrings.CHAT_ERROR_UNAUTHORIZED
u171[ErrorCodes.Forbidden] = LocalizationStrings.CHAT_ERROR_FORBIDDEN
u171[ErrorCodes.NotFound] = LocalizationStrings.CHAT_ERROR_NOT_FOUND
u171[ErrorCodes.Conflict] = LocalizationStrings.CHAT_ERROR_CONFLICT
u171[ErrorCodes.Gone] = LocalizationStrings.CHAT_ERROR_GONE
u171[ErrorCodes.UpstreamUnavailable] = LocalizationStrings.CHAT_ERROR_UPSTREAM_UNAVAILABLE
u171[ErrorCodes.InternalError] = LocalizationStrings.CHAT_ERROR_INTERNAL
u171[ErrorCodes.OutOfCredits] = LocalizationStrings.CHAT_ERROR_OUT_OF_CREDITS

local function getOutOfCreditsReason(a1) -- Line: 172; upvalues: u170 (val); types: a1: string?
    if a1 == nil then
        return nil
    end

    return u170[a1]
end

local function resolvePromptFailure(a1, a2)
    -- Line: 195
    -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (val), FFlagBuildExperiencePaywallBlockTelemetry (val)
    -- upvalues: FFlagBuildExperiencePromptQueue (val), ErrorCodes (val), FFlagBuildExperienceModelPicker (val)
    -- upvalues: u170 (val), Forbidden (val)
    local fundingReason_2, v1

    if a1 == nil then
        if a2 == nil then
            return nil
        end

        return {
            isContentPolicy = false,
            errorCode = a2.errorCode,
            setupStage = a2.stage,
            requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then nil else a2.requestFailure,
            fundingReason = if not FFlagBuildExperiencePaywallBlockTelemetry then nil else a2.fundingReason,
            fundingDetails = if not FFlagBuildExperiencePaywallBlockTelemetry then nil else a2.fundingDetails,
        }
    end

    if a1.status ~= "failed" then
        return nil
    end

    if not FFlagBuildExperiencePromptQueue then
        v1 = nil
    else
        local errorCode = a1.errorCode
        local error = a1.error
        v1 = if errorCode == ErrorCodes.Conflict then
            if error ~= nil then string.match(error, "^queued prompt refused: ([%w_]+)$") else nil
        else
            if errorCode ~= ErrorCodes.Forbidden then
                nil
            else
                if error ~= nil then string.match(error, "^queued prompt refused: ([%w_]+)$") else nil
    end

    local v2 = {errorCode = a1.errorCode}

    if a1.errorCode ~= ErrorCodes.OutOfCredits then
        fundingReason_2 = nil
    else
        fundingReason_2 = if not FFlagBuildExperienceModelPicker then nil else a1.fundingReason

        if not fundingReason_2 then
            local error_2 = a1.error
            fundingReason_2 = if error_2 ~= nil then u170[error_2] else nil
        end
    end

    v2.outOfCreditsReason = fundingReason_2
    local v3 = false

    if a1.errorCode == Forbidden then
        v3 = v1 == nil
    end

    v2.isContentPolicy = v3
    v2.queueConflictReason = v1
    v2.requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then nil else a1.requestFailure
    v2.fundingDetails = if not FFlagBuildExperiencePaywallBlockTelemetry then nil else a1.fundingDetails

    return v2
end

local function addFundingTelemetryParameters(a1, a2, a3, a4)
    -- Line: 231
    -- types: a1: table, a2: string?, a3: number?, a4: number?
    if a2 ~= nil then
        a1.modelTier = a2
    end

    if a3 ~= nil then
        a1.requiredRobux = tostring(a3)
    end

    if a4 ~= nil then
        a1.availableRobux = tostring(a4)
    end
end

local function getPromptFailureTelemetryParameters(a1)
    -- Line: 248
    -- upvalues: FFlagBuildExperiencePaywallBlockTelemetry (val)
    -- types: a1: table
    local v1 = {isContentPolicy = tostring(a1.isContentPolicy)}

    if a1.errorCode ~= nil then
        v1.errorCode = tostring(a1.errorCode)
    end

    if a1.outOfCreditsReason ~= nil then
        v1.outOfCreditsReason = a1.outOfCreditsReason
    elseif FFlagBuildExperiencePaywallBlockTelemetry and a1.fundingReason ~= nil then
        v1.outOfCreditsReason = a1.fundingReason
    end

    if a1.setupStage ~= nil then
        v1.setupStage = a1.setupStage
    end

    if FFlagBuildExperiencePaywallBlockTelemetry then
        local fundingDetails = a1.fundingDetails

        if fundingDetails ~= nil then
            local model = fundingDetails.model
            local requiredRobux = fundingDetails.requiredRobux
            local availableRobux = fundingDetails.availableRobux

            if model ~= nil then
                v1.modelTier = model
            end

            if requiredRobux ~= nil then
                v1.requiredRobux = tostring(requiredRobux)
            end

            if availableRobux ~= nil then
                v1.availableRobux = tostring(availableRobux)
            end
        end
    end

    return v1
end

local function getHistoryPollDropTelemetryParameters(a1) -- Line: 332
    local v1 = {
        pollTrigger = a1.pollTrigger,
        appliedFromThisPoll = tostring(a1.appliedFromThisPoll),
    }

    if a1.priorSequenceId ~= nil then
        v1.priorSequenceId = tostring(a1.priorSequenceId)
    end

    return v1
end

local function addPromptFailureTelemetryParameters(a1, a2)
    -- Line: 343
    -- upvalues: LocalizationStrings (val), u171 (val)
    -- types: a1: table, a2: table
    local CHAT_POLICY_REJECTION
    local requestFailure = a2.requestFailure

    if requestFailure ~= nil then
        a1.failureKind = requestFailure.kind

        if requestFailure.httpStatusCode ~= nil then
            a1.httpStatusCode = tostring(requestFailure.httpStatusCode)
        end
    end

    if a2.isContentPolicy then
        CHAT_POLICY_REJECTION = LocalizationStrings.CHAT_POLICY_REJECTION
    elseif a2.setupStage == "missing_project" then
        CHAT_POLICY_REJECTION = LocalizationStrings.CHAT_MISSING_PROJECT
    elseif a2.errorCode == nil then
        CHAT_POLICY_REJECTION = LocalizationStrings.CHAT_DEFAULT_FAILURE
    else
        local v1 = u171[a2.errorCode]
        CHAT_POLICY_REJECTION = if v1 == nil then LocalizationStrings.CHAT_DEFAULT_FAILURE else v1
    end

    a1.errorCopyKey = CHAT_POLICY_REJECTION
end

local function addLifecycleTelemetryParameters(a1, a2) -- Line: 355; types: a1: table, a2: table
    for i, j in a2 do
        a1[i] = j
    end
end

local function getAgentTurnFailureTelemetryParameters(a1) -- Line: 364
    local v1 = {status = a1.status}

    if a1.stopReason ~= nil then
        v1.stopReason = a1.stopReason
    end

    if a1.errorCode ~= nil then
        v1.errorCode = tostring(a1.errorCode)
    end

    return v1
end

local u217 = {
    agent_message = true,
    agent_message_chunk = true,
    tool_call_update = true,
    tool_call_content_chunk = true,
}
local u218 = {tool_call_update = true, tool_call_content_chunk = true}

local function trackPromptActivity(a1, a2, a3)
    -- Line: 392
    -- upvalues: TurnStateReducer (val), u217 (val), u218 (val), isWaitingOnUserInput (val), Signals (val)
    local u7 = TurnStateReducer.createEmptyTurnState("", nil)
    local u8 = false
    local u9 = false
    local u10 = nil
    local u11 = nil

    local function reportActivity() -- Line: 403; upvalues: a2 (val), u8 (ref), u9 (ref)
        a2.markActivity({hasResponse = u8, isWaitingOnUser = u9})
    end

    local function onUpdate(a1, a2_2)
        -- Line: 410
        -- upvalues: u217 (upval), u8 (ref), u218 (upval), u7 (ref), TurnStateReducer (upval), u9 (ref)
        -- upvalues: isWaitingOnUserInput (upval), a3 (val), a2 (val)
        -- types: a2_2: number?
        if u217[a1.sessionUpdate] == true then
            u8 = true
        end

        if u218[a1.sessionUpdate] == true then
            u7 = TurnStateReducer.applySessionUpdate(
                u7,
                a1,
                {sequenceNumber = a2_2}
            )
            u9 = isWaitingOnUserInput(u7, a3(false).submittedToolCallIds)
        end

        a2.markActivity({hasResponse = u8, isWaitingOnUser = u9})
    end

    local u17 = Signals.createEffect(function(a1_2)
        -- Line: 422
        -- upvalues: a1 (val), a3 (val), u10 (ref), u11 (ref), onUpdate (val), isWaitingOnUserInput (upval), u7 (ref)
        -- upvalues: u9 (ref), a2 (val), u8 (ref)
        local v1 = a1.getTurnHandle(a1_2)
        local submittedToolCallIds = a3(a1_2).submittedToolCallIds

        if v1 ~= nil and v1 ~= u10 and v1.onUpdate ~= nil then
            u10 = v1
            u11 = v1.onUpdate(onUpdate)
        end

        local v2 = isWaitingOnUserInput(u7, submittedToolCallIds)

        if v2 ~= u9 then
            a2.markActivity({hasResponse = u8, isWaitingOnUser = v2})
        end
    end)

    return function() -- Line: 437; upvalues: u17 (val), u11 (ref)
        u17()

        if u11 ~= nil then
            u11()

            u11 = nil
        end
    end
end

local function isAgentTurnFailure(a1) -- Line: 446
    local v1 = true

    if a1.status ~= "failed" then
        v1 = a1.stopReason == "error"
    end

    return v1
end

local function formatSetupErrorMessage(a1) -- Line: 450; upvalues: LocalizationStrings (val), u171 (val)
    local v1 = {isContentPolicy = false, errorCode = a1.errorCode, setupStage = a1.stage}

    if v1.isContentPolicy then
        return LocalizationStrings.CHAT_POLICY_REJECTION
    end

    if v1.setupStage == "missing_project" then
        return LocalizationStrings.CHAT_MISSING_PROJECT
    end

    if v1.errorCode ~= nil then
        local v2 = u171[v1.errorCode]

        if v2 ~= nil then
            return v2
        end
    end

    return LocalizationStrings.CHAT_DEFAULT_FAILURE
end

local function createLocalToolControllers(a1, a2, a3)
    -- Line: 461
    -- upvalues: localToolOverlay (val), askUserController (val), proposePlanController (val)
    -- upvalues: clientLogsController (val), clientDataModelController (val), askManageDevProductController (val)
    -- upvalues: unifiedMonetizationTool (val), u97 (val), askManageGamePassController (val), u107 (val)
    -- upvalues: askManageSubscriptionController (val), u109 (val)
    -- types: a3: function?
    local v1 = {}
    local v2 = localToolOverlay()
    local u11 = askUserController(a1, v1, v2, a2)
    local u17 = proposePlanController(a1, v1, v2, a2)
    local u22 = clientLogsController(a1, v1, a3)
    local u27 = clientDataModelController(a1, v1, a3)
    local u38 = if askManageDevProductController == nil then
        nil
    else
        askManageDevProductController(a1, v1, v2, a2, unifiedMonetizationTool.toolsByKind.developerProduct)
    local u39 = {}

    if u97 then
        table.insert(u39, (askManageGamePassController(a1, v1, v2, a2)))
    end

    if u107 then
        table.insert(u39, (askManageSubscriptionController(a1, v1, v2, a2)))
    end

    return {
        getOptimisticLocalTools = v2.getOptimisticLocalTools,
        getLocalToolActions = v2.getLocalToolActions,
        hasDisplayedAnswerStack = u11.hasDisplayedAnswerStack,
        syncFromTurnState = function(a1)
            -- Line: 502
            -- upvalues: u11 (val), u17 (val), u22 (val), u27 (val), u38 (val), u109 (upval), u39 (val)
            u11.syncAnswerStack(a1)
            u17.syncPlanProposal(a1)
            u22.syncClientLogsRequest(a1)
            u27.syncClientDataModelRequests(a1)

            if u38 ~= nil then
                u38.syncManageDevProductRequests(a1)
            end

            if u109 then
                for i, j in u39 do
                    j.syncRequests(a1)
                end
            end
        end,
        trySubmitComposerText = function(a1)
            -- Line: 516
            -- upvalues: u109 (upval), u11 (val), u17 (val), u38 (val), u39 (val)
            -- types: a1: string
            if not u109 then
                local v1 = u11.trySubmitComposerText(a1)

                if not v1 then
                    v1 = u17.trySubmitComposerText(a1)

                    if not v1 then
                        v1 = false

                        if u38 ~= nil then
                            v1 = u38.trySubmitComposerText(a1)
                        end
                    end
                end

                return v1
            end

            if not u11.trySubmitComposerText(a1) and not u17.trySubmitComposerText(a1) then
                if u38 ~= nil and u38.trySubmitComposerText(a1) then
                    return true
                end

                for i, j in u39 do
                    if j.trySubmitComposerText(a1) then
                        return true
                    end
                end

                return false
            end

            return true
        end,
        trySubmitAnswerText = u11.trySubmitAnswerText,
        stopPending = function() -- Line: 538; upvalues: u11 (val), u17 (val), u27 (val), u38 (val), u109 (upval), u39 (val)
            u11.stopPendingAnswer()
            u17.stopPendingPlan()
            u27.revokePending()

            if u38 ~= nil then
                u38.stopPending()
            end

            if u109 then
                for i, j in u39 do
                    j.stopPending()
                end
            end
        end,
    }
end

return {
    createLiveAssistantTurn = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
        -- Line: 556
        -- upvalues: createLocalToolControllers (val), FFlagBuildExperienceChatOpenId (val), CreatorAgentChat (val)
        -- upvalues: StudioAskUserTool (val), StudioProposePlanTool (val), StudioClientLogsTool (val)
        -- upvalues: StudioClientDataModelTools (val), unifiedMonetizationTool (val)
        -- upvalues: FFlagBuildExperienceManageDevProduct (val), StudioManageDevProductTool (val), u97 (val)
        -- upvalues: StudioManageGamePassTool (val), u107 (val), StudioManageSubscriptionTool (val)
        -- upvalues: FFlagSendTemplateContextWithPrompt (val), FFlagBuildExperiencePromptQueue (val)
        -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (val), createPromptLifecycleTelemetry (val)
        -- upvalues: FFlagBuildChatPromptAttachmentTelemetry (val), sendBuildExperienceEvent (val)
        -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (val)
        -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (val), FFlagBuildExperienceLibrary (val)
        -- upvalues: resolvePromptFailure (val), debug (val), getPromptFailureTelemetryParameters (val)
        -- upvalues: LocalizationStrings (val), u171 (val), FFlagBuildExperienceModelPicker (val)
        -- upvalues: trackPromptActivity (val)
        -- types: a3: function, a5: function?, a6: function?, a7: function?, a9: string?, a10: function?, a12: table?
        local u143
        local u17 = createLocalToolControllers(a1, a4, a5)
        local universeId = a1.universeId
        local u25 = if not FFlagBuildExperienceChatOpenId then
            nil
        else
            CreatorAgentChat.chatOpenTelemetry.getChatOpenIdForUniverse(universeId)
        local v1 = {
            StudioAskUserTool.LOCAL_TOOL_DEFINITION,
            StudioProposePlanTool.LOCAL_TOOL_DEFINITION,
            StudioClientLogsTool.LOCAL_TOOL_DEFINITION,
        }

        table.insert(v1, StudioClientDataModelTools.SEARCH_LOCAL_TOOL_DEFINITION)
        table.insert(v1, StudioClientDataModelTools.INSPECT_LOCAL_TOOL_DEFINITION)

        if unifiedMonetizationTool.localToolDefinition == nil then
            if FFlagBuildExperienceManageDevProduct then
                table.insert(v1, StudioManageDevProductTool.LOCAL_TOOL_DEFINITION)
            end

            if u97 then
                table.insert(v1, StudioManageGamePassTool.LOCAL_TOOL_DEFINITION)
            end

            if u107 then
                table.insert(v1, StudioManageSubscriptionTool.LOCAL_TOOL_DEFINITION)
            end
        else
            table.insert(v1, unifiedMonetizationTool.localToolDefinition)
        end

        local v2 = {
            _roblox = {
                application = "build-on-mobile",
                localTools = v1,
                providerConfig = {universeId = universeId},
                ftux = if not FFlagSendTemplateContextWithPrompt then nil else a11,
            },
        }

        if FFlagBuildExperiencePromptQueue
            and a12 ~= nil
            and a12.queueMarker == true
            and a1.getQueueCapability ~= nil
            and CreatorAgentChat.ServerQueue.serverQueueMode.isActive(a1.getQueueCapability(false), false) then
            v2._roblox.queue = CreatorAgentChat.ServerQueue.QUEUE_CLIENT_MARKER

            if a12 ~= nil and a12.queueClaimId ~= nil then
                v2._roblox.queueClaim = {claimId = a12.queueClaimId}
            end
        end

        if not FFlagBuildExperiencePromptFailureTelemetry then
            u143 = nil
        else
            local v3 = if not FFlagBuildChatPromptAttachmentTelemetry then nil else a13
            u143 = createPromptLifecycleTelemetry(
                function() -- Line: 627; upvalues: universeId (val), a1 (val), u25 (val)
                    return {
                        universeId = universeId,
                        placeId = a1.placeId,
                        conversationId = a1.getCasSessionId(),
                        chatOpenId = u25,
                    }
                end,
                v3
            )
        end

        local function onDroppedChatMessage(a1_2, a2)
            -- Line: 637
            -- upvalues: universeId (val), a1 (val), u25 (val), sendBuildExperienceEvent (upval)
            -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (upval)
            -- types: a1_2: number
            local v1
            local v2 = {
                universeId = universeId,
                placeId = a1.placeId,
                conversationId = a1.getCasSessionId(),
                chatOpenId = u25,
                messageId = a1_2,
            }
            local v3 = sendBuildExperienceEvent

            if not FFlagBuildExperienceHistoryPollTelemetry or a2 == nil then
                v1 = nil
            else
                v1 = {pollTrigger = a2.pollTrigger}
                v1.appliedFromThisPoll = tostring(a2.appliedFromThisPoll)

                if a2.priorSequenceId ~= nil then
                    v1.priorSequenceId = tostring(a2.priorSequenceId)
                end
            end

            v3("DROPPED_CHAT_MESSAGE", v2, v1)
        end

        local u151 = false

        local function handleReceived(a1_2)
            -- Line: 655
            -- upvalues: u151 (ref), sendBuildExperienceEvent (upval), universeId (val), a1 (val), u25 (val)
            -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval), a6 (val)
            -- types: a1_2: number?
            if not u151 then
                sendBuildExperienceEvent(
                    "SEND_PROMPT_RECIEVED",
                    {
                        universeId = universeId,
                        placeId = a1.placeId,
                        conversationId = a1.getCasSessionId(),
                        chatOpenId = u25,
                        turnId = a1_2,
                    },
                    if not FFlagBuildExperiencePromptIsInExperienceTelemetry then
                        nil
                    else
                        {isInExperience = if game.GameId ~= 0 then "true" else "false"}
                )
            end

            if a6 ~= nil then
                a6(a1_2)
            end
        end

        local v4 = if not FFlagBuildExperienceLibrary then
            nil
        else
            if a7 == nil then
                nil
            else
                function()
                    -- Line: 677
                    -- upvalues: u151 (ref), sendBuildExperienceEvent (upval), universeId (val), a1 (val), u25 (val)
                    -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval), a7 (val)
                    u151 = true
                    sendBuildExperienceEvent(
                        "SEND_PROMPT_RECIEVED",
                        {
                            universeId = universeId,
                            placeId = a1.placeId,
                            conversationId = a1.getCasSessionId(),
                            chatOpenId = u25,
                        },
                        if not FFlagBuildExperiencePromptIsInExperienceTelemetry then
                            nil
                        else
                            {isInExperience = if game.GameId ~= 0 then "true" else "false"}
                    )

                    a7()
                end
        local u172 = nil
        local u173 = nil

        local function finishPromptTelemetry(a1) -- Line: 699; upvalues: u173 (ref)
            if u173 ~= nil then
                u173()

                u173 = nil
            end

            a1.finish()
        end

        local v5 = {
            prompt = a2,
            promptMeta = v2,
            onDroppedChatMessage = onDroppedChatMessage,
            onReceived = handleReceived,
            onAccepted = v4,
            onCompleted = function(a1_2)
                -- Line: 708
                -- upvalues: resolvePromptFailure (upval), u172 (ref), debug (upval), universeId (val), a1 (val)
                -- upvalues: getPromptFailureTelemetryParameters (upval)
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), u143 (val), LocalizationStrings (upval)
                -- upvalues: u171 (upval), FFlagBuildExperiencePromptIsInExperienceTelemetry (upval)
                -- upvalues: sendBuildExperienceEvent (upval), u25 (val), u173 (ref)
                -- upvalues: FFlagBuildExperiencePromptQueue (upval), a12 (val), a3 (val)
                local v1
                local v2 = resolvePromptFailure(a1_2, u172.getSetupError(false))

                if v2 ~= nil then
                    local log = debug.log
                    local v3 = {
                        errorCode = v2.errorCode,
                        isContentPolicy = v2.isContentPolicy,
                        setupStage = v2.setupStage,
                        universeId = universeId,
                        placeId = a1.placeId,
                    }

                    log("info", "prompt send failed", v3)

                    v1 = getPromptFailureTelemetryParameters(v2)

                    if FFlagBuildExperiencePromptFailureTelemetry and u143 ~= nil then
                        local CHAT_POLICY_REJECTION
                        local requestFailure = v2.requestFailure

                        if requestFailure ~= nil then
                            v1.failureKind = requestFailure.kind

                            if requestFailure.httpStatusCode ~= nil then
                                v1.httpStatusCode = tostring(requestFailure.httpStatusCode)
                            end
                        end

                        if v2.isContentPolicy then
                            CHAT_POLICY_REJECTION = LocalizationStrings.CHAT_POLICY_REJECTION
                        elseif v2.setupStage == "missing_project" then
                            CHAT_POLICY_REJECTION = LocalizationStrings.CHAT_MISSING_PROJECT
                        elseif v2.errorCode == nil then
                            CHAT_POLICY_REJECTION = LocalizationStrings.CHAT_DEFAULT_FAILURE
                        else
                            v3 = u171[v2.errorCode]
                            CHAT_POLICY_REJECTION = if v3 == nil then
                                LocalizationStrings.CHAT_DEFAULT_FAILURE
                            else
                                v3
                        end

                        v1.errorCopyKey = CHAT_POLICY_REJECTION

                        for k, n in (u143.getLifecycleParameters()) do
                            v1[k] = n
                        end
                    end

                    if FFlagBuildExperiencePromptIsInExperienceTelemetry then
                        v1.isInExperience = if game.GameId ~= 0 then "true" else "false"
                    end

                    sendBuildExperienceEvent(
                        "SEND_PROMPT_FAILED",
                        {
                            universeId = universeId,
                            placeId = a1.placeId,
                            conversationId = a1.getCasSessionId(),
                            chatOpenId = u25,
                        },
                        v1
                    )
                elseif FFlagBuildExperiencePromptFailureTelemetry and u143 ~= nil and a1_2 ~= nil then
                    v1 = true

                    if a1_2.status ~= "failed" then
                        v1 = a1_2.stopReason == "error"
                    end

                    if v1 then
                        v1 = {status = a1_2.status}

                        if a1_2.stopReason ~= nil then
                            v1.stopReason = a1_2.stopReason
                        end

                        if a1_2.errorCode ~= nil then
                            v1.errorCode = tostring(a1_2.errorCode)
                        end

                        for i, j in (u143.getLifecycleParameters()) do
                            v1[i] = j
                        end

                        if FFlagBuildExperiencePromptIsInExperienceTelemetry then
                            v1.isInExperience = if game.GameId ~= 0 then "true" else "false"
                        end

                        sendBuildExperienceEvent(
                            "AGENT_TURN_FAILED",
                            {
                                universeId = universeId,
                                placeId = a1.placeId,
                                conversationId = a1.getCasSessionId(),
                                chatOpenId = u25,
                            },
                            v1
                        )
                    end
                end

                if FFlagBuildExperiencePromptFailureTelemetry and u143 ~= nil then
                    if u173 ~= nil then
                        u173()

                        u173 = nil
                    end

                    u143.finish()
                end

                if FFlagBuildExperiencePromptQueue and a12 ~= nil and a12.onCompleted ~= nil then
                    a12.onCompleted(a1_2, v2)
                end

                a3(v2)
            end,
        }

        if FFlagBuildExperienceModelPicker then
            v5.sendConfiguration = a8
            v5.expectedSessionId = a9
            v5.isCancelled = a10
        end

        u172 = a1.sendPrompt(v5)
        local v6 = {
            getOptimisticLocalTools = u17.getOptimisticLocalTools,
            getLocalToolActions = u17.getLocalToolActions,
            getSetupErrorText = function(a1) -- Line: 782; upvalues: u172 (ref), LocalizationStrings (upval), u171 (upval)
                local v1 = u172.getSetupError(a1)

                if v1 == nil then
                    return nil
                end

                local v2 = {isContentPolicy = false, errorCode = v1.errorCode, setupStage = v1.stage}

                if v2.isContentPolicy then
                    return LocalizationStrings.CHAT_POLICY_REJECTION
                end

                if v2.setupStage == "missing_project" then
                    return LocalizationStrings.CHAT_MISSING_PROJECT
                end

                if v2.errorCode ~= nil then
                    local v3 = u171[v2.errorCode]

                    if v3 ~= nil then
                        return v3
                    end
                end

                return LocalizationStrings.CHAT_DEFAULT_FAILURE
            end,
            start = function()
                -- Line: 787
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), u143 (val), u173 (ref)
                -- upvalues: trackPromptActivity (upval), u172 (ref), u17 (val)
                if FFlagBuildExperiencePromptFailureTelemetry and u143 ~= nil then
                    u143.start()

                    if u173 == nil then
                        u173 = trackPromptActivity(u172, u143, u17.getOptimisticLocalTools)
                    end
                end

                u172.start()
            end,
            stop = function() -- Line: 801; upvalues: u17 (val), u172 (ref)
                u17.stopPending()
                u172.stop()
            end,
        }
        v6.reportUserStop = if not FFlagBuildExperiencePromptFailureTelemetry then
            nil
        else
            if u143 == nil then nil else u143.reportUserStop
        v6.hasPromptGoneOut = if not FFlagBuildExperiencePromptQueue then
            nil
        else
            function() -- Line: 818; upvalues: u172 (ref)
                return u172.getTurnHandle(false) ~= nil
            end
        v6.detach = if not FFlagBuildExperiencePromptFailureTelemetry then
            u17.stopPending
        else
            if u143 == nil then
                u17.stopPending
            else
                function() -- Line: 824; upvalues: u17 (val), u143 (val), u173 (ref)
                    u17.stopPending()

                    if u173 ~= nil then
                        u173()

                        u173 = nil
                    end

                    u143.finish()
                end
        v6.syncFromTurnState = u17.syncFromTurnState
        v6.trySubmitComposerText = u17.trySubmitComposerText
        v6.trySubmitAnswerText = u17.trySubmitAnswerText

        return v6
    end,
    createResumedAssistantTurn = function(a1, a2, a3, a4, a5, a6)
        -- Line: 835
        -- upvalues: createLocalToolControllers (val), FFlagBuildExperienceChatOpenId (val), CreatorAgentChat (val)
        -- upvalues: Signals (val), FFlagBuildExperiencePromptFailureTelemetry (val)
        -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (val), sendBuildExperienceEvent (val)
        -- upvalues: FFlagBuildExperienceModelPicker (val), resolvePromptFailure (val)
        -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (val)
        -- types: a3: function, a4: number?, a6: function?
        local u10 = createLocalToolControllers(a1, a5, a6)
        local u17 = if not FFlagBuildExperienceChatOpenId then
            nil
        else
            CreatorAgentChat.chatOpenTelemetry.getChatOpenIdForUniverse(a1.universeId)
        local u21 = Signals.createSignal(nil)
        local u23 = false
        local u24 = false
        local u25 = nil
        local u26 = nil

        local function cleanupObservers() -- Line: 865; upvalues: u26 (ref), u25 (ref)
            if u26 ~= nil then
                u26()

                u26 = nil
            end

            if u25 ~= nil then
                u25()

                u25 = nil
            end
        end

        local function finish()
            -- Line: 876
            -- upvalues: u24 (ref), u26 (ref), u25 (ref), FFlagBuildExperiencePromptFailureTelemetry (upval), a2 (val)
            -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval), sendBuildExperienceEvent (upval)
            -- upvalues: a1 (val), u17 (val), a3 (val), FFlagBuildExperienceModelPicker (upval)
            -- upvalues: resolvePromptFailure (upval)
            if u24 then
                return
            end

            u24 = true

            if u26 ~= nil then
                u26()

                u26 = nil
            end

            if u25 ~= nil then
                u25()

                u25 = nil
            end

            if FFlagBuildExperiencePromptFailureTelemetry then
                local v1 = a2.state(false)
                local v2 = true

                if v1.status ~= "failed" then
                    v2 = v1.stopReason == "error"
                end

                if v2 and v1.requestId == nil then
                    v2 = {status = v1.status}

                    if v1.stopReason ~= nil then
                        v2.stopReason = v1.stopReason
                    end

                    if v1.errorCode ~= nil then
                        v2.errorCode = tostring(v1.errorCode)
                    end

                    v2.isResumedTurn = "true"

                    if FFlagBuildExperiencePromptIsInExperienceTelemetry then
                        v2.isInExperience = if game.GameId ~= 0 then "true" else "false"
                    end

                    sendBuildExperienceEvent(
                        "AGENT_TURN_FAILED",
                        {
                            universeId = a1.universeId,
                            placeId = a1.placeId,
                            conversationId = a1.getCasSessionId(),
                            chatOpenId = u17,
                        },
                        v2
                    )
                end
            end

            a3(if not FFlagBuildExperienceModelPicker then nil else resolvePromptFailure(a2.state(false), nil))
        end

        local u33 = false
        local v1 = if not FFlagBuildExperiencePromptFailureTelemetry then
            nil
        else
            function()
                -- Line: 909
                -- upvalues: u24 (ref), u33 (ref), sendBuildExperienceEvent (upval), a1 (val), u17 (val)
                -- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetry (upval)
                if not u24 and not u33 then
                    u33 = true
                    sendBuildExperienceEvent(
                        "SEND_PROMPT_STOPPED",
                        {
                            universeId = a1.universeId,
                            placeId = a1.placeId,
                            conversationId = a1.getCasSessionId(),
                            chatOpenId = u17,
                        },
                        {
                            isResumedTurn = "true",
                            isInExperience = if not FFlagBuildExperiencePromptIsInExperienceTelemetry then
                                nil
                            else
                                if game.GameId ~= 0 then "true" else "false",
                        }
                    )
                end
            end

        return {
            getOptimisticLocalTools = u10.getOptimisticLocalTools,
            getLocalToolActions = u10.getLocalToolActions,
            getSetupErrorText = function(a1) -- Line: 856; upvalues: u21 (val)
                return u21(a1)
            end,
            start = function()
                -- Line: 930
                -- upvalues: u23 (ref), a1 (val), u17 (val), sendBuildExperienceEvent (upval)
                -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (upval), a4 (val), u25 (ref), u26 (ref)
                -- upvalues: Signals (upval), a2 (val), finish (val)
                if u23 then
                    return
                end

                u23 = true
                local v1 = {
                    onDroppedChatMessage = function(a1_2, a2)
                        -- Line: 936
                        -- upvalues: a1 (upval), u17 (upval), sendBuildExperienceEvent (upval)
                        -- upvalues: FFlagBuildExperienceHistoryPollTelemetry (upval)
                        -- types: a1_2: number
                        local v1
                        local v2 = {
                            universeId = a1.universeId,
                            placeId = a1.placeId,
                            conversationId = a1.getCasSessionId(),
                            chatOpenId = u17,
                            messageId = a1_2,
                        }
                        local v3 = sendBuildExperienceEvent

                        if not FFlagBuildExperienceHistoryPollTelemetry or a2 == nil then
                            v1 = nil
                        else
                            v1 = {pollTrigger = a2.pollTrigger}
                            v1.appliedFromThisPoll = tostring(a2.appliedFromThisPoll)

                            if a2.priorSequenceId ~= nil then
                                v1.priorSequenceId = tostring(a2.priorSequenceId)
                            end
                        end

                        v3("DROPPED_CHAT_MESSAGE", v2, v1)
                    end,
                }

                if a4 ~= nil then
                    v1.afterSequenceId = a4
                end

                u25 = a1.startPollingActiveTurn(v1)
                u26 = Signals.createEffect(function(a1) -- Line: 958; upvalues: a2 (upval), finish (upval)
                    if a2.state(a1).isDone then
                        finish()
                    end
                end)
            end,
            stop = function()
                -- Line: 970
                -- upvalues: FFlagBuildExperienceModelPicker (upval), u10 (val), a2 (val), u24 (ref), u26 (ref)
                -- upvalues: u25 (ref)
                if FFlagBuildExperienceModelPicker then
                    u10.stopPending()
                    a2.cancel()

                    return
                end

                u24 = true

                if u26 ~= nil then
                    u26()

                    u26 = nil
                end

                if u25 ~= nil then
                    u25()

                    u25 = nil
                end

                u10.stopPending()
                a2.cancel()
            end,
            reportUserStop = v1,
            detach = function() -- Line: 982; upvalues: u24 (ref), u26 (ref), u25 (ref), u10 (val)
                u24 = true

                if u26 ~= nil then
                    u26()

                    u26 = nil
                end

                if u25 ~= nil then
                    u25()

                    u25 = nil
                end

                u10.stopPending()
            end,
            syncFromTurnState = u10.syncFromTurnState,
            trySubmitComposerText = u10.trySubmitComposerText,
            trySubmitAnswerText = u10.trySubmitAnswerText,
        }
    end,
    getPromptFailureComposerError = function(a1) -- Line: 147; upvalues: LocalizationStrings (val), u171 (val); types: a1: table
        if a1.isContentPolicy then
            return LocalizationStrings.CHAT_POLICY_REJECTION
        end

        if a1.setupStage == "missing_project" then
            return LocalizationStrings.CHAT_MISSING_PROJECT
        end

        if a1.errorCode ~= nil then
            local v1 = u171[a1.errorCode]

            if v1 ~= nil then
                return v1
            end
        end

        return LocalizationStrings.CHAT_DEFAULT_FAILURE
    end,
    parseQueueConflictReason = function(a1, a2) -- Line: 184; upvalues: ErrorCodes (val); types: a1: number?, a2: string?
        if a1 ~= ErrorCodes.Conflict and a1 ~= ErrorCodes.Forbidden then
            return nil
        end

        if a2 == nil then
            return nil
        end

        return string.match(a2, "^queued prompt refused: ([%w_]+)$")
    end,
    getToolResultFailureComposerError = function(a1) -- Line: 163; upvalues: Forbidden (val), LocalizationStrings (val), u171 (val); types: a1: number?
        local v1 = {errorCode = a1, isContentPolicy = a1 == Forbidden}

        if v1.isContentPolicy then
            return LocalizationStrings.CHAT_POLICY_REJECTION
        end

        if v1.setupStage == "missing_project" then
            return LocalizationStrings.CHAT_MISSING_PROJECT
        end

        if v1.errorCode ~= nil then
            local v2 = u171[v1.errorCode]

            if v2 ~= nil then
                return v2
            end
        end

        return LocalizationStrings.CHAT_DEFAULT_FAILURE
    end,
    getAdmissionFailureTelemetryParameters = function(a1, a2, a3)
        -- Line: 281
        -- upvalues: chatConstants (val), CreatorAgentChat (val)
        -- types: a2: string, a3: number
        local v1 = {
            isContentPolicy = "false",
            receivedResponse = "false",
            admissionFailure = if a1 == nil then "error" else a1.kind,
            errorCopyKey = a2,
            elapsedMs = tostring(a3),
        }
        v1.stalled = tostring(chatConstants.PROMPT_STALL_SECONDS * 1000 <= a3)

        if a1 == nil then
            v1.failureKind = CreatorAgentChat.RequestFailureKind.Unknown
            return v1
        end

        if a1.errorCode ~= nil then
            v1.errorCode = tostring(a1.errorCode)
        end

        if a1.reason ~= nil then
            v1.outOfCreditsReason = a1.reason
        end

        local blockDetails = a1.blockDetails
        local setupError = a1.setupError

        if blockDetails ~= nil then
            local modelTier = blockDetails.modelTier
            local requiredRobux = blockDetails.requiredRobux
            local availableRobux = blockDetails.availableRobux

            if modelTier ~= nil then
                v1.modelTier = modelTier
            end

            if requiredRobux ~= nil then
                v1.requiredRobux = tostring(requiredRobux)
            end

            if availableRobux ~= nil then
                v1.availableRobux = tostring(availableRobux)
            end
        elseif setupError ~= nil and setupError.fundingDetails ~= nil then
            local fundingDetails = setupError.fundingDetails
            local model = fundingDetails.model
            local requiredRobux_2 = fundingDetails.requiredRobux
            local availableRobux_2 = fundingDetails.availableRobux

            if model ~= nil then
                v1.modelTier = model
            end

            if requiredRobux_2 ~= nil then
                v1.requiredRobux = tostring(requiredRobux_2)
            end

            if availableRobux_2 ~= nil then
                v1.availableRobux = tostring(availableRobux_2)
            end
        end

        if setupError ~= nil and setupError.stage ~= nil then
            v1.setupStage = setupError.stage
        end

        local requestFailure = if setupError == nil then nil else setupError.requestFailure

        if requestFailure ~= nil then
            v1.failureKind = requestFailure.kind

            if requestFailure.httpStatusCode == nil then
                return v1
            end

            v1.httpStatusCode = tostring(requestFailure.httpStatusCode)

            return v1
        end

        if a1.kind == "setup" or a1.kind == "quota" then
            v1.failureKind = CreatorAgentChat.RequestFailureKind.Unknown
        end

        return v1
    end,
}