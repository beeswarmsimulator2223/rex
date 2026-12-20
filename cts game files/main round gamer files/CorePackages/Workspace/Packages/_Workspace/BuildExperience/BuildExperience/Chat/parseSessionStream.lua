-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.parseSessionStream
-- Decompile time: 60.94 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local chatTypes = require(script.Parent.chatTypes)
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceOpenTurnResume = require(BuildExperience.Flags.FFlagBuildExperienceOpenTurnResume)
local FFlagBuildExperienceResumeAfterStop = require(BuildExperience.Flags.FFlagBuildExperienceResumeAfterStop)
local FFlagBuildExperienceUserMessageMergeGuard = require(BuildExperience.Flags.FFlagBuildExperienceUserMessageMergeGuard)
local FFlagBuildChatKeepSentImagePreviews = require(BuildExperience.Flags.FFlagBuildChatKeepSentImagePreviews)
local FFlagBuildExperienceThoughtStatus = CreatorAgentChat.FFlagBuildExperienceThoughtStatus
local FFlagBuildExperienceGameListLiveHeader = CreatorAgentChat.FFlagBuildExperienceGameListLiveHeader
local PublishToolUtils = CreatorAgentChat.PublishToolUtils
local TurnStateReducer = CreatorAgentChat.TurnStateReducer
local SubagentTasks = CreatorAgentChat.SubagentTasks

local function getEmittedAtSeconds(a1) -- Line: 125
    local emittedTime
    local _meta = a1._meta
    local _roblox = if typeof(_meta) ~= "table" then nil else _meta._roblox

    if typeof(if typeof(_roblox) ~= "table" then nil else _roblox.emittedTime) ~= "string" then
        return nil
    end

    local success, err = pcall(DateTime.fromIsoDate, emittedTime)

    if success and err ~= nil then
        return err.UnixTimestamp
    end

    return nil
end

local function contentBlockToText(a1) -- Line: 139
    if a1 ~= nil and a1.type == "text" and typeof(a1.text) == "string" then
        return a1.text
    end

    return ""
end

local function contentBlockToImage(a1) -- Line: 146
    if a1 ~= nil
        and a1.type == "image"
        and typeof(a1.uri) == "string"
        and a1.uri ~= "" then
        return {uri = a1.uri}
    end

    return nil
end

local function contentBlockToResourceAttachment(a1) -- Line: 153
    if a1 ~= nil
        and a1.type == "resource_link"
        and typeof(a1.name) == "string"
        and a1.name ~= ""
        and typeof(a1.uri) == "string"
        and a1.uri ~= "" then
        return {
            type = "resource_link",
            name = a1.name,
            uri = a1.uri,
            mimeType = if typeof(a1.mimeType) ~= "string" then nil else a1.mimeType,
        }
    end

    if a1 ~= nil
        and a1.type == "resource"
        and typeof(a1.resource) == "table"
        and typeof(a1.resource.uri) == "string"
        and a1.resource.uri ~= ""
        and typeof(a1.resource.text) == "string" then
        return {type = "resource", resource = a1.resource}
    end

    return nil
end

local function contentBlocksToText(a1) -- Line: 186; types: a1: table?
    local text_2

    if typeof(a1) ~= "table" then
        return ""
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        text_2 = if j == nil or j.type ~= "text" then
            ""
        else
            if typeof(j.text) ~= "string" then "" else j.text

        if text_2 ~= "" then
            table.insert(v1, text_2)
        end
    end

    return table.concat(v1)
end

