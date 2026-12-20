-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.StatCell
-- Decompile time: 4.21 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Text = (require(Parent.Foundation)).Text
local LeaderboardTextCell = require(script.Parent.LeaderboardTextCell)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.LeaderboardStore)

local FormatStatString = require(Parent_2.Common.FormatStatString)
local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: React (val), Signals (val), FormatStatString (val), SignalsReact (val)
    -- upvalues: FFlagPlayerListContrastingTeamText (val), Text (val), LeaderboardTextCell (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.playerStat}
    local v2 = SignalsReact.useSignalBinding(
        (useMemo(
            function() -- Line: 34; upvalues: Signals (upval), a1 (val), FormatStatString (upval)
                return Signals.createComputed(function(a1_2)
                    -- Line: 35
                    -- upvalues: a1 (upval), FormatStatString (upval)
                    if a1.playerStat then
                        return FormatStatString((a1.playerStat(a1_2)))
                    end

                    return "-"
                end)
            end,
            v1
        ))
    )

    if FFlagPlayerListContrastingTeamText then
        return React.createElement(
            Text,
            {
                tag = "text-align-x-left text-truncate-end clip",
                Text = v2,
                Size = UDim2.fromOffset(a1.statWidth, a1.rowHeight),
                LayoutOrder = a1.layoutOrder,
                fontStyle = a1.fontStyle,
                textStyle = a1.textStyle,
            }
        )
    end

    return React.createElement(
        LeaderboardTextCell,
        {
            text = v2,
            width = a1.statWidth,
            rowHeight = a1.rowHeight,
            layoutOrder = a1.layoutOrder,
            textTag = ("size-full text-align-x-left text-truncate-end %*"):format(a1.textTag or "text-body-small content-default"),
        }
    )
end)