-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.VirtualizedListContext
-- Decompile time: 3.52 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local SafeFlags = require(Parent.SafeFlags)
local Object = LuauPolyfill.Object
local u14 = SafeFlags.createGetFFlag("MemoizeVirtualizedListContext")()
local React = require(Parent.React)
local useMemo = React.useMemo
local useContext = React.useContext
local v1 = {}
local u23 = React.createContext(nil)
v1.VirtualizedListContext = u23

if _G.__DEV__ then
    u23.displayName = "VirtualizedListContext"
end

function v1.VirtualizedListContextResetter(a1) -- Line: 96; upvalues: React (val), u23 (val); types: a1: table
    return React.createElement(
        u23.Provider,
        {},
        a1.children
    )
end

function v1.VirtualizedListContextProvider(a1)
    -- Line: 109
    -- upvalues: useMemo (val), React (val), u23 (val)
    -- types: a1: table
    local children = a1.children
    local value = a1.value

    return React.createElement(
        u23.Provider,
        {
            value = useMemo(
                function() -- Line: 116; upvalues: value (val)
                    return {
                        getScrollMetrics = value.getScrollMetrics,
                        horizontal = value.horizontal,
                        getOutermostParentListRef = value.getOutermostParentListRef,
                        getNestedChildState = value.getNestedChildState,
                        registerAsNestedChild = value.registerAsNestedChild,
                        unregisterAsNestedChild = value.unregisterAsNestedChild,
                        debugInfo = {
                            cellKey = value.debugInfo.cellKey,
                            horizontal = value.debugInfo.horizontal,
                            listKey = value.debugInfo.listKey,
                            parent = value.debugInfo.parent,
                        },
                    }
                end,
                {
                    value.getScrollMetrics,
                    value.horizontal,
                    value.getOutermostParentListRef,
                    value.getNestedChildState,
                    value.registerAsNestedChild,
                    value.unregisterAsNestedChild,
                    value.debugInfo.cellKey,
                    value.debugInfo.horizontal,
                    value.debugInfo.listKey,
                    value.debugInfo.parent,
                }
            ),
        },
        children
    )
end

function v1.VirtualizedListCellContextProvider(a1)
    -- Line: 156
    -- upvalues: useContext (val), u23 (val), u14 (val), useMemo (val), Object (val), React (val)
    -- types: a1: table
    local v1
    local cellKey = a1.cellKey
    local children = a1.children
    local u5 = useContext(u23)

    if not u14 then
        v1 = nil
    else
        local v2 = {u5, cellKey}
        v1 = useMemo(
            function() -- Line: 164; upvalues: u5 (val), Object (upval), cellKey (val)
                if u5 == nil then
                    return nil
                end

                return (Object.assign(
                    table.clone(u5),
                    {cellKey = cellKey}
                ))
            end,
            v2
        )
    end

    return React.createElement(
        u23.Provider,
        {
            value = if u14 then
                v1
            else
                if u5 ~= nil then
                    Object.assign(
                        table.clone(u5),
                        {cellKey = cellKey}
                    )
                else
                    nil,
        },
        children
    )
end

return v1