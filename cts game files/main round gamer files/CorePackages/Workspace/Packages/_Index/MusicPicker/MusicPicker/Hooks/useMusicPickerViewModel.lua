-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Hooks.useMusicPickerViewModel
-- Decompile time: 2.91 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local React = require(Parent.React)

require(MusicPicker.Types.MusicPickerTypes)

return function(a1) -- Line: 47; upvalues: React (val); types: a1: table
    local tabs = a1.tabs
    local onQueryChanged = a1.onQueryChanged
    local onTabChanged = a1.onTabChanged
    local v1 = a1.initialQuery or ""
    local u9, u10 = React.useState(v1)
    local u14, u15 = React.useState(v1)
    local u25, u26 = React.useState(if not (#tabs > 0) then nil else tabs[1].id)
    local v2 = {tabs, u25}

    React.useEffect(
        function() -- Line: 61; upvalues: tabs (val), u25 (val), u26 (val)
            local v1 = false

            for i, j in tabs do
                if j.id == u25 then
                    v1 = true
                    break
                end
            end

            if not v1 then
                u26(if not (#tabs > 0) then nil else tabs[1].id)
            end
        end,
        v2
    )

    v2 = {onQueryChanged}
    local v3 = React.useCallback(
        function(a1) -- Line: 74; upvalues: u10 (val), u15 (val), onQueryChanged (val); types: a1: string
            u10(a1)

            if a1 == "" then
                u15("")

                if onQueryChanged ~= nil then
                    onQueryChanged("")
                end
            end
        end,
        v2
    )
    local v4 = {onQueryChanged, u9, u14}
    local v5 = React.useCallback(
        function() -- Line: 87; upvalues: u9 (val), u14 (val), u15 (val), onQueryChanged (val)
            if u9 == u14 then
                return
            end

            u15(u9)

            if onQueryChanged ~= nil then
                onQueryChanged(u9)
            end
        end,
        v4
    )
    local v6 = {u9, u14, onQueryChanged}

    React.useEffect(
        function() -- Line: 100; upvalues: u9 (val), u14 (val), u15 (val), onQueryChanged (val)
            if u9 ~= "" and u9 ~= u14 then
                local u3 = false
                task.delay(
                    0.3,
                    function() -- Line: 105; upvalues: u3 (ref), u15 (upval), u9 (upval), onQueryChanged (upval)
                        if u3 then
                            return
                        end

                        u15(u9)

                        if onQueryChanged ~= nil then
                            onQueryChanged(u9)
                        end
                    end
                )

                return function() -- Line: 114; upvalues: u3 (ref)
                    u3 = true
                end
            end

            return nil
        end,
        v6
    )

    v6 = {onTabChanged}
    v2 = React.useCallback(
        function(a1) -- Line: 119; upvalues: u26 (val), onTabChanged (val); types: a1: string
            u26(a1)

            if onTabChanged ~= nil then
                onTabChanged(a1)
            end
        end,
        v6
    )

    return {
        searchText = u9,
        submittedQuery = u14,
        mode = if u14 ~= "" then "search" else "tabs",
        activeTabId = u25,
        onSearchChanged = v3,
        onSubmitSearch = v5,
        onTabSelected = v2,
    }
end