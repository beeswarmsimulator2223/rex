-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.Destination
-- Decompile time: 5.88 ms

local v1
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")

require(ViewRecyclerReact.Parent.ViewRecycler)

local ViewRecyclerRoblox = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
require(ViewRecyclerReact.Parent.Signals)

local HostPresentationPhase = ViewRecyclerRoblox.HostPresentationPhase
local ReparentableHost = ViewRecyclerRoblox.ReparentableHost
local v2 = table.freeze({List = "list", Composition = "composition", Rect = "rect"})
local resetReparented = if not FFlagViewRecyclerReact084 then
    function(a1, a2, a3) -- Line: 70; upvalues: ReparentableHost (val); types: a2: userdata
        ReparentableHost.detach(a2)

        a2.AnchorPoint = Vector2.zero
        a2.Position = UDim2.new()
        a2.Size = UDim2.new()
        a2.AutomaticSize = Enum.AutomaticSize.None
        a2.ZIndex = 1
    end
else
    function(a1) -- Line: 64; types: a1: userdata
        a1.AnchorPoint = Vector2.zero
        a1.ZIndex = 1
    end

local function attachNowhere(a1, a2) -- Line: 81; types: a1: userdata
end

local function readValue(a1, a2) -- Line: 83
    return a1
end

local freeze = table.freeze

if not FFlagViewRecyclerReact084 then
    v1 = {}
    v1[v2.List] = (table.freeze({
        sameOwner = function(a1, a2) -- Line: 155
            return a1.sink == a2.sink
        end,
        attach = attachNowhere,
        present = function(a1, a2, a3, a4) -- Line: 159; types: a3: table
            a3.sink.apply(
                a1,
                {host = a2, phase = a4, state = a3.state}
            )
        end,
        detach = function(a1, a2, a3) -- Line: 166; types: a3: table
            a3.sink.apply(a1, nil)
        end,
        readItem = readValue,
    }))
    v1[v2.Composition] = (table.freeze({
        sameOwner = function(a1, a2) -- Line: 172
            return a1.placementId == a2.placementId
        end,
        attach = attachNowhere,
        present = function(a1, a2, a3, a4)
            -- Line: 176
            -- upvalues: ReparentableHost (val), HostPresentationPhase (val)
            -- types: a3: table
            if a2.Parent ~= a3.placeholder or a2.AutomaticSize ~= a3.automaticSize then
                ReparentableHost.place(a2, a3)
            end

            a2.Visible = a4 ~= HostPresentationPhase.Hidden
        end,
        detach = resetReparented,
        readItem = function(a1, a2) -- Line: 185
            return a1(a2)
        end,
    }))
    v1[v2.Rect] = (table.freeze({
        sameOwner = function(a1, a2) -- Line: 190
            return a1.rectPlacement == a2.rectPlacement
        end,
        attach = function(a1, a2) -- Line: 195; types: a2: table
            if a1.Parent ~= a2.container then
                a1.AutomaticSize = Enum.AutomaticSize.None
                a1.Parent = a2.container
            end
        end,
        present = function(a1, a2, a3, a4) -- Line: 201; upvalues: HostPresentationPhase (val)
            a2.Visible = a4 ~= HostPresentationPhase.Hidden
        end,
        detach = resetReparented,
        readItem = readValue,
    }))
else
    v1 = {}
    v1[v2.List] = (table.freeze({
        sameOwner = function(a1, a2) -- Line: 90
            return a1.sink == a2.sink
        end,
        attach = attachNowhere,
        present = function(a1, a2, a3, a4) -- Line: 94; types: a3: table
            a3.sink.apply(
                a1,
                {host = a2, phase = a4, state = a3.state}
            )
        end,
        detach = function(a1, a2, a3) -- Line: 101; types: a3: table
            a3.sink.apply(a1, nil)
        end,
        readItem = readValue,
    }))
    v1[v2.Composition] = (table.freeze({
        sameOwner = function(a1, a2) -- Line: 107
            return a1.placementId == a2.placementId
        end,
        attach = attachNowhere,
        present = function(a1, a2, a3, a4)
            -- Line: 111
            -- upvalues: ReparentableHost (val), HostPresentationPhase (val)
            -- types: a3: table
            if a2.Parent ~= a3.placeholder or a2.AutomaticSize ~= a3.automaticSize then
                a3.vacantHosts.reclaim(a2)
                ReparentableHost.place(a2, a3)
            end

            a2.Visible = a4 ~= HostPresentationPhase.Hidden
        end,
        detach = function(a1, a2, a3) -- Line: 118; upvalues: resetReparented (ref); types: a3: table
            resetReparented(a2)
            a3.vacantHosts.hold({a2})
        end,
        readItem = function(a1, a2) -- Line: 126
            return a1(a2)
        end,
    }))
    v1[v2.Rect] = (table.freeze({
        sameOwner = function(a1, a2) -- Line: 131
            return a1.rectPlacement == a2.rectPlacement
        end,
        attach = function(a1, a2) -- Line: 136; types: a2: table
            a2.vacantHosts.reclaim(a1)

            if a1.Parent ~= a2.container then
                a1.AutomaticSize = Enum.AutomaticSize.None
                a1.Parent = a2.container
            end
        end,
        present = function(a1, a2, a3, a4) -- Line: 143; upvalues: HostPresentationPhase (val)
            a2.Visible = a4 ~= HostPresentationPhase.Hidden
        end,
        detach = function(a1, a2, a3) -- Line: 146; upvalues: resetReparented (ref); types: a3: table
            resetReparented(a2)
            a3.vacantHosts.leave(a2)
        end,
        readItem = readValue,
    }))
end

return (table.freeze({Kind = v2, behaviors = freeze(v1)}))