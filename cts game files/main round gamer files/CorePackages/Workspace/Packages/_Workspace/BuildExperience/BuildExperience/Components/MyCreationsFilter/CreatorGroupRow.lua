-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsFilter.CreatorGroupRow
-- Decompile time: 2.11 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useAssetFetchStatus = (require(Parent.RoactUtils)).Hooks.useAssetFetchStatus
local Icon = Foundation.Icon
local List = Foundation.List
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ListItemInputType = Foundation.Enums.ListItemInputType

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), useAssetFetchStatus (val), React (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: List (val), ListItemInputType (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useAssetFetchStatus(a1.icon)

    return React.createElement(
        List.Item,
        {
            LayoutOrder = a1.LayoutOrder,
            leading = {
                iconName = if v2 ~= Enum.AssetFetchStatus.Loading then
                    if v2 == Enum.AssetFetchStatus.Failure then
                        IconName.ImageCircleSlash
                    else
                        if v2 ~= Enum.AssetFetchStatus.TimedOut then
                            a1.icon
                        else
                            IconName.ImageCircleSlash
                else
                    IconName.Clock,
            },
            title = a1.name,
            trailing = if not a1.isSelected then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        name = IconName.CheckLarge,
                        size = IconSize.Medium,
                        style = v1.Color.Content.Emphasis,
                    }
                ),
            onActivated = a1.onActivated,
            input = ListItemInputType.None,
            testId = a1.testId,
        }
    )
end