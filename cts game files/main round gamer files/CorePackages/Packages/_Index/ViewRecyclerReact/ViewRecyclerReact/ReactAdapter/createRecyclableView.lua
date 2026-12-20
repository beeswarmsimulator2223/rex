-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.createRecyclableView
-- Decompile time: 10.57 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ComposedRecyclableView = require(ViewRecyclerReact.ReactAdapter.Private.ComposedRecyclableView)

require(ViewRecyclerReact.ReactAdapter.Private.CompositionPlacement)

local CompositionPlacementSuspended = require(ViewRecyclerReact.ReactAdapter.Private.CompositionPlacementSuspended)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewContext)
local RecyclableViewReadiness = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local RecyclableViewRegistry = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)
local Signals = require(ViewRecyclerReact.Parent.Signals)
local SignalsReact = require(ViewRecyclerReact.Parent.SignalsReact)
local selectViewType = require(ViewRecyclerReact.ReactAdapter.Private.selectViewType)
local u90 = nil
local u94 = nil
local RecyclableViewComponent = nil

if not FFlagViewRecyclerReact084 then
    u90 = nil
    u94 = nil
    RecyclableViewComponent = nil

    if not FFlagViewRecyclerReact08 then
        u90 = Signals.createSignal(true)
        u94 = Signals.createSignal(false)
        local u98 = Signals.createSignal(nil)
        local u102 = Signals.createSignal(nil)
        local u106 = Signals.createSignal(nil)

        local function InlineRecyclableView(a1)
            -- Line: 50
            -- upvalues: React (val), Signals (val), u106 (ref), u98 (ref), u102 (ref), RecyclableViewRegistry (val)
            -- upvalues: RecyclableViewContext (val)
            -- types: a1: table
            local v1 = React.useState(function()
                -- Line: 51
                -- upvalues: Signals (upval), a1 (val), u106 (upval), u98 (upval), u102 (upval)
                local u5, v1 = Signals.createSignal({get = a1.itemSignal})
                local v2 = Signals.createSignal({})

                return {
                    context = {
                        placement = u106,
                        assignmentSignal = u98,
                        indexSignal = u102,
                        itemSignal = function(a1) -- Line: 53; upvalues: u5 (val)
                            return u5(a1).get(a1)
                        end,
                        itemKeySignal = v2,
                    },
                    set = v1,
                    source = a1.itemSignal,
                }
            end)

            if v1.source ~= a1.itemSignal then
                v1.source = a1.itemSignal
                v1.set({get = a1.itemSignal})
            end

            local v2 = React.useState(function() -- Line: 73; upvalues: React (upval)
                return {binding = React.createBinding(false)}
            end)
            local v3 = RecyclableViewRegistry.getMetadata(a1.viewType)

            assert(v3 ~= nil, "createRecyclableView: unknown Recyclable view type")

            return React.createElement(
                RecyclableViewContext.Provider,
                {value = v1.context},
                {
                    Content = React.createElement(
                        v3.signalComponent,
                        {itemSignal = v1.context.itemSignal, pending = v2.binding}
                    ),
                }
            )
        end

        local u112 = (React.memo(function(a1)
            -- Line: 89
            -- upvalues: SignalsReact (val), React (val), InlineRecyclableView (ref)
            -- types: a1: table
            if not SignalsReact.useSignalState(a1.active) then
                return nil
            end

            return React.createElement(InlineRecyclableView, a1)
        end))

        function RecyclableViewComponent(a1)
            -- Line: 99
            -- upvalues: React (val), RecyclableViewContext (val), CompositionPlacementSuspended (val), u106 (ref)
            -- upvalues: Signals (val), u112 (ref)
            -- types: a1: table
            local v1
            local v2 = React.useContext(RecyclableViewContext)
            local u10 = if v2 == false then
                nil
            else
                if v2 ~= CompositionPlacementSuspended then v2 else nil
            local placement = if u10 ~= nil then u10.placement else u106
            local u18 = React.useState(function() -- Line: 104
                return {}
            end)
            local u22 = React.useRef(nil)
            local u26 = React.useRef(nil)
            local u34 = React.useRef(a1.itemSignal)
            u34.current = a1.itemSignal
            local u39 = React.useRef(a1.active)
            u39.current = a1.active
            local viewType = a1.viewType
            local v3 = {u10, placement, u18, viewType}

            React.useLayoutEffect(
                function()
                    -- Line: 115
                    -- upvalues: Signals (upval), placement (val), u26 (val), u10 (val), viewType (val), u18 (val)
                    -- upvalues: u34 (val), u22 (val), u39 (val)
                    local u0 = nil
                    local u4 = Signals.createEffect(function(a1)
                        -- Line: 117
                        -- upvalues: placement (upval), u0 (ref), u26 (upval), u10 (upval), viewType (upval)
                        -- upvalues: u18 (upval), u34 (upval), u22 (upval), u39 (upval)
                        local v1 = placement(a1)

                        if v1 == u0 then
                            return
                        end

                        u0 = v1
                        local current = u26.current

                        if current ~= nil then
                            u26.current = nil
                            current.unregister()
                        end

                        if u10 ~= nil and v1 ~= nil then
                            u26.current = v1.register(viewType, u18, u10.assignmentSignal, u34.current, u22.current, u39.current)
                        end
                    end)

                    return function() -- Line: 139; upvalues: u4 (val), u26 (upval)
                        u4()

                        local current = u26.current

                        if current ~= nil then
                            u26.current = nil
                            current.unregister()
                        end
                    end
                end,
                v3
            )

            local itemSignal = a1.itemSignal
            local v4 = {itemSignal}

            React.useLayoutEffect(
                function() -- Line: 150; upvalues: u26 (val), itemSignal (val)
                    local current = u26.current

                    if current ~= nil then
                        current.setItemSignal(itemSignal)
                    end
                end,
                v4
            )

            local active = a1.active
            local v5 = {active}

            React.useLayoutEffect(
                function() -- Line: 158; upvalues: u26 (val), active (val)
                    local current = u26.current

                    if current ~= nil then
                        current.setActive(active)
                    end
                end,
                v5
            )

            v3 = React.useCallback(
                function(a1) -- Line: 165; upvalues: u22 (val), u26 (val); types: a1: userdata?
                    u22.current = a1
                    local current = u26.current

                    if current ~= nil then
                        current.setPlaceholder(a1)
                    end
                end,
                {}
            )

            if v1 then
                return React.createElement(
                    u112,
                    {active = active, itemSignal = itemSignal, viewType = viewType}
                )
            end

            return React.createElement(
                "Frame",
                {
                    Name = "RecyclableView",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.new(),
                    ref = v3,
                }
            )
        end
    end
