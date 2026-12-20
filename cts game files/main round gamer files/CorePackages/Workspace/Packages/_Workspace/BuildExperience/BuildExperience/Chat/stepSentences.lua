-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.stepSentences
-- Decompile time: 16.96 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)

require(script.Parent.chatTypes)

local thoughtHeading = require(script.Parent.thoughtHeading)

local function normalize(a1) -- Line: 43; types: a1: string
    return (string.match(string.gsub(string.gsub(string.lower(a1), "[%p%c]", " "), "%s+", " "), "^%s*(.-)%s*$"))
end

local function readsAsSameStep(a1, a2) -- Line: 55; upvalues: normalize (val); types: a1: table, a2: table
    if a1.localTool == nil and a2.localTool == nil then
        local v1

        if a1.isFailed == true ~= (a2.isFailed == true) then
            return false
        end

        if not a1.isFallback and not a2.isFallback then
            local title = a1.title
            local title_2 = a2.title
            local v2 = normalize(title)
            v1 = false

            if v2 ~= "" then
                v1 = v2 == normalize(title_2)
            end

            return v1
        end

        v1 = false

        if a1.isFallback == a2.isFallback then
            v1 = a1.toolKey == a2.toolKey
        end

        return v1
    end

    return false
end

local function mergeRepeats(a1) -- Line: 72; upvalues: readsAsSameStep (val); types: a1: table
    local body_3, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = v3[#v3]

        if v1 == nil or not readsAsSameStep(v1, j) then
            table.insert(v3, (table.clone(j)))
        else
            if j.isFallback then
                v1.title = j.title
            end

            v2 = true

            if v1.hasActiveCall ~= true then
                v2 = j.hasActiveCall == true
            end

            v1.hasActiveCall = v2

            if j.body ~= nil then
                body_3 = if v1.body == nil then
                    j.body
                else
                    ("%*\n\n%*"):format(v1.body, j.body)
                v1.body = body_3
            end
        end
    end

    return v3
end

local function joinParagraphs(a1, a2) -- Line: 96; types: a1: string?, a2: string?
    if a1 ~= nil and a1 ~= "" then
        if a2 ~= nil and a2 ~= "" then
            return (("%*\n\n%*"):format(a1, a2))
        end

        return a1
    end

    return a2
end

local function groupSteps(a1, a2, a3, a4)
    -- Line: 110
    -- upvalues: thoughtHeading (val), FFlagBuildExperienceTurnWorkTelemetry (val)
    -- types: a1: table, a2: function, a3: boolean, a4: table?
    local body_2, body_3, body_4, displaySummary, title, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = nil
    local v9 = nil
    local v10 = nil
    local v11, v12, v13 = a3, a4, a2

    for i, j in a1, v9, v10 do
        if j.kind == "thought" then
            v1 = thoughtHeading.splitThought(j.text)
            title = v1.title

            if title ~= nil then
                v4 = {key = ("Step%*"):format(i), title = title}
                v4.titleSource = if not FFlagBuildExperienceTurnWorkTelemetry then nil else "heading"
                body_2 = if v1.body == "" then nil else v1.body
                v4.body = if v8 == nil then
                    body_2
                else
                    if v8 ~= "" then
                        if body_2 == nil then
                            v8
                        else
                            if body_2 ~= "" then ("%*\n\n%*"):format(v8, body_2) else v8
                    else
                        body_2

                table.insert(v7, v4)

                v8 = nil
            elseif v1.body ~= "" then
                v2 = v8
                body_3 = v1.body
                v8 = if v2 == nil then
                    body_3
                else
                    if v2 ~= "" then
                        if body_3 == nil then
                            v2
                        else
                            if body_3 ~= "" then ("%*\n\n%*"):format(v2, body_3) else v2
                    else
                        body_3
            end
        elseif j.kind == "tool_call" then
            v1 = if v12 == nil then nil else v12[j.toolCallId]

            if j.status ~= "failed" then
                displaySummary = j.displaySummary
                v2 = v7[#v7]

                if v1 ~= nil then
                    table.insert(
                        v7,
                        {
                            key = ("Step%*"):format(i),
                            title = displaySummary or v13(j),
                            titleSource = if not FFlagBuildExperienceTurnWorkTelemetry then nil else "askedUser",
                            body = v8,
                            hasActiveCall = v1.isWaiting,
                            localTool = v1,
                        }
                    )
                elseif displaySummary ~= nil
                    or v2 == nil
                    or v2.isFailed
                    or v2.isFallback
                    or v2.localTool ~= nil then
                    v5 = {
                        key = ("Step%*"):format(i),
                        title = displaySummary or v13(j),
                        titleSource = if not FFlagBuildExperienceTurnWorkTelemetry then
                            nil
                        else
                            if displaySummary ~= nil then "summary" else "fallback",
                        body = v8,
                        isFallback = displaySummary == nil,
                        toolKey = if displaySummary ~= nil then nil else j.title or "",
                    }
                    v6 = false

                    if j.kind == "tool_call" then
                        v6 = true

                        if j.status ~= "pending" then
                            v6 = true

                            if j.status ~= "in_progress" then
                                v6 = j.status == nil
                            end
                        end
                    end

                    v5.hasActiveCall = v6
                    table.insert(v7, v5)
                else
                    body_4 = v2.body
                    v2.body = if body_4 == nil then
                        v8
                    else
                        if body_4 ~= "" then
                            if v8 == nil then
                                body_4
                            else
                                if v8 ~= "" then ("%*\n\n%*"):format(body_4, v8) else body_4
                        else
                            v8
                    v3 = true

                    if v2.hasActiveCall ~= true then
                        v3 = false

                        if j.kind == "tool_call" then
                            v3 = true

                            if j.status ~= "pending" then
                                v3 = true

                                if j.status ~= "in_progress" then
                                    v3 = j.status == nil
                                end
                            end
                        end
                    end

                    v2.hasActiveCall = v3
                end

                v8 = nil
            else
                table.insert(
                    v7,
                    {
                        isFailed = true,
                        key = ("Step%*"):format(i),
                        title = v13(j),
                        titleSource = if not FFlagBuildExperienceTurnWorkTelemetry then nil else "failed",
                        localTool = v1,
                    }
                )
            end
        end
    end

    local v14 = nil

    for k = #v7, 1, -1 do
        if v7[k].localTool == nil then
            v14 = v7[k]
            break
        end
    end

    if not v11 and v8 ~= nil and v14 ~= nil and not v14.isFailed then
        local body = v14.body
        v14.body = if body == nil then
            v8
        else
            if body ~= "" then
                if v8 == nil then body else if v8 ~= "" then ("%*\n\n%*"):format(body, v8) else body
            else
                v8
    end

    return v7
end

local function buildStepRows(a1, a2, a3, a4, a5, a6)
    -- Line: 209
    -- upvalues: mergeRepeats (val), groupSteps (val), FFlagBuildExperienceTurnWorkTelemetry (val)
    -- types: a1: table, a2: function, a3: boolean, a4: boolean?, a5: table?, a6: function?
    local body, localTool, text, v1, v2, v3
    local v4 = {}
    local v5 = (mergeRepeats((groupSteps(a1, a2, a3 and a4 ~= true, a5))))
    local v6 = nil
    local v7 = nil

    for i, j in v5, v6, v7 do
        v1 = a3 and not j.isFailed and j.hasActiveCall == true
        localTool = j.localTool
        v2 = if localTool == nil then nil else if v8 == nil then nil else v8(localTool)
        v3 = {key = j.key, title = j.title, titleSource = j.titleSource}
        v3.toolKey = if not FFlagBuildExperienceTurnWorkTelemetry then nil else j.toolKey
        body = j.body
        text = if v2 == nil then nil else v2.text
        v3.body = if body == nil then
            text
        else
            if body ~= "" then
                if text == nil then
                    body
                else
                    if text ~= "" then ("%*\n\n%*"):format(body, text) else body
            else
                text
        v3.markdown = if v2 == nil then nil else v2.markdown
        v3.answers = if localTool == nil then nil else localTool.answers
        v3.isFailed = j.isFailed
        v3.isRunning = if not v1 then nil else true

        table.insert(v4, v3)
    end

    return v4
end

return {
    sameTitle = function(a1, a2) -- Line: 50; upvalues: normalize (val); types: a1: string, a2: string
        local v1 = normalize(a1)
        local v2 = false

        if v1 ~= "" then
            v2 = v1 == normalize(a2)
        end

        return v2
    end,
    buildStepRows = buildStepRows,
    hasSteps = function(a1) -- Line: 241; upvalues: buildStepRows (val); types: a1: table
        return #buildStepRows(
            a1,
            function() -- Line: 242
                return ""
            end,
            false
        )
            > 0
    end,
    isActiveCall = function(a1) -- Line: 92
        local v1 = false

        if a1.kind == "tool_call" then
            v1 = true

            if a1.status ~= "pending" then
                v1 = true

                if a1.status ~= "in_progress" then
                    v1 = a1.status == nil
                end
            end
        end

        return v1
    end,
}