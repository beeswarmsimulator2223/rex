-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Utils.inlineSurveyHelpers
-- Decompile time: 21.45 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagInlineSurveyBranching = SharedFlags.FFlagInlineSurveyBranching
local FFlagInlineSurveyChoiceTextEntry = SharedFlags.FFlagInlineSurveyChoiceTextEntry
local InlineQuestionType = require(OnPlatformSurveys.Enums.InlineQuestionType)
local InlineSurveyTypes = require(OnPlatformSurveys.Types.InlineSurveyTypes)
local u19 = {}
local u20 = {}

local function trim(a1) -- Line: 25; types: a1: string
    return (a1:gsub("^%s*(.-)%s*$", "%1"))
end

local function buildChoiceTexts(a1) -- Line: 42; upvalues: u20 (val)
    local v1
    local choiceTexts = a1.choiceTexts

    if choiceTexts == nil then
        return nil
    end

    local v2 = {}
    local v3 = false

    for i, j in a1.choiceIds or u20 do
        v1 = (choiceTexts[j] or ""):gsub("^%s*(.-)%s*$", "%1")

        if v1 ~= "" then
            v2[j] = v1
            v3 = true
        end
    end

    if v3 then
        return v2
    end

    return nil
end

local function buildResponse(a1, a2)
    -- Line: 60
    -- upvalues: InlineQuestionType (val), FFlagInlineSurveyChoiceTextEntry (val), buildChoiceTexts (val)
    if a1.type == InlineQuestionType.Text then
        local v1 = (a2.text or ""):gsub("^%s*(.-)%s*$", "%1")

        if v1 == "" then
            return nil
        end

        return {text = v1}
    end

    local choiceIds = a2.choiceIds or {}

    if #choiceIds == 0 then
        return nil
    end

    return {
        choiceIds = choiceIds,
        choiceTexts = if not FFlagInlineSurveyChoiceTextEntry then nil else buildChoiceTexts(a2),
    }
end

local function canSubmitAll(a1, a2)
    -- Line: 108
    -- upvalues: u19 (val), InlineQuestionType (val)
    -- types: a1: table, a2: table
    local v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if j.required == true then
            v1 = a2[j.questionId] or u19

            if j.type == InlineQuestionType.Text then
                v2 = true
            elseif j.type == InlineQuestionType.MultipleChoiceSingle then
                v2 = false

                if v1.choiceIds ~= nil then
                    v2 = #v1.choiceIds == 1
                end
            elseif j.type ~= InlineQuestionType.MultipleChoiceMulti then
                v2 = false
            else
                v2 = false

                if v1.choiceIds ~= nil then
                    v2 = #v1.choiceIds >= 1
                end
            end

            if not v2 then
                return false
            end
        end
    end

    return true
end

local function indexOfQuestion(a1, a2) -- Line: 133; types: a1: table, a2: string
    for i, j in a1 do
        if j.questionId == a2 then
            return i
        end
    end

    return nil
end

local function resolveNextQuestionId(a1, a2) -- Line: 144
    local choiceIds = a2.choiceIds

    if a1.choices ~= nil and choiceIds ~= nil and #choiceIds > 0 then
        for i, j in a1.choices do
            if j.id == choiceIds[1] then
                return j.next or a1.next
            end
        end
    end

    return a1.next
end

