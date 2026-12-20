-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.localToolSteps
-- Decompile time: 12.25 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(script.Parent.chatTypes)

local FFlagBuildExperienceDevProductRecovery = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)

local function getAnswerTexts(a1) -- Line: 19
    local v1 = {}

    if a1.customResponseText ~= nil then
        table.insert(v1, a1.customResponseText)
        return v1
    end

    local selectedOptionId = a1.selectedOptionId
    local v2 = nil
    local v3 = nil

    for i, j in a1.question.options, v2, v3 do
        if if typeof(selectedOptionId) ~= "table" then
            selectedOptionId == j.id
        else
            table.find(selectedOptionId, j.id) ~= nil then
            table.insert(v1, j.title)
        end
    end

    return v1
end

local function getAnswers(a1) -- Line: 39; upvalues: getAnswerTexts (val)
    local v1 = {}

    if a1.isActive then
        return v1
    end

    local answeredPrompts = a1.answeredPrompts or {}

    if a1.answerStackPrompt ~= nil then
        answeredPrompts = {a1.answerStackPrompt}
    end

    for i, j in answeredPrompts do
        table.insert(
            v1,
            {question = j.question.question, answers = getAnswerTexts(j)}
        )
    end

    return v1
end

local function areFieldsEqual(a1, a2) -- Line: 115
    if a1 == a2 then
        return true
    end

    if a1 ~= nil and a2 ~= nil then
        for i, j in a1 do
            if a2[i] ~= j then
                return false
            end
        end

        for k in a2 do
            if a1[k] == nil then
                return false
            end
        end

        return true
    end

    return false
end

local u28 = {
    manage_developer_product = "manage_developer_product",
    manage_game_pass = "manage_game_pass",
    manage_subscription = "manage_subscription",
    manage_monetization = "manage_monetization",
}

local function getProductToolName(a1) -- Line: 237; upvalues: u28 (val)
    local rawInput = a1.rawInput
    local v1 = {a1.title, a1.kind}

    if typeof(rawInput) == "table" then
        table.insert(v1, rawInput.name)
        table.insert(v1, rawInput.toolName)
    end

    for i, j in v1 do
        if typeof(j) == "string" and u28[string.lower(j)] ~= nil then
            return u28[string.lower(j)]
        end
    end

    return nil
end

return {
    areStepsEqual = function(a1, a2) -- Line: 137; upvalues: areFieldsEqual (val); types: a1: table?, a2: table?
        if a1 == a2 then
            return true
        end

        if a1 ~= nil and a2 ~= nil then
            local answers, answers_2, plan, plan_2, v1, v2
            local v3 = nil
            local v4 = nil
            local v5 = a2

            for i, j in a1, v3, v4 do
                v2 = v5[i]

                if v2 ~= nil
                    and j.isWaiting == v2.isWaiting
                    and j.isFailed == v2.isFailed then
                    if not areFieldsEqual(j.devProduct, v2.devProduct) then
                        return false
                    end

                    plan = j.plan
                    plan_2 = v2.plan

                    if plan == plan_2 then
                        answers = j.answers
                        answers_2 = v2.answers

                        if answers == nil == (answers_2 == nil) then
                            if answers ~= nil and answers_2 ~= nil then
                                if #answers ~= #answers_2 then
                                    return false
                                end

                                for m, i5 in answers do
                                    v1 = answers_2[m]

                                    if i5.question == v1.question
                                        and (table.concat(i5.answers, "\n"))
                                            == table.concat(v1.answers, "\n") then
                                        continue
                                    end

                                    return false
                                end
                            end

                            continue
                        end

                        return false
                    end

                    if plan ~= nil
                        and plan_2 ~= nil
                        and plan.title == plan_2.title
                        and plan.summary == plan_2.summary
                        and plan.textContent == plan_2.textContent
                        and plan.isDefaultTitle == plan_2.isDefaultTitle then
                        answers = j.answers
                        answers_2 = v2.answers

                        if answers == nil ~= (answers_2 == nil) then
                            return false
                        end

                        if answers ~= nil and answers_2 ~= nil then
                            if #answers ~= #answers_2 then
                                return false
                            end

                            for k, n in answers do
                                v1 = answers_2[k]

                                if n.question == v1.question
                                    and (table.concat(n.answers, "\n"))
                                        == table.concat(v1.answers, "\n") then
                                    continue
                                end

                                return false
                            end
                        end

                        continue
                    end

                    return false
                end

                return false
            end

            for i6 in v5 do
                if v6[i6] == nil then
                    return false
                end
            end

            return true
        end

        return false
    end,
    getPlanBody = function(a1) -- Line: 194
        local v1 = {}

        if a1.isDefaultTitle ~= true and a1.title ~= "" then
            table.insert(v1, a1.title)
        end

        if a1.summary ~= nil and a1.summary ~= "" then
            table.insert(v1, a1.summary)
        end

        return {
            text = if not (#v1 > 0) then nil else table.concat(v1, "\n\n"),
            markdown = if a1.textContent == "" then nil else a1.textContent,
        }
    end,
    getPromptToolName = function(a1) -- Line: 211; upvalues: CreatorAgentChat (val)
        if a1 == nil then
            return nil
        end

        if CreatorAgentChat.StudioAskUserTool.toolCallLooksLikeAskUser(a1) then
            return CreatorAgentChat.StudioAskUserTool.TOOL_NAME
        end

        if CreatorAgentChat.StudioProposePlanTool.toolCallLooksLikeProposePlan(a1) then
            return CreatorAgentChat.StudioProposePlanTool.TOOL_NAME
        end

        return nil
    end,
    getDevProductToolName = function(a1) -- Line: 253; upvalues: getProductToolName (val)
        local v1 = if a1 == nil then nil else getProductToolName(a1)

        if v1 ~= nil and a1 ~= nil and typeof(a1.rawInput) == "table" then
            local action = a1.rawInput.action

            if typeof(action) == "string" and string.lower(action) ~= "list" then
                return v1
            end

            return nil
        end

        return nil
    end,
    fromSegments = function(a1) -- Line: 66; upvalues: getAnswers (val); types: a1: table
        local planProposal
        local v1 = {isWaiting = false}
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            if j.isActive then
                v1.isWaiting = true
            end

            for k, n in getAnswers(j) do
                table.insert(v2, n)
            end

            planProposal = j.planProposal

            if planProposal ~= nil and not j.isActive then
                v1.plan = planProposal
            end
        end

        if #v2 > 0 then
            v1.answers = v2
        end

        return v1
    end,
    fromDevProduct = function(a1, a2, a3, a4)
        -- Line: 92
        -- upvalues: FFlagBuildExperienceDevProductRecovery (val)
        -- types: a3: boolean, a4: boolean
        local v1
        local devProductProposal = if a2 == nil then nil else a2.devProductProposal

        if a2 ~= nil and devProductProposal ~= nil then
            if a2.isActive then
                return {isWaiting = true}
            end

            v1 = false

            if devProductProposal.isApproved == true then
                v1 = if not FFlagBuildExperienceDevProductRecovery then
                    not a4
                else
                    devProductProposal.isPending == true
            end

            return {
                isWaiting = v1,
                devProduct = a1,
                isFailed = if v1 or not (devProductProposal.hasError == true) then nil else true,
            }
        end

        v1 = a3 and not a4

        return {isWaiting = v1, devProduct = if not v1 then a1 else nil}
    end,
    keepsCard = function(a1) -- Line: 56
        if a1.isActive then
            return true
        end

        if a1.planProposal ~= nil then
            return a1.planProposal.feedbackText ~= nil
        end

        return false
    end,
}