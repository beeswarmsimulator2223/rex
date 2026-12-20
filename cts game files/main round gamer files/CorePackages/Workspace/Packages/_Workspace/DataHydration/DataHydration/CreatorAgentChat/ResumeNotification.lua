-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ResumeNotification
-- Decompile time: 15.40 ms

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local AcpProtocol = require(script.Parent.Acp.AcpProtocol)
local Localization = require(Parent.RobloxAppLocales).Localization
local parseFrame = require(script.Parent.Acp.parseFrame)

require(script.Parent.types)

local u37 = {studio_ask_user = true, ask_user = true, present_plan = true, propose_plan = true}

local function extractRawFrame(a1) -- Line: 34
    local v1

    if typeof(a1) == "string" then
        return a1
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    for i, j in {"frame", "payload", "message", "data", "body"} do
        v1 = a1[j]

        if typeof(v1) == "string" and v1 ~= "" then
            return v1
        end
    end

    return nil
end

local function normalizeUniverseId(a1) -- Line: 50
    if typeof(a1) == "number" and a1 ~= 0 then
        return a1
    end

    if typeof(a1) == "string" and a1 ~= "" then
        local v1 = tonumber(a1)

        if v1 ~= nil and v1 ~= 0 then
            return v1
        end

        return nil
    end

    return nil
end

local function getUniverseId(a1) -- Line: 61; types: a1: table
    local v1, v2
    local universeId = a1.universeId

    if typeof(universeId) ~= "number" then
        if typeof(universeId) ~= "string" or universeId == "" then
            v1 = nil
        else
            v2 = tonumber(universeId)
            v1 = if v2 == nil then nil else if v2 == 0 then nil else v2
        end
    elseif universeId ~= 0 then
        v1 = universeId
    elseif typeof(universeId) ~= "string" or universeId == "" then
        v1 = nil
    else
        v2 = tonumber(universeId)
        v1 = if v2 == nil then nil else if v2 == 0 then nil else v2
    end

    if v1 ~= nil then
        return v1
    end

    local _meta = a1._meta and a1._meta._roblox

    if typeof(_meta) ~= "table" then
        return nil
    end

    local universeId_2 = _meta.universeId

    if typeof(universeId_2) == "number" and universeId_2 ~= 0 then
        return universeId_2
    end

    if typeof(universeId_2) == "string" and universeId_2 ~= "" then
        local v3 = tonumber(universeId_2)

        if v3 ~= nil and v3 ~= 0 then
            return v3
        end

        return nil
    end

    return nil
end

local function valueLooksLikeLocalTool(a1) -- Line: 74; upvalues: u37 (val)
    local v1 = false

    if typeof(a1) == "string" then
        v1 = u37[string.lower(a1)] == true
    end

    return v1
end

local function updateLooksLikeLocalTool(a1) -- Line: 78; upvalues: u37 (val)
    local kind = a1.kind
    local v1 = false

    if typeof(kind) == "string" then
        v1 = u37[string.lower(kind)] == true
    end

    if not v1 then
        local title = a1.title
        v1 = false

        if typeof(title) == "string" then
            v1 = u37[string.lower(title)] == true
        end

        if not v1 then
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                return false
            end

            local name = rawInput.name
            local v2 = false

            if typeof(name) == "string" then
                v2 = u37[string.lower(name)] == true
            end

            if not v2 then
                local toolName = rawInput.toolName
                v2 = false

                if typeof(toolName) == "string" then
                    v2 = u37[string.lower(toolName)] == true
                end
            end

            return v2
        end
    end

    return true
end