local function getVisitedQuestions(a1, a2)
    -- Line: 184
    -- upvalues: u19 (val), resolveNextQuestionId (val), InlineSurveyTypes (val)
    -- types: a1: table, a2: table
    local v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = {}
    local v9 = if not (#a1 > 0) then nil else 1
    local v10, v11 = a1, a2

    while v9 ~= nil do
        if v8[v9] then
            break
        end

        v8[v9] = true
        v2 = v10[v9]

        table.insert(v7, v2)

        v3 = v9
        v4 = v11[v2.questionId] or u19
        v5 = v10[v3]

        if v5 ~= nil then
            v6 = resolveNextQuestionId(v5, v4)

            if v6 == nil then
                v1 = v3 + 1
                v9 = if not (v1 <= #v10) then nil else v1
            elseif v6 ~= InlineSurveyTypes.NEXT_END then
                for i, j in v10 do
                    if j.questionId == v6 then
                        v1 = i

                        if v1 == nil then
                            v1 = v3 + 1
                            v9 = if not (v1 <= #v10) then nil else v1
                        else
                            v9 = v1
                        end

                        break
                    end
                end

                v1 = nil

                if v1 == nil then
                    v1 = v3 + 1
                    v9 = if not (v1 <= #v10) then nil else v1
                else
                    v9 = v1
                end
            else
                v9 = nil
            end
        else
            v9 = nil
        end
    end

    return v7
end

return {
    isAnswerComplete = function(a1, a2) -- Line: 30; upvalues: InlineQuestionType (val)
        local v1

        if a1.type == InlineQuestionType.Text then
            return true
        end

        if a1.type == InlineQuestionType.MultipleChoiceSingle then
            v1 = false

            if a2.choiceIds ~= nil then
                v1 = #a2.choiceIds == 1
            end

            return v1
        end

        if a1.type ~= InlineQuestionType.MultipleChoiceMulti then
            return false
        end

        v1 = false

        if a2.choiceIds ~= nil then
            v1 = #a2.choiceIds >= 1
        end

        return v1
    end,
    buildSubmitPayload = function(a1, a2, a3, a4, a5)
        -- Line: 80
        -- upvalues: u19 (val), buildResponse (val)
        -- types: a1: string, a2: table, a3: table, a4: string, a5: table?
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil
        local v6, v7, v8, v9 = a1, a4, a5, a3

        for i, j in a2, v4, v5 do
            v1 = v9[j.questionId] or u19
            v2 = buildResponse(j, v1)

            if v2 ~= nil then
                table.insert(
                    v3,
                    {questionId = j.questionId, type = j.type, response = v2}
                )
            end
        end

        return {
            surveyId = v6,
            idempotencyKey = v7,
            answers = v3,
            finished = if v8 == nil then nil else v8.finished,
        }
    end,
    canSubmitAll = canSubmitAll,
    canAdvance = function(a1, a2, a3, a4)
        -- Line: 210
        -- upvalues: FFlagInlineSurveyBranching (val), resolveNextQuestionId (val), InlineSurveyTypes (val)
        -- upvalues: getVisitedQuestions (val), canSubmitAll (val), InlineQuestionType (val)
        -- types: a1: table, a2: number, a3: table
        local v1
        local v2 = a1[a2]

        if v2 == nil then
            return false
        end

        if FFlagInlineSurveyBranching then
            local v3
            local v4 = a1[a2]

            if v4 ~= nil then
                local v5
                local v6 = resolveNextQuestionId(v4, a4)

                if v6 == nil then
                    v5 = a2 + 1
                    v3 = if not (v5 <= #a1) then nil else v5
                elseif v6 ~= InlineSurveyTypes.NEXT_END then
                    for i, j in a1 do
                        if j.questionId == v6 then
                            v5 = i

                            if v5 == nil then
                                v5 = a2 + 1
                                v3 = if not (v5 <= #a1) then nil else v5
                            else
                                v3 = v5
                            end

                            v1 = v3 == nil

                            if v1 then
                                v1 = table.clone(a3)

                                if v2 ~= nil then
                                    v1[v2.questionId] = a4
                                end

                                return (canSubmitAll(if not FFlagInlineSurveyBranching then a1 else getVisitedQuestions(a1, v1), v1))
                            end

                            v1 = true

                            if v2.required == true then
                                if v2.type == InlineQuestionType.Text then
                                    return true
                                end

                                if v2.type == InlineQuestionType.MultipleChoiceSingle then
                                    v1 = false

                                    if a4.choiceIds ~= nil then
                                        return #a4.choiceIds == 1
                                    end
                                elseif v2.type ~= InlineQuestionType.MultipleChoiceMulti then
                                    v1 = false
                                else
                                    v1 = false

                                    if a4.choiceIds ~= nil then
                                        return #a4.choiceIds >= 1
                                    end
                                end
                            end

                            return v1
                        end
                    end

                    v5 = nil

                    if v5 == nil then
                        v5 = a2 + 1
                        v3 = if not (v5 <= #a1) then nil else v5
                    else
                        v3 = v5
                    end
                else
                    v3 = nil
                end
            else
                v3 = nil
            end

            v1 = v3 == nil
        else
            v1 = #a1 <= a2
        end

        if v1 then
            v1 = table.clone(a3)

            if v2 ~= nil then
                v1[v2.questionId] = a4
            end

            return (canSubmitAll(if not FFlagInlineSurveyBranching then a1 else getVisitedQuestions(a1, v1), v1))
        end

        v1 = true

        if v2.required == true then
            if v2.type == InlineQuestionType.Text then
                return true
            end

            if v2.type == InlineQuestionType.MultipleChoiceSingle then
                v1 = false

                if a4.choiceIds ~= nil then
                    return #a4.choiceIds == 1
                end
            elseif v2.type ~= InlineQuestionType.MultipleChoiceMulti then
                v1 = false
            else
                v1 = false

                if a4.choiceIds ~= nil then
                    return #a4.choiceIds >= 1
                end
            end
        end

        return v1
    end,
    resolveNextIndex = function(a1, a2, a3)
        -- Line: 162
        -- upvalues: resolveNextQuestionId (val), InlineSurveyTypes (val)
        -- types: a1: table, a2: number
        local v1
        local v2 = a1[a2]

        if v2 == nil then
            return nil
        end

        local v3 = resolveNextQuestionId(v2, a3)

        if v3 ~= nil then
            if v3 == InlineSurveyTypes.NEXT_END then
                return nil
            end

            for i, j in a1 do
                if j.questionId == v3 then
                    v1 = i

                    if v1 ~= nil then
                        return v1
                    end

                    v1 = a2 + 1

                    if v1 <= #a1 then
                        return v1
                    end

                    return nil
                end
            end

            v1 = nil

            if v1 ~= nil then
                return v1
            end
        end

        v1 = a2 + 1

        if v1 <= #a1 then
            return v1
        end

        return nil
    end,
    getVisitedQuestions = getVisitedQuestions,
    isLastQuestion = function(a1, a2, a3)
        -- Line: 202
        -- upvalues: FFlagInlineSurveyBranching (val), resolveNextQuestionId (val), InlineSurveyTypes (val)
        -- types: a1: table, a2: number
        local v1

        if not FFlagInlineSurveyBranching then
            return #a1 <= a2
        end

        local v2 = a1[a2]

        if v2 ~= nil then
            local v3
            local v4 = resolveNextQuestionId(v2, a3)

            if v4 == nil then
                v3 = a2 + 1
                v1 = if not (v3 <= #a1) then nil else v3
            elseif v4 ~= InlineSurveyTypes.NEXT_END then
                for i, j in a1 do
                    if j.questionId == v4 then
                        v3 = i

                        if v3 == nil then
                            v3 = a2 + 1
                            v1 = if not (v3 <= #a1) then nil else v3
                        else
                            v1 = v3
                        end

                        return v1 == nil
                    end
                end

                v3 = nil

                if v3 == nil then
                    v3 = a2 + 1
                    v1 = if not (v3 <= #a1) then nil else v3
                else
                    v1 = v3
                end
            else
                v1 = nil
            end
        else
            v1 = nil
        end

        return v1 == nil
    end,
    mergeCurrentAnswerIntoBatch = function(a1, a2, a3) -- Line: 121; types: a1: table
        local v1 = table.clone(a1)

        if a2 ~= nil then
            v1[a2.questionId] = a3
        end

        return v1
    end,
    toggleChoice = function(a1, a2, a3) -- Line: 229; upvalues: u20 (val); types: a2: string, a3: boolean
        if not a3 then
            return {a2}
        end

        local v1 = {}
        local v2 = false

        for i, j in a1.choiceIds or u20 do
            if j ~= a2 then
                table.insert(v1, j)
            else
                v2 = true
            end
        end

        if not v2 then
            table.insert(v1, a2)
        end

        return v1
    end,
}