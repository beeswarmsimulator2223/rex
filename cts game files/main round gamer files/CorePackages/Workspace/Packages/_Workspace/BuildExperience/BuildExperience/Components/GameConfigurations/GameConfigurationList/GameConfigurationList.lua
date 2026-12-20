-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.GameConfigurationList.GameConfigurationList
-- Decompile time: 12.54 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagBuildExperienceConfigurationRowTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local Icon = Foundation.Icon
local List = Foundation.List
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize

local function GameConfigurationListItem(a1)
    -- Line: 50
    -- upvalues: FFlagBuildExperienceConfigurationRowTelemetry (val), React (val), Icon (val), IconSize (val)
    -- upvalues: List (val)
    -- types: a1: table
    local row = a1.row
    local v1 = row.isDisabled == true
    local onActivated = row.onActivated
    local onRowActivated = if not FFlagBuildExperienceConfigurationRowTelemetry then
        nil
    else
        a1.onRowActivated
    local id = row.id
    local v2 = {
        onActivated,
        onRowActivated,
        if not FFlagBuildExperienceConfigurationRowTelemetry then nil else id,
    }
    local v3 = React.useCallback(
        function()
            -- Line: 57
            -- upvalues: FFlagBuildExperienceConfigurationRowTelemetry (upval), onRowActivated (val), id (val)
            -- upvalues: onActivated (val)
            if FFlagBuildExperienceConfigurationRowTelemetry and onRowActivated ~= nil then
                onRowActivated(id)
            end

            if onActivated ~= nil then
                onActivated()
            end
        end,
        v2
    )
    local v4 = if not row.trailingIcon then
        nil
    else
        React.createElement(
            Icon,
            {
                tag = "auto-xy content-default",
                name = row.trailingIcon,
                size = IconSize.Large,
                testId = ("%*-trailing-icon"):format(a1.testId),
            }
        )
    local createElement_2 = React.createElement
    local Item = List.Item
    local v5 = {
        LayoutOrder = a1.LayoutOrder,
        title = row.title,
        description = row.description,
        trailing = v4,
    }
    v5.onActivated = if onActivated == nil then nil else if v1 then nil else v3
    v5.testId = a1.testId
    v2 = createElement_2(Item, v5)

    if v1 then
        return React.createElement(
            "CanvasGroup",
            {
                BackgroundTransparency = 1,
                GroupTransparency = 0.5,
                LayoutOrder = a1.LayoutOrder,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {Item = v2}
        )
    end

    return v2
end

return function(a1)
    -- Line: 107
    -- upvalues: React (val), GameConfigurationListItem (val), FFlagBuildExperienceConfigurationRowTelemetry (val)
    -- upvalues: View (val), Text (val), FFlagBuildExperienceSuggestedContentRating (val), List (val), InputSize (val)
    -- types: a1: table
    local u2 = a1.testId or "game-configuration-list"
    local useMemo = React.useMemo
    local v1 = {}
    local rows = a1.rows
    local onRowActivated = if not FFlagBuildExperienceConfigurationRowTelemetry then
        nil
    else
        a1.onRowActivated
    v1[1] = rows
    v1[2] = u2
    v1[3] = onRowActivated
    local v2 = useMemo(
        function()
            -- Line: 110
            -- upvalues: a1 (val), React (upval), GameConfigurationListItem (upval)
            -- upvalues: FFlagBuildExperienceConfigurationRowTelemetry (upval), u2 (val)
            local createElement, id, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1.rows, v3, v4 do
                id = j.id
                createElement = React.createElement
                v1 = {
                    LayoutOrder = i,
                    row = j,
                    onRowActivated = if not FFlagBuildExperienceConfigurationRowTelemetry then nil else a1.onRowActivated,
                    testId = ("%*-row-%*"):format(u2, j.id),
                }
                v2[id] = (createElement(GameConfigurationListItem, v1))
            end

            return v2
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = u2}
    local v4 = {
        Header = React.createElement(
            View,
            {LayoutOrder = 1, tag = "col gap-xsmall size-full-0 auto-y"},
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-title-large text-align-x-left content-default",
                        Text = a1.title,
                        testId = ("%*-title"):format(u2),
                    }
                ),
                Body = if not a1.body then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                            Text = a1.body,
                            testId = ("%*-body"):format(u2),
                        }
                    ),
            }
        ),
        BeforeRows = if not FFlagBuildExperienceSuggestedContentRating then nil else a1.beforeRows,
    }
    local createElement_5 = React.createElement
    local Root = List.Root
    local v5 = {
        isContained = true,
        LayoutOrder = if not FFlagBuildExperienceSuggestedContentRating then
            2
        else
            if a1.beforeRows == nil then 2 else 3,
    }
    v5.hasDivider = {hasDivider = true, isInset = false}
    v5.size = InputSize.Medium
    v4.Rows = createElement_5(Root, v5, v2)

    return createElement(View, v3, v4)
end