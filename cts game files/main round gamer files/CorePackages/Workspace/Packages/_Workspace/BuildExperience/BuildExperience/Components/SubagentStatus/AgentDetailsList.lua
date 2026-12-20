-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SubagentStatus.AgentDetailsList
-- Decompile time: 13.23 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local TodoList = require(script.Parent.TodoList)
local matchesSearchQuery = require(BuildExperience.utils.matchesSearchQuery)
local Chip = Foundation.Chip
local Menu = Foundation.Menu
local SearchInput = Foundation.SearchInput
local View = Foundation.View
local useScaledValue = Foundation.Hooks.useScaledValue
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local SubagentTaskStatus = CreatorAgentChat.SubagentTaskStatus
local u57 = game:DefineFastInt("BuildAgentDetailsStatusMenuWidth", 172)

local function getStatusFilterText(a1, a2) -- Line: 50; types: a1: table
    for i, j in a1 do
        if j.status == a2 then
            return j.text
        end
    end

    return a2 or "All"
end

local function taskMatchesSearch(a1, a2) -- Line: 59; upvalues: matchesSearchQuery (val); types: a2: string
    return matchesSearchQuery(a1.text, a2) or matchesSearchQuery(a1.description, a2)
end

local function taskMatchesStatus(a1, a2) -- Line: 63
    if a2 == nil then
        return true
    end

    return a1.status == a2
end

