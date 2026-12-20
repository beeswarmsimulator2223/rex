-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.SubagentTasks
-- Decompile time: 22.31 ms

local HttpService = game:GetService("HttpService")
local types = require(script.Parent.types)
local SubagentTaskStatus = types.SubagentTaskStatus
local SubagentTaskCategory = types.SubagentTaskCategory
local u12 = {
    pending = SubagentTaskStatus.Pending,
    in_progress = SubagentTaskStatus.InProgress,
    done = SubagentTaskStatus.Done,
    error = SubagentTaskStatus.Error,
    deleted = SubagentTaskStatus.Deleted,
}
local u18 = {
    gameplay = SubagentTaskCategory.Gameplay,
    art = SubagentTaskCategory.Art,
    audio = SubagentTaskCategory.Audio,
    marketing = SubagentTaskCategory.Marketing,
}
local u23 = {
    [SubagentTaskStatus.InProgress] = 1,
    [SubagentTaskStatus.Done] = 2,
    [SubagentTaskStatus.Pending] = 3,
    [SubagentTaskStatus.Error] = 4,
    [SubagentTaskStatus.Deleted] = 5,
}

local function toTaskStatus(a1) -- Line: 46; upvalues: SubagentTaskStatus (val), u12 (val)
    if typeof(a1) ~= "string" then
        return SubagentTaskStatus.Pending
    end

    return u12[string.lower(a1)] or a1
end

local function toTaskCategory(a1) -- Line: 53; upvalues: u18 (val)
    if typeof(a1) ~= "string" then
        return nil
    end

    return u18[string.lower(a1)] or a1
end

local function valueLooksLikeToolName(a1) -- Line: 60
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.lower(a1) == "manage_tasks"
    end

    return v1
end

local function toolCallLooksLikeManageTasks(a1) -- Line: 64
    local kind = a1.kind
    local v1 = false

    if typeof(kind) == "string" then
        v1 = string.lower(kind) == "manage_tasks"
    end

    if not v1 then
        local title = a1.title
        v1 = false

        if typeof(title) == "string" then
            v1 = string.lower(title) == "manage_tasks"
        end

        if not v1 then
            local rawInput = a1.rawInput

            if typeof(rawInput) ~= "table" then
                return false
            end

            local name = rawInput.name
            local v2 = false

            if typeof(name) == "string" then
                v2 = string.lower(name) == "manage_tasks"
            end

            if not v2 then
                local toolName = rawInput.toolName
                v2 = false

                if typeof(toolName) == "string" then
                    v2 = string.lower(toolName) == "manage_tasks"
                end
            end

            return v2
        end
    end

    return true
end

local function toTaskMetadata(a1) -- Line: 77; upvalues: HttpService (val)
    if a1 == nil then
        return nil
    end

    if typeof(a1) == "table" then
        return a1
    end

    if typeof(a1) == "string" then
        local success, err = pcall(function() -- Line: 84; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if success and typeof(err) == "table" then
            return err
        end
    end

    return nil
end

local function toTaskItem(a1)
    -- Line: 94
    -- upvalues: u18 (val), SubagentTaskStatus (val), u12 (val), toTaskMetadata (val)
    if typeof(a1) == "table" and typeof(a1.text) == "string" and a1.text ~= "" then
        local v1
        local category = a1.category

        if (if typeof(category) == "string" then
            u18[string.lower(category)] or category
        else
            nil)
            == nil then
            return nil
        end

        local v2 = {text = a1.text, description = a1.description}
        local status = a1.status
        v2.status = if typeof(status) == "string" then
            u12[string.lower(status)] or status
        else
            SubagentTaskStatus.Pending
        v2.category = v1
        v2.metadata = toTaskMetadata(a1.metadata)
        v2.created_timestamp = if typeof(a1.created_timestamp) ~= "string" then
            nil
        else
            a1.created_timestamp

        return v2
    end

    return nil
end

local function getTaskStatusPriority(a1) -- Line: 122; upvalues: u23 (val)
    if a1 == nil then
        return 6
    end

    return u23[a1] or 6
end

local function sortTasksByStatus(a1) -- Line: 129; upvalues: u23 (val); types: a1: table
    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 131; upvalues: u23 (upval)
            local status = a1.status
            local v1 = status ~= nil and u23[status] or 6
            local status_2 = a2.status

            return v1 < (status_2 ~= nil and u23[status_2] or 6)
        end
    )

    return v1
end

local function appendTasksFromPayload(a1, a2) -- Line: 137; upvalues: toTaskItem (val); types: a2: table
    local tasks, v1

    if typeof(if typeof(a1) ~= "table" then nil else a1.tasks) ~= "table" then
        return
    end

    for i, j in tasks do
        v1 = toTaskItem(j)

        if v1 ~= nil then
            table.insert(a2, v1)
        end
    end
