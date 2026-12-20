-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.url.HttpRequest
-- Decompile time: 12.02 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local HttpRequest = require(Parent.HttpRequest)
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local u25 = require(Parent.Loggers).Logger:new("AppChat.Networking")
local AppChatNetworkingTelemetry = require(AppChatNetworking.analytics.AppChatNetworkingTelemetry)
local getFFlagDebugUnfilteredThreads = require(Parent.SharedFlags).getFFlagDebugUnfilteredThreads
local ChallengeRequestWrapper = require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper
local u52 = (require(Parent.SocialLuaAnalytics)).Telemetry.new({
    name = "AppChat.NetworkResponse",
    description = "Event when a response is received from AppChat's networking layer",
    lastUpdated = {2024, 10, 18},
    backendsList = {
        {
            type = "RobloxTelemetryCounter",
            format = function(self) -- Line: 23; types: self: table
                return {
                    endpoint = (string.match((string.match(self.url, ".%w+/(.*)")) or "", "([^?#]+)"))
                        or "unknown",
                    statusCode = tostring(self.statusCode),
                    isOK = self.isOK,
                }
            end,
        },
    },
})

local function chunkAndLogString(a1) -- Line: 41; upvalues: u25 (val)
    local v1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3, 800 do
        v1 = i + 800 - 1
        table.insert(v2, (a1:sub(i, v1)))
    end

    for j, k in v2 do
        u25:debug(k)
    end
end

return {
    default = ChallengeRequestWrapper(
        (HttpRequest.config({
            requestFunction = function(a1, a2, a3)
                -- Line: 53
                -- upvalues: u25 (val), getFFlagDebugUnfilteredThreads (val), chunkAndLogString (val), HttpRequest (val)
                u25:info((("Fetching: [ requestMethod = \"%*\", url = \"%*\" ]"):format(a2, a1)))

                if getFFlagDebugUnfilteredThreads() then
                    local postBody = a3 and a3.postBody or {}

                    if string.find(a1, "get%-conversations") then
                        local ids = postBody.ids or {}
                        local v1 = ""

                        for i, j in ids do
                            v1 = ("%*, %*"):format(v1, j)
                        end

                        chunkAndLogString((("FETCHING CONVERSATIONS%*"):format(v1)))
                    elseif string.find(a1, "get%-modal%-sequence") then
                        u25:debug((("FETCHING MODAL SEQUENCE sequence: %* id: %*"):format(postBody.modal_sequence, postBody.conversation_id or postBody.friend_id)))
                    elseif string.find(a1, "record%-modal%-sequence%-response") then
                        u25:debug((("RECORDING MODAL SEQUENCE RESPONSE action: %* sequence: %* id: %* variant: %* conversationId: %*"):format(postBody.action_type, postBody.modal_sequence, postBody.modal_id, postBody.modal_variant, postBody.conversation_id or postBody.friend_id)))
                    end
                end

                return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
            end,
            postRequestFunction = function(a1, a2)
                -- Line: 78
                -- upvalues: u25 (val), AppChatNetworkingTelemetry (val), u52 (val)
                -- upvalues: getFFlagDebugUnfilteredThreads (val), HttpService (val), chunkAndLogString (val)
                u25:debug((("Returned: [ requestMethod = \"%*\", url = \"%*\", statusCode = %*%*]"):format(a2.requestMethod, a2.url, a1.StatusCode, a1.HttpError ~= Enum.HttpError.OK and (", HttpError = %*"):format(a1.HttpError) or "")))

                AppChatNetworkingTelemetry.emit(
                    u52,
                    {
                        url = a2.url,
                        statusCode = a1.StatusCode,
                        isOK = a1.HttpError == Enum.HttpError.OK,
                    }
                )

                if not getFFlagDebugUnfilteredThreads() then
                    return
                end

                local success, err = pcall(function() -- Line: 90; upvalues: HttpService (upval), a1 (val)
                    return HttpService:JSONDecode(a1.Body)
                end)

                if not success then
                    return
                end

                local options = a2.options
                    and a2.options.postBody
                        and (a2.options.postBody.conversation_id
                            or a2.options.postBody.friend_id)

                if not string.find(a2.url, "get%-user%-conversations")
                    and not string.find(a2.url, "get%-conversations") then
                    if string.find(a2.url, "get%-modal%-sequence") then
                        local modal_variant = err and err.modal_variant
                        u25:debug((("RETURNED MODAL VARIANT sequence: %* variant: %* conversationId: %*"):format(a2.options and a2.options.postBody and a2.options.postBody.modal_sequence, modal_variant, options)))
                    end

                    return
                end

                local conversations = err and err.conversations or {}
                local v1 = ""

                for i, j in conversations do
                    v1 = ("%*, %* %* %*"):format(v1, j.id, j.moderation_type, j.user_pending_status)
                end

                chunkAndLogString((("RETURNED CONVERSATIONS%*"):format(v1)))
            end,
            maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
                nil
            else
                game:DefineFastInt("AppChatNetworkingHttpRetryCount", 4),
        }))
    ),
    logger = u25,
}