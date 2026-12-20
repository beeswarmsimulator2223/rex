-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.EntryView
-- Decompile time: 12.48 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(Parent.LeaderboardStore)

local StatCell = require(Parent_2.Components.Presentation.StatCell)
local LeaderboardRowShell = require(Parent_2.Components.Presentation.LeaderboardRowShell)
local PeopleCell = require(Parent_2.Components.Presentation.PeopleCell)
local resolveDisplayName = require(Parent_2.Common.resolveDisplayName)
local Constants = require(Parent_2.Common.Constants)

require(Parent_2.Common.computeStatColumns)

local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)
local TEAM_LAYOUT_MULTIPLIER = Constants.TEAM_LAYOUT_MULTIPLIER
local u56 = Signals.createSignal({})
local u57 = {Selectable = true}

local function buildEntryViewElement(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 48
    -- upvalues: React (val), PeopleCell (val), resolveDisplayName (val), StatCell (val)
    -- upvalues: FFlagPlayerListContrastingTeamText (val), LeaderboardRowShell (val)
    -- types: a1: table, a4: function, a6: table?
    local v1, v2
    local rowHeight = a1.rowHeight
    local statColumns = a1.statColumns or {}
    local v3 = {
        PeopleCell = React.createElement(
            PeopleCell,
            {
                layoutOrder = 1,
                truncate = true,
                displayName = resolveDisplayName(a1.player),
                player = a1.player,
            }
        ),
    }
    local v4, v5, v6 = a3, a1, a2

    for i, v in ipairs(statColumns) do
        v1 = if not v6 then nil else v6.stats.getData(v.name, false)
        v2 = ("Stat_%*"):format(v.name)
        v3[v2] = (React.createElement(
            StatCell,
            {
                statName = v.name,
                playerStat = v1,
                statWidth = v5.statWidth,
                rowHeight = rowHeight,
                layoutOrder = i + 1,
                fontStyle = if not FFlagPlayerListContrastingTeamText then nil else v7.Typography.BodySmall,
                textStyle = if not FFlagPlayerListContrastingTeamText then nil else v7.Color.Content.Default,
            }
        ))
    end

    return React.createElement(
        LeaderboardRowShell,
        {
            showDivider = true,
            rowHeight = rowHeight,
            layoutOrder = v4,
            isHighlighted = v5.isCurrentUser == true,
            onActivated = v8,
            rowRef = v9,
            selection = v10,
        },
        v3
    )
end

local function useEntryViewCore(a1)
    -- Line: 94
    -- upvalues: React (val), SignalsReact (val), u56 (val), Signals (val), TEAM_LAYOUT_MULTIPLIER (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local useCallback = React.useCallback
    local v1 = {a1.player, a1.onActivated}
    local v2 = useCallback(
        function() -- Line: 97; upvalues: a1 (val), u4 (val)
            if a1.onActivated then
                a1.onActivated(a1.player, if not u4.current then nil else u4.current.AbsolutePosition, u4.current)
            end
        end,
        v1
    )
    local u16 = a1.leaderboardStore.getPlayerEntry(a1.player, false)

    SignalsReact.useSignalState(if not u16 then u56 else u16.stats.getAllData)

    local useMemo = React.useMemo
    local v3 = {u16, a1.teamOrder, a1.layoutOrder}

    return u4, u16,
        (SignalsReact.useSignalBinding(
            (useMemo(
                function()
                    -- Line: 111
                    -- upvalues: Signals (upval), u16 (val), a1 (val), TEAM_LAYOUT_MULTIPLIER (upval)
                    return Signals.createComputed(function(a1_2)
                        -- Line: 112
                        -- upvalues: u16 (upval), a1 (upval), TEAM_LAYOUT_MULTIPLIER (upval)
                        if u16 and a1.teamOrder ~= nil then
                            return a1.teamOrder * TEAM_LAYOUT_MULTIPLIER + u16.order(a1_2)
                        end

                        return a1.layoutOrder or 0
                    end)
                end,
                v3
            ))
        )), v2
end

return React.memo(function(a1)
    -- Line: 126
    -- upvalues: useEntryViewCore (val), FFlagPlayerListContrastingTeamText (val), useTokens (val), React (val)
    -- upvalues: buildEntryViewElement (val), u57 (val)
    -- types: a1: table
    local u3, v1, v2, v3 = useEntryViewCore(a1)
    local v4 = if not FFlagPlayerListContrastingTeamText then nil else useTokens()
    local rowRefForward = a1.rowRefForward

    return buildEntryViewElement(
        a1,
        v1,
        v2,
        v3,
        React.useCallback(
            function(a1) -- Line: 131; upvalues: u3 (val), rowRefForward (val); types: a1: userdata?
                u3.current = a1

                if rowRefForward then
                    if typeof(rowRefForward) == "function" then
                        rowRefForward(a1)
                        return
                    end

                    rowRefForward.current = a1
                end
            end,
            {u3, rowRefForward}
        ),
        u57,
        v4
    )
end)