end

local function appendTasksFromMaybeJson(a1, a2)
    -- Line: 151
    -- upvalues: appendTasksFromPayload (val), HttpService (val)
    -- types: a2: table
    if typeof(a1) == "table" then
        appendTasksFromPayload(a1, a2)
        return
    end

    if typeof(a1) == "string" then
        local success, err = pcall(function() -- Line: 155; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if not success then
            return
        end

        local text = if typeof(err) ~= "table" then nil else err.text

        if typeof(text) == "string" then
            local success_2, err_2 = pcall(function() -- Line: 164; upvalues: HttpService (upval), text (val)
                return HttpService:JSONDecode(text)
            end)

            if success_2 then
                appendTasksFromPayload(err_2, a2)
            end
        end

        appendTasksFromPayload(err, a2)
    end
end

local function orderedManageTasksToolCalls(a1) -- Line: 185
    local kind, kind_2, name, name_2, rawInput, rawInput_2, title, title_2, toolName, toolName_2, v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1.activityItems, v6, v7 do
        if j.kind == "tool_call" then
            v2 = v8.toolCalls[j.toolCallId]

            if v2 ~= nil then
                kind_2 = v2.kind
                v1 = false

                if typeof(kind_2) == "string" then
                    v1 = string.lower(kind_2) == "manage_tasks"
                end

                if v1 then
                    v3 = true
                else
                    title_2 = v2.title
                    v1 = false

                    if typeof(title_2) == "string" then
                        v1 = string.lower(title_2) == "manage_tasks"
                    end

                    if not v1 then
                        rawInput_2 = v2.rawInput

                        if typeof(rawInput_2) ~= "table" then
                            v3 = false
                        else
                            name_2 = rawInput_2.name
                            v3 = false

                            if typeof(name_2) == "string" then
                                v3 = string.lower(name_2) == "manage_tasks"
                            end

                            if not v3 then
                                toolName_2 = rawInput_2.toolName
                                v3 = false

                                if typeof(toolName_2) == "string" then
                                    v3 = string.lower(toolName_2) == "manage_tasks"
                                end
                            end
                        end
                    else
                        v3 = true
                    end
                end

                if v3 then
                    table.insert(v4, v2)

                    v5[v2.toolCallId] = true
                end
            end
        end
    end

    local v9 = {}
    v7 = nil
    local v10 = nil

    for k, n in v8.toolCalls, v7, v10 do
        if not v5[k] then
            kind = n.kind
            v1 = false

            if typeof(kind) == "string" then
                v1 = string.lower(kind) == "manage_tasks"
            end

            if v1 then
                v3 = true
            else
                title = n.title
                v1 = false

                if typeof(title) == "string" then
                    v1 = string.lower(title) == "manage_tasks"
                end

                if not v1 then
                    rawInput = n.rawInput

                    if typeof(rawInput) ~= "table" then
                        v3 = false
                    else
                        name = rawInput.name
                        v3 = false

                        if typeof(name) == "string" then
                            v3 = string.lower(name) == "manage_tasks"
                        end

                        if not v3 then
                            toolName = rawInput.toolName
                            v3 = false

                            if typeof(toolName) == "string" then
                                v3 = string.lower(toolName) == "manage_tasks"
                            end
                        end
                    end
                else
                    v3 = true
                end
            end

            if v3 then
                table.insert(v9, k)
            end
        end
    end

    table.sort(v9)

    for m, i5 in v9 do
        table.insert(v4, v8.toolCalls[i5])
    end

    return v4
end

local function taskKey(a1) -- Line: 213
    return (("%*:%*"):format(a1.category, a1.text))
end

local function applyTasks(a1, a2, a3) -- Line: 217; types: a1: table, a2: table, a3: table
    local v1
    local v2 = nil
    local v3 = nil
    local v4, v5 = a3, a2

    for i, j in a1, v2, v3 do
        v1 = ("%*:%*"):format(j.category, j.text)

        if v4[v1] == nil then
            table.insert(v5, j)
        end

        v4[v1] = j
    end
end

local function groupTasks(a1) -- Line: 227; upvalues: SubagentTaskStatus (val), u23 (val); types: a1: table
    local v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        v2 = v5[j.category]

        if v2 == nil then
            v2 = {isComplete = true, isLoading = false, name = j.category, tasks = {}}
            v5[j.category] = v2

            table.insert(v4, v2)
        end

        table.insert(v2.tasks, j)

        if not (j.status == SubagentTaskStatus.Done) then
            v2.isComplete = false
        end
    end

    v6 = nil
    v7 = nil

    for k, n in v4, v6, v7 do
        v2 = table.clone(n.tasks)
        table.sort(
            v2,
            function(a1, a2) -- Line: 131; upvalues: u23 (upval)
                local status = a1.status
                local v1 = status ~= nil and u23[status] or 6
                local status_2 = a2.status

                return v1 < (status_2 ~= nil and u23[status_2] or 6)
            end
        )

        n.tasks = v2
        n.isLoading = false
        v3 = nil
        v1 = nil

        for m, i5 in n.tasks, v3, v1 do
            if i5.status == SubagentTaskStatus.InProgress then
                n.isLoading = true
                break
            end
        end
    end

    return v4
end

local function toTaskState(a1, a2) -- Line: 264; upvalues: groupTasks (val); types: a1: table, a2: table
    if #a1 == 0 then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        table.insert(v1, a2[(("%*:%*"):format(j.category, j.text))])
    end

    local v2 = groupTasks(v1)
    local v3 = #v2 > 0

    for k, n in v2 do
        if not n.isComplete then
            v3 = false
            break
        end
    end

    return {groups = v2, allComplete = v3}
end

return {
    TOOL_NAME = "manage_tasks",
    extractTasksFromToolCall = function(a1) -- Line: 175; upvalues: appendTasksFromMaybeJson (val)
        local v1
        local kind = a1.kind
        local v2 = false

        if typeof(kind) == "string" then
            v2 = string.lower(kind) == "manage_tasks"
        end

        if v2 then
            v1 = true
        else
            local title = a1.title
            v2 = false

            if typeof(title) == "string" then
                v2 = string.lower(title) == "manage_tasks"
            end

            if not v2 then
                local rawInput = a1.rawInput

                if typeof(rawInput) ~= "table" then
                    v1 = false
                else
                    local name = rawInput.name
                    v1 = false

                    if typeof(name) == "string" then
                        v1 = string.lower(name) == "manage_tasks"
                    end

                    if not v1 then
                        local toolName = rawInput.toolName
                        v1 = false

                        if typeof(toolName) == "string" then
                            v1 = string.lower(toolName) == "manage_tasks"
                        end
                    end
                end
            else
                v1 = true
            end
        end

        if not v1 then
            return nil
        end

        v1 = {}
        appendTasksFromMaybeJson(a1.rawInput, v1)

        if #v1 > 0 then
            return v1
        end

        return nil
    end,
    fromTasks = function(a1) -- Line: 289; upvalues: toTaskItem (val), applyTasks (val), toTaskState (val)
        local v1

        if typeof(a1) ~= "table" then
            return nil
        end

        local v2 = {}
        local v3 = {}
        local v4 = {}

        for i, j in a1 do
            v1 = toTaskItem(j)

            if v1 ~= nil then
                table.insert(v4, v1)
            end
        end

        applyTasks(v4, v2, v3)

        return (toTaskState(v2, v3))
    end,
    fromTurnState = function(a1)
        -- Line: 307
        -- upvalues: orderedManageTasksToolCalls (val), appendTasksFromMaybeJson (val), applyTasks (val)
        -- upvalues: toTaskState (val)
        local kind, name, rawInput, title, toolName, v1, v2, v3
        local v4 = {}
        local v5 = {}

        for i, j in orderedManageTasksToolCalls(a1) do
            kind = j.kind
            v1 = false

            if typeof(kind) == "string" then
                v1 = string.lower(kind) == "manage_tasks"
            end

            if v1 then
                v3 = true
            else
                title = j.title
                v1 = false

                if typeof(title) == "string" then
                    v1 = string.lower(title) == "manage_tasks"
                end

                if not v1 then
                    rawInput = j.rawInput

                    if typeof(rawInput) ~= "table" then
                        v3 = false
                    else
                        name = rawInput.name
                        v3 = false

                        if typeof(name) == "string" then
                            v3 = string.lower(name) == "manage_tasks"
                        end

                        if not v3 then
                            toolName = rawInput.toolName
                            v3 = false

                            if typeof(toolName) == "string" then
                                v3 = string.lower(toolName) == "manage_tasks"
                            end
                        end
                    end
                else
                    v3 = true
                end
            end

            if v3 then
                v3 = {}
                appendTasksFromMaybeJson(j.rawInput, v3)

                v2 = if not (#v3 > 0) then nil else v3
            else
                v2 = nil
            end

            if v2 ~= nil then
                applyTasks(v2, v4, v5)
            end
        end

        return (toTaskState(v4, v5))
    end,
    isTaskComplete = function(a1) -- Line: 114; upvalues: SubagentTaskStatus (val)
        return a1.status == SubagentTaskStatus.Done
    end,
    isTaskLoading = function(a1) -- Line: 118; upvalues: SubagentTaskStatus (val)
        return a1.status == SubagentTaskStatus.InProgress
    end,
}