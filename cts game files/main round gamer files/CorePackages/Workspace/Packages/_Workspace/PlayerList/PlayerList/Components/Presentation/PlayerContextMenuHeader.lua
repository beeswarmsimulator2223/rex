-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlayerContextMenuHeader
-- Decompile time: 3.33 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local PlayerVerifiedBadge = require(Parent_2.Components.Presentation.PlayerVerifiedBadge)
local Constants = require(Parent_2.Common.Constants)

return React.memo(function(a1)
    -- Line: 14
    -- upvalues: React (val), Text (val), PlayerVerifiedBadge (val), View (val), Constants (val), Image (val)
    -- types: a1: table
    local header = a1.header
    local v1 = {
        DisplayNameText = React.createElement(
            Text,
            {
                tag = "shrink auto-xy text-title-medium text-wrap text-align-x-left text-truncate-end content-emphasis",
                LayoutOrder = 1,
                Text = header.displayName,
            }
        ),
    }

    if a1.player ~= nil then
        v1.VerifiedBadge = React.createElement(
            PlayerVerifiedBadge,
            {layoutOrder = 2, player = a1.player}
        )
    end

    return React.createElement(
        View,
        {
            tag = "row align-x-left align-y-center gap-medium size-full-1600 auto-y",
            LayoutOrder = a1.layoutOrder,
            selection = Constants.NOT_SELECTABLE,
        },
        {
            Avatar = React.createElement(
                View,
                {
                    tag = "size-1000-1000 radius-circle clip bg-shift-200",
                    LayoutOrder = 1,
                    testId = "player-context-menu-header-avatar",
                },
                {
                    Image = React.createElement(
                        Image,
                        {tag = "size-full radius-circle", Image = header.thumbnail or ""}
                    ),
                }
            ),
            NameColumn = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col align-x-left fill auto-y"},
                {
                    DisplayNameRow = React.createElement(
                        View,
                        {
                            tag = "row align-x-left align-y-center gap-xsmall size-full-0 auto-y",
                            LayoutOrder = 1,
                        },
                        v1
                    ),
                    Username = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
                            LayoutOrder = 2,
                            Text = header.username,
                        }
                    ),
                }
            ),
        }
    )
end)