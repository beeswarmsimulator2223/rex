-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.RecyclingViewport
-- Decompile time: 5.26 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecycler = require(ViewRecyclerReact.Parent.ViewRecycler)
local ViewRecyclerRoblox = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local Axis = ViewRecycler.Axis
local React = require(ViewRecyclerReact.Parent.React)
local RecyclingScope = require(ViewRecyclerReact.ReactAdapter.RecyclingScope)
local RecyclingScopeContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclingScopeContext)
local RecyclingViewportContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclingViewportContext)
local createElement = React.createElement
local ShallowTable = ViewRecycler.Adapter._Private.ShallowTable
local u59 = table.freeze({"axis", "activationMargin", "retentionMargin"})

local function assignRef(a1, a2) -- Line: 29
    if a1 == nil then
        return
    end

    if type(a1) == "function" then
        a1(a2)
        return
    end

    a1.current = a2
end

return {
    create = function(a1)
        -- Line: 40
        -- upvalues: RecyclingScope (val), FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val), React (val)
        -- upvalues: RecyclingScopeContext (val), ShallowTable (val), u59 (val), ViewRecyclerRoblox (val), Axis (val)
        -- upvalues: createElement (val), RecyclingViewportContext (val)
        local u4 = RecyclingScope.create(a1)
        return function(a1)
            -- Line: 43
            -- upvalues: FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), React (upval)
            -- upvalues: RecyclingScopeContext (upval), ShallowTable (upval), u59 (upval), ViewRecyclerRoblox (upval)
            -- upvalues: Axis (upval), createElement (upval), RecyclingViewportContext (upval), u4 (val)
            -- types: a1: table
            local v1
            local v2 = nil

            if not FFlagViewRecyclerReact084 then
                v2 = nil

                if not FFlagViewRecyclerReact08 then
                    v2 = React.useContext(RecyclingScopeContext)
                end
            end

            local u14 = React.useState(function() -- Line: 51; upvalues: a1 (val)
                return {
                    axis = a1.axis,
                    activationMargin = a1.activationMargin,
                    retentionMargin = a1.retentionMargin,
                }
            end)
            assert(ShallowTable.containsEqual(a1, u14, u59), "RecyclingViewport: axis and margins cannot change during its lifetime")

            local u27 = React.useState(function() -- Line: 63; upvalues: ViewRecyclerRoblox (upval), u14 (val)
                return ViewRecyclerRoblox.ViewportCoordinator.new(u14)
            end)
            local v3 = React.useState(function() -- Line: 66; upvalues: u27 (val)
                return {register = u27.register}
            end)
            local scrollingFrameRef = a1.scrollingFrameRef
            local v4 = {u27, scrollingFrameRef}
            local v5 = React.useCallback(
                function(a1) -- Line: 72; upvalues: u27 (val), scrollingFrameRef (val); types: a1: userdata?
                    u27.setViewport(a1)

                    if scrollingFrameRef == nil then
                        return
                    end

                    if type(scrollingFrameRef) == "function" then
                        scrollingFrameRef(a1)
                        return
                    end

                    scrollingFrameRef.current = a1
                end,
                v4
            )
            local v6 = {u27}

            React.useEffect(
                function() -- Line: 77; upvalues: u27 (val)
                    return function() -- Line: 78; upvalues: u27 (upval)
                        u27.destroy()
                    end
                end,
                v6
            )

            local v7 = {Size = UDim2.fromScale(1, 1)}
            v7.ScrollingDirection = if a1.axis ~= Axis.X then
                Enum.ScrollingDirection.Y
            else
                Enum.ScrollingDirection.X
            v7.ref = v5

            if a1.scrollingFrameProps ~= nil then
                v6 = nil
                v1 = nil

                for i, j in a1.scrollingFrameProps, v6, v1 do
                    if v7[i] ~= nil then
                        error((("RecyclingViewport: %* is already used by ViewRecycler"):format((tostring(i)))))
                    end

                    v7[i] = j
                end
            end

            v1 = {value = v3}
            v4 = createElement(
                RecyclingViewportContext.Provider,
                v1,
                {Viewport = createElement("ScrollingFrame", v7, a1.children)}
            )

            if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 and v2 ~= nil then
                v1 = false

                if a1.maxPoolSize == nil then
                    v1 = a1.diagnostics == nil
                end

                assert(v1, "RecyclingViewport: configure recycling options on the ancestor RecyclingScope")

                return v4
            end

            return createElement(
                u4,
                {maxPoolSize = a1.maxPoolSize, diagnostics = a1.diagnostics},
                {Viewport = v4}
            )
        end
    end,
}