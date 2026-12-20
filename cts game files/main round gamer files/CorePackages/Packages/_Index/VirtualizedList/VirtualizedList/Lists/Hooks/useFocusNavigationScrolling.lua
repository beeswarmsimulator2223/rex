-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.Hooks.useFocusNavigationScrolling
-- Decompile time: 3.40 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)

require(script.Parent.Parent.FlatList)

return function(a1) -- Line: 40; upvalues: React (val); types: a1: table
    local cellRendererKey = if not a1.cellRendererKey then "CellRendererView" else a1.cellRendererKey
    local initialIndex = if not a1.initialIndex then 1 else a1.initialIndex
    local listRef = a1.listRef
    local onSelectedIndexChanged = a1.onSelectedIndexChanged
    local viewOffset = a1.viewOffset
    local animated = if a1.animated == nil then true else a1.animated
    local u20 = React.useRef(initialIndex)
    local data = a1.data
    local v1 = {listRef}
    local v2 = React.useCallback(
        function(a1) -- Line: 50; upvalues: listRef (val); types: a1: table
            local v1 = a1.index * a1.averageItemLength

            if listRef and listRef.current then
                listRef.current:scrollToOffset({offset = v1})
                return
            end

            warn("Animated scrolling failed, the ref to the ScrollView is nil.This could indicate that you are selecting focus before the ScrollView has mounted.")
        end,
        v1
    )
    local v3 = {listRef, u20, cellRendererKey, onSelectedIndexChanged, animated, viewOffset, data}

    return React.useCallback(
        function(a1, a2, a3, a4)
            -- Line: 64
            -- upvalues: cellRendererKey (val), u20 (val), data (val), onSelectedIndexChanged (val), listRef (val)
            -- upvalues: animated (val), viewOffset (val)
            if a4 and a4:IsDescendantOf(a1) then
                local v1 = a4:FindFirstAncestor(cellRendererKey)

                if v1 and v1.LayoutOrder then
                    if v1.LayoutOrder ~= u20.current then
                        local LayoutOrder = v1.LayoutOrder

                        if not (#data < LayoutOrder) and not (v1.LayoutOrder < 1) then
                            u20.current = v1.LayoutOrder

                            if onSelectedIndexChanged then
                                onSelectedIndexChanged(u20.current)
                            end

                            if listRef and listRef.current then
                                listRef.current:scrollToIndex({
                                    index = u20.current,
                                    animated = animated,
                                    viewOffset = viewOffset,
                                })
                                return nil
                            end

                            return nil
                        end
                    end

                    return nil
                end

                return nil
            end

            return nil
        end,
        v3
    ), v2
end