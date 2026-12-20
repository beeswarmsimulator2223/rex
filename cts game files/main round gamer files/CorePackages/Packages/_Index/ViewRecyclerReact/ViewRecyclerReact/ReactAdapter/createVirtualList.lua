-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.createVirtualList
-- Decompile time: 6.53 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local Axis = (require(ViewRecyclerReact.Parent.ViewRecycler)).Axis
local ItemHooks = require(ViewRecyclerReact.ReactAdapter.ItemHooks)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewReadiness = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local SignalsReact = require(ViewRecyclerReact.Parent.SignalsReact)

require(ViewRecyclerReact.ReactAdapter.VirtualList)

local createRecyclableView = require(ViewRecyclerReact.ReactAdapter.createRecyclableView)
local createElement = React.createElement

local function createItemViewType(a1)
    -- Line: 57
    -- upvalues: createRecyclableView (val), ItemHooks (val), SignalsReact (val), React (val), createElement (val)
    -- upvalues: RecyclableViewReadiness (val)
    -- types: a1: table
    local component = a1.component
    local v1 = {}
    local readiness = a1.readiness or RecyclableViewReadiness.ReadyOnCommit
    v1.readiness = readiness
    v1.hideWhilePending = a1.hideWhilePending

    return createRecyclableView(
        function(a1)
            -- Line: 59
            -- upvalues: ItemHooks (upval), SignalsReact (upval), React (upval), createElement (upval), component (val)
            local v1 = ItemHooks.useRecyclingAssignment()
            local v2 = SignalsReact.useSignalState(v1)
            local v3 = SignalsReact.useSignalState(ItemHooks.useRecyclingIndex())
            local v4 = React.useRef(nil)
            local v5 = React.useRef(nil)

            if v2 ~= nil then
                v4.current = v2
            end

            if v3 ~= nil then
                v5.current = v3
            end

            local current_2 = v4.current
            local current = v5.current

            if current_2 ~= nil and current ~= nil then
                return createElement(
                    component,
                    {item = current_2.value, index = current, pending = a1.pending}
                )
            end

            return nil
        end,
        v1
    )
end

return {
    create = function(a1) -- Line: 87; upvalues: createItemViewType (val), Axis (val), createElement (val)
        return function(a1_2)
            -- Line: 88
            -- upvalues: createItemViewType (upval), Axis (upval), createElement (upval), a1 (val)
            -- types: a1_2: table
            local u75
            assert(type(a1_2) == "table", "createVirtualList: definition must be a table")

            if a1_2.itemComponent == nil then
                local component
                local itemComponents = a1_2.itemComponents
                local getItemComponent = a1_2.getItemComponent
                local v1 = false

                if type(itemComponents) == "table" then
                    v1 = #itemComponents > 0
                end

                assert(v1, "createVirtualList: itemComponents must be a non-empty array")
                assert(type(getItemComponent) == "function", "createVirtualList: getItemComponent must be a function")

                local u104 = {}
                local v2 = nil
                local v3 = nil

                for i, j in itemComponents, v2, v3 do
                    component = j.component
                    assert(type(component) == "function", "createVirtualList: component must be a React component")
                    assert(u104[component] == nil, "createVirtualList: each component may be declared only once")

                    u104[component] = (createItemViewType(j))
                end

                function u75(a1, a2) -- Line: 120; upvalues: getItemComponent (val), u104 (val)
                    local v1 = u104[(getItemComponent(a1, a2))]
                    assert(v1 ~= nil, "createVirtualList: getItemComponent returned an undeclared component")

                    return v1
                end
            else
                assert(type(a1_2.itemComponent) == "function", "createVirtualList: itemComponent must be a React component")
                assert(a1_2.itemComponents == nil, "createVirtualList: choose one definition form")

                u75 = createItemViewType({
                    component = a1_2.itemComponent,
                    readiness = a1_2.readiness,
                    hideWhilePending = a1_2.hideWhilePending,
                })
            end

            return function(a1_2) -- Line: 128; upvalues: Axis (upval), u75 (ref), createElement (upval), a1 (upval)
                local v1 = false

                if a1_2.pinnedStartItem == nil then
                    v1 = a1_2.pinnedEndItem == nil
                end

                assert(v1, "createVirtualList: pinned Items require VirtualList")

                local v2 = table.clone(a1_2)
                local axis = a1_2.axis or Axis.Y
                v2.axis = axis
                v2.itemType = u75

                return createElement(a1, v2)
            end
        end
    end,
}