local function shouldIncludeTask(a1, a2) -- Line: 70; upvalues: matchesSearchQuery (val); types: a2: table
    local searchQuery = a2.searchQuery
    local v1 = matchesSearchQuery(a1.text, searchQuery)
        or matchesSearchQuery(a1.description, searchQuery)

    if v1 then
        local status = a2.status

        if status == nil then
            return true
        end

        v1 = a1.status == status
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 74
    -- upvalues: React (val), useScaledValue (val), u57 (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: SubagentTaskStatus (val), matchesSearchQuery (val), View (val), SearchInput (val), Menu (val)
    -- upvalues: PopoverAlign (val), PopoverSide (val), InputSize (val), Chip (val), IconName (val), ChipVariant (val)
    -- upvalues: ChipSize (val), TodoList (val)
    -- types: a1: table
    local createElement_6, searchQuery, status, text, v1, v2, v3, v4, v5, v6, v7, v8
    local v9, v10 = React.useState("")
    local u295, u297 = React.useState(nil)
    local v11, u301 = React.useState(false)
    local v12 = useScaledValue(u57)
    local v13 = useLocalization({
        all = LocalizationStrings.SUBAGENT_STATUS_ALL,
        deleted = LocalizationStrings.SUBAGENT_STATUS_DELETED,
        done = LocalizationStrings.SUBAGENT_STATUS_DONE,
        error = LocalizationStrings.SUBAGENT_STATUS_ERROR,
        inProgress = LocalizationStrings.SUBAGENT_STATUS_IN_PROGRESS,
        pending = LocalizationStrings.SUBAGENT_STATUS_PENDING,
        searchTasks = LocalizationStrings.SUBAGENT_STATUS_SEARCH_TASKS,
        version = LocalizationStrings.SUBAGENT_STATUS_VERSION,
    })
    local searchTasks = v13.searchTasks
    local version = v13.version
    local u307 = {}
    local v14 = {id = "All", text = v13.all}
    local v15 = {
        id = SubagentTaskStatus.InProgress,
        status = SubagentTaskStatus.InProgress,
        text = v13.inProgress,
    }
    local v16 = {
        id = SubagentTaskStatus.Done,
        status = SubagentTaskStatus.Done,
        text = v13.done,
    }
    local v17 = {
        id = SubagentTaskStatus.Pending,
        status = SubagentTaskStatus.Pending,
        text = v13.pending,
    }
    local v18 = {
        id = SubagentTaskStatus.Error,
        status = SubagentTaskStatus.Error,
        text = v13.error,
    }
    local v19 = {
        id = SubagentTaskStatus.Deleted,
        status = SubagentTaskStatus.Deleted,
        text = v13.deleted,
    }
    u307[1] = v14
    u307[2] = v15
    u307[3] = v16
    u307[4] = v17
    u307[5] = v18
    u307[6] = v19
    v14 = {searchQuery = v9, status = u295}
    v15 = {}
    v17 = nil
    v18 = nil
    local v20 = a1

    for i, j in a1.group.tasks, v17, v18 do
        searchQuery = v14.searchQuery
        v1 = matchesSearchQuery(j.text, searchQuery)
            or matchesSearchQuery(j.description, searchQuery)

        if v1 then
            status = v14.status
            v1 = if status ~= nil then j.status == status else true
        end

        if v1 then
            table.insert(
                v15,
                {
                    title = j.text,
                    description = j.description,
                    status = j.status,
                    testId = ("%*-item-%*"):format(v20.testId or "build-agent-details-list", i),
                }
            )
        end
    end

    v17 = (function() -- Line: 121; upvalues: u307 (val), u295 (val)
        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in u307, v2, v3 do
            table.insert(
                v1,
                {
                    isDisabled = false,
                    id = j.id,
                    text = j.text,
                    isChecked = u295 == j.status,
                }
            )
        end

        return v1
    end)()
    v18 = React.useCallback(
        function() -- Line: 135; upvalues: u301 (val)
            u301(function(a1) -- Line: 136
                return not a1
            end)
        end,
        {}
    )
    v19 = React.useCallback(
        function() -- Line: 141; upvalues: u301 (val)
            u301(false)
        end,
        {}
    )
    local v21 = React.useCallback(
        function(a1) -- Line: 145; upvalues: u297 (val), u301 (val)
            u297(if a1 ~= "All" then a1 else nil)
            u301(false)
        end,
        {}
    )
    local createElement = React.createElement
    local v22 = {
        tag = "col gap-xxlarge size-full-0 auto-y padding-y-small",
        LayoutOrder = v20.LayoutOrder,
        testId = v20.testId or "build-agent-details-list",
    }
    local v23 = {}
    local createElement_2 = React.createElement
    local v24 = {
        Search = React.createElement(
            SearchInput,
            {
                LayoutOrder = 1,
                text = v9,
                placeholder = searchTasks,
                onChanged = v10,
                width = UDim.new(1, 0),
                testId = ("%*-search-input"):format(v20.testId or "build-agent-details-list"),
            }
        ),
    }
    local createElement_4 = React.createElement
    local v25 = {}
    local createElement_5 = React.createElement
    local v26 = {
        LayoutOrder = 2,
        align = PopoverAlign.Start,
        isOpen = v11,
        items = v17,
        onActivated = v21,
        onPressedOutside = v19,
        side = PopoverSide.Bottom,
        size = InputSize.Medium,
        width = UDim.new(0, v12),
    }
    local v27 = {}
    local v28 = {LayoutOrder = 1}

    for k, n in u307 do
        if n.status == u295 then
            text = n.text
            v28.text = text
            v28.trailing = IconName.ChevronLargeDown
            v28.variant = ChipVariant.Standard
            v28.size = ChipSize.Medium
            v28.onActivated = v18
            v28.testId = ("%*-status-filter-chip"):format(v20.testId or "build-agent-details-list")
            v27.StatusChip = React.createElement(Chip, v28)
            v25.StatusMenu = createElement_5(Menu, v26, v27)
            v24.Chips = createElement_4(
                View,
                {LayoutOrder = 2, tag = "row align-y-center gap-small size-full-0 auto-y"},
                v25
            )
            v23.Filters = createElement_2(
                View,
                {LayoutOrder = 1, tag = "col gap-small size-full-0 auto-y"},
                v24
            )
            v23.List = React.createElement(
                TodoList,
                {layoutOrder = 2, items = v15}
            )

            return createElement(View, v22, v23)
        end
    end

    v28.text = u295 or "All"
    v28.trailing = IconName.ChevronLargeDown
    v28.variant = ChipVariant.Standard
    v28.size = ChipSize.Medium
    v28.onActivated = v18
    v28.testId = ("%*-status-filter-chip"):format(v20.testId or "build-agent-details-list")
    v27.StatusChip = createElement_6(v8, v28)
    v25.StatusMenu = createElement_5(v7, v26, v27)
    v24.Chips = createElement_4(v5, v6, v25)
    v23.Filters = createElement_2(v3, v4, v24)
    v23.List = React.createElement(
        TodoList,
        {layoutOrder = 2, items = v15}
    )

    return createElement(v2, v22, v23)
end)