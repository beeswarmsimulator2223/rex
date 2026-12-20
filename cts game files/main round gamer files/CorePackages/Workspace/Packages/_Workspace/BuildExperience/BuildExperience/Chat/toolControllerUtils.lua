-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.toolControllerUtils
-- Decompile time: 4.64 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Promise = require(Parent.Promise)
local chatConstants = require(script.Parent.chatConstants)
local downloadGeneratedImageAsync = require(BuildExperience.utils.downloadGeneratedImageAsync)
local monetizationFailureCauses = require(BuildExperience.utils.monetizationFailureCauses)

return {
    awaitRequestState = function(a1, a2) -- Line: 19; types: a2: number
        while a1(false).status == "pending" do
            if a2 <= os.clock() then
                return a1(false)
            end

            task.wait()
        end

        return a1(false)
    end,
    isConversationGone = function(a1) -- Line: 31; upvalues: CreatorAgentChat (val); types: a1: number?
        local v1 = true

        if a1 ~= CreatorAgentChat.ErrorCodes.NotFound then
            v1 = a1 == CreatorAgentChat.ErrorCodes.Gone
        end

        return v1
    end,
    getToolCallOrder = function(a1, a2) -- Line: 36; types: a2: string
        for i, j in a1.activityItems do
            if j.kind == "tool_call" and j.toolCallId == a2 then
                return i
            end
        end

        local v1 = {}

        for k in a1.toolCalls do
            table.insert(v1, k)
        end

        table.sort(v1)

        for n, m in v1 do
            if m == a2 then
                return n
            end
        end

        return 0
    end,
    withGeneratedImage = function(a1, a2, a3)
        -- Line: 59
        -- upvalues: downloadGeneratedImageAsync (val), chatConstants (val), monetizationFailureCauses (val)
        -- upvalues: Promise (val)
        -- types: a1: number?, a2: string, a3: function
        if a1 == nil then
            return a3(nil)
        end

        return ((downloadGeneratedImageAsync(a1)):timeout(chatConstants.CAS_RPC_TIMEOUT_SECONDS, monetizationFailureCauses.MESSAGES.imagePreparing)):andThen(
            a3,
            function(a1) -- Line: 67; upvalues: monetizationFailureCauses (upval), Promise (upval), a2 (val)
                return Promise.reject({
                    retryable = true,
                    errorMessage = ("%* %*"):format(a2, if typeof(a1) ~= "string" then monetizationFailureCauses.MESSAGES.imageFailed else if monetizationFailureCauses.classify(a1) == nil then monetizationFailureCauses.MESSAGES.imageFailed else a1),
                })
            end
        )
    end,
}