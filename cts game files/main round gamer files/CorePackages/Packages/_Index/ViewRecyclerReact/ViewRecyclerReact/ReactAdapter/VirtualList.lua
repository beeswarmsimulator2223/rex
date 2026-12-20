-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.VirtualList
-- Decompile time: 8.24 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")

require(ViewRecyclerReact.Parent.ViewRecycler)
require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)

local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewRegistry = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)
local RecyclingScopeContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclingScopeContext)
local RecyclingScope = require(ViewRecyclerReact.ReactAdapter.RecyclingScope)

require(ViewRecyclerReact.Parent.Signals)

local VirtualListShell = require(ViewRecyclerReact.ReactAdapter.Private.VirtualListShell)
require(ViewRecyclerReact.ReactAdapter.createPinnedItem)

local useReconciledDataSource = require(ViewRecyclerReact.ReactAdapter.Private.useReconciledDataSource)
local useVirtualList = require(ViewRecyclerReact.ReactAdapter.Private.useVirtualList)
local createElement = React.createElement

return {
    create = function(a1)
        -- Line: 139
        -- upvalues: RecyclingScope (val), useVirtualList (val), createElement (val), VirtualListShell (val)
        -- upvalues: FFlagViewRecyclerReact084 (val), React (val), useReconciledDataSource (val)
        -- upvalues: FFlagViewRecyclerReact08 (val), RecyclingScopeContext (val), RecyclableViewRegistry (val)
        -- types: a1: table?
        local u4 = RecyclingScope.create(a1)

        local function VirtualListRenderer(a1)
            -- Line: 142
            -- upvalues: useVirtualList (upval), createElement (upval), VirtualListShell (upval)
            local v1 = useVirtualList(a1)

            if a1.scrollingFrame ~= nil then
                return nil
            end

            return createElement(VirtualListShell, v1)
        end

        local u6 = nil
        local DeclarativeVirtualList = nil
        local DataSourceVirtualList = nil

        if not FFlagViewRecyclerReact084 then
            function DeclarativeVirtualList(a1)
                -- Line: 167
                -- upvalues: useReconciledDataSource (upval), createElement (upval), VirtualListRenderer (val)
                local v1 = useReconciledDataSource(a1.data.items, a1.data.getItemKey)
                local v2 = table.clone(a1)
                v2.data = nil
                v2.dataSource = v1

                return createElement(VirtualListRenderer, v2)
            end

            function DataSourceVirtualList(a1)
                -- Line: 175
                -- upvalues: createElement (upval), VirtualListRenderer (val)
                local v1 = table.clone(a1)
                v1.dataSource = a1.data
                v1.data = nil

                return createElement(VirtualListRenderer, v1)
            end
        else
            u6 = React.memo(function(a1)
                -- Line: 158
                -- upvalues: createElement (upval), u4 (val), VirtualListRenderer (val)
                return createElement(
                    u4,
                    {maxPoolSize = a1.maxPoolSize, diagnostics = a1.diagnostics},
                    {List = createElement(VirtualListRenderer, a1)}
                )
            end)
        end

        return function(a1)
            -- Line: 183
            -- upvalues: FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), React (upval)
            -- upvalues: RecyclingScopeContext (upval), RecyclableViewRegistry (upval), createElement (upval)
            -- upvalues: DataSourceVirtualList (ref), DeclarativeVirtualList (ref), useReconciledDataSource (upval)
            -- upvalues: u6 (ref), u4 (val)
            local v1, v2, v3
            local v4 = nil

            if not FFlagViewRecyclerReact084 then
                v4 = nil

                if not FFlagViewRecyclerReact08 then
                    v4 = React.useContext(RecyclingScopeContext)
                end
            end

            local data = a1.data
            assert(data ~= nil, "VirtualList: `data` is required")
            assert(a1.itemType ~= nil, "VirtualList: `itemType` is required")

            if not RecyclableViewRegistry.isRegistered(a1.itemType) then
                assert(type(a1.itemType) == "function", "VirtualList: `itemType` must be a Recyclable view type or selector")

                v1 = if type(data.getItemCount) ~= "function"
                    or not (0 < data.getItemCount()) then
                    if type(data.items) ~= "table" then nil else data.items[1]
                else
                    data.getItem(1)

                if v1 ~= nil then
                    assert(RecyclableViewRegistry.isRegistered(a1.itemType(v1, 1)), "VirtualList: `itemType` selector must return a Recyclable view type")
                end
            end

            v1 = nil
            local v5 = nil

            if FFlagViewRecyclerReact084 then
                v2 = false

                if type(data) == "table" then
                    v2 = false

                    if type(data.getItemCount) == "function" then
                        v2 = false

                        if type(data.getItem) == "function" then
                            v2 = false

                            if type(data.getItemKey) == "function" then
                                v2 = type(data.subscribe) == "function"
                            end
                        end
                    end
                end

                v1 = v2
            elseif type(data) ~= "table"
                or type(data.getItemCount) ~= "function"
                or type(data.getItem) ~= "function"
                or type(data.getItemKey) ~= "function"
                or type(data.subscribe) ~= "function" then
                v3 = false

                if type(data) == "table" then
                    v3 = false

                    if type(data.items) == "table" then
                        v3 = type(data.getItemKey) == "function"
                    end
                end

                assert(v3, "VirtualList: `data` must be a DataSource or { items, getItemKey }")

                v5 = createElement(DeclarativeVirtualList, a1)
            else
                v5 = createElement(DataSourceVirtualList, a1)
            end

            if not (if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v1) then
                if FFlagViewRecyclerReact084 then
                    v3 = false

                    if type(data) == "table" then
                        v3 = false

                        if type(data.items) == "table" then
                            v3 = type(data.getItemKey) == "function"
                        end
                    end

                    assert(v3, "VirtualList: `data` must be a DataSource or { items, getItemKey }")
                elseif v4 ~= nil then
                    assert(a1.maxPoolSize == nil, "VirtualList: configure maxPoolSize on RecyclingScope")
                    return v5
                end
            end

            if not FFlagViewRecyclerReact084 then
                return createElement(
                    u4,
                    {maxPoolSize = a1.maxPoolSize, diagnostics = a1.diagnostics},
                    {List = v5}
                )
            end

            v2 = useReconciledDataSource(if not v1 then data.items else nil, if not v1 then data.getItemKey else nil)
            v3 = table.clone(a1)
            v3.data = nil
            v3.dataSource = if not v1 then v2 else data

            return createElement(u6, v3)
        end
    end,
}