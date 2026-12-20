-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.SuccessModal.AccountUpgradeIdentityHeader
-- Decompile time: 3.61 ms

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Avatar = Foundation.Avatar
local Text = Foundation.Text
local View = Foundation.View
local AvatarSize = Foundation.Enums.AvatarSize

return function(a1)
    -- Line: 20
    -- upvalues: React (val), View (val), Avatar (val), AvatarSize (val), Text (val)
    -- types: a1: table
    local displayName = a1.displayName

    if displayName == nil or displayName == "" then
        displayName = a1.username
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-medium size-full-0 auto-y",
            testId = "account-upgrade-identity-header",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Avatar = React.createElement(
                Avatar,
                {
                    LayoutOrder = 1,
                    testId = "account-upgrade-identity-avatar",
                    userId = a1.userId,
                    size = AvatarSize.Pictogram,
                }
            ),
            Credentials = React.createElement(
                View,
                {tag = "col align-x-center gap-xsmall size-full-0 auto-y", LayoutOrder = 2},
                {
                    DisplayName = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-default",
                            LayoutOrder = 1,
                            testId = "account-upgrade-display-name",
                            Text = displayName,
                        }
                    ),
                    Username = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-label-medium text-wrap text-align-x-center content-muted",
                            LayoutOrder = 2,
                            testId = "account-upgrade-username",
                            Text = ("@%*"):format(a1.username),
                        }
                    ),
                }
            ),
        }
    )
end