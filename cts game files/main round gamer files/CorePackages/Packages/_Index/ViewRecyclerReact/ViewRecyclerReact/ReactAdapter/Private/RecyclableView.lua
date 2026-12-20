-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.RecyclableView
-- Decompile time: 49.80 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")

require(ViewRecyclerReact.Parent.ViewRecycler)

local Destination = require(script.Parent.Destination)
local ViewRecyclerRoblox = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local HostPresentationPhase = ViewRecyclerRoblox.HostPresentationPhase
local PlacementKind = require(script.Parent.PlacementKind)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewReadiness = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local RecyclableViewRegistry = require(script.Parent.RecyclableViewRegistry)
local ReparentableHost = nil

if not FFlagViewRecyclerReact084 then
    ReparentableHost = nil

    if not FFlagViewRecyclerReact08 then
        ReparentableHost = ViewRecyclerRoblox.ReparentableHost
    end
end

local Signals = require(ViewRecyclerReact.Parent.Signals)
local SignalsExperimental = require(ViewRecyclerReact.Parent.SignalsExperimental)
local SignalsScheduler = require(ViewRecyclerReact.Parent.SignalsScheduler)

return if not FFlagViewRecyclerReact084 then
    if not FFlagViewRecyclerReact08 then
        function(a1, a2, a3, a4, a5)
            -- Line: 632
            -- upvalues: RecyclableViewRegistry (val), Signals (val), React (val), RecyclableViewReadiness (val)
            -- upvalues: ReparentableHost (ref), PlacementKind (val), HostPresentationPhase (val)
            -- upvalues: SignalsScheduler (val), SignalsExperimental (val)
            -- types: a1: number, a3: table?, a5: boolean?
            local u80, v1
            local v2 = RecyclableViewRegistry.getMetadata(a2)

            assert(v2 ~= nil, "RecyclableView: unknown Recyclable view type")

            local readiness = a4

            if not readiness then
                readiness = v2.readiness
            end

            local hideWhilePending = if a5 ~= nil then a5 else v2.hideWhilePending
            local v3, u31 = Signals.createSignal(a3)
            local v4, u36 = Signals.createSignal(nil)
            local u40, u41 = Signals.createSignal(a3)
            local u48, u49 = Signals.createSignal(a3 ~= nil)
            local v5, u54 = Signals.createSignal(nil)
            local v6, u59 = React.createBinding(false)
            local u62 = if a3 ~= nil then 1 else 0

            if readiness ~= RecyclableViewReadiness.ReadyOnCommit then
                function v1(a1) -- Line: 658; upvalues: u62 (ref)
                    return u62
                end

                function u80(a1) -- Line: 661
                end
            else
                local v7, v8 = Signals.createSignal(u62)
                v1 = v7
                u80 = v8
            end

            local Frame = Instance.new("Frame")
            Frame.Name = ("ListItemViewFrame%*"):format(a1)
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.Position = UDim2.new()
            Frame.Size = UDim2.new()
            local u101 = nil
            local u102 = nil
            local u103 = nil
            local u104 = true
            local u105 = false
            local u106 = nil
            local u107 = nil
            local u108 = false
            local u109 = false

            local function resetCompositionHost() -- Line: 682; upvalues: ReparentableHost (upval), Frame (val)
                ReparentableHost.detach(Frame)

                Frame.AnchorPoint = Vector2.zero
                Frame.Position = UDim2.new()
                Frame.Size = UDim2.new()
                Frame.AutomaticSize = Enum.AutomaticSize.None
            end

            local function detachState(a1)
                -- Line: 690
                -- upvalues: PlacementKind (upval), ReparentableHost (upval), Frame (val)
                -- types: a1: table?
                if a1 == nil then
                    return
                end

                local destination = a1.destination

                if destination.kind == PlacementKind.List then
                    destination.sink.apply(nil)
                    return
                end

                ReparentableHost.detach(Frame)

                Frame.AnchorPoint = Vector2.zero
                Frame.Position = UDim2.new()
                Frame.Size = UDim2.new()
                Frame.AutomaticSize = Enum.AutomaticSize.None
            end

            local function resolvePhase()
                -- Line: 702
                -- upvalues: u102 (ref), HostPresentationPhase (upval), u105 (ref), readiness (val)
                -- upvalues: RecyclableViewReadiness (upval), u104 (ref), hideWhilePending (val)
                if u102 == nil or not u105 then
                    return HostPresentationPhase.Hidden
                end

                if readiness ~= RecyclableViewReadiness.ReadyOnAssignment and not u104 then
                    if hideWhilePending then
                        return HostPresentationPhase.Hidden
                    end

                    return HostPresentationPhase.Pending
                end

                return HostPresentationPhase.Presented
            end

            local function publish(a1, a2)
                -- Line: 715
                -- upvalues: PlacementKind (upval), Frame (val), ReparentableHost (upval), HostPresentationPhase (upval)
                -- upvalues: u106 (ref), u107 (ref)
                -- types: a1: table
                local destination = a1.destination

                if destination.kind ~= PlacementKind.List then
                    if Frame.Parent ~= destination.placeholder
                        or Frame.AutomaticSize ~= destination.automaticSize then
                        ReparentableHost.place(Frame, destination)
                    end

                    Frame.Visible = a2 ~= HostPresentationPhase.Hidden
                else
                    destination.sink.apply({host = Frame, phase = a2, state = destination.state})
                end

                u106 = a1
                u107 = a2
            end

            local function u120()
                -- Line: 738
                -- upvalues: u109 (ref), u102 (ref), u108 (ref), HostPresentationPhase (upval), u105 (ref)
                -- upvalues: readiness (val), RecyclableViewReadiness (upval), u104 (ref), hideWhilePending (val)
                -- upvalues: u106 (ref), u107 (ref), publish (val)
                u109 = false
                local v1 = u102

                if v1 ~= nil and not u108 then
                    local Hidden = if u102 ~= nil then
                        if u105 then
                            if readiness == RecyclableViewReadiness.ReadyOnAssignment then
                                HostPresentationPhase.Presented
                            else
                                if not u104 then
                                    if not hideWhilePending then
                                        HostPresentationPhase.Pending
                                    else
                                        HostPresentationPhase.Hidden
                                else
                                    HostPresentationPhase.Presented
                        else
                            HostPresentationPhase.Hidden
                    else
                        HostPresentationPhase.Hidden

                    if u106 == v1 and u107 == Hidden then
                        return
                    end

                    publish(v1, Hidden)
                end
            end

            local function requestPublication()
                -- Line: 751
                -- upvalues: u109 (ref), SignalsScheduler (upval), u120 (ref)
                if not u109 then
                    u109 = true
                    SignalsScheduler.schedule(u120)
                end
            end

            return {
                id = a1,
                viewType = a2,
                itemViewType = a2,
                signal = v3,
                indexSignal = v4,
                itemSignal = function(a1) -- Line: 771; upvalues: u40 (val), u103 (ref), PlacementKind (upval)
                    local v1 = u40(a1)
                    assert(v1 ~= nil, "RecyclableView: item read before first Assignment")

                    if u103 == PlacementKind.Composition then
                        return (v1.value(a1))
                    end

                    return v1.value
                end,
                itemKeySignal = function(a1) -- Line: 779; upvalues: u40 (val)
                    local v1 = u40(a1)
                    assert(v1 ~= nil, "RecyclableView: item key read before first Assignment")

                    return v1.key
                end,
                hasItem = u48,
                transition = function(a1)
                    -- Line: 785
                    -- upvalues: u108 (ref), u102 (ref), PlacementKind (upval), ReparentableHost (upval), Frame (val)
                    -- upvalues: u106 (ref), u107 (ref), u101 (ref), publish (val), HostPresentationPhase (upval)
                    -- upvalues: u103 (ref), readiness (val), RecyclableViewReadiness (upval), u104 (ref), u62 (ref)
                    -- upvalues: SignalsExperimental (upval), u41 (val), u48 (val), u49 (val), u80 (ref), u36 (val)
                    -- upvalues: u31 (val), u54 (val), u59 (val), u109 (ref), SignalsScheduler (upval), u120 (ref)
                    -- types: a1: table?
                    if u108 then
                        assert(a1 == nil, "RecyclableView: cannot transition an occupied state after destroy")
                        return
                    end

                    local v1 = u102
                    local assignment_2 = if v1 ~= nil then v1.assignment else nil
                    local assignment = if a1 ~= nil then a1.assignment else nil
                    local destination = if v1 ~= nil then v1.destination else nil
                    local destination_2 = if a1 ~= nil then a1.destination else nil
                    local v2 = false

                    if destination ~= nil then
                        v2 = true

                        if destination_2 ~= nil then
                            v2 = true

                            if destination.kind == destination_2.kind then
                                if destination.kind ~= PlacementKind.List then
                                    v2 = false

                                    if destination.kind == PlacementKind.Composition then
                                        v2 = destination.placementId ~= destination_2.placementId
                                    end
                                else
                                    v2 = true

                                    if destination.sink == destination_2.sink then
                                        v2 = false

                                        if destination.kind == PlacementKind.Composition then
                                            v2 = destination.placementId ~= destination_2.placementId
                                        end
                                    end
                                end
                            end
                        end
                    end

                    if v2 then
                        if v1 ~= nil then
                            local destination_3 = v1.destination

                            if destination_3.kind ~= PlacementKind.List then
                                ReparentableHost.detach(Frame)

                                Frame.AnchorPoint = Vector2.zero
                                Frame.Position = UDim2.new()
                                Frame.Size = UDim2.new()
                                Frame.AutomaticSize = Enum.AutomaticSize.None
                            else
                                destination_3.sink.apply(nil)
                            end
                        end

                        u106 = nil
                        u107 = nil
                    end

                    if assignment_2 ~= nil and assignment_2 ~= assignment then
                        local v3 = u101

                        if v3 ~= nil then
                            v3.clearSelection()
                        end
                    end

                    u102 = a1

                    if a1 ~= nil and u106 == nil then
                        publish(a1, HostPresentationPhase.Hidden)
                    end

                    local kind = if a1 ~= nil then a1.destination.kind else nil
                    local u120_2 = false

                    if assignment ~= nil then
                        u120_2 = true

                        if assignment_2 == assignment then
                            u120_2 = u103 ~= kind
                        end
                    end

                    local u130 = false

                    if readiness == RecyclableViewReadiness.ReadyOnCommit then
                        u130 = false

                        if assignment ~= nil then
                            u130 = true

                            if assignment_2 == assignment then
                                u130 = not u104
                            end
                        end
                    end

                    if u130 then
                        u62 = u62 + 1
                    end

                    u104 = if assignment ~= nil then
                        if readiness ~= RecyclableViewReadiness.ReadyOnAssignment then
                            if not u130 then u104 else false
                        else
                            true
                    else
                        false
                    SignalsExperimental.batch(function()
                        -- Line: 840
                        -- upvalues: u120_2 (val), u103 (upval), kind (val), u41 (upval), assignment (val), u48 (upval)
                        -- upvalues: u49 (upval), u130 (val), u80 (upval), u62 (upval), u36 (upval), a1 (val)
                        -- upvalues: u31 (upval), u54 (upval), readiness (upval), RecyclableViewReadiness (upval)
                        -- upvalues: u59 (upval), u109 (upval), SignalsScheduler (upval), u120 (upval)
                        if u120_2 then
                            u103 = kind
                            u41(assignment)

                            if not u48(false) then
                                u49(true)
                            end
                        end

                        if u130 then
                            u80(u62)
                        end

                        u36(if a1 ~= nil then a1.index else nil)
                        u31(assignment)
                        u54(if a1 ~= nil then a1.destination.compositionPlacement else nil)

                        if readiness == RecyclableViewReadiness.ReadyOnCommit then
                            if assignment == nil or u130 then
                                u59(assignment ~= nil)
                            end
                        end

                        if a1 ~= nil and not u109 then
                            u109 = true
                            SignalsScheduler.schedule(u120)
                        end
                    end)
                end,
                pending = v6,
                contentRevision = v1,
                commitContent = function(a1)
                    -- Line: 867
                    -- upvalues: u108 (ref), readiness (val), RecyclableViewReadiness (upval), u102 (ref), u62 (ref)
                    -- upvalues: u104 (ref), SignalsExperimental (upval), u59 (val), u109 (ref)
                    -- upvalues: SignalsScheduler (upval), u120 (ref)
                    -- types: a1: number
                    if not u108
                        and readiness == RecyclableViewReadiness.ReadyOnCommit
                        and u102 ~= nil
                        and a1 == u62 then
                        u104 = true
                        SignalsExperimental.batch(function()
                            -- Line: 875
                            -- upvalues: u59 (upval), u109 (upval), SignalsScheduler (upval), u120 (upval)
                            u59(false)

                            if not u109 then
                                u109 = true
                                SignalsScheduler.schedule(u120)
                            end
                        end)

                        return true
                    end

                    return false
                end,
                setContentMounted = function(a1)
                    -- Line: 884
                    -- upvalues: u108 (ref), u105 (ref), u102 (ref), SignalsExperimental (upval)
                    -- upvalues: requestPublication (val)
                    -- types: a1: boolean
                    if not u108 and u105 ~= a1 then
                        u105 = a1

                        if a1 and u102 ~= nil then
                            SignalsExperimental.batch(requestPublication)
                        end
                    end
                end,
                readiness = readiness,
                hideWhilePending = hideWhilePending,
                compositionPlacement = v5,
                portalFrame = function(a1) -- Line: 911; upvalues: u108 (ref), Frame (val)
                    if u108 then
                        return nil
                    end

                    return Frame
                end,
                bindHost = function(a1) -- Line: 758; upvalues: u108 (ref), u101 (ref); types: a1: table
                    assert(not u108, "RecyclableView: cannot bind a destroyed host")
                    assert(u101 == nil, "RecyclableView: host is already bound")

                    u101 = a1
                    local u14 = true

                    return function() -- Line: 763; upvalues: u14 (ref), u101 (upval), a1 (val)
                        if u14 and u101 == a1 then
                            u14 = false
                            u101 = nil
                        end
                    end
                end,
                clearSelection = function() -- Line: 915; upvalues: u101 (ref)
                    local v1 = u101

                    if v1 ~= nil then
                        v1.clearSelection()
                    end
                end,
                detachFromPlaceholder = function(a1) -- Line: 921; upvalues: u101 (ref)
                    local v1 = u101

                    if v1 ~= nil then
                        v1.detachFromPlaceholder(a1)
                    end
                end,
                destroy = function()
                    -- Line: 927
                    -- upvalues: u108 (ref), u102 (ref), PlacementKind (upval), ReparentableHost (upval), Frame (val)
                    -- upvalues: u101 (ref), u59 (val)
                    if u108 then
                        return
                    end

                    u108 = true
                    local v1 = u102

                    if v1 ~= nil then
                        local destination = v1.destination

                        if destination.kind ~= PlacementKind.List then
                            ReparentableHost.detach(Frame)

                            Frame.AnchorPoint = Vector2.zero
                            Frame.Position = UDim2.new()
                            Frame.Size = UDim2.new()
                            Frame.AutomaticSize = Enum.AutomaticSize.None
                        else
                            destination.sink.apply(nil)
                        end
                    end

                    u102 = nil
                    u101 = nil

                    u59(false)

                    Frame.Parent = nil
                    Frame:Destroy()
                end,
            }
        end
    else
        function(a1, a2, a3, a4)
            -- Line: 364
            -- upvalues: RecyclableViewRegistry (val), Signals (val), React (val), RecyclableViewReadiness (val)
            -- upvalues: Destination (val), HostPresentationPhase (val), SignalsScheduler (val)
            -- upvalues: SignalsExperimental (val)
            -- types: a1: number, a3: table?
            local u64, v1
            local v2 = RecyclableViewRegistry.getMetadata(a2)

            assert(v2 ~= nil, "RecyclableView: unknown Recyclable view type")

            local readiness = v2.readiness
            local hideWhilePending = v2.hideWhilePending
            local v3, u22 = Signals.createSignal(a3)
            local v4, u27 = Signals.createSignal(nil)
            local u31, u32 = Signals.createSignal(a3)
            local u39, u40 = Signals.createSignal(a3 ~= nil)
            local v5, u45 = React.createBinding(false)
            local u48 = if a3 ~= nil then 1 else 0

            if readiness ~= RecyclableViewReadiness.ReadyOnCommit then
                function v1(a1) -- Line: 386; upvalues: u48 (ref)
                    return u48
                end

                function u64(a1) -- Line: 389
                end
            else
                local v6, v7 = Signals.createSignal(u48)
                v1 = v6
                u64 = v7
            end

            local Frame = Instance.new("Frame")
            Frame.Name = ("ListItemViewFrame%*"):format(a1)
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.Position = UDim2.new()
            Frame.Size = UDim2.new()
            local u87 = Frame.Destroying:Connect(function() -- Line: 400
            end)
            local u88 = nil
            local u89 = nil
            local List = Destination.Kind.List
            local u93 = true
            local u94 = false
            local u95 = nil
            local u96 = nil
            local u97 = false
            local u98 = false
            local u100 = nil

            local function detachState(a1)
                -- Line: 416
                -- upvalues: Destination (upval), u100 (ref), Frame (val)
                -- types: a1: table?
                if a1 ~= nil then
                    local destination = a1.destination
                    Destination.behaviors[destination.kind].detach(u100, Frame, destination)
                end
            end

            local function resolvePhase()
                -- Line: 423
                -- upvalues: u89 (ref), HostPresentationPhase (upval), u94 (ref), readiness (val)
                -- upvalues: RecyclableViewReadiness (upval), u93 (ref), hideWhilePending (val)
                if u89 == nil or not u94 then
                    return HostPresentationPhase.Hidden
                end

                if readiness ~= RecyclableViewReadiness.ReadyOnAssignment and not u93 then
                    if hideWhilePending then
                        return HostPresentationPhase.Hidden
                    end

                    return HostPresentationPhase.Pending
                end

                return HostPresentationPhase.Presented
            end

            local function publish(a1, a2)
                -- Line: 436
                -- upvalues: Destination (upval), u100 (ref), Frame (val), u95 (ref), u96 (ref)
                -- types: a1: table
                local destination = a1.destination
                Destination.behaviors[destination.kind].present(u100, Frame, destination, a2)

                u95 = a1
                u96 = a2
            end

            local function u108()
                -- Line: 443
                -- upvalues: u98 (ref), u89 (ref), u97 (ref), HostPresentationPhase (upval), u94 (ref), readiness (val)
                -- upvalues: RecyclableViewReadiness (upval), u93 (ref), hideWhilePending (val), u95 (ref), u96 (ref)
                -- upvalues: Destination (upval), u100 (ref), Frame (val)
                u98 = false
                local v1 = u89

                if v1 ~= nil and not u97 then
                    local Hidden = if u89 ~= nil then
                        if u94 then
                            if readiness == RecyclableViewReadiness.ReadyOnAssignment then
                                HostPresentationPhase.Presented
                            else
                                if not u93 then
                                    if not hideWhilePending then
                                        HostPresentationPhase.Pending
                                    else
                                        HostPresentationPhase.Hidden
                                else
                                    HostPresentationPhase.Presented
                        else
                            HostPresentationPhase.Hidden
                    else
                        HostPresentationPhase.Hidden

                    if u95 == v1 and u96 == Hidden then
                        return
                    end

                    local destination = v1.destination
                    Destination.behaviors[destination.kind].present(u100, Frame, destination, Hidden)

                    u95 = v1
                    u96 = Hidden
                end
            end

            local function requestPublication()
                -- Line: 456
                -- upvalues: u98 (ref), SignalsScheduler (upval), u108 (ref)
                if not u98 then
                    u98 = true
                    SignalsScheduler.schedule(u108)
                end
            end

            local function sameDestinationOwner(a1, a2) -- Line: 488; upvalues: Destination (upval)
                local v1 = false

                if a1.kind == a2.kind then
                    v1 = Destination.behaviors[a1.kind].sameOwner(a1, a2)
                end

                return v1
            end

            u100 = {
                id = a1,
                viewType = a2,
                itemViewType = a2,
                signal = v3,
                indexSignal = v4,
                itemSignal = function(a1) -- Line: 476; upvalues: u31 (val), Destination (upval), List (ref)
                    local v1 = u31(a1)
                    assert(v1 ~= nil, "RecyclableView: item read before first Assignment")

                    return Destination.behaviors[List].readItem(v1.value, a1)
                end,
                itemKeySignal = function(a1) -- Line: 482; upvalues: u31 (val)
                    local v1 = u31(a1)
                    assert(v1 ~= nil, "RecyclableView: item key read before first Assignment")

                    return v1.key
                end,
                hasItem = u39,
                transition = function(a1)
                    -- Line: 493
                    -- upvalues: u97 (ref), u89 (ref), Destination (upval), u100 (ref), Frame (val), u95 (ref)
                    -- upvalues: u96 (ref), u88 (ref), HostPresentationPhase (upval), List (ref), readiness (val)
                    -- upvalues: RecyclableViewReadiness (upval), u93 (ref), u48 (ref), SignalsExperimental (upval)
                    -- upvalues: u32 (val), u39 (val), u40 (val), u64 (ref), u27 (val), u22 (val), u45 (val), u98 (ref)
                    -- upvalues: SignalsScheduler (upval), u108 (ref)
                    -- types: a1: table?
                    local v1

                    if u97 then
                        assert(a1 == nil, "RecyclableView: cannot transition an occupied state after destroy")
                        return
                    end

                    local v2 = u89
                    local assignment_2 = if v2 ~= nil then v2.assignment else nil
                    local assignment = if a1 ~= nil then a1.assignment else nil
                    local destination = if v2 ~= nil then v2.destination else nil
                    local destination_2 = if a1 ~= nil then a1.destination else nil
                    local v3 = false

                    if destination ~= nil then
                        v3 = true

                        if destination_2 ~= nil then
                            v1 = false

                            if destination.kind == destination_2.kind then
                                v1 = Destination.behaviors[destination.kind].sameOwner(destination, destination_2)
                            end

                            v3 = not v1
                        end
                    end

                    if v3 then
                        if v2 ~= nil then
                            local destination_3 = v2.destination
                            Destination.behaviors[destination_3.kind].detach(u100, Frame, destination_3)
                        end

                        u95 = nil
                        u96 = nil
                    end

                    if assignment_2 ~= nil and assignment_2 ~= assignment then
                        v1 = u88

                        if v1 ~= nil then
                            v1.clearSelection()
                        end
                    end

                    u89 = a1

                    if destination_2 ~= nil then
                        Destination.behaviors[destination_2.kind].attach(Frame, destination_2)
                    end

                    if a1 ~= nil and u95 == nil then
                        local Hidden = HostPresentationPhase.Hidden
                        local destination_4 = a1.destination

                        Destination.behaviors[destination_4.kind].present(u100, Frame, destination_4, Hidden)

                        u95 = a1
                        u96 = Hidden
                    end

                    local kind = if a1 ~= nil then a1.destination.kind else nil
                    local u126 = false

                    if assignment ~= nil then
                        u126 = true

                        if assignment_2 == assignment then
                            u126 = List ~= kind
                        end
                    end

                    local u136 = false

                    if readiness == RecyclableViewReadiness.ReadyOnCommit then
                        u136 = false

                        if assignment ~= nil then
                            u136 = true

                            if assignment_2 == assignment then
                                u136 = not u93
                            end
                        end
                    end

                    if u136 then
                        u48 = u48 + 1
                    end

                    u93 = if assignment ~= nil then
                        if readiness ~= RecyclableViewReadiness.ReadyOnAssignment then
                            if not u136 then u93 else false
                        else
                            true
                    else
                        false
                    SignalsExperimental.batch(function()
                        -- Line: 540
                        -- upvalues: u126 (val), List (upval), kind (val), u32 (upval), assignment (val), u39 (upval)
                        -- upvalues: u40 (upval), u136 (val), u64 (upval), u48 (upval), u27 (upval), a1 (val)
                        -- upvalues: u22 (upval), readiness (upval), RecyclableViewReadiness (upval), u45 (upval)
                        -- upvalues: u98 (upval), SignalsScheduler (upval), u108 (upval)
                        if u126 then
                            List = kind
                            u32(assignment)

                            if not u39(false) then
                                u40(true)
                            end
                        end

                        if u136 then
                            u64(u48)
                        end

                        u27(if a1 ~= nil then a1.index else nil)
                        u22(assignment)

                        if readiness == RecyclableViewReadiness.ReadyOnCommit then
                            if assignment == nil or u136 then
                                u45(assignment ~= nil)
                            end
                        end

                        if a1 ~= nil and not u98 then
                            u98 = true
                            SignalsScheduler.schedule(u108)
                        end
                    end)
                end,
                pending = v5,
                contentRevision = v1,
                commitContent = function(a1)
                    -- Line: 564
                    -- upvalues: u97 (ref), readiness (val), RecyclableViewReadiness (upval), u89 (ref), u48 (ref)
                    -- upvalues: u93 (ref), SignalsExperimental (upval), u45 (val), u98 (ref), SignalsScheduler (upval)
                    -- upvalues: u108 (ref)
                    -- types: a1: number
                    if not u97
                        and readiness == RecyclableViewReadiness.ReadyOnCommit
                        and u89 ~= nil
                        and a1 == u48 then
                        u93 = true
                        SignalsExperimental.batch(function()
                            -- Line: 572
                            -- upvalues: u45 (upval), u98 (upval), SignalsScheduler (upval), u108 (upval)
                            u45(false)

                            if not u98 then
                                u98 = true
                                SignalsScheduler.schedule(u108)
                            end
                        end)

                        return true
                    end

                    return false
                end,
                setContentMounted = function(a1)
                    -- Line: 581
                    -- upvalues: u97 (ref), u94 (ref), u89 (ref), SignalsExperimental (upval), requestPublication (val)
                    -- types: a1: boolean
                    if not u97 and u94 ~= a1 then
                        u94 = a1

                        if a1 and u89 ~= nil then
                            SignalsExperimental.batch(requestPublication)
                        end
                    end
                end,
                compositionPlacement = function(a1) -- Line: 605; upvalues: a4 (val)
                    return a4
                end,
                portalFrame = function(a1) -- Line: 608; upvalues: u97 (ref), Frame (val)
                    if u97 then
                        return nil
                    end

                    return Frame
                end,
                bindHost = function(a1) -- Line: 463; upvalues: u97 (ref), u88 (ref); types: a1: table
                    assert(not u97, "RecyclableView: cannot bind a destroyed host")
                    assert(u88 == nil, "RecyclableView: host is already bound")

                    u88 = a1
                    local u14 = true

                    return function() -- Line: 468; upvalues: u14 (ref), u88 (upval), a1 (val)
                        if u14 and u88 == a1 then
                            u14 = false
                            u88 = nil
                        end
                    end
                end,
                isHostDestroyed = function() -- Line: 612; upvalues: u97 (ref), u87 (val)
                    return u97 or not u87.Connected
                end,
                destroy = function()
                    -- Line: 615
                    -- upvalues: u97 (ref), u89 (ref), Destination (upval), u100 (ref), Frame (val), u88 (ref)
                    -- upvalues: u45 (val), u87 (val)
                    if u97 then
                        return
                    end

                    u97 = true
                    local v1 = u89

                    if v1 ~= nil then
                        local destination = v1.destination
                        Destination.behaviors[destination.kind].detach(u100, Frame, destination)
                    end

                    u89 = nil
                    u88 = nil

                    u45(false)
                    u87:Disconnect()

                    Frame.Parent = nil
                    Frame:Destroy()
                end,
            }

            return u100
        end
