-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.UnfilteredThreads.ConversationTypeCell
-- Decompile time: 11.54 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local BaseCell = require(AppChat.Components.Cells.BaseCell)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local u42 = {
    bodyText = "Placeholder body",
    iconCellWidth = 30,
    shouldShowIcon = true,
    cellHeight = 28,
    iconSize = IconSize.Small,
}

function u42.onIconActivated() -- Line: 39
end

return function(a1)
    -- Line: 44
    -- upvalues: Cryo (val), u42 (val), useStyle (val), useTokens (val), useIsInExperience (val), React (val)
    -- upvalues: BaseCell (val), Foundation (val), IconButton (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u42, a1)
    local v1 = useStyle()
    local v2 = u6.style or v1
    local Theme = v2.Theme
    local Size_300 = v2.Tokens.Size.Size_300
    local v3 = useTokens()
    local v4 = useIsInExperience()
    local v5, u23 = React.useBinding(0)
    local v6 = React.useCallback(
        function(a1) -- Line: 53; upvalues: u23 (val); types: a1: userdata
            u23(a1.AbsoluteSize.X)
        end,
        {}
    )
    local createElement = React.createElement
    local v7 = {
        Selectable = false,
        isDisabled = true,
        showDivider = false,
        Size = UDim2.new(1, 0, 0, u6.cellHeight),
    }
    local Color3 = if not v4 then
        Theme.BackgroundDefault.Color
    else
        v3.Color.None.Color3
    v7.BackgroundColor3 = Color3
    local Transparency = if not v4 then
        v2.Theme.BackgroundDefault.Transparency
    else
        v3.Color.None.Transparency
    v7.BackgroundTransparency = Transparency
    v7.LayoutOrder = u6.layoutOrder
    v7.dividerColor3 = Theme.Divider.Color
    v7.dividerTransparency = Theme.Divider.Transparency

    return createElement(
        BaseCell,
        v7,
        {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, Size_300),
                    PaddingRight = UDim.new(0, Size_300),
                }
            ),
            Content = React.createElement(
                Foundation.View,
                {tag = "row size-full align-y-center", onAbsoluteSizeChanged = v6},
                {
                    Text = React.createElement(
                        Foundation.Text,
                        {
                            LayoutOrder = 1,
                            tag = "size-0-full auto-x content-emphasis text-align-x-left text-title-large text-truncate-end",
                            Text = u6.bodyText,
                            sizeConstraint = {
                                MaxSize = v5:map(function(a1) -- Line: 82; upvalues: u6 (val); types: a1: number
                                    local v1 = a1
                                        - (if not u6.shouldShowIcon then 0 else u6.iconCellWidth)
                                    return Vector2.new(if not (v1 > 0) then (1 / 0) else v1, (1 / 0))
                                end),
                            },
                        }
                    ),
                    InfoIcon = if not u6.shouldShowIcon then
                        nil
                    else
                        React.createElement(
                            IconButton,
                            {
                                backgroundTransparency = 1,
                                layoutOrder = 2,
                                icon = u6.iconImage,
                                iconColor3 = Theme.IconDefault.Color,
                                iconSize = u6.iconSize,
                                iconTransparency = Theme.IconDefault.Transparency,
                                size = UDim2.fromOffset(u6.iconCellWidth, u6.iconCellWidth),
                                onActivated = u6.onIconActivated,
                            }
                        ),
                }
            ),
        }
    )
end