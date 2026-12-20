-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UserPicker.PickedUserRow
-- Decompile time: 3.03 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useUserProfileInfo = require(script.Parent.useUserProfileInfo)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local IconButton = Foundation.IconButton
local List = Foundation.List
local Loading = Foundation.Loading
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local AccessoryType = Foundation.Enums.AccessoryType

return function(a1)
    -- Line: 35
    -- upvalues: useUserProfileInfo (val), useLocalization (val), LocalizationStrings (val), useTokens (val)
    -- upvalues: React (val), View (val), Loading (val), IconSize (val), IconButton (val), IconName (val), List (val)
    -- upvalues: AccessoryType (val)
    -- types: a1: table
    local v1 = useUserProfileInfo(a1.userId)
    local v2 = useLocalization({
        unknownUser = LocalizationStrings.PRIVATE_INVITES_UNKNOWN_USER,
        username = {LocalizationStrings.USER_PICKER_USERNAME, USERNAME = v1.username},
    })
    local unknownUser = v2.unknownUser
    local username = v2.username
    local Size_1000 = useTokens().Size.Size_1000

    return React.createElement(
        List.Item,
        {
            LayoutOrder = a1.LayoutOrder,
            leading = {type = AccessoryType.Avatar, userId = a1.userId},
            title = if v1.displayName == "" then unknownUser else v1.displayName,
            description = username,
            trailing = if not a1.isRemoving then
                React.createElement(
                    IconButton,
                    {
                        icon = IconName.TrashCan,
                        onActivated = function() -- Line: 65; upvalues: a1 (val)
                            a1.onRemove(a1.userId)
                        end,
                        testId = ("%*-remove"):format(a1.testId),
                    }
                )
            else
                React.createElement(
                    View,
                    {
                        tag = "align-x-center align-y-center",
                        Size = UDim2.fromOffset(Size_1000, Size_1000),
                        testId = ("%*-removing"):format(a1.testId),
                    },
                    {
                        Spinner = React.createElement(
                            Loading,
                            {size = IconSize.Small}
                        ),
                    }
                ),
            testId = a1.testId,
        }
    )
end