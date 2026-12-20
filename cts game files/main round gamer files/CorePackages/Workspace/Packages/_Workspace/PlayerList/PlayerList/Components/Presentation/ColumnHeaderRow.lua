-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.ColumnHeaderRow
-- Decompile time: 7.57 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Text = (require(Parent.Foundation)).Text
local LeaderboardRowShell = require(Parent_2.Components.Presentation.LeaderboardRowShell)
local PeopleCell = require(Parent_2.Components.Presentation.PeopleCell)
local LeaderboardTextCell = require(Parent_2.Components.Presentation.LeaderboardTextCell)
local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)

require(Parent_2.Common.computeStatColumns)

local GameTextTranslatorContext = require(Parent_2.Common.GameTextTranslatorContext)
local getPeopleHeaderLabel = require(Parent_2.Common.getPeopleHeaderLabel)
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: FFlagPlayerListLocalizeGameText (val), React (val), GameTextTranslatorContext (val)
    -- upvalues: getPeopleHeaderLabel (val), PeopleCell (val), FFlagPlayerListContrastingTeamText (val), Text (val)
    -- upvalues: LeaderboardTextCell (val), LeaderboardRowShell (val)
    -- types: a1: table
    local createElement_3, createElement_4, name_2, name_4, v1, v2
    local v3 = if not FFlagPlayerListLocalizeGameText then
        nil
    else
        React.useContext(GameTextTranslatorContext)
    local v4 = if not FFlagPlayerListLocalizeGameText then "People" else getPeopleHeaderLabel()
    local statColumns = a1.statColumns or {}
    local v5 = {
        PeopleHeader = React.createElement(
            PeopleCell,
            {
                layoutOrder = 1,
                textTag = "size-full text-caption-small text-align-x-left content-emphasis",
                displayName = v4,
            }
        ),
    }
    local v6 = a1

    for i, v in ipairs(statColumns) do
        if not FFlagPlayerListContrastingTeamText then
            v1 = ("StatHeader_%*"):format(v.name)
            createElement_4 = React.createElement
            v2 = {textTag = "size-full text-caption-small text-align-x-left content-emphasis"}
            name_4 = if not v3 then v.name else v3(v.name)
            v2.text = name_4
            v2.width = v6.statWidth
            v2.rowHeight = v6.headerHeight
            v2.layoutOrder = i + 1
            v5[v1] = (createElement_4(LeaderboardTextCell, v2))
        else
            v1 = ("StatHeader_%*"):format(v.name)
            createElement_3 = React.createElement
            v2 = {tag = "text-caption-small text-align-x-left clip content-emphasis"}
            name_2 = if not v3 then v.name else v3(v.name)
            v2.Text = name_2
            v2.Size = UDim2.fromOffset(v6.statWidth, v6.headerHeight)
            v2.LayoutOrder = i + 1
            v5[v1] = (createElement_3(Text, v2))
        end
    end

    return React.createElement(
        LeaderboardRowShell,
        {rowHeight = v6.headerHeight, layoutOrder = v6.layoutOrder},
        v5
    )
end)