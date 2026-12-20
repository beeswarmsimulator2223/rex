-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.CollectionLayoutStoreProvider
-- Decompile time: 1.82 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(CollectionViews.CollectionViewTypes)

local CollectionLayoutStoreContext = require(script.Parent.CollectionLayoutStoreContext)
local createCollectionLayoutStore = require(script.Parent.createCollectionLayoutStore)
local getMainCollectionLayoutStore = require(script.Parent.getMainCollectionLayoutStore)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), Signals (val), createCollectionLayoutStore (val), getMainCollectionLayoutStore (val)
    -- upvalues: CollectionLayoutStoreContext (val)
    -- types: a1: table
    local u5, u6 = React.useMemo(
        function() -- Line: 23; upvalues: Signals (upval)
            return Signals.createSignal(0)
        end,
        {}
    )
    local useEffect = React.useEffect
    local v1 = {a1.container}

    useEffect(
        function() -- Line: 27; upvalues: a1 (val), u6 (val)
            local container = a1.container

            if not container then
                return
            end

            u6(container.AbsoluteSize.X)

            local u13 = (container:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 33
                -- upvalues: u6 (upval), container (val)
                u6(container.AbsoluteSize.X)
            end)

            return function() -- Line: 36; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        v1
    )

    return React.createElement(
        CollectionLayoutStoreContext.Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 41
                    -- upvalues: createCollectionLayoutStore (upval), u5 (val), getMainCollectionLayoutStore (upval)
                    return createCollectionLayoutStore(u5, getMainCollectionLayoutStore(false))
                end,
                {u5}
            ),
        },
        a1.children
    )
end