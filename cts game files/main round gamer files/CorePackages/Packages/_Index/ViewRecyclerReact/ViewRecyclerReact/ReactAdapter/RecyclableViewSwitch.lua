-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.RecyclableViewSwitch
-- Decompile time: 4.44 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ComposedRecyclableView = require(ViewRecyclerReact.ReactAdapter.Private.ComposedRecyclableView)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewRegistry = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)
local Signals = require(ViewRecyclerReact.Parent.Signals)
local selectViewType = require(ViewRecyclerReact.ReactAdapter.Private.selectViewType)

return function(a1)
    -- Line: 19
    -- upvalues: FFlagViewRecyclerReact084 (val), React (val), RecyclableViewRegistry (val), selectViewType (val)
    -- upvalues: ComposedRecyclableView (val), FFlagViewRecyclerReact08 (val), Signals (val)
    -- types: a1: table
    local createElement_3, v1
    local selected = a1.selected
    local views = a1.views

    if FFlagViewRecyclerReact084 then
        return React.createElement(
            ComposedRecyclableView,
            {
                viewType = React.useMemo(
                    function()
                        -- Line: 25
                        -- upvalues: views (val), RecyclableViewRegistry (upval), selectViewType (upval), selected (val)
                        for i, j in views do
                            assert(RecyclableViewRegistry.isRegistered(j), (("RecyclableViewSwitch: views.%* is not a Recyclable view type"):format(i)))
                        end

                        return selectViewType(
                            selected,
                            function(a1) -- Line: 32; upvalues: views (upval); types: a1: string?
                                if a1 == nil then
                                    return nil
                                end

                                return views[a1]
                            end
                        )
                    end,
                    {selected, views}
                ),
                itemSignal = a1.itemSignal,
            }
        )
    end

    if FFlagViewRecyclerReact08 then
        return React.createElement(
            ComposedRecyclableView,
            {
                viewType = React.useMemo(
                    function()
                        -- Line: 44
                        -- upvalues: views (val), RecyclableViewRegistry (upval), selectViewType (upval), selected (val)
                        for i, j in views do
                            assert(RecyclableViewRegistry.isRegistered(j), (("RecyclableViewSwitch: views.%* is not a Recyclable view type"):format(i)))
                        end

                        return selectViewType(
                            selected,
                            function(a1) -- Line: 51; upvalues: views (upval); types: a1: string?
                                if a1 == nil then
                                    return nil
                                end

                                return views[a1]
                            end
                        )
                    end,
                    {selected, views}
                ),
                itemSignal = a1.itemSignal,
            }
        )
    end

    local v2 = {selected, views}
    local v3 = React.useMemo(
        function() -- Line: 61; upvalues: views (val), RecyclableViewRegistry (upval), selected (val), Signals (upval)
            local v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in views, v3, v4 do
                assert(RecyclableViewRegistry.isRegistered(j), (("RecyclableViewSwitch: views.%* is not a Recyclable view type"):format(i)))

                if type(selected) ~= "function" then
                    v1 = selected == i
                    v2[i] = v1
                else
                    v2[i] = (Signals.createComputed(function(a1) -- Line: 69; upvalues: selected (upval), i (val)
                        return (selected(a1)) == i
                    end))
                end
            end

            return v2
        end,
        v2
    )
    local v4 = {}

    for i, j in views do
        createElement_3 = React.createElement
        v1 = {active = v3[i], itemSignal = a1.itemSignal}
        v4[i] = (createElement_3(j, v1))
    end

    return React.createElement(React.Fragment, nil, v4)
end