end

return function(a1, a2)
    -- Line: 193
    -- upvalues: RecyclableViewReadiness (val), FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val)
    -- upvalues: React (val), selectViewType (val), u94 (ref), u90 (ref), ComposedRecyclableView (val)
    -- upvalues: RecyclableViewComponent (ref), RecyclableViewRegistry (val)
    -- types: a1: function, a2: table?
    local RecyclableViewFacade, u24
    local v1 = a2 or {}
    local readiness = v1.readiness or RecyclableViewReadiness.ReadyOnAssignment
    local v2 = true

    if readiness ~= RecyclableViewReadiness.ReadyOnAssignment then
        v2 = readiness == RecyclableViewReadiness.ReadyOnCommit
    end

    assert(v2, "createRecyclableView: readiness must be ReadyOnAssignment or ReadyOnCommit")

    local u27 = nil

    if not FFlagViewRecyclerReact084 then
        u24 = nil
        u27 = nil

        if not FFlagViewRecyclerReact08 then
            u27 = {}
        end
    else
        u24 = nil
    end

    function RecyclableViewFacade(a1)
        -- Line: 222
        -- upvalues: FFlagViewRecyclerReact084 (upval), React (upval), selectViewType (upval), u24 (ref)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u94 (upval), u90 (upval), ComposedRecyclableView (upval)
        -- upvalues: RecyclableViewComponent (upval), RecyclableViewFacade (val), u27 (ref)
        local v1, v2
        local active = a1.active
        local v3 = nil

        if not FFlagViewRecyclerReact084 then
            v1 = nil
            v3 = nil

            if not FFlagViewRecyclerReact08 then
                v3 = if type(active) ~= "function" then
                    if active ~= false then u90 else u94
                else
                    active
            else
                v2 = {active}
                v1 = React.useMemo(
                    function() -- Line: 233; upvalues: selectViewType (upval), active (val), u24 (upval)
                        return selectViewType(if active ~= nil then active else true, u24)
                    end,
                    v2
                )
            end
        else
            v2 = {active}
            v1 = React.useMemo(
                function() -- Line: 227; upvalues: selectViewType (upval), active (val), u24 (upval)
                    return selectViewType(if active ~= nil then active else true, u24)
                end,
                v2
            )
        end

        return React.createElement(
            if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then RecyclableViewComponent else ComposedRecyclableView else ComposedRecyclableView,
            {
                viewType = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then RecyclableViewFacade else v1
                else
                    v1,
                itemSignal = a1.itemSignal,
                _definitionIdentity = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then u27 else nil
                else
                    nil,
                active = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then v3 else nil
                else
                    nil,
            }
        )
    end

    if FFlagViewRecyclerReact084 then
        function u24(a1) -- Line: 266; upvalues: RecyclableViewFacade (val)
            if a1 then
                return RecyclableViewFacade
            end

            return nil
        end
    elseif FFlagViewRecyclerReact08 then
        function u24(a1) -- Line: 271; upvalues: RecyclableViewFacade (val)
            if a1 then
                return RecyclableViewFacade
            end

            return nil
        end
    end

    RecyclableViewRegistry.register(
        RecyclableViewFacade,
        {
            readiness = readiness,
            hideWhilePending = v1.hideWhilePending ~= false,
            signalComponent = a1,
        }
    )

    return RecyclableViewFacade
end