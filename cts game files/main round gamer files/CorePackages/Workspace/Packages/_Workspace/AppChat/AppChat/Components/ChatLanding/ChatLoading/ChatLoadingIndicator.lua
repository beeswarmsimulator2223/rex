-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLoading.ChatLoadingIndicator
-- Decompile time: 4.85 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local withStyle = require(Parent.UIBlox).Style.withStyle
local LoadingAvatar = require(script.Parent.LoadingAvatar)
local TextPlaceholders = require(script.Parent.TextPlaceholders)
local v1 = Roact.PureComponent:extend("ChatLoadingIndicator")
v1.defaultProps = {cellHeight = 64, avatarCellWidth = 60}

function v1.init(a1) -- Line: 19; upvalues: withStyle (val), Roact (val), LoadingAvatar (val), TextPlaceholders (val)
    function a1.singleConversationPlaceholder(a1_2, a2)
        -- Line: 20
        -- upvalues: withStyle (upval), Roact (upval), a1 (val), LoadingAvatar (upval), TextPlaceholders (upval)
        return withStyle(function(a1_3)
            -- Line: 21
            -- upvalues: Roact (upval), a1_2 (val), a1 (upval), LoadingAvatar (upval), TextPlaceholders (upval)
            -- upvalues: a2 (val)
            return Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = a1_2,
                    Size = UDim2.new(1, 0, 0, a1.props.cellHeight),
                    BackgroundTransparency = a1_3.Tokens.Color.None.Transparency,
                    BackgroundColor3 = a1_3.Theme.BackgroundDefault.Color,
                },
                {
                    UIList = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                        }
                    ),
                    Padding = Roact.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, 0), PaddingTop = UDim.new(0, 4)}
                    ),
                    Content = Roact.createElement(
                        "Frame",
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, -1),
                        },
                        {
                            UIList = Roact.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    FillDirection = Enum.FillDirection.Horizontal,
                                }
                            ),
                            avatar = Roact.createElement(
                                LoadingAvatar,
                                {
                                    LayoutOrder = 1,
                                    avatarImage = a1.props.avatarImage,
                                    cellWidth = a1.props.avatarCellWidth,
                                    cellHeight = a1.props.cellHeight,
                                }
                            ),
                            textPlaceholders = Roact.createElement(
                                TextPlaceholders,
                                {
                                    LayoutOrder = 2,
                                    avatarCellWidth = a1.props.avatarCellWidth,
                                }
                            ),
                        }
                    ),
                    bottomLineContainer = not a2
                        and Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 2,
                                BackgroundTransparency = 1,
                                ZIndex = 2,
                                ClipsDescendants = true,
                                Size = UDim2.new(1, 0, 0, 1),
                            },
                            {
                                Padding = Roact.createElement(
                                    "UIPadding",
                                    {
                                        PaddingLeft = UDim.new(0, a1.props.avatarCellWidth),
                                    }
                                ),
                                bottomLine = Roact.createElement(
                                    "Frame",
                                    {
                                        BorderSizePixel = 0,
                                        BackgroundColor3 = a1_3.Theme.Divider.Color,
                                        Transparency = a1_3.Theme.Divider.Transparency,
                                        Size = UDim2.new(1, 0, 1, 0),
                                    }
                                ),
                            }
                        ),
                }
            )
        end)
    end

    function a1.allConversationPlaceholdersList() -- Line: 78; upvalues: Roact (upval), a1 (val)
        local v1 = {
            UIList = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
        }
        table.insert(v1, (a1.singleConversationPlaceholder(1, false)))
        table.insert(v1, (a1.singleConversationPlaceholder(2, false)))
        table.insert(v1, (a1.singleConversationPlaceholder(3, true)))

        return v1
    end
end

function v1.render(a1) -- Line: 92; upvalues: withStyle (val), Roact (val)
    local pageBackgroundTransparency = a1.props.pageBackgroundTransparency
    return withStyle(function(a1_2) -- Line: 94; upvalues: Roact (upval), pageBackgroundTransparency (val), a1 (val)
        return Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
                BackgroundTransparency = if pageBackgroundTransparency == nil then
                    a1_2.Tokens.Color.None.Transparency
                else
                    pageBackgroundTransparency,
            },
            a1.allConversationPlaceholdersList()
        )
    end)
end

return v1