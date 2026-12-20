-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.TeamEntryView
-- Decompile time: 13.33 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

require(Parent.LeaderboardStore)

local StatCell = require(Parent_2.Components.Presentation.StatCell)
local Constants = require(Parent_2.Common.Constants)

require(Parent_2.Common.computeStatColumns)

local GameTextTranslatorContext = require(Parent_2.Common.GameTextTranslatorContext)
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)
local usePreferredTransparencyBinding = require(Parent_2.Hooks.usePreferredTransparencyBinding)
local getContrastingContentStyle = require(Parent_2.Common.getContrastingContentStyle)
local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local ROW_FLEX_TAG = Constants.ROW_FLEX_TAG
local TEAM_LAYOUT_MULTIPLIER = Constants.TEAM_LAYOUT_MULTIPLIER

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: FFlagPlayerListLocalizeGameText (val), React (val), GameTextTranslatorContext (val), SignalsReact (val)
    -- upvalues: FFlagPlayerListContrastingTeamText (val), usePreferences (val), usePreferredTransparencyBinding (val)
    -- upvalues: useTokens (val), getContrastingContentStyle (val), Signals (val), TEAM_LAYOUT_MULTIPLIER (val)
    -- upvalues: Text (val), View (val), StatCell (val), Constants (val), ROW_FLEX_TAG (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local u6 = if not FFlagPlayerListLocalizeGameText then
        nil
    else
        React.useContext(GameTextTranslatorContext)
    local u11 = SignalsReact.useSignalBinding(a1.name)

    if not FFlagPlayerListLocalizeGameText then
        v2 = u11
    else
        v3 = {u6, u11}
        v2 = React.useMemo(
            function() -- Line: 47; upvalues: u6 (val), u11 (val)
                if u6 then
                    return (u11:map(u6))
                end

                return u11
            end,
            v3
        )
    end

    local u203 = SignalsReact.useSignalBinding(a1.color)
    v3 = if not FFlagPlayerListContrastingTeamText then nil else usePreferences()
    local preferredTransparency = if not v3 then
        nil
    else
        if v3.preferredTransparency == nil then 1 else v3.preferredTransparency
    local u218 = if not FFlagPlayerListContrastingTeamText then usePreferredTransparencyBinding() else nil
    local u179 = if not FFlagPlayerListContrastingTeamText then nil else useTokens()

    if not FFlagPlayerListContrastingTeamText then
        v4 = nil
    else
        local v5 = {u203, preferredTransparency, u179}
        v4 = React.useMemo(
            function()
                -- Line: 62
                -- upvalues: u179 (val), u203 (val), getContrastingContentStyle (upval), preferredTransparency (val)
                local OverMedia_200 = u179.Color.OverMedia.OverMedia_200
                return u203:map(function(a1)
                    -- Line: 64
                    -- upvalues: getContrastingContentStyle (upval), OverMedia_200 (val), preferredTransparency (upval)
                    -- upvalues: u179 (upval)
                    -- types: a1: userdata
                    return getContrastingContentStyle(
                        a1,
                        0.5,
                        {
                            Color3 = OverMedia_200.Color3,
                            Transparency = OverMedia_200.Transparency * preferredTransparency,
                        },
                        u179.DarkMode.Content.Emphasis,
                        u179.LightMode.Content.Emphasis
                    )
                end)
            end,
            v5
        )
    end

    local rowHeight = a1.rowHeight
    local useMemo_3 = React.useMemo
    local v6 = {a1.order, a1.layoutOrder}
    local v7 = SignalsReact.useSignalBinding(
        (useMemo_3(
            function() -- Line: 74; upvalues: Signals (upval), a1 (val), TEAM_LAYOUT_MULTIPLIER (upval)
                return Signals.createComputed(function(a1_2)
                    -- Line: 75
                    -- upvalues: a1 (upval), TEAM_LAYOUT_MULTIPLIER (upval)
                    if a1.order then
                        return (a1.order(a1_2)) * TEAM_LAYOUT_MULTIPLIER
                    end

                    return a1.layoutOrder or 0
                end)
            end,
            v6
        ))
    )
    v6 = {}
    local v8 = if not FFlagPlayerListContrastingTeamText then
        React.createElement(
            View,
            {LayoutOrder = 1, tag = "fill size-0-full clip"},
            {
                Label = React.createElement(
                    Text,
                    {tag = "size-full text-label-small text-align-x-left content-emphasis", Text = v2}
                ),
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "fill size-0-full text-label-small text-align-x-left clip",
                Text = v2,
                textStyle = v4,
            }
        )
    v6.NameLabel = v8

    if a1.statColumns then
        local v9, v10

        for i, v in ipairs(a1.statColumns) do
            v9 = if not a1.teamStats then nil else a1.teamStats.getData(v.name, false)
            v10 = ("TeamStat_%*"):format(v.name)
            v6[v10] = (React.createElement(
                StatCell,
                {
                    statName = v.name,
                    playerStat = v9,
                    statWidth = a1.statWidth,
                    rowHeight = rowHeight,
                    layoutOrder = i + 1,
                    textTag = if not FFlagPlayerListContrastingTeamText then "text-label-small content-emphasis" else nil,
                    fontStyle = if not FFlagPlayerListContrastingTeamText then nil else u179.Typography.LabelSmall,
                    textStyle = v4,
                }
            ))
        end
    end

    if not FFlagPlayerListContrastingTeamText then
        v1 = {u203, u218}
        v8 = React.useMemo(
            function() -- Line: 125; upvalues: React (upval), u203 (val), u218 (val)
                return React.joinBindings({color = u203, pt = u218}):map(function(a1) -- Line: 129
                    return {Color3 = a1.color, Transparency = 0.5 * a1.pt}
                end)
            end,
            v1
        )
    else
        v1 = {u203}
        v8 = React.useMemo(
            function() -- Line: 120; upvalues: u203 (val)
                return u203:map(function(a1) -- Line: 121; types: a1: userdata
                    return {Transparency = 0.5, Color3 = a1}
                end)
            end,
            v1
        )
    end

    if FFlagPlayerListContrastingTeamText then
        return React.createElement(
            View,
            {
                testId = "team-entry-view",
                Size = UDim2.new(1, 0, 0, rowHeight),
                backgroundStyle = v8,
                LayoutOrder = v7,
                selection = Constants.NOT_SELECTABLE,
                tag = ROW_FLEX_TAG,
            },
            v6
        )
    end

    return React.createElement(
        View,
        {
            testId = "team-entry-view",
            Size = UDim2.new(1, 0, 0, rowHeight),
            backgroundStyle = v8,
            LayoutOrder = v7,
            selection = Constants.NOT_SELECTABLE,
        },
        {
            RowContent = React.createElement(
                View,
                {tag = ("size-full %*"):format(ROW_FLEX_TAG)},
                v6
            ),
        }
    )
end)