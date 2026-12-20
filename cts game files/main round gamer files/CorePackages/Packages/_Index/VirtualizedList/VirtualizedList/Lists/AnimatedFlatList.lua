-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.AnimatedFlatList
-- Decompile time: 1.06 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Object = (require(Parent.LuauPolyfill)).Object
local FlatList = require(script.Parent.FlatList)
local useFocusNavigationScrolling = (require(script.Parent.Hooks)).useFocusNavigationScrolling

return function(a1)
    -- Line: 38
    -- upvalues: React (val), useFocusNavigationScrolling (val), Object (val), FlatList (val)
    local v1 = React.useRef(nil)
    local v2, v3 = useFocusNavigationScrolling({
        listRef = a1.listRef or v1,
        onSelectedIndexChanged = a1.onSelectedIndexChanged,
        initialIndex = a1.initialScrollIndex,
        cellRendererKey = a1.cellRendererKey,
        viewOffset = a1.viewOffset,
        animated = a1.animated,
        data = a1.data,
    })

    return React.createElement(
        FlatList,
        (Object.assign(
            table.clone(a1),
            {
                viewOffset = Object.None,
                animated = Object.None,
                onSelectedIndexChanged = Object.None,
                ref = a1.listRef or v1,
                onScrollToIndexFailed = if not a1.getItemLayout then v3 else nil,
                onSelectionChanged = v2,
            }
        ))
    )
end