local function contentBlocksToImages(a1) -- Line: 200; types: a1: table?
    local v1
    local v2 = {}

    if typeof(a1) ~= "table" then
        return v2
    end

    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if j == nil
            or j.type ~= "image" or typeof(j.uri) ~= "string" or j.uri == "" then
            nil
        else
            {uri = j.uri}

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function contentBlocksToResourceAttachments(a1)
    -- Line: 214
    -- upvalues: contentBlockToResourceAttachment (val)
    -- types: a1: table?
    local v1
    local v2 = {}

    if typeof(a1) ~= "table" then
        return v2
    end

    for i, j in a1 do
        v1 = contentBlockToResourceAttachment(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function getSequenceId(a1) -- Line: 228
    local sequenceId = a1.sequenceId

    if typeof(sequenceId) == "number" and sequenceId >= 0 then
        return sequenceId
    end

    return nil
end

local function asOptimisticallyCancelled(a1) -- Line: 236; upvalues: TurnStateReducer (val)
    return TurnStateReducer.applySessionUpdate(
        a1,
        {sessionUpdate = "state_change", state = "idle", stop_reason = "cancelled"},
        nil
    )
end

local function getMessageId(a1) -- Line: 244
    local messageId = a1.messageId

    if typeof(messageId) == "string" and messageId ~= "" then
        return messageId
    end

    return nil
end

local function isAssistantTurnUpdate(a1) -- Line: 249; upvalues: FFlagBuildExperienceThoughtStatus (val)
    local v1 = true

    if a1 ~= "agent_message" then
        v1 = true

        if a1 ~= "agent_message_chunk" then
            v1 = true

            if a1 ~= "tool_call_update" then
                v1 = true

                if a1 ~= "tool_call_content_chunk" then
                    v1 = true

                    if a1 ~= "state_change" then
                        v1 = FFlagBuildExperienceThoughtStatus and a1 == "agent_thought_chunk"
                    end
                end
            end
        end
    end

    return v1
end

local function hasAssistantTurnContent(a1) -- Line: 258
    local v1 = true

    if a1.assistantText == "" then
        v1 = true

        if not (#a1.activityItems > 0) then
            v1 = 0 < a1.toolCallCount
        end
    end

    return v1
end

local function hasContentBeyondThoughts(a1) -- Line: 263
    if a1.assistantText == "" and not (0 < a1.toolCallCount) then
        for i, j in a1.activityItems do
            if j.kind ~= "thought" then
                return true
            end
        end

        return false
    end

    return true
end

local function shouldEmitAssistantTurn(a1, a2)
    -- Line: 279
    -- upvalues: FFlagBuildExperienceThoughtStatus (val)
    -- types: a2: boolean?
    local v1

    if not FFlagBuildExperienceThoughtStatus then
        v1 = true

        if a1.assistantText == "" then
            v1 = true

            if not (#a1.activityItems > 0) then
                v1 = 0 < a1.toolCallCount
            end
        end
    elseif a1.assistantText ~= "" then
        v1 = true
    elseif not (0 < a1.toolCallCount) then
        for i, j in a1.activityItems do
            if j.kind ~= "thought" then
                v1 = true

                if not v1 then
                    v1 = true

                    if not (#a1.pendingAgentMessageContent > 0) then
                        if not FFlagBuildExperienceThoughtStatus or not a2 or a1.latestThought == nil then
                            v1 = true

                            if a1.status ~= "cancelled" then
                                v1 = true

                                if a1.stopReason ~= "cancelled" then
                                    v1 = a1.stopReason == "error"
                                end
                            end
                        else
                            v1 = not a1.isDone

                            if not v1 then
                                v1 = true

                                if a1.status ~= "cancelled" then
                                    v1 = true

                                    if a1.stopReason ~= "cancelled" then
                                        v1 = a1.stopReason == "error"
                                    end
                                end
                            end
                        end
                    end
                end

                return v1
            end
        end

        v1 = false
    else
        v1 = true
    end

    if not v1 then
        v1 = true

        if not (#a1.pendingAgentMessageContent > 0) then
            if not FFlagBuildExperienceThoughtStatus or not a2 or a1.latestThought == nil then
                v1 = true

                if a1.status ~= "cancelled" then
                    v1 = true

                    if a1.stopReason ~= "cancelled" then
                        v1 = a1.stopReason == "error"
                    end
                end
            else
                v1 = not a1.isDone

                if not v1 then
                    v1 = true

                    if a1.status ~= "cancelled" then
                        v1 = true

                        if a1.stopReason ~= "cancelled" then
                            v1 = a1.stopReason == "error"
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function orderedBySequenceId(a1) -- Line: 290; types: a1: table
    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 292
            local sequenceId = a1.sequenceId
            local v1 = (if typeof(sequenceId) ~= "number" then
                nil
            else
                if not (sequenceId >= 0) then nil else sequenceId)
                or -1
            local sequenceId_2 = a2.sequenceId

            return v1
                < ((if typeof(sequenceId_2) ~= "number" then
                    nil
                else
                    if not (sequenceId_2 >= 0) then nil else sequenceId_2)
                    or -1)
        end
    )

    return v1
end

local function parseChatItems(a1, a2, a3)
    -- Line: 302
    -- upvalues: FFlagBuildExperienceGameListLiveHeader (val), shouldEmitAssistantTurn (val)
    -- upvalues: FFlagBuildExperienceThoughtStatus (val), FFlagBuildExperienceResumeAfterStop (val)
    -- upvalues: FFlagBuildExperienceUserMessageMergeGuard (val), contentBlocksToText (val), contentBlocksToImages (val)
    -- upvalues: contentBlocksToResourceAttachments (val), contentBlockToResourceAttachment (val)
    -- upvalues: TurnStateReducer (val), FFlagBuildExperienceOpenTurnResume (val), getEmittedAtSeconds (val)
    -- types: a1: table, a2: string, a3: boolean
    local content, content_2, messageId, sequenceId_2, sessionUpdate, text_2, v1, v2, v3, v4, v5, v6
    local u534 = {}
    local u557 = {}
    local u567 = nil
    local u259 = nil
    local u272 = nil
    local u612 = {}
    local u635 = false
    local v7 = FFlagBuildExperienceGameListLiveHeader and a3

    local function flushActiveTurn(a1)
        -- Line: 319
        -- upvalues: u567 (ref), u635 (ref), shouldEmitAssistantTurn (upval), FFlagBuildExperienceThoughtStatus (upval)
        -- upvalues: u534 (val), u259 (ref), u272 (ref), u612 (ref), FFlagBuildExperienceResumeAfterStop (upval)
        -- upvalues: u557 (val)
        -- types: a1: boolean?
        if u567 == nil or not u635 then
            if FFlagBuildExperienceResumeAfterStop
                and u567 ~= nil
                and u635
                and u259 ~= nil
                and u567.isDone then
                table.insert(u557, u259)
            end
        elseif shouldEmitAssistantTurn(u567, if not FFlagBuildExperienceThoughtStatus then nil else a1) then
            table.insert(
                u534,
                {
                    kind = "assistant_turn",
                    startSequenceId = u259,
                    endSequenceId = u272,
                    sequenceIds = u612,
                    turnState = u567,
                }
            )
        elseif FFlagBuildExperienceResumeAfterStop
            and u567 ~= nil
            and u635
            and u259 ~= nil
            and u567.isDone then
            table.insert(u557, u259)
        end

        u567 = nil
        u259 = nil
        u272 = nil
        u612 = {}
        u635 = false
    end

    local function appendUserMessage(a1, a2, a3, a4, a5)
        -- Line: 351
        -- upvalues: u534 (val), FFlagBuildExperienceUserMessageMergeGuard (upval)
        -- types: a1: string?, a2: number?, a3: string, a4: table, a5: table
        if a3 == "" and #a4 == 0 and #a5 == 0 then
            return
        end

        local v1 = u534[#u534]

        if v1 ~= nil and v1.kind == "user_message" and v1.messageId == a1 then
            if FFlagBuildExperienceUserMessageMergeGuard and a1 == nil then
                table.insert(
                    u534,
                    {
                        kind = "user_message",
                        messageId = a1,
                        sequenceId = a2,
                        text = a3,
                        images = a4,
                        resourceAttachments = a5,
                    }
                )
                return
            end

            v1.text = v1.text .. a3

            for i, j in a4 do
                table.insert(v1.images, j)
            end

            for k, n in a5 do
                table.insert(v1.resourceAttachments, n)
            end

            return
        end

        table.insert(
            u534,
            {
                kind = "user_message",
                messageId = a1,
                sequenceId = a2,
                text = a3,
                images = a4,
                resourceAttachments = a5,
            }
        )
    end

    local function markLatestTurnPast() -- Line: 390; upvalues: u534 (val)
        local v1

        for i = #u534, 1, -1 do
            v1 = u534[i]

            if v1.kind == "assistant_turn" then
                v1.isPast = true
                return
            end
        end
    end

    local v8 = nil
    local v9 = nil
    local v10, v11, v12 = a1, a2, a3

    for i, j in a1, v8, v9 do
        sessionUpdate = j.sessionUpdate
        sequenceId_2 = j.sequenceId
        v1 = if typeof(sequenceId_2) ~= "number" then
            nil
        else
            if not (sequenceId_2 >= 0) then nil else sequenceId_2

        if sessionUpdate == "user_message" then
            if u567 ~= nil then
                v3 = u567
                v2 = true

                if v3.assistantText == "" then
                    v2 = true

                    if not (#v3.activityItems > 0) then
                        v2 = 0 < v3.toolCallCount
                    end
                end

                if v2 then
                    flushActiveTurn()
                end
            end

            if sessionUpdate ~= "user_message" then
                content = j.content
                text_2 = if content == nil or content.type ~= "text" then
                    ""
                else
                    if typeof(content.text) ~= "string" then "" else content.text
            else
                text_2 = contentBlocksToText(j.content)
            end

            if sessionUpdate ~= "user_message" then
                content_2 = j.content
                v4 = if content_2 == nil
                    or content_2.type ~= "image"
                        or typeof(content_2.uri) ~= "string" or content_2.uri == "" then
                    nil
                else
                    {uri = content_2.uri}

                if v4 ~= nil then
                    table.insert(
                        {},
                        v4
                    )
                end
            else
                v3 = contentBlocksToImages(j.content)
            end

            if sessionUpdate ~= "user_message" then
                v5 = contentBlockToResourceAttachment(j.content)

                if v5 ~= nil then
                    table.insert(
                        {},
                        v5
                    )
                end
            else
                v4 = contentBlocksToResourceAttachments(j.content)
            end

            messageId = j.messageId
            appendUserMessage(if typeof(messageId) ~= "string" then nil else if messageId == "" then nil else messageId, v1, text_2, v3, v4)

            if FFlagBuildExperienceGameListLiveHeader then
                v7 = false

                if v12 then
                    for k = #u534, 1, -1 do
                        v6 = u534[k]

                        if v6.kind == "assistant_turn" then
                            v6.isPast = true
                            break
                        end
                    end
                end
            end
        elseif sessionUpdate ~= "user_message_chunk" then
            v2 = true

            if sessionUpdate ~= "agent_message" then
                v2 = true

                if sessionUpdate ~= "agent_message_chunk" then
                    v2 = true

                    if sessionUpdate ~= "tool_call_update" then
                        v2 = true

                        if sessionUpdate ~= "tool_call_content_chunk" then
                            v2 = true

                            if sessionUpdate ~= "state_change" then
                                v2 = FFlagBuildExperienceThoughtStatus
                                    and sessionUpdate == "agent_thought_chunk"
                            end
                        end
                    end
                end
            end

            if v2 then
                if u567 == nil then
                    u567 = TurnStateReducer.createEmptyTurnState(v11)

                    if FFlagBuildExperienceGameListLiveHeader and v12 then
                        for n = #u534, 1, -1 do
                            v5 = u534[n]

                            if v5.kind == "assistant_turn" then
                                v5.isPast = true
                                break
                            end
                        end
                    end

                    if FFlagBuildExperienceGameListLiveHeader and v7 then
                        u635 = true
                        v7 = false
                    end
                end

                if sessionUpdate == "state_change" and j.state == "running" then
                    u635 = true
                end

                if v1 ~= nil then
                    table.insert(u612, v1)

                    if u259 == nil or v1 < u259 then
                        u259 = v1
                    end

                    if u272 == nil or u272 < v1 then
                        u272 = v1
                    end
                end

                u567 = TurnStateReducer.applySessionUpdate(
                    u567,
                    j,
                    {sequenceNumber = v1}
                )

                if u567.isDone then
                    flushActiveTurn()
                end
            end
        else
            if u567 ~= nil then
                v3 = u567
                v2 = true

                if v3.assistantText == "" then
                    v2 = true

                    if not (#v3.activityItems > 0) then
                        v2 = 0 < v3.toolCallCount
                    end
                end

                if v2 then
                    flushActiveTurn()
                end
            end

            if sessionUpdate ~= "user_message" then
                content = j.content
                text_2 = if content == nil or content.type ~= "text" then
                    ""
                else
                    if typeof(content.text) ~= "string" then "" else content.text
            else
                text_2 = contentBlocksToText(j.content)
            end

            if sessionUpdate ~= "user_message" then
                content_2 = j.content
                v4 = if content_2 == nil
                    or content_2.type ~= "image"
                        or typeof(content_2.uri) ~= "string" or content_2.uri == "" then
                    nil
                else
                    {uri = content_2.uri}

                if v4 ~= nil then
                    table.insert(
                        {},
                        v4
                    )
                end
            else
                v3 = contentBlocksToImages(j.content)
            end

            if sessionUpdate ~= "user_message" then
                v5 = contentBlockToResourceAttachment(j.content)

                if v5 ~= nil then
                    table.insert(
                        {},
                        v5
                    )
                end
            else
                v4 = contentBlocksToResourceAttachments(j.content)
            end

            messageId = j.messageId
            appendUserMessage(if typeof(messageId) ~= "string" then nil else if messageId == "" then nil else messageId, v1, text_2, v3, v4)

            if FFlagBuildExperienceGameListLiveHeader then
                v7 = false

                if v12 then
                    for m = #u534, 1, -1 do
                        v6 = u534[m]

                        if v6.kind == "assistant_turn" then
                            v6.isPast = true
                            break
                        end
                    end
                end
            end
        end
    end

    local v13 = nil

    if FFlagBuildExperienceOpenTurnResume and u567 ~= nil and u635 and not u567.isDone then
        v8 = shouldEmitAssistantTurn
        v9 = u567

        if not v8(v9, if not FFlagBuildExperienceThoughtStatus then nil else true) then
            local sequenceId
            v8 = table.clone(u612)
            v9 = nil
            local v14 = nil
            local v15 = nil

            for i5, i6 in v10, v14, v15 do
                sequenceId = i6.sequenceId
                v3 = if typeof(sequenceId) ~= "number" then
                    nil
                else
                    if not (sequenceId >= 0) then nil else sequenceId

                if v3 ~= nil and (u259 or 0) <= v3 then
                    if not table.find(v8, v3) then
                        table.insert(v8, v3)
                    end

                    v4 = getEmittedAtSeconds(i6)

                    if v4 ~= nil then
                        if v9 == nil or v9 < v4 then
                            v9 = v4
                        end
                    end
                end
            end

            table.sort(v8)

            v13 = {
                turnState = u567,
                startSequenceId = u259,
                sequenceIds = v8,
                lastEmittedAtSeconds = v9,
            }
        end
    end

    flushActiveTurn(if not FFlagBuildExperienceThoughtStatus then nil else true)

    return u534, v13, u557
end

local function buildUserMessageItem(a1, a2) -- Line: 514; types: a1: table, a2: string?
    local messageId = if a2 == nil or a1.sequenceId == nil then
        a1.messageId
    else
        ("%*:%*:user"):format(a2, a1.sequenceId)
    return {
        kind = "user_message",
        id = messageId,
        text = a1.text,
        images = a1.images,
        resourceAttachments = if not (#a1.resourceAttachments > 0) then nil else a1.resourceAttachments,
    }
end

local function withSentImages(a1, a2) -- Line: 527; types: a1: table, a2: table
    local v1
    local v2 = table.create(#a1)
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if j.uri == nil then nil else a2[j.uri]
        table.insert(v2, if v1 == nil then j else v1)
    end

    return v2
end

local function getEventMeta(a1, a2) -- Line: 536; types: a2: number?
    if a2 ~= nil and a1.eventMetaBySequenceId ~= nil then
        return a1.eventMetaBySequenceId[a2]
    end

    return nil
end

local function resolveTurnId(a1, a2) -- Line: 543; types: a2: table
    local v1
    local endSequenceId = a2.endSequenceId
    local v2 = if endSequenceId == nil then
        nil
    else
        if a1.eventMetaBySequenceId ~= nil then a1.eventMetaBySequenceId[endSequenceId] else nil

    if v2 ~= nil and v2.turnId ~= nil then
        return v2.turnId
    end

    local v3 = nil
    local v4 = nil

    for i, j in a2.sequenceIds, v3, v4 do
        v1 = if j == nil then
            nil
        else
            if a1.eventMetaBySequenceId ~= nil then a1.eventMetaBySequenceId[j] else nil

        if v1 ~= nil and v1.turnId ~= nil then
            return v1.turnId
        end
    end

    return nil
end

local function buildTurnFeedbackIds(a1, a2)
    -- Line: 557
    -- upvalues: PublishToolUtils (val), resolveTurnId (val)
    -- types: a1: table, a2: table
    local v1 = PublishToolUtils.getLatestSuccessfulResult(a1.turnState)
    return {
        universeId = a2.universeId,
        placeId = a2.placeId,
        sessionId = a2.sessionId,
        sequenceId = a1.endSequenceId,
        turnId = resolveTurnId(a1.turnState, a1),
        publishedVersionNumber = if v1 == nil then nil else v1.publishedVersionNumber,
        rollbackTargetVersionNumber = if v1 == nil then nil else v1.rollbackTargetVersionNumber,
    }
end

return function(a1, a2)
    -- Line: 570
    -- upvalues: parseChatItems (val), FFlagBuildExperienceGameListLiveHeader (val), buildUserMessageItem (val)
    -- upvalues: FFlagBuildChatKeepSentImagePreviews (val), withSentImages (val)
    -- upvalues: FFlagBuildExperienceResumeAfterStop (val), TurnStateReducer (val), PublishToolUtils (val)
    -- upvalues: SubagentTasks (val), FFlagBuildAdUpsell (val), buildTurnFeedbackIds (val)
    -- upvalues: FFlagBuildExperienceOpenTurnResume (val), chatTypes (val)
    -- types: a1: table, a2: table
    local sequenceId, sequenceId_2, startSequenceId_3, turnState_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local sessionId = a2.sessionId
    local v11 = table.clone(a1)

    table.sort(
        v11,
        function(a1, a2) -- Line: 292
            local sequenceId = a1.sequenceId
            local v1 = (if typeof(sequenceId) ~= "number" then
                nil
            else
                if not (sequenceId >= 0) then nil else sequenceId)
                or -1
            local sequenceId_2 = a2.sequenceId

            return v1
                < ((if typeof(sequenceId_2) ~= "number" then
                    nil
                else
                    if not (sequenceId_2 >= 0) then nil else sequenceId_2)
                    or -1)
        end
    )

    v8, v11, v10 = parseChatItems(v11, sessionId or "", FFlagBuildExperienceGameListLiveHeader and a2.startsMidTurn == true)
    local v12 = nil
    local v13 = nil
    local v14 = nil
    local v15 = a2

    for i, j in a1, v13, v14 do
        sequenceId_2 = j.sequenceId
        v1 = if typeof(sequenceId_2) ~= "number" then
            nil
        else
            if not (sequenceId_2 >= 0) then nil else sequenceId_2

        if v1 ~= nil then
            if v12 == nil or v12 < v1 then
                v12 = v1
            end
        end
    end

    local v16 = {}
    v13 = false
    v14 = nil
    local v17 = nil
    local v18 = nil
    local startSequenceId_5 = nil
    local sequenceIds_2 = nil
    local v19 = nil
    local v20 = false
    local v21 = nil
    local v22 = nil
    local v23 = nil

    for k, n in v10, v22, v23 do
        if v21 == nil or v21 < n then
            v21 = n
        end

        if n == v15.optimisticCancelledStartSequenceId then
            v20 = true
        end
    end

    v22 = nil
    v23 = nil

    for m, i5 in v8, v22, v23 do
        if i5.kind ~= "user_message" then
            turnState_2 = i5.turnState

            if FFlagBuildExperienceResumeAfterStop
                and turnState_2.isDone
                and i5.startSequenceId ~= nil then
                startSequenceId_3 = i5.startSequenceId

                if v21 == nil or v21 < startSequenceId_3 then
                    v21 = startSequenceId_3
                end

                if startSequenceId_3 == v15.optimisticCancelledStartSequenceId then
                    v20 = true
                end
            end

            v3 = false

            if v15.optimisticCancelledStartSequenceId ~= nil then
                v3 = false

                if i5.startSequenceId == v15.optimisticCancelledStartSequenceId then
                    v3 = not turnState_2.isDone
                end
            end

            if v3 then
                turnState_2 = TurnStateReducer.applySessionUpdate(
                    turnState_2,
                    {sessionUpdate = "state_change", state = "idle", stop_reason = "cancelled"},
                    nil
                )
            end

            v4 = PublishToolUtils.includesPublishPlaceTool(turnState_2)

            if v4 then
                v13 = true
            end

            v5 = SubagentTasks.fromTurnState(turnState_2)

            if v5 ~= nil then
                v14 = v5
            end

            v6 = if sessionId == nil or i5.startSequenceId == nil then
                nil
            else
                ("%*:%*"):format(sessionId, i5.startSequenceId)
            v7 = not turnState_2.isDone
            v9 = {
                kind = "assistant_turn",
                id = v6,
                isDone = turnState_2.isDone,
                turnState = turnState_2,
                turnKey = v6,
                startSequenceId = i5.startSequenceId,
                endSequenceId = i5.endSequenceId,
            }
            v9.isOptimisticallyCancelled = if not FFlagBuildAdUpsell then
                nil
            else
                if not v3 then nil else true
            v9.optimisticLocalTools = if not v7 then nil else v15.optimisticLocalTools
            v9.universeId = v15.universeId
            v9.sessionId = sessionId
            v9.turnFeedbackIds = buildTurnFeedbackIds(i5, v15)

            table.insert(v16, v9)

            if v4 and turnState_2.isDone then
                v19 = #v16
            end

            if v7 then
                if not FFlagBuildExperienceGameListLiveHeader or i5.isPast ~= true then
                    v17 = #v16
                    v18 = turnState_2
                    startSequenceId_5 = i5.startSequenceId
                    sequenceIds_2 = i5.sequenceIds
                end
            end
        else
            table.insert(v16, (buildUserMessageItem(i5, sessionId)))

            if FFlagBuildChatKeepSentImagePreviews and v15.sentImagesByUri ~= nil then
                v2 = v16[#v16]
                v2.images = withSentImages(v2.images, v15.sentImagesByUri)
            end
        end
    end

    local v24 = false
    local turnState = nil
    local startSequenceId = nil
    local sequenceIds = nil
    local v25 = false

    if v11 ~= nil then
        v25 = false

        if v11.lastEmittedAtSeconds ~= nil then
            local nowUnixSeconds = v15.nowUnixSeconds or os.time()
            v25 = 600 < nowUnixSeconds - v11.lastEmittedAtSeconds
        end
    end

    if v11 ~= nil and not v25 then
        if v15.optimisticCancelledStartSequenceId == nil
            or v11.startSequenceId ~= v15.optimisticCancelledStartSequenceId then
            turnState = v11.turnState
            startSequenceId = v11.startSequenceId
            sequenceIds = v11.sequenceIds
        end
    end

    if FFlagBuildExperienceOpenTurnResume then
        v2 = true

        if v17 == nil then
            v2 = turnState ~= nil
        end

        v24 = v2
    end

    if v19 ~= nil then
        v16[v19].isLatestPublishTurn = true
    end

    v2 = false
    local pendingUserMessage = v15.pendingUserMessage
    local pendingUserImages = v15.pendingUserImages or {}
    local pendingUserResourceAttachments = v15.pendingUserResourceAttachments or {}

    if pendingUserMessage == nil then
        if #pendingUserImages > 0 then
            v6 = v15.pendingUserMessageAfterSequenceId or -1
            v7 = false

            for i6, i7 in v8 do
                if i7.kind == "user_message" then
                    sequenceId = i7.sequenceId

                    if sequenceId ~= nil and v6 < sequenceId then
                        v7 = true
                        break
                    end
                end
            end

            if not v7 then
                v2 = true
                table.insert(
                    v16,
                    {
                        kind = "user_message",
                        id = if sessionId == nil then
                            nil
                        else
                            ("%*%*"):format(sessionId, chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX),
                        text = pendingUserMessage or "",
                        images = pendingUserImages,
                        resourceAttachments = pendingUserResourceAttachments,
                    }
                )
            end
        elseif #pendingUserResourceAttachments > 0 then
            v6 = v15.pendingUserMessageAfterSequenceId or -1
            v7 = false

            for i8, i9 in v8 do
                if i9.kind == "user_message" then
                    sequenceId = i9.sequenceId

                    if sequenceId ~= nil and v6 < sequenceId then
                        v7 = true
                        break
                    end
                end
            end

            if not v7 then
                v2 = true
                table.insert(
                    v16,
                    {
                        kind = "user_message",
                        id = if sessionId == nil then
                            nil
                        else
                            ("%*%*"):format(sessionId, chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX),
                        text = pendingUserMessage or "",
                        images = pendingUserImages,
                        resourceAttachments = pendingUserResourceAttachments,
                    }
                )
            end
        end
    elseif pendingUserMessage ~= "" then
        v6 = v15.pendingUserMessageAfterSequenceId or -1
        v7 = false

        for i10, i11 in v8 do
            if i11.kind == "user_message" then
                sequenceId = i11.sequenceId

                if sequenceId ~= nil and v6 < sequenceId then
                    v7 = true
                    break
                end
            end
        end

        if not v7 then
            v2 = true
            table.insert(
                v16,
                {
                    kind = "user_message",
                    id = if sessionId == nil then
                        nil
                    else
                        ("%*%*"):format(sessionId, chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX),
                    text = pendingUserMessage or "",
                    images = pendingUserImages,
                    resourceAttachments = pendingUserResourceAttachments,
                }
            )
        end
    elseif #pendingUserImages > 0 then
        v6 = v15.pendingUserMessageAfterSequenceId or -1
        v7 = false

        for i12, i13 in v8 do
            if i13.kind == "user_message" then
                sequenceId = i13.sequenceId

                if sequenceId ~= nil and v6 < sequenceId then
                    v7 = true
                    break
                end
            end
        end

        if not v7 then
            v2 = true
            table.insert(
                v16,
                {
                    kind = "user_message",
                    id = if sessionId == nil then
                        nil
                    else
                        ("%*%*"):format(sessionId, chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX),
                    text = pendingUserMessage or "",
                    images = pendingUserImages,
                    resourceAttachments = pendingUserResourceAttachments,
                }
            )
        end
    elseif #pendingUserResourceAttachments > 0 then
        v6 = v15.pendingUserMessageAfterSequenceId or -1
        v7 = false

        for i14, i15 in v8 do
            if i15.kind == "user_message" then
                sequenceId = i15.sequenceId

                if sequenceId ~= nil and v6 < sequenceId then
                    v7 = true
                    break
                end
            end
        end

        if not v7 then
            v2 = true
            table.insert(
                v16,
                {
                    kind = "user_message",
                    id = if sessionId == nil then
                        nil
                    else
                        ("%*%*"):format(sessionId, chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX),
                    text = pendingUserMessage or "",
                    images = pendingUserImages,
                    resourceAttachments = pendingUserResourceAttachments,
                }
            )
        end
    end

    local liveAssistantMessage = v15.liveAssistantMessage
    v7 = v16[#v16]
    local v26 = false

    if v7 ~= nil then
        v26 = v7.kind == "assistant_turn"
    end

    if v26 then
        local startSequenceId_2 = v7.startSequenceId
        v9 = true

        if startSequenceId_2 ~= nil then
            v9 = (v15.pendingUserMessageAfterSequenceId or -1) < startSequenceId_2
        end

        v26 = v9
    end

    if liveAssistantMessage ~= nil and not v26 then
        local v27 = if sessionId == nil then nil else ("%*:live"):format(sessionId)
        table.insert(
            v16,
            {
                kind = "assistant_turn",
                isDone = false,
                id = v27,
                turnKey = v27,
                loading = if liveAssistantMessage.setupErrorText ~= nil then nil else true,
                setupErrorText = liveAssistantMessage.setupErrorText,
                universeId = v15.universeId,
                turnFeedbackIds = {},
            }
        )
    end

    return {
        messages = v16,
        includesPublishTool = v13,
        activeTurnItemIndex = v17,
        activeTurnState = v18,
        activeTurnStartSequenceId = startSequenceId_5,
        activeTurnSequenceIds = sequenceIds_2,
        hasOpenTurn = v24,
        openTurnState = turnState,
        openTurnStartSequenceId = startSequenceId,
        openTurnSequenceIds = sequenceIds,
        cancelledTurnEnded = v20,
        latestDoneTurnStartSequenceId = v21,
        subagentTaskState = v14,
        isAwaitingUserMessageEcho = v2,
        latestSequenceId = v12,
    }
end