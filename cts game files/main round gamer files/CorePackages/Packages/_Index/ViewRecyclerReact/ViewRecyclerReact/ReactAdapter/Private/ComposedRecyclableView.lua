-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.ComposedRecyclableView
-- Decompile time: 7.44 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
require(script.Parent.CompositionPlacement)

local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewContext = require(script.Parent.RecyclableViewContext)
local RecyclableViewRegistry = require(script.Parent.RecyclableViewRegistry)
local Signals = require(ViewRecyclerReact.Parent.Signals)
local SignalsReact = require(ViewRecyclerReact.Parent.SignalsReact)
local u34 = Signals.createSignal(nil)
local u37 = Signals.createSignal(nil)
local u40 = Signals.createSignal(nil)

local function InlineRecyclableView(a1)
    -- Line: 24
    -- upvalues: React (val), Signals (val), u40 (val), u34 (val), u37 (val), RecyclableViewContext (val)
    -- types: a1: table
    local v1 = React.useState(function()
        -- Line: 28
        -- upvalues: Signals (upval), a1 (val), u40 (upval), u34 (upval), u37 (upval)
        local u5, v1 = Signals.createSignal({get = a1.itemSignal})
        local v2 = Signals.createSignal({})

        return {
            context = {
                placement = u40,
                assignmentSignal = u34,
                indexSignal = u37,
                itemSignal = function(a1) -- Line: 30; upvalues: u5 (val)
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

    return React.createElement(
        RecyclableViewContext.Provider,
        {value = v1.context},
        {
            Content = React.createElement(
                a1.metadata.signalComponent,
                {
                    itemSignal = v1.context.itemSignal,
                    pending = (React.useState(function() -- Line: 50; upvalues: React (upval)
                        return {binding = React.createBinding(false)}
                    end)).binding,
                }
            ),
        }
    )
end

local u45 = React.memo(function(a1)
    -- Line: 64
    -- upvalues: React (val), RecyclableViewRegistry (val), SignalsReact (val), InlineRecyclableView (val)
    -- types: a1: table
    local viewType = a1.viewType
    local v1 = {viewType}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 68; upvalues: viewType (val), RecyclableViewRegistry (upval)
                return function(a1) -- Line: 69; upvalues: viewType (upval), RecyclableViewRegistry (upval)
                    local v1 = viewType(a1)

                    if v1 == nil then
                        return nil
                    end

                    local v2 = RecyclableViewRegistry.getMetadata(v1)
                    assert(v2 ~= nil, "createRecyclableView: unknown Recyclable view type")

                    return v2
                end
            end,
            v1
        ))
    )

    if v2 == nil then
        return nil
    end

    return React.createElement(
        InlineRecyclableView,
        {metadata = v2, itemSignal = a1.itemSignal}
    )
end)

return function(a1)
    -- Line: 91
    -- upvalues: React (val), RecyclableViewContext (val), u40 (val), Signals (val), u45 (val)
    -- types: a1: table
    local v1
    local v2 = React.useContext(RecyclableViewContext)
    local u10 = if not (v2 == false) then v2 else nil
    local placement = if u10 ~= nil then u10.placement else u40
    local u17 = React.useState(function() -- Line: 96
        return {}
    end)
    local u21 = React.useRef(nil)
    local u25 = React.useRef(nil)
    local u32 = React.useRef(a1.itemSignal)
    u32.current = a1.itemSignal
    local u37 = React.useRef(a1.viewType)
    u37.current = a1.viewType
    local v3 = {u10, placement, u17}

    React.useLayoutEffect(
        function()
            -- Line: 106
            -- upvalues: Signals (upval), placement (val), u25 (val), u10 (val), u37 (val), u17 (val), u32 (val)
            -- upvalues: u21 (val)
            local u0 = nil
            local u4 = Signals.createEffect(function(a1)
                -- Line: 108
                -- upvalues: placement (upval), u0 (ref), u25 (upval), u10 (upval), u37 (upval), u17 (upval)
                -- upvalues: u32 (upval), u21 (upval)
                local v1 = placement(a1)

                if v1 == u0 then
                    return
                end

                u0 = v1
                local current = u25.current

                if current ~= nil then
                    u25.current = nil
                    current.unregister()
                end

                if u10 ~= nil and v1 ~= nil then
                    u25.current = v1.register(u37.current, u17, u10.assignmentSignal, u32.current, u21.current)
                end
            end)

            return function() -- Line: 129; upvalues: u4 (val), u25 (upval)
                u4()

                local current = u25.current

                if current ~= nil then
                    u25.current = nil
                    current.unregister()
                end
            end
        end,
        v3
    )

    local itemSignal = a1.itemSignal
    local v4 = {itemSignal}

    React.useLayoutEffect(
        function() -- Line: 140; upvalues: u25 (val), itemSignal (val)
            local current = u25.current

            if current ~= nil then
                current.setItemSignal(itemSignal)
            end
        end,
        v4
    )

    local viewType = a1.viewType
    local v5 = {viewType}

    React.useLayoutEffect(
        function() -- Line: 148; upvalues: u25 (val), viewType (val)
            local current = u25.current

            if current ~= nil then
                current.setViewType(viewType)
            end
        end,
        v5
    )

    v3 = React.useCallback(
        function(a1) -- Line: 155; upvalues: u21 (val), u25 (val); types: a1: userdata?
            u21.current = a1
            local current = u25.current

            if current ~= nil then
                current.setPlaceholder(a1)
            end
        end,
        {}
    )

    if v1 then
        return React.createElement(
            u45,
            {viewType = viewType, itemSignal = itemSignal}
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