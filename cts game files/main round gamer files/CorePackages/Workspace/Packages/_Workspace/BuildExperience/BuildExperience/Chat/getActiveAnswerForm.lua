-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getActiveAnswerForm
-- Decompile time: 1.85 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAgentChat = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)

require(script.Parent.chatTypes)

return function(a1, a2, a3) -- Line: 5; upvalues: CreatorAgentChat (val)
    if a1 ~= nil and not a1.isDone then
        local v1, v2, v3, v4

        for i, j in a2.askUserByToolCallId do
            v3 = a1.toolCalls[i]

            if v3 ~= nil and a3.onAnswerSelectedByToolCallId[i] ~= nil then
                v4 = CreatorAgentChat.StudioAskUserTool.extractQuestionsFromToolCall(v3)

                if v4 ~= nil and v4[j.currentIndex] ~= nil then
                    v1 = j.selections[j.currentIndex]
                    assert((if not j.drafts then nil else j.drafts[v4[j.currentIndex].id]) ~= nil, "Active answer form requires a question draft")

                    return {
                        draft = v2,
                        sessionId = a1.sessionId,
                        question = v4[j.currentIndex],
                        toolCallId = i,
                        questionIndex = j.currentIndex,
                        questionCount = #v4,
                        selectedOptionId = if v1 == nil then nil else v1.selectedOptionId,
                        isSubmitting = j.isSubmitting == true,
                    }
                end
            end
        end

        return nil
    end

    return nil
end