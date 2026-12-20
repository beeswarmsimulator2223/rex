-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.PeopleList
-- Decompile time: 5.68 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useSignalState = SignalsReact.useSignalState
local LazyPersonRow = require(PeopleReactView.Components.List.LazyPersonRow)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local GetFFlagAddPeoplePageCardLayout = (PeopleService.getService("Flags")).GetFFlagAddPeoplePageCardLayout

local function MemoizedPersonRow(a1) -- Line: 29; upvalues: React (val), LazyPersonRow (val); types: a1: table
    return React.useMemo(
        function() -- Line: 34; upvalues: React (upval), LazyPersonRow (upval), a1 (val)
            return (React.createElement(
                LazyPersonRow,
                {
                    key = tostring(a1.person.UserId),
                    person = a1.person,
                    layoutOrder = a1.index,
                    scrollingFrameStore = a1.scrollingFrameStore,
                }
            ))
        end,
        {a1.person.UserId, a1.index, a1.scrollingFrameStore}
    )
end

local function buildPersonRows(a1, a2, a3, a4)
    -- Line: 46
    -- upvalues: React (val), MemoizedPersonRow (val)
    -- types: a1: table, a2: table, a3: table
    local UserId_2, v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = 0

    if not next(a3) then
        for i, j in a1 do
            a3[j.UserId] = (i - 1) * math.floor(100000 / #a1)
        end
    end

    local v7 = nil
    local v8 = nil

    for k, n in a1, v7, v8 do
        if not a2[n.UserId] then
            v1 = 0

            if k ~= 1 then
                v2 = k + 1
                v3 = 100000

                while v2 <= #a1 do
                    UserId_2 = a1[v2].UserId

                    if a3[UserId_2] then
                        v3 = a3[UserId_2]
                        break
                    end

                    v2 = v2 + 1
                end

                v1 = math.floor((v6 + v3) / 2)
            end

            v4[n.UserId] = (React.createElement(
                MemoizedPersonRow,
                {person = n, index = v1, scrollingFrameStore = a4}
            ))
            v5[n.UserId] = v1
            v6 = v1
        else
            v4[n.UserId] = a2[n.UserId]
            v5[n.UserId] = a3[n.UserId]
            v6 = a3[n.UserId]
        end
    end

    return v4, v5
end

return React.memo(function(a1)
    -- Line: 111
    -- upvalues: React (val), PeopleService (val), useSignalState (val), buildPersonRows (val), View (val)
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val)
    -- types: a1: table
    local v1 = useSignalState(
        (React.useMemo(
            function() -- Line: 112; upvalues: PeopleService (upval)
                return PeopleService.getService("PeopleListStore")
            end,
            {}
        )).people
    )
    local v2 = React.useRef(nil)
    local v3 = React.useRef({})
    local v4 = React.useRef({})
    local v5, v6 = buildPersonRows(v1, v3.current, v4.current, a1.scrollingFrameStore)
    v3.current = v5
    v4.current = v6

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y col gap-small",
            LayoutOrder = if not GetFFlagAddPeoplePageCardLayout() then 2 else a1.LayoutOrder,
        },
        {
            PeopleList = React.createElement(
                View,
                {tag = "size-full-0 col gap-small auto-y", ref = v2},
                {v3.current}
            ),
        }
    )
end)