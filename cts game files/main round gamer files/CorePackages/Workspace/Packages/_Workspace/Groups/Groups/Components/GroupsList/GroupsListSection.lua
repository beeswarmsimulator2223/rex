-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.GroupsListSection
-- Decompile time: 2.49 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

require(Groups.Common.Types)

local GroupListItem = require(script.Parent.GroupListItem)

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: React (val), Text (val), View (val), GroupListItem (val)
    -- types: a1: table
    local v1, v2

    if #a1.groups == 0 then
        return nil
    end

    local v3 = {}
    local v4 = false

    if a1.heading and a1.heading ~= "" then
        v3.Heading = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "content-default text-align-x-left size-full-0 auto-y text-title-large",
                Text = a1.heading,
            }
        )
    end

    local v5 = a1

    for i, v in ipairs(a1.groups) do
        v1 = not v5.visibleIds or v5.visibleIds[v.id] == true
        v4 = v4 or v1
        v2 = ("Group_%*"):format(v.id)
        v3[v2] = (React.createElement(
            View,
            {
                Visible = v1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = i + 1,
            },
            {
                Item = React.createElement(
                    GroupListItem,
                    {
                        group = v,
                        slot = v5.slot,
                        layoutOrder = i + 1,
                        showRank = v5.showRank,
                        showMemberCount = v5.showMemberCount,
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col gap-small",
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v5.layoutOrder,
            Visible = v4,
        },
        v3
    )
end)