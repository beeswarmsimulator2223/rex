-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Components.MusicPicker
-- Decompile time: 2.39 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local React = require(Parent.React)
local MusicPickerContext = require(MusicPicker.Context.MusicPickerContext)
local MusicPickerView = require(MusicPicker.Components.MusicPickerView)
local useMusicPickerViewModel = require(MusicPicker.Hooks.useMusicPickerViewModel)
local useMusicPickerAnalytics = require(MusicPicker.Hooks.useMusicPickerAnalytics)

require(MusicPicker.Types.MusicPickerTypes)

local function MusicPickerBase(a1)
    -- Line: 54
    -- upvalues: useMusicPickerViewModel (val), React (val), MusicPickerView (val)
    -- types: a1: table
    local v1 = useMusicPickerViewModel({
        tabs = a1.tabs,
        onQueryChanged = a1.onQueryChanged,
        onTabChanged = a1.onTabChanged,
        initialQuery = a1.initialQuery,
    })
    return React.createElement(
        MusicPickerView,
        {
            titleText = a1.titleText,
            searchPlaceholder = a1.searchPlaceholder,
            searchText = v1.searchText,
            mode = v1.mode,
            showTabs = a1.showTabs,
            tabs = a1.tabs,
            activeTabId = v1.activeTabId,
            searchContent = a1.searchContent,
            onSearchChanged = v1.onSearchChanged,
            onSubmitSearch = v1.onSubmitSearch,
            onTabSelected = v1.onTabSelected,
            onClose = a1.onClose,
            onSelect = a1.onSelect,
            safeAreaInsets = a1.safeAreaInsets,
        }
    )
end

return function(a1)
    -- Line: 83
    -- upvalues: React (val), MusicPickerContext (val), useMusicPickerAnalytics (val), MusicPickerBase (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.tabs, a1.searchContent}
    local v2 = useMemo(
        function() -- Line: 86; upvalues: a1 (val)
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in a1.tabs, v2, v3 do
                for k, n in j.content.items do
                    v1[n.id] = n
                end
            end

            for m, i5 in a1.searchContent.items do
                v1[i5.id] = i5
            end

            return v1
        end,
        v1
    )
    local u11 = React.useContext(MusicPickerContext)
    local u17 = useMusicPickerAnalytics({
        source = a1.source,
        previewingId = u11.previewingId,
        savedIds = u11.savedIds,
        itemsById = v2,
    })

    return React.createElement(
        MusicPickerContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 111; upvalues: u11 (val), u17 (val)
                    return {
                        previewingId = u11.previewingId,
                        togglePreview = function(a1) -- Line: 114; upvalues: u11 (upval), u17 (upval); types: a1: number
                            if u11.previewingId == a1 then
                                u17(a1)
                            end

                            u11.togglePreview(a1)
                        end,
                        savedIds = u11.savedIds,
                        toggleSaved = u11.toggleSaved,
                        showSaveButton = u11.showSaveButton,
                    }
                end,
                {u11, u17}
            ),
        },
        {Picker = React.createElement(MusicPickerBase, a1)}
    )
end