-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PeopleCell
-- Decompile time: 1.82 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local PlayerBadgeGroup = require(Parent_2.Components.Presentation.PlayerBadgeGroup)

return React.memo(function(a1)
    -- Line: 23
    -- upvalues: React (val), Text (val), PlayerBadgeGroup (val), View (val)
    -- types: a1: table
    local textTag = a1.textTag
        or (if not a1.truncate then
            "auto-xy text-body-small text-align-x-left content-default"
        else
            "text-body-small text-align-x-left content-default text-truncate-end shrink auto-xy")
    local v1 = {
        NameText = React.createElement(
            Text,
            {LayoutOrder = 1, Text = a1.displayName, tag = textTag}
        ),
    }

    if a1.player then
        v1.Badge = React.createElement(
            PlayerBadgeGroup,
            {layoutOrder = 2, player = a1.player}
        )
    end

    return React.createElement(
        View,
        {
            tag = "row align-x-left align-y-center fill size-0-full clip gap-medium",
            LayoutOrder = a1.layoutOrder,
        },
        v1
    )
end)