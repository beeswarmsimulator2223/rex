-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.useCollectionSizeBindings
-- Decompile time: 2.42 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local calculateItemWidth = require(CollectionViews.calculateItemWidth)
local useStore = (require(Parent.RoactUtils)).Hooks.RoactRodux.useStore

local function getItemSize(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 10
    -- upvalues: calculateItemWidth (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: function, a7: number?
    local v1 = calculateItemWidth(a1, a2, a3, a4, a5, a7)
    return Vector2.new(v1, (a6(v1)))
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 29
    -- upvalues: useStore (val), React (val), getItemSize (val), calculateItemWidth (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: function, a6: function?, a7: number?
    local v1 = useStore()
    local v2, u13 = React.useBinding(Vector2.zero)

    if (v2:getValue()) == Vector2.zero then
        u13(v1:getState().ScreenSize)
    end

    local v3, u67 = React.useBinding(getItemSize(a1, a2, a3, v2:getValue() and v2:getValue().X or 0, a4, a5, a7))
    local u71, v4 = React.useState(nil)
    local v5 = {a1, a2, a3, a4, a5, a6, a7}
    local u96 = React.useCallback(
        function(a1_2)
            -- Line: 58
            -- upvalues: a6 (val), u13 (val), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a7 (val)
            -- upvalues: calculateItemWidth (upval), u67 (val)
            local AbsoluteSize = a1_2.AbsoluteSize

            if AbsoluteSize.X == 0 then
                return
            end

            if a6 then
                a6(AbsoluteSize)
            end

            u13(AbsoluteSize)

            local X = AbsoluteSize and AbsoluteSize.X or 0
            local v1 = calculateItemWidth(a1, a2, a3, X, a4, a7)

            u67((Vector2.new(v1, (a5(v1)))))
        end,
        v5
    )
    local v6 = {u96, u71}

    React.useEffect(
        function() -- Line: 91; upvalues: u71 (val), u96 (val)
            if u71 then
                u96(u71)
            end
        end,
        v6
    )

    return v3, v2, u96, v4
end