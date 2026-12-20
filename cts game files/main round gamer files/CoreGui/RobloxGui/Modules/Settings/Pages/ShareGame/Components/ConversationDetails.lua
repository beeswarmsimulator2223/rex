-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ConversationDetails
-- Decompile time: 3.86 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Constants = require(ShareGame.Constants)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u33 = Theme.font(Enum.Font.SourceSans, "ConversationDetails")
local WHITE = Constants.Color.WHITE
local u38 = Theme.textSize(19)
local u42 = Theme.font(Enum.Font.SourceSans, "ConversationDetails")
local GRAY3 = Constants.Color.GRAY3
local u48 = Theme.textSize(16, "ConversationDetails")
local u52 = Theme.font(Enum.Font.SourceSans, "ConversationDetails")
local u56 = Theme.textSize(16, "ConversationDetails")
local u61 = require(ShareGame.getTranslator)()
local v1 = Roact.PureComponent:extend("ConversationDetails")

function v1.render(a1)
    -- Line: 30
    -- upvalues: Roact (val), u48 (val), u42 (val), GRAY3 (val), u56 (val), u61 (val), Constants (val), u52 (val)
    -- upvalues: u38 (val), u33 (val), WHITE (val)
    local title = a1.props.title
    local subtitle = a1.props.subtitle
    local presence = a1.props.presence
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local zIndex = a1.props.zIndex
    local v1 = nil

    if subtitle ~= nil then
        v1 = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, u48),
                Text = subtitle,
                Font = u42,
                TextColor3 = GRAY3,
                TextSize = u48,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = zIndex,
            }
        )
    end

    local v2 = nil

    if presence ~= nil then
        v2 = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, u56),
                Text = u61:FormatByKey(Constants.PresenceTextKey[presence]),
                Font = u52,
                TextColor3 = Constants.PresenceColors[presence],
                TextSize = u56,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = zIndex,
            }
        )
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder, ZIndex = zIndex},
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 2),
                }
            ),
            Title = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 0,
                    Size = UDim2.new(1, 0, 0, u38),
                    Text = title or "",
                    Font = u33,
                    TextColor3 = WHITE,
                    TextSize = u38,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = zIndex,
                }
            ),
            Subtitle = v1,
            Presence = v2,
        }
    )
end

return v1