-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useTurnStepListViewModel
-- Decompile time: 5.07 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local useStepRows = require(script.Parent.useStepRows).useStepRows

return function(a1) -- Line: 48; upvalues: useStepRows (val), React (val); types: a1: table
    local isLastList, v1, v2, v3
    local v4 = useStepRows(a1.segment)
    local u159 = #v4
    local onRowCount = a1.onRowCount
    local key = a1.segment.key
    local openRows = a1.openRows
    local onToggleRow = a1.onToggleRow
    local autoOpenRowId = a1.autoOpenRowId
    local loadingRowId = a1.loadingRowId
    local onNewestSummary = a1.onNewestSummary
    local v5 = {onRowCount, key, u159}

    React.useLayoutEffect(
        function() -- Line: 58; upvalues: onRowCount (val), key (val), u159 (val)
            if onRowCount ~= nil then
                onRowCount(key, u159)
            end

            return nil
        end,
        v5
    )

    local key_2 = nil

    for i = u159, 1, -1 do
        if v4[i].body ~= nil then
            key_2 = v4[i].key
            break
        end
    end

    local v6 = {onNewestSummary, key, key_2}
    React.useLayoutEffect(
        function() -- Line: 72; upvalues: onNewestSummary (val), key (val), key_2 (ref)
            if onNewestSummary ~= nil then
                onNewestSummary(key, key_2)
            end

            return nil
        end,
        v6
    )

    local v7 = a1.startIndex or 0
    v5 = {}
    local v8 = nil
    local v9 = nil

    for j, k in v4, v8, v9 do
        local u75 = ("%*:%*"):format(key, k.key)
        v1 = true

        if k.isRunning ~= true then
            v1 = u75 == loadingRowId
        end

        v2 = if openRows == nil then nil else openRows[u75]

        if v2 == nil then
            u93 = u75 == autoOpenRowId
        else
            local u93 = v2
        end

        v3 = {
            key = k.key,
            index = v7 + j,
            title = k.title,
            body = k.body,
            markdown = k.markdown,
            answers = k.answers,
            isRunning = v1,
            isFailed = k.isFailed == true,
        }
        isLastList = a1.isLastList and j == u159
        v3.isLast = isLastList
        v3.isExpanded = u93

        function v3.onToggle() -- Line: 97; upvalues: onToggleRow (val), u75 (val), u93 (val)
            if onToggleRow ~= nil then
                onToggleRow(u75, not u93)
            end
        end

        table.insert(v5, v3)
    end

    return {rows = v5}
end