else
    function(a1, a2, a3, a4)
        -- Line: 93
        -- upvalues: RecyclableViewRegistry (val), Signals (val), React (val), RecyclableViewReadiness (val)
        -- upvalues: Destination (val), HostPresentationPhase (val), SignalsScheduler (val), SignalsExperimental (val)
        -- types: a1: number, a3: table?
        local u64, v1
        local v2 = RecyclableViewRegistry.getMetadata(a2)

        assert(v2 ~= nil, "RecyclableView: unknown Recyclable view type")

        local readiness = v2.readiness
        local hideWhilePending = v2.hideWhilePending
        local v3, u22 = Signals.createSignal(a3)
        local v4, u27 = Signals.createSignal(nil)
        local u31, u32 = Signals.createSignal(a3)
        local u39, u40 = Signals.createSignal(a3 ~= nil)
        local v5, u45 = React.createBinding(false)
        local u48 = if a3 ~= nil then 1 else 0

        if readiness ~= RecyclableViewReadiness.ReadyOnCommit then
            function v1(a1) -- Line: 115; upvalues: u48 (ref)
                return u48
            end

            function u64(a1) -- Line: 118
            end
        else
            local v6, v7 = Signals.createSignal(u48)
            v1 = v6
            u64 = v7
        end

        local Frame = Instance.new("Frame")
        Frame.Name = ("ListItemViewFrame%*"):format(a1)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.Position = UDim2.new()
        Frame.Size = UDim2.new()
        local u87 = Frame.Destroying:Connect(function() -- Line: 129
        end)
        local u88 = nil
        local u89 = nil
        local List = Destination.Kind.List
        local u93 = true
        local u94 = false
        local u95 = nil
        local u96 = nil
        local u97 = false
        local u98 = false
        local u100 = nil

        local function detachState(a1)
            -- Line: 145
            -- upvalues: Destination (upval), u100 (ref), Frame (val)
            -- types: a1: table?
            if a1 ~= nil then
                local destination = a1.destination
                Destination.behaviors[destination.kind].detach(u100, Frame, destination)
            end
        end

        local function resolvePhase()
            -- Line: 152
            -- upvalues: u89 (ref), HostPresentationPhase (upval), u94 (ref), readiness (val)
            -- upvalues: RecyclableViewReadiness (upval), u93 (ref), hideWhilePending (val)
            if u89 == nil or not u94 then
                return HostPresentationPhase.Hidden
            end

            if readiness ~= RecyclableViewReadiness.ReadyOnAssignment and not u93 then
                if hideWhilePending then
                    return HostPresentationPhase.Hidden
                end

                return HostPresentationPhase.Pending
            end

            return HostPresentationPhase.Presented
        end

        local function publish(a1, a2)
            -- Line: 165
            -- upvalues: Destination (upval), u100 (ref), Frame (val), u95 (ref), u96 (ref)
            -- types: a1: table
            local destination = a1.destination
            Destination.behaviors[destination.kind].present(u100, Frame, destination, a2)

            u95 = a1
            u96 = a2
        end

        local function u108()
            -- Line: 172
            -- upvalues: u98 (ref), u89 (ref), u97 (ref), HostPresentationPhase (upval), u94 (ref), readiness (val)
            -- upvalues: RecyclableViewReadiness (upval), u93 (ref), hideWhilePending (val), u95 (ref), u96 (ref)
            -- upvalues: Destination (upval), u100 (ref), Frame (val)
            u98 = false
            local v1 = u89

            if v1 ~= nil and not u97 then
                local Hidden = if u89 ~= nil then
                    if u94 then
                        if readiness == RecyclableViewReadiness.ReadyOnAssignment then
                            HostPresentationPhase.Presented
                        else
                            if not u93 then
                                if not hideWhilePending then
                                    HostPresentationPhase.Pending
                                else
                                    HostPresentationPhase.Hidden
                            else
                                HostPresentationPhase.Presented
                    else
                        HostPresentationPhase.Hidden
                else
                    HostPresentationPhase.Hidden

                if u95 == v1 and u96 == Hidden then
                    return
                end

                local destination = v1.destination
                Destination.behaviors[destination.kind].present(u100, Frame, destination, Hidden)

                u95 = v1
                u96 = Hidden
            end
        end

        local function requestPublication() -- Line: 185; upvalues: u98 (ref), SignalsScheduler (upval), u108 (ref)
            if not u98 then
                u98 = true
                SignalsScheduler.schedule(u108)
            end
        end

        local function sameDestinationOwner(a1, a2) -- Line: 217; upvalues: Destination (upval)
            local v1 = false

            if a1.kind == a2.kind then
                v1 = Destination.behaviors[a1.kind].sameOwner(a1, a2)
            end

            return v1
        end

        u100 = {
            id = a1,
            viewType = a2,
            itemViewType = a2,
            signal = v3,
            indexSignal = v4,
            itemSignal = function(a1) -- Line: 205; upvalues: u31 (val), Destination (upval), List (ref)
                local v1 = u31(a1)
                assert(v1 ~= nil, "RecyclableView: item read before first Assignment")

                return Destination.behaviors[List].readItem(v1.value, a1)
            end,
            itemKeySignal = function(a1) -- Line: 211; upvalues: u31 (val)
                local v1 = u31(a1)
                assert(v1 ~= nil, "RecyclableView: item key read before first Assignment")

                return v1.key
            end,
            hasItem = u39,
            transition = function(a1)
                -- Line: 222
                -- upvalues: u97 (ref), u89 (ref), Destination (upval), u100 (ref), Frame (val), u95 (ref), u96 (ref)
                -- upvalues: u88 (ref), HostPresentationPhase (upval), List (ref), readiness (val)
                -- upvalues: RecyclableViewReadiness (upval), u93 (ref), u48 (ref), SignalsExperimental (upval)
                -- upvalues: u32 (val), u39 (val), u40 (val), u64 (ref), u27 (val), u22 (val), u45 (val), u98 (ref)
                -- upvalues: SignalsScheduler (upval), u108 (ref)
                -- types: a1: table?
                local v1

                if u97 then
                    assert(a1 == nil, "RecyclableView: cannot transition an occupied state after destroy")
                    return
                end

                local v2 = u89
                local assignment_2 = if v2 ~= nil then v2.assignment else nil
                local assignment = if a1 ~= nil then a1.assignment else nil
                local destination = if v2 ~= nil then v2.destination else nil
                local destination_2 = if a1 ~= nil then a1.destination else nil
                local v3 = false

                if destination ~= nil then
                    v3 = true

                    if destination_2 ~= nil then
                        v1 = false

                        if destination.kind == destination_2.kind then
                            v1 = Destination.behaviors[destination.kind].sameOwner(destination, destination_2)
                        end

                        v3 = not v1
                    end
                end

                if v3 then
                    if v2 ~= nil then
                        local destination_3 = v2.destination
                        Destination.behaviors[destination_3.kind].detach(u100, Frame, destination_3)
                    end

                    u95 = nil
                    u96 = nil
                end

                if assignment_2 ~= nil and assignment_2 ~= assignment then
                    v1 = u88

                    if v1 ~= nil then
                        v1.clearSelection()
                    end
                end

                u89 = a1

                if destination_2 ~= nil then
                    Destination.behaviors[destination_2.kind].attach(Frame, destination_2)
                end

                if a1 ~= nil and u95 == nil then
                    local Hidden = HostPresentationPhase.Hidden
                    local destination_4 = a1.destination

                    Destination.behaviors[destination_4.kind].present(u100, Frame, destination_4, Hidden)

                    u95 = a1
                    u96 = Hidden
                end

                local kind = if a1 ~= nil then a1.destination.kind else nil
                local u126 = false

                if assignment ~= nil then
                    u126 = true

                    if assignment_2 == assignment then
                        u126 = List ~= kind
                    end
                end

                local u136 = false

                if readiness == RecyclableViewReadiness.ReadyOnCommit then
                    u136 = false

                    if assignment ~= nil then
                        u136 = true

                        if assignment_2 == assignment then
                            u136 = not u93
                        end
                    end
                end

                if u136 then
                    u48 = u48 + 1
                end

                u93 = if assignment ~= nil then
                    if readiness ~= RecyclableViewReadiness.ReadyOnAssignment then
                        if not u136 then u93 else false
                    else
                        true
                else
                    false
                SignalsExperimental.batch(function()
                    -- Line: 269
                    -- upvalues: u126 (val), List (upval), kind (val), u32 (upval), assignment (val), u39 (upval)
                    -- upvalues: u40 (upval), u136 (val), u64 (upval), u48 (upval), u27 (upval), a1 (val), u22 (upval)
                    -- upvalues: readiness (upval), RecyclableViewReadiness (upval), u45 (upval), u98 (upval)
                    -- upvalues: SignalsScheduler (upval), u108 (upval)
                    if u126 then
                        List = kind
                        u32(assignment)

                        if not u39(false) then
                            u40(true)
                        end
                    end

                    if u136 then
                        u64(u48)
                    end

                    u27(if a1 ~= nil then a1.index else nil)
                    u22(assignment)

                    if readiness == RecyclableViewReadiness.ReadyOnCommit then
                        if assignment == nil or u136 then
                            u45(assignment ~= nil)
                        end
                    end

                    if a1 ~= nil and not u98 then
                        u98 = true
                        SignalsScheduler.schedule(u108)
                    end
                end)
            end,
            pending = v5,
            contentRevision = v1,
            commitContent = function(a1)
                -- Line: 291
                -- upvalues: u97 (ref), readiness (val), RecyclableViewReadiness (upval), u89 (ref), u48 (ref)
                -- upvalues: u93 (ref), SignalsExperimental (upval), u45 (val), u98 (ref), SignalsScheduler (upval)
                -- upvalues: u108 (ref)
                -- types: a1: number
                if not u97
                    and readiness == RecyclableViewReadiness.ReadyOnCommit
                    and u89 ~= nil
                    and a1 == u48 then
                    u93 = true
                    SignalsExperimental.batch(function()
                        -- Line: 299
                        -- upvalues: u45 (upval), u98 (upval), SignalsScheduler (upval), u108 (upval)
                        u45(false)

                        if not u98 then
                            u98 = true
                            SignalsScheduler.schedule(u108)
                        end
                    end)

                    return true
                end

                return false
            end,
            setContentMounted = function(a1)
                -- Line: 308
                -- upvalues: u97 (ref), u94 (ref), u89 (ref), SignalsExperimental (upval), requestPublication (val)
                -- types: a1: boolean
                if not u97 and u94 ~= a1 then
                    u94 = a1

                    if a1 and u89 ~= nil then
                        SignalsExperimental.batch(requestPublication)
                    end
                end
            end,
            isReadyOnAssignment = function() -- Line: 332; upvalues: u97 (ref), u94 (ref), readiness (val), RecyclableViewReadiness (upval)
                return not u97 and u94 and readiness == RecyclableViewReadiness.ReadyOnAssignment
            end,
            compositionPlacement = function(a1) -- Line: 335; upvalues: a4 (val)
                return a4
            end,
            portalFrame = function(a1) -- Line: 338; upvalues: u97 (ref), Frame (val)
                if u97 then
                    return nil
                end

                return Frame
            end,
            bindHost = function(a1) -- Line: 192; upvalues: u97 (ref), u88 (ref); types: a1: table
                assert(not u97, "RecyclableView: cannot bind a destroyed host")
                assert(u88 == nil, "RecyclableView: host is already bound")

                u88 = a1
                local u14 = true

                return function() -- Line: 197; upvalues: u14 (ref), u88 (upval), a1 (val)
                    if u14 and u88 == a1 then
                        u14 = false
                        u88 = nil
                    end
                end
            end,
            isHostDestroyed = function() -- Line: 342; upvalues: u97 (ref), u87 (val)
                return u97 or not u87.Connected
            end,
            destroy = function()
                -- Line: 345
                -- upvalues: u97 (ref), u89 (ref), Destination (upval), u100 (ref), Frame (val), u88 (ref), u45 (val)
                -- upvalues: u87 (val)
                if u97 then
                    return
                end

                u97 = true
                local v1 = u89

                if v1 ~= nil then
                    local destination = v1.destination
                    Destination.behaviors[destination.kind].detach(u100, Frame, destination)
                end

                u89 = nil
                u88 = nil

                u45(false)
                u87:Disconnect()

                Frame.Parent = nil
                Frame:Destroy()
            end,
        }

        return u100
    end