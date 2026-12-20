-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.PrivateInvitesManagementView
-- Decompile time: 2.54 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PickedUserList = require(BuildExperience.Components.UserPicker.PickedUserList)
local Badge = Foundation.Badge
local List = Foundation.List
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 33
    -- upvalues: React (val), List (val), View (val), Text (val), Badge (val), PickedUserList (val)
    -- types: a1: table
    local v1 = a1.testId or "private-invites-management"
    local isInviteDisabled = a1.isInviteDisabled
    local v2 = React.createElement(
        List.Item,
        {
            LayoutOrder = 1,
            title = a1.inviteButtonText,
            onActivated = if not isInviteDisabled then a1.onOpenInvitePicker else nil,
            testId = ("%*-invite-button"):format(v1),
        }
    )

    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = v1},
        {
            Header = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row align-y-center gap-small size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "fill auto-y text-title-large text-align-x-left content-default",
                            Text = a1.title,
                        }
                    ),
                    Count = React.createElement(
                        Badge,
                        {
                            LayoutOrder = 2,
                            text = a1.countText,
                            testId = ("%*-count"):format(v1),
                        }
                    ),
                }
            ),
            Body = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
                    Text = a1.subtitle,
                }
            ),
            Table = React.createElement(
                PickedUserList,
                {
                    layoutOrder = 4,
                    userIds = a1.userIds,
                    onRemove = a1.onRemove,
                    removingUserIds = a1.removingUserIds,
                    header = if not isInviteDisabled then
                        v2
                    else
                        React.createElement(
                            "CanvasGroup",
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                GroupTransparency = 0.5,
                                Size = UDim2.new(1, 0, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                            },
                            {Item = v2}
                        ),
                    testId = ("%*-list"):format(v1),
                }
            ),
        }
    )
end