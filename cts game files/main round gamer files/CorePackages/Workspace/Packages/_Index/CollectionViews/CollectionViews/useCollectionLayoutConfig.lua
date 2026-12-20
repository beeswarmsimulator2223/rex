-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.useCollectionLayoutConfig
-- Decompile time: 1.11 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local CollectionItemSize = (require(CollectionViews.CollectionViewTypes)).CollectionItemSize
local useCollectionLayoutParamsComputed = require(CollectionViews.useCollectionLayoutParamsComputed)

return function(a1, a2)
    -- Line: 15
    -- upvalues: useCollectionLayoutParamsComputed (val), React (val), CollectionItemSize (val)
    -- types: a1: userdata?, a2: number?
    local u5 = useCollectionLayoutParamsComputed(a1, a2)
    return (React.useMemo(
        function() -- Line: 21; upvalues: CollectionItemSize (upval), u5 (val)
            local v1 = {}

            for i, j in CollectionItemSize do
                v1[j] = (u5(j))
            end

            return v1
        end,
        {u5}
    ))
end