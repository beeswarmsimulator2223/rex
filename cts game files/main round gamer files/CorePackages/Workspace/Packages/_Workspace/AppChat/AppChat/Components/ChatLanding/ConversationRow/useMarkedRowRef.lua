-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.useMarkedRowRef
-- Decompile time: 2.64 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecycler = require(Parent.ViewRecycler)
local ConversationRowLookup = require(script.Parent.Parent.ConversationRowLookup)

return function(a1, a2)
    -- Line: 29
    -- upvalues: ViewRecycler (val), React (val), Signals (val), SignalsReact (val), ConversationRowLookup (val)
    -- types: a2: table?
    local u4 = ViewRecycler.useRecyclingAssignment()
    local v1 = {a1}
    local u10 = React.useMemo(
        function() -- Line: 34; upvalues: Signals (upval), a1 (val)
            local v1, v2 = Signals.createSignal(nil)
            return {
                getRow = v1,
                setRow = v2,
                getIsMarking = Signals.createComputed(function(a1_2) -- Line: 39; upvalues: a1 (upval)
                    return a1(a1_2).presentationSignal(a1_2).markRows == true
                end),
            }
        end,
        v1
    )
    local u14 = SignalsReact.useSignalState(u10.getIsMarking)
    local v2 = {a2, u10}
    v1 = React.useCallback(
        function(a1) -- Line: 46; upvalues: a2 (val), u10 (val); types: a1: userdata?
            if a2 ~= nil then
                a2.current = a1
            end

            u10.setRow(a1)
        end,
        v2
    )
    local v3 = {a1, u10, u4, u14}

    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: u14 (val), Signals (upval), a1 (val), u10 (val), u4 (val), ConversationRowLookup (upval)
            if not u14 then
                return nil
            end

            local u2 = nil
            local u6 = Signals.createEffect(function(a1_2)
                -- Line: 58
                -- upvalues: a1 (upval), u10 (upval), u4 (upval), u2 (ref), ConversationRowLookup (upval)
                local id = a1(a1_2).id
                local v1 = u10.getRow(a1_2)
                local v2 = u4(a1_2) ~= nil

                if u2 ~= nil and u2 ~= v1 then
                    ConversationRowLookup.mark(u2, nil)
                end

                u2 = v1

                if v1 ~= nil then
                    local v3 = if not v2 then nil else id
                    ConversationRowLookup.mark(v1, v3)
                end
            end)

            return function() -- Line: 70; upvalues: u6 (val), u2 (ref), ConversationRowLookup (upval)
                u6()

                if u2 ~= nil then
                    ConversationRowLookup.mark(u2, nil)
                end
            end
        end,
        v3
    )

    if u14 then
        return v1
    end

    return nil
end