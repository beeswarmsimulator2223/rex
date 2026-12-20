-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlatformEntryView
-- Decompile time: 9.11 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Text = (require(Parent.Foundation)).Text
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationService = game:GetService("LocalizationService")
local NumberLocalization = require(Parent.Localization).NumberLocalization
local Constants = require(Parent_2.Common.Constants)
local FormatStatString = require(Parent_2.Common.FormatStatString)
local LeaderboardRowShell = require(Parent_2.Components.Presentation.LeaderboardRowShell)
local LeaderboardTextCell = require(Parent_2.Components.Presentation.LeaderboardTextCell)
local PeopleCell = require(Parent_2.Components.Presentation.PeopleCell)
local FFlagPlayerListPlatformLeaderboardAbbreviateScores = require(Parent_2.Flags.FFlagPlayerListPlatformLeaderboardAbbreviateScores)
local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)
local u61 = Signals.createSignal(nil)
local u67 = game:DefineFastString("PlatformLeaderboardUnrankedLabel", "100+")
local u70 = Signals.createSignal(nil)

local function formatScoreCell(a1)
    -- Line: 35
    -- upvalues: FFlagPlayerListPlatformLeaderboardAbbreviateScores (val), FormatStatString (val)
    -- upvalues: NumberLocalization (val), LocalizationService (val)
    -- types: a1: number?
    if FFlagPlayerListPlatformLeaderboardAbbreviateScores then
        return FormatStatString(a1)
    end

    if a1 == nil then
        return "-"
    end

    return NumberLocalization.localize(a1, LocalizationService.RobloxLocaleId)
end

local function formatRankCell(a1) -- Line: 45; upvalues: u67 (val); types: a1: number?
    if a1 ~= nil then
        return (tostring(a1))
    end

    return u67
end

local function rankToLayoutOrder(a1) -- Line: 49; types: a1: number?
    if a1 ~= nil then
        return a1
    end

    return 1000000
end

return React.memo(function(a1)
    -- Line: 72
    -- upvalues: SignalsReact (val), u61 (val), u70 (val), React (val), formatScoreCell (val), formatRankCell (val)
    -- upvalues: rankToLayoutOrder (val), Constants (val), LeaderboardRowShell (val)
    -- upvalues: FFlagPlayerListContrastingTeamText (val), Text (val), LeaderboardTextCell (val), PeopleCell (val)
    -- types: a1: table
    local u3 = a1.isHeader == true
    local u11 = SignalsReact.useSignalBinding(a1.scoreGetter or u61)
    local u19 = SignalsReact.useSignalBinding(a1.rankGetter or u70)
    local scoreLabel = a1.scoreLabel
    local v1 = {u3, u11, scoreLabel}
    local v2 = React.useMemo(
        function() -- Line: 79; upvalues: u3 (val), scoreLabel (val), u11 (val), formatScoreCell (upval)
            if u3 then
                return scoreLabel or "-"
            end

            return u11:map(formatScoreCell)
        end,
        v1
    )
    local rankHeaderText = a1.rankHeaderText
    local v3 = {u3, u19, rankHeaderText}
    v1 = React.useMemo(
        function() -- Line: 87; upvalues: u3 (val), rankHeaderText (val), u19 (val), formatRankCell (upval)
            if u3 then
                return rankHeaderText or "Rank"
            end

            return u19:map(formatRankCell)
        end,
        v3
    )
    local v4 = if not u3 then a1.displayName or "-" else a1.peopleHeaderText or "People"
    local useMemo_3 = React.useMemo
    local v5 = {a1.layoutOrder, u19}
    v3 = useMemo_3(
        function() -- Line: 96; upvalues: a1 (val), u19 (val), rankToLayoutOrder (upval)
            if a1.layoutOrder ~= nil then
                return a1.layoutOrder
            end

            return u19:map(rankToLayoutOrder)
        end,
        v5
    )
    local rowHeight = a1.rowHeight
        or (if not u3 then Constants.PLATFORM_ROW_HEIGHT else Constants.PLATFORM_HEADER_HEIGHT)
    local rankWidth = a1.rankWidth or Constants.PLATFORM_RANK_WIDTH
    local scoreWidth = a1.scoreWidth or Constants.PLATFORM_SCORE_WIDTH
    local createElement = React.createElement
    local v6 = {rowHeight = rowHeight, layoutOrder = v3}
    local v7 = false

    if a1.isViewer == true then
        v7 = a1.highlightViewerRow ~= false
    end

    v6.isHighlighted = v7
    v6.showDivider = a1.showDivider == true
    v6.flexTag = Constants.PLATFORM_ROW_FLEX_TAG
    v7 = {}
    local v8 = if not FFlagPlayerListContrastingTeamText then
        React.createElement(
            LeaderboardTextCell,
            {
                layoutOrder = 1,
                text = v1,
                width = rankWidth,
                rowHeight = rowHeight,
                textTag = if not u3 then
                    "size-full text-body-small text-align-x-left content-default"
                else
                    "size-full text-caption-small text-align-x-left content-muted",
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                Text = v1,
                Size = UDim2.fromOffset(rankWidth, rowHeight),
                tag = {
                    ["text-align-x-left clip"] = true,
                    ["text-caption-small content-muted"] = u3,
                    ["text-body-small content-default"] = not u3,
                },
            }
        )
    v7.RankCell = v8
    v7.PeopleCell = React.createElement(
        PeopleCell,
        {
            layoutOrder = 2,
            displayName = v4,
            textTag = if not u3 then nil else "size-full text-caption-small text-align-x-left content-muted",
            truncate = not u3,
        }
    )
    v8 = if not FFlagPlayerListContrastingTeamText then
        React.createElement(
            LeaderboardTextCell,
            {
                layoutOrder = 3,
                text = v2,
                width = scoreWidth,
                rowHeight = rowHeight,
                textTag = if not u3 then
                    "size-full text-body-small text-align-x-right content-default"
                else
                    "size-full text-caption-small text-align-x-right content-muted",
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 3,
                Text = v2,
                Size = UDim2.fromOffset(scoreWidth, rowHeight),
                tag = {
                    ["text-align-x-right clip"] = true,
                    ["text-caption-small content-muted"] = u3,
                    ["text-body-small content-default"] = not u3,
                },
            }
        )
    v7.ScoreCell = v8

    return createElement(LeaderboardRowShell, v6, v7)
end)