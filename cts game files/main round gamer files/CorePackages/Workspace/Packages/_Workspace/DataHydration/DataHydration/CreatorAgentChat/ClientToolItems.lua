-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ClientToolItems
-- Decompile time: 5.38 ms

require(script.Parent.types)

local StudioAskUserTool = require(script.Parent.StudioAskUserTool)
local StudioProposePlanTool = require(script.Parent.StudioProposePlanTool)
local SubagentTasks = require(script.Parent.SubagentTasks)

return {
    getAskItemKey = function(a1, a2) -- Line: 12; types: a2: number
        local toolCallId = a1.toolCallId or a1.question.id
        return (("ask-%*-%*-%*"):format(toolCallId, a1.question.id, a2))
    end,
    getPlanItemKey = function(a1) -- Line: 16
        local toolCallId = a1.toolCallId or a1.title
        return (("plan-%*"):format(toolCallId))
    end,
    getSubagentTasksItemKey = function() -- Line: 20
        return "subagent-tasks"
    end,
    getSubagentTasksCallOrder = function(a1) -- Line: 24; upvalues: SubagentTasks (val)
        for i, j in a1.activityItems do
            if j.kind == "tool_call" and j.title == SubagentTasks.TOOL_NAME then
                return i
            end
        end

        return 0
    end,
    sortClientToolItems = function(a1) -- Line: 33; types: a1: table
        table.sort(
            a1,
            function(a1, a2) -- Line: 34
                if a1.callOrder == a2.callOrder then
                    return a1.key < a2.key
                end

                return a1.callOrder < a2.callOrder
            end
        )
        return a1
    end,
    makeAskItem = function(a1, a2, a3, a4) -- Line: 43; types: a2: number, a3: boolean, a4: function?
        return {
            kind = "ask_user",
            key = ("ask-%*-%*-%*"):format(a1.toolCallId or a1.question.id, a1.question.id, a2),
            toolCallId = a1.toolCallId,
            callOrder = (a1.callOrder or a2) * 1000 + a2,
            isActive = a3,
            answerStackPrompt = a1,
            onAnswerSelected = if not a3 then nil else a4,
        }
    end,
    makePlanItem = function(a1, a2, a3) -- Line: 60; types: a2: boolean, a3: function?
        return {
            kind = "plan",
            key = ("plan-%*"):format(a1.toolCallId or a1.title),
            toolCallId = a1.toolCallId,
            callOrder = (a1.callOrder or 0) * 1000,
            isActive = a2,
            planProposal = a1,
            onPlanAccepted = if not a2 then nil else a3,
        }
    end,
    makeSubagentTasksItem = function(a1, a2, a3) -- Line: 72; types: a2: number, a3: boolean
        return {
            kind = "subagent_tasks",
            key = "subagent-tasks",
            callOrder = a2 * 1000,
            isActive = a3,
            subagentTaskState = a1,
        }
    end,
    getCompletedItemsFromTurnState = function(a1) -- Line: 83; upvalues: StudioAskUserTool (val), StudioProposePlanTool (val), SubagentTasks (val)
        local v1 = {}
        local v2 = a1

        for i, j in StudioAskUserTool.getAnsweredPromptsFromTurnState(a1) do
            table.insert(
                v1,
                {
                    kind = "ask_user",
                    isActive = false,
                    key = ("ask-%*-%*-%*"):format(j.toolCallId or j.question.id, j.question.id, i),
                    toolCallId = j.toolCallId,
                    callOrder = (j.callOrder or i) * 1000 + i,
                    answerStackPrompt = j,
                }
            )
        end

        for k, n in StudioProposePlanTool.getCompletedPlansFromTurnState(v2) do
            table.insert(
                v1,
                {
                    kind = "plan",
                    isActive = false,
                    key = ("plan-%*"):format(n.toolCallId or n.title),
                    toolCallId = n.toolCallId,
                    callOrder = (n.callOrder or 0) * 1000,
                    planProposal = n,
                }
            )
        end

        local v3 = SubagentTasks.fromTurnState(v2)

        if v3 ~= nil then
            for m, i5 in v2.activityItems do
                if i5.kind == "tool_call" and i5.title == SubagentTasks.TOOL_NAME then
                    table.insert(
                        v1,
                        {
                            kind = "subagent_tasks",
                            isActive = false,
                            key = "subagent-tasks",
                            callOrder = m * 1000,
                            subagentTaskState = v3,
                        }
                    )

                    table.sort(
                        v1,
                        function(a1, a2) -- Line: 34
                            if a1.callOrder == a2.callOrder then
                                return a1.key < a2.key
                            end

                            return a1.callOrder < a2.callOrder
                        end
                    )

                    return v1
                end
            end

            table.insert(
                v1,
                {
                    kind = "subagent_tasks",
                    isActive = false,
                    key = "subagent-tasks",
                    callOrder = 0,
                    subagentTaskState = v3,
                }
            )
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 34
                if a1.callOrder == a2.callOrder then
                    return a1.key < a2.key
                end

                return a1.callOrder < a2.callOrder
            end
        )

        return v1
    end,
}