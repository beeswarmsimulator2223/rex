-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.RecyclableViewHost
-- Decompile time: 4.41 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerRoblox = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewContext)
local RecyclableViewReadiness = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local RecyclableViewRegistry = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)
local ReparentableHost = ViewRecyclerRoblox.ReparentableHost

require(ViewRecyclerReact.ReactAdapter.Private.RecyclableView)

local SignalsReact = require(ViewRecyclerReact.Parent.SignalsReact)
local createElement = React.createElement

local function CommitObserver(a1) -- Line: 24; upvalues: SignalsReact (val), React (val); types: a1: table
    local itemView = a1.itemView
    local u5 = SignalsReact.useSignalState(itemView.contentRevision)
    local useLayoutEffect = React.useLayoutEffect
    local v1 = {u5, itemView.commitContent}

    useLayoutEffect(
        function() -- Line: 29; upvalues: itemView (val), u5 (val)
            itemView.commitContent(u5)
        end,
        v1
    )

    return nil
end

return (React.memo(function(a1)
    -- Line: 35
    -- upvalues: React (val), FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val), ReparentableHost (val)
    -- upvalues: RecyclableViewRegistry (val), createElement (val), SignalsReact (val), RecyclableViewReadiness (val)
    -- upvalues: CommitObserver (val), RecyclableViewContext (val)
    -- types: a1: table
    local itemView = a1.itemView
    local signal = itemView.signal
    local u5 = itemView.portalFrame(false)

    assert(u5 ~= nil, "RecyclableViewHost: view host was destroyed before unmount")

    local v1 = React.useState(function() -- Line: 40; upvalues: itemView (val), signal (val)
        return {
            placement = itemView.compositionPlacement,
            assignmentSignal = signal,
            indexSignal = itemView.indexSignal,
            itemSignal = itemView.itemSignal,
            itemKeySignal = itemView.itemKeySignal,
        }
    end)
    local v2 = {itemView, u5}

    React.useLayoutEffect(
        function()
            -- Line: 50
            -- upvalues: FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), u5 (val)
            -- upvalues: ReparentableHost (upval), itemView (val)
            local detachFromPlaceholder = nil

            if not FFlagViewRecyclerReact084 then
                detachFromPlaceholder = nil

                if not FFlagViewRecyclerReact08 then
                    function detachFromPlaceholder(a1)
                        -- Line: 55
                        -- upvalues: u5 (upval), ReparentableHost (upval)
                        -- types: a1: userdata
                        if u5.Parent == a1 then
                            ReparentableHost.detach(u5)
                        end
                    end
                end
            end

            local u18 = itemView.bindHost({
                clearSelection = function() -- Line: 63; upvalues: ReparentableHost (upval), u5 (upval)
                    ReparentableHost.clearSelection(u5)
                end,
                detachFromPlaceholder = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then detachFromPlaceholder else nil
                else
                    nil,
            })

            return function() -- Line: 71; upvalues: ReparentableHost (upval), u5 (upval), u18 (val)
                ReparentableHost.detach(u5)
                u18()
            end
        end,
        v2
    )

    local u29 = RecyclableViewRegistry.getMetadata(itemView.itemViewType)
    assert(u29 ~= nil, "RecyclableViewHost: unknown Recyclable view type")

    local v3 = {itemView, u29}
    local v4 = React.useMemo(
        function() -- Line: 79; upvalues: createElement (upval), u29 (val), itemView (val)
            return createElement(
                u29.signalComponent,
                {itemSignal = itemView.itemSignal, pending = itemView.pending}
            )
        end,
        v3
    )
    local u48 = SignalsReact.useSignalState(itemView.hasItem)
    local v5 = {u48, itemView}

    React.useLayoutEffect(
        function() -- Line: 88; upvalues: u48 (val), itemView (val)
            if not u48 then
                return nil
            end

            itemView.setContentMounted(true)

            return function() -- Line: 93; upvalues: itemView (upval)
                itemView.setContentMounted(false)
            end
        end,
        v5
    )

    v3 = {}

    if u48 then
        v3.Content = v4
    end

    if u48 and u29.readiness == RecyclableViewReadiness.ReadyOnCommit then
        v3.Observer = createElement(
            CommitObserver,
            {itemView = itemView}
        )
    end

    return a1.createPortal(
        createElement(
            RecyclableViewContext.Provider,
            {value = v1},
            v3
        ),
        u5
    )
end))