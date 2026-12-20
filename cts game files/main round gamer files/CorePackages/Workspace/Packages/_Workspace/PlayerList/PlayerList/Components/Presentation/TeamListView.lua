-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.TeamListView
-- Decompile time: 7.82 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = (require(Parent.Foundation)).View

require(Parent.LeaderboardStore)

local TeamEntryView = require(Parent_2.Components.Presentation.TeamEntryView)
local EntryView = require(Parent_2.Components.Presentation.EntryView)

require(Parent_2.Common.computeStatColumns)

local u37 = Signals.createSignal({})
local u40 = Signals.createSignal(0)

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: SignalsReact (val), u37 (val), u40 (val), React (val), TeamEntryView (val), EntryView (val), View (val)
    -- types: a1: table
    local teamEntry = a1.teamEntry
    local players = teamEntry.players
    local v1 = SignalsReact.useSignalState(if not players then u37 else players.getAllData)
    local v2 = SignalsReact.useSignalState(if not players then u40 else players.getCount)
    local v3 = SignalsReact.useSignalBinding(teamEntry.order)
    local isNeutral = a1.isNeutral and (not a1.hasNonNeutralTeams or v2 == 0)

    if a1.isNeutral and v2 == 0 then
        return nil
    end

    local v4 = {}

    if not isNeutral then
        v4.TeamHeader = React.createElement(
            TeamEntryView,
            {
                name = teamEntry.name,
                color = teamEntry.color,
                order = teamEntry.order,
                teamStats = teamEntry.stats,
                statColumns = a1.statColumns,
                statWidth = a1.statWidth,
                rowHeight = a1.columnHeaderHeight,
            }
        )
    end

    if players then
        local createElement_2, v5, v6, v7, v8, v9
        local v10 = teamEntry.order(false)
        local UserId_2 = nil
        local v11 = (1 / 0)
        local v12 = a1

        for k in pairs(v1) do
            v5 = v12.leaderboardStore.getPlayerEntry(k, false)
            v6 = if not v5 then 0 else v5.order(false)
            v7 = false

            if v6 == v11 then
                v7 = false

                if UserId_2 ~= nil then
                    v7 = k.UserId < UserId_2
                end
            end

            if v6 < v11 or v7 then
                v11 = v6
                UserId_2 = k.UserId
            end
        end

        for k2 in pairs(v1) do
            v5 = ("Player_%*"):format(k2.UserId)
            createElement_2 = React.createElement
            v8 = {
                player = k2,
                leaderboardStore = v12.leaderboardStore,
                statColumns = v12.statColumns,
                statWidth = v12.statWidth,
                teamOrder = v10,
                onActivated = v12.onActivated,
                rowHeight = v12.rowHeight,
            }
            v9 = false

            if v12.localPlayer ~= nil then
                v9 = k2 == v12.localPlayer
            end

            v8.isCurrentUser = v9
            v8.rowRefForward = if k2.UserId ~= UserId_2 then nil else v12.firstRowRefForward
            v4[v5] = (createElement_2(EntryView, v8))
        end
    end

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = v3},
        v4
    )
end)