local function getSessionUpdate(a1) -- Line: 91; upvalues: AcpProtocol (val)
    if a1.kind ~= "notification" then
        return nil, nil, nil, nil
    end

    local notification = a1.notification

    if notification.method ~= AcpProtocol.Notifications.SessionUpdate then
        return nil, nil, nil, nil
    end

    local params = notification.params
    local sessionId = params.sessionId
    local update = params.update

    if typeof(sessionId) == "string" and sessionId ~= "" and typeof(update) == "table" then
        local v1, v2, v3
        local universeId = params.universeId

        if typeof(universeId) ~= "number" then
            if typeof(universeId) ~= "string" or universeId == "" then
                v3 = nil
            else
                v1 = tonumber(universeId)
                v3 = if v1 == nil then nil else if v1 == 0 then nil else v1
            end
        elseif universeId ~= 0 then
            v3 = universeId
        elseif typeof(universeId) ~= "string" or universeId == "" then
            v3 = nil
        else
            v1 = tonumber(universeId)
            v3 = if v1 == nil then nil else if v1 == 0 then nil else v1
        end

        if v3 == nil then
            local _meta = params._meta and params._meta._roblox

            if typeof(_meta) ~= "table" then
                v2 = nil
            else
                local v4
                local universeId_2 = _meta.universeId

                if typeof(universeId_2) ~= "number" then
                    if typeof(universeId_2) ~= "string" or universeId_2 == "" then
                        v2 = nil
                    else
                        v4 = tonumber(universeId_2)
                        v2 = if v4 == nil then nil else if v4 == 0 then nil else v4
                    end
                elseif universeId_2 ~= 0 then
                    v2 = universeId_2
                elseif typeof(universeId_2) ~= "string" or universeId_2 == "" then
                    v2 = nil
                else
                    v4 = tonumber(universeId_2)
                    v2 = if v4 == nil then nil else if v4 == 0 then nil else v4
                end
            end
        else
            v2 = v3
        end

        return update, sessionId, v2, params.pinForBuild == true
    end

    return nil, nil, nil, nil
end

local function classifyFrame(a1) -- Line: 111; upvalues: getSessionUpdate (val), u37 (val)
    local v1, v2, v3, v4 = getSessionUpdate(a1)

    if v1 ~= nil and v2 ~= nil then
        if v4 ~= true then
            return nil
        end

        if v1.sessionUpdate == "state_change" and v1.state == "idle" then
            return {kind = "turn_end", sessionId = v2, universeId = v3}
        end

        if v1.sessionUpdate == "tool_call_update" then
            local status = v1.status
            local v5 = true

            if status ~= "completed" then
                v5 = true

                if status ~= "failed" then
                    v5 = status == "cancelled"
                end
            end

            if not v5 then
                local v6
                local kind = v1.kind
                local v7 = false

                if typeof(kind) == "string" then
                    v7 = u37[string.lower(kind)] == true
                end

                if v7 then
                    v6 = true
                else
                    local title = v1.title
                    v7 = false

                    if typeof(title) == "string" then
                        v7 = u37[string.lower(title)] == true
                    end

                    if not v7 then
                        local rawInput = v1.rawInput

                        if typeof(rawInput) ~= "table" then
                            v6 = false
                        else
                            local name = rawInput.name
                            v6 = false

                            if typeof(name) == "string" then
                                v6 = u37[string.lower(name)] == true
                            end

                            if not v6 then
                                local toolName = rawInput.toolName
                                v6 = false

                                if typeof(toolName) == "string" then
                                    v6 = u37[string.lower(toolName)] == true
                                end
                            end
                        end
                    else
                        v6 = true
                    end
                end

                if v6 then
                    local toolCallId = v1.toolCallId
                    v7 = {kind = "local_tool_call", sessionId = v2, universeId = v3}
                    v7.toolCallId = if typeof(toolCallId) ~= "string" then
                        nil
                    else
                        if toolCallId == "" then nil else toolCallId

                    return v7
                end
            end
        end

        return nil
    end

    return nil
end

local function getResumeDeepLink(a1) -- Line: 181; upvalues: HttpService (val); types: a1: table
    local v1 = {}

    if a1.universeId ~= nil then
        table.insert(v1, (("universeid=%*"):format((HttpService:UrlEncode((tostring(a1.universeId)))))))
    end

    table.insert(v1, (("sessionid=%*"):format((HttpService:UrlEncode(a1.sessionId)))))

    return (("roblox://navigation/build?%*"):format((table.concat(v1, "&"))))
end

local function getToastCopy(a1)
    -- Line: 198
    -- upvalues: Localization (val), LocalizationService (val)
    -- types: a1: table
    local v1 = a1.kind == "local_tool_call"
    local v2 = Localization.new(LocalizationService.RobloxLocaleId)

    return {
        title = v2:Format(if not v1 then "Feature.Build.Notification.Title.Finished" else "Feature.Build.Notification.Title.NeedInput"),
        label = v2:Format(if not v1 then "Feature.Build.Notification.Message.Review" else "Feature.Build.Notification.Message.Continue"),
        dismiss = v2:Format("Feature.Build.Action.Dismiss"),
        resume = v2:Format("Feature.Build.Action.Resume"),
    }
end

local function getActionEventParams(a1)
    -- Line: 217
    -- upvalues: HttpService (val), getResumeDeepLink (val)
    -- types: a1: table
    return HttpService:JSONEncode({
        sessionId = a1.sessionId,
        universeId = a1.universeId,
        kind = a1.kind,
        deepLink = getResumeDeepLink(a1),
    })
end

local function getToastVisualItems(a1, a2, a3) -- Line: 226; types: a1: table, a2: table, a3: string
    local v1 = {}

    if a1.universeId ~= nil then
        table.insert(
            v1,
            {
                thumbnail = {
                    idType = "gameThumbnail",
                    visualItemType = "thumbnail",
                    id = tostring(a1.universeId),
                },
            }
        )
    end

    table.insert(
        v1,
        {
            textBody = {
                eventName = "CreatorAgentResume",
                visualItemType = "textBody",
                title = {text = a2.title},
                label = {text = a2.label},
                actions = {},
                actionEventParams = a3,
            },
        }
    )

    table.insert(
        v1,
        {
            button = {
                buttonStyle = "Secondary",
                eventName = "CreatorAgentResumeDismiss",
                visualItemType = "button",
                label = {text = a2.dismiss},
                actions = {{actionType = "dismiss"}},
            },
        }
    )

    table.insert(
        v1,
        {
            button = {
                buttonStyle = "Primary",
                eventName = "CreatorAgentResume",
                visualItemType = "button",
                label = {text = a2.resume},
                actions = {},
                actionEventParams = a3,
            },
        }
    )

    return v1
end

return {
    NotificationType = "CreatorAgentResume",
    ResumeEventName = "CreatorAgentResume",
    CapRtnNamespace = AcpProtocol.CapRtnNamespace,
    classifyFrame = classifyFrame,
    classifyRtnDetail = function(a1) -- Line: 145; upvalues: extractRawFrame (val), parseFrame (val), classifyFrame (val)
        local v1 = extractRawFrame(a1)

        if v1 == nil then
            return nil
        end

        local v2 = parseFrame(v1)

        if v2 == nil then
            return nil
        end

        return (classifyFrame(v2))
    end,
    targetMatchesNotification = function(a1, a2) -- Line: 159; types: a1: table?, a2: table
        if a1 == nil then
            return false
        end

        if a1.sessionId ~= nil
            and a1.sessionId ~= ""
            and a1.sessionId == a2.sessionId then
            return true
        end

        local v1 = false

        if a1.universeId ~= nil then
            v1 = false

            if a2.universeId ~= nil then
                v1 = a1.universeId == a2.universeId
            end
        end

        return v1
    end,
    getNotificationId = function(a1) -- Line: 174; types: a1: table
        if a1.kind == "local_tool_call" and a1.toolCallId ~= nil then
            return (("CreatorAgentResume-%*-%*"):format(a1.sessionId, a1.toolCallId))
        end

        return (("CreatorAgentResume-%*-%*"):format(a1.sessionId, a1.kind))
    end,
    getResumeDeepLink = getResumeDeepLink,
    buildToastNotification = function(a1)
        -- Line: 274
        -- upvalues: getToastCopy (val), HttpService (val), getResumeDeepLink (val), getToastVisualItems (val)
        -- types: a1: table
        local v1 = getToastCopy(a1)
        local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
        local v2 = HttpService:JSONEncode({
            sessionId = a1.sessionId,
            universeId = a1.universeId,
            kind = a1.kind,
            deepLink = getResumeDeepLink(a1),
        })
        local v3 = {
            notificationType = "CreatorAgentResume",
            deliverTimestamp = UnixTimestampMillis,
            notificationReceivedTimestampMs = UnixTimestampMillis,
        }
        local v4 = {
            currentState = "Default",
            notificationType = "CreatorAgentResume",
            minVersion = 0,
            priority = 1,
        }
        local v5 = if a1.kind ~= "local_tool_call" or a1.toolCallId == nil then
            ("CreatorAgentResume-%*-%*"):format(a1.sessionId, a1.kind)
        else
            ("CreatorAgentResume-%*-%*"):format(a1.sessionId, a1.toolCallId)
        v4.id = v5
        v4.clientEventsPayload = {}
        v4.states = {
            Default = {
                layoutKey = "CreatorAgentResume",
                name = "Default",
                timeOnScreenMs = 12000,
                visualItems = getToastVisualItems(a1, v1, v2),
            },
        }
        v3.content = v4

        return v3
    end,
}