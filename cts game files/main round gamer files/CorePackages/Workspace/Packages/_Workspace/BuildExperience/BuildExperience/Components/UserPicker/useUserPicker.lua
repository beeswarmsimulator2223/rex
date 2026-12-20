-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UserPicker.useUserPicker
-- Decompile time: 17.03 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

require(script.Parent.UserPickerTypes)

local u19 = game:DefineFastInt("BuildExperienceUserPickerSearchDebounceMs", 250)

local function trim(a1) -- Line: 23; types: a1: string
    return (string.gsub(a1, "^%s*(.-)%s*$", "%1"))
end

local function countKeys(a1) -- Line: 27; types: a1: table
    local v1 = 0

    for i, j in a1 do
        if j then
            v1 = v1 + 1
        end
    end

    return v1
end

local function appendUniqueIds(a1, a2) -- Line: 39; types: a1: table, a2: table
    local v1 = {}

    for i, j in a1 do
        v1[j] = true
    end

    local v2 = table.clone(a1)

    for k, n in a2 do
        if not v1[n] then
            table.insert(v2, n)
        end
    end

    return v2
end

return function(a1) -- Line: 53; upvalues: React (val), u19 (val), appendUniqueIds (val)
    local browseIds = a1.browseIds
    local browseIsLoading = a1.browseIsLoading
    local loadMoreBrowse = a1.loadMoreBrowse
    local onSearch = a1.onSearch
    local onSubmit = a1.onSubmit
    local selectionLimit = a1.selectionLimit
    local onSelectionChanged = a1.onSelectionChanged
    local excludeUserIds = a1.excludeUserIds
    local u12, v1 = React.useState("")
    local u17, u18 = React.useState({})
    local u22, u23 = React.useState(nil)
    local v2, u28 = React.useState(false)
    local u32, u33 = React.useState({})
    local u37, v3 = React.useState("")
    local u42, u43 = React.useState(false)
    local u47 = React.useRef(false)
    local u51 = React.useRef(0)
    local u55 = React.useRef(false)
    local u62 = string.gsub(u12, "^%s*(.-)%s*$", "%1") ~= ""
    local v4 = {u12, onSearch}

    React.useEffect(
        function()
            -- Line: 79
            -- upvalues: u12 (val), u18 (val), u23 (val), u28 (val), u51 (val), u19 (upval), onSearch (val)
            local u6 = string.gsub(u12, "^%s*(.-)%s*$", "%1")

            if u6 == "" then
                u18({})
                u23(nil)
                u28(false)

                return
            end

            local v1 = u51
            v1.current = v1.current + 1
            local current = u51.current

            u18({})
            u23(nil)
            u28(true)

            local u34 = task.delay(
                u19 / 1000,
                function()
                    -- Line: 96
                    -- upvalues: onSearch (upval), u6 (val), u51 (upval), current (val), u18 (upval), u23 (upval)
                    -- upvalues: u28 (upval)
                    ((onSearch(u6)):andThen(function(a1)
                        -- Line: 99
                        -- upvalues: u51 (upval), current (upval), u18 (upval), u23 (upval), u28 (upval)
                        if u51.current == current then
                            u18(a1.ids)
                            u23(a1.nextCursor)
                            u28(false)
                        end
                    end)):catch(function()
                        -- Line: 106
                        -- upvalues: u51 (upval), current (upval), u18 (upval), u23 (upval), u28 (upval)
                        if u51.current == current then
                            u18({})
                            u23(nil)
                            u28(false)
                        end
                    end)
                end
            )

            return function() -- Line: 117; upvalues: u34 (val)
                pcall(task.cancel, u34)
            end
        end,
        v4
    )

    v4 = {u62, u22, u12, onSearch, loadMoreBrowse}
    local v5 = React.useCallback(
        function()
            -- Line: 122
            -- upvalues: u62 (val), u47 (val), u22 (val), u51 (val), onSearch (val), u12 (val), u18 (val)
            -- upvalues: appendUniqueIds (upval), u23 (val), loadMoreBrowse (val)
            if not u62 then
                loadMoreBrowse()
                return
            end

            if not u47.current and u22 ~= nil then
                u47.current = true
                local current = u51.current

                ;((onSearch(string.gsub(u12, "^%s*(.-)%s*$", "%1"), u22)):andThen(function(a1)
                    -- Line: 132
                    -- upvalues: u51 (upval), current (val), u18 (upval), appendUniqueIds (upval), u23 (upval)
                    if u51.current ~= current then
                        return
                    end

                    u18(function(a1_2) -- Line: 137; upvalues: appendUniqueIds (upval), a1 (val)
                        return (appendUniqueIds(a1_2, a1.ids))
                    end)

                    u23(a1.nextCursor)
                end)):finally(function() -- Line: 142; upvalues: u47 (upval)
                    u47.current = false
                end)
            end
        end,
        v4
    )
    local v6 = {u62, u17, browseIds, excludeUserIds}
    local v7 = React.useMemo(
        function() -- Line: 154; upvalues: u62 (val), u17 (val), browseIds (val), excludeUserIds (val)
            local v1 = if not u62 then browseIds else u17

            if excludeUserIds == nil then
                return v1
            end

            local v2 = {}

            for i, j in v1 do
                if not excludeUserIds[j] then
                    table.insert(v2, j)
                end
            end

            return v2
        end,
        v6
    )
    v4 = 0

    for i, j in u32 do
        if j then
            v4 = v4 + 1
        end
    end

    local v8 = {selectionLimit}
    React.useEffect(
        function() -- Line: 173; upvalues: selectionLimit (val), u33 (val)
            if selectionLimit == nil then
                return
            end

            local u1 = selectionLimit
            u33(function(a1) -- Line: 178; upvalues: u1 (val)
                local v1 = 0

                for i, j in a1 do
                    if j then
                        v1 = v1 + 1
                    end
                end

                if v1 <= u1 then
                    return a1
                end

                v1 = {}
                local v2 = 0

                for k, n in a1 do
                    if n and v2 < u1 then
                        v1[k] = true
                        v2 = v2 + 1
                    end
                end

                return v1
            end)
        end,
        v8
    )

    v8 = {u32, onSelectionChanged}
    React.useEffect(
        function() -- Line: 194; upvalues: u55 (val), onSelectionChanged (val), u32 (val)
            if not u55.current then
                u55.current = true
                return
            end

            if onSelectionChanged ~= nil then
                local v1 = {}

                for i, j in u32 do
                    if j then
                        table.insert(v1, i)
                    end
                end

                onSelectionChanged(v1)
            end
        end,
        v8
    )

    v8 = {u32}
    v6 = React.useCallback(
        function(a1) -- Line: 210; upvalues: u32 (val); types: a1: number
            return u32[a1] == true
        end,
        v8
    )
    local v9 = {u32, selectionLimit}
    local v10 = React.useCallback(
        function(a1) -- Line: 214; upvalues: u32 (val), selectionLimit (val); types: a1: number
            if u32[a1] == true then
                return true
            end

            local v1 = true

            if selectionLimit ~= nil then
                local v2 = 0

                for i, j in u32 do
                    if j then
                        v2 = v2 + 1
                    end
                end

                v1 = v2 < selectionLimit
            end

            return v1
        end,
        v9
    )
    local v11 = {selectionLimit}
    v8 = React.useCallback(
        function(a1) -- Line: 221; upvalues: u33 (val), selectionLimit (val); types: a1: number
            u33(function(a1_2) -- Line: 222; upvalues: a1 (val), selectionLimit (upval)
                local v1 = table.clone(a1_2)

                if v1[a1] then
                    v1[a1] = nil
                    return v1
                end

                if selectionLimit ~= nil then
                    local v2 = 0

                    for i, j in v1 do
                        if j then
                            v2 = v2 + 1
                        end
                    end

                    if not (v2 < selectionLimit) then
                        return a1_2
                    end
                end

                v1[a1] = true

                return v1
            end)
        end,
        v11
    )
    local v12 = {u42, u32, u37, onSubmit}
    v9 = React.useCallback(
        function() -- Line: 235; upvalues: u42 (val), u32 (val), u43 (val), onSubmit (val), u37 (val)
            if u42 then
                return
            end

            local v1 = {}

            for i, j in u32 do
                if j then
                    table.insert(v1, i)
                end
            end

            if #v1 == 0 then
                return
            end

            u43(true)

            ;(onSubmit(v1, if string.gsub(u37, "^%s*(.-)%s*$", "%1") == "" then nil else u37)):finally(function()
                -- Line: 249
                -- upvalues: u43 (upval)
                u43(false)
            end)
        end,
        v12
    )

    return {
        searchText = u12,
        setSearchText = v1,
        userIds = v7,
        isLoading = if not u62 then browseIsLoading else v2,
        loadMore = v5,
        selectedCount = v4,
        hasSelection = v4 > 0,
        selectionLimit = selectionLimit,
        isSelected = v6,
        canSelect = v10,
        toggleSelected = v8,
        message = u37,
        setMessage = v3,
        isSubmitting = u42,
        submit = v9,
    }
end