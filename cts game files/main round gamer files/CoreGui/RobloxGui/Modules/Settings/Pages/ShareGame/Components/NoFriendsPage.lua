-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.NoFriendsPage
-- Decompile time: 3.35 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(ShareGame.Constants)
local ShareGameIcons = require(ShareGame.Spritesheets.ShareGameIcons)
local Frame = ShareGameIcons:GetFrame("friends")
local ImagePath = ShareGameIcons:GetImagePath()
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u45 = require(ShareGame.getTranslator)()
local v1 = Roact.PureComponent:extend("NoFriendsPage")

function v1.render(a1)
    -- Line: 23
    -- upvalues: Roact (val), ImagePath (val), Frame (val), u45 (val), Constants (val), Theme (val)
    local LayoutOrder = a1.props.LayoutOrder
    local ZIndex = a1.props.ZIndex
    local Position = a1.props.Position
    local u7 = 0

    local function incrementLayoutOrder() -- Line: 29; upvalues: u7 (ref)
        u7 = u7 + 1
        return u7
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        LayoutOrder = LayoutOrder,
        ZIndex = ZIndex,
        Position = Position,
    }
    local v2 = {
        listLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        Image = ImagePath,
        ImageRectOffset = Frame.offset,
        ImageRectSize = Frame.size,
        Size = UDim2.new(0, 72, 0, 72),
    }
    u7 = u7 + 1
    v3.LayoutOrder = u7
    v3.ZIndex = ZIndex
    v2.friendsIcon = createElement_3("ImageLabel", v3)
    local createElement_4 = Roact.createElement
    v3 = {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 34)}
    u7 = u7 + 1
    v3.LayoutOrder = u7
    v3.ZIndex = ZIndex
    v2.iconToSubtitleSpacer = createElement_4("Frame", v3)
    local createElement_5 = Roact.createElement
    v3 = {
        BackgroundTransparency = 1,
        TextTransparency = 0.22,
        TextWrapped = true,
        Text = u45:FormatByKey("Feature.SettingsHub.Label.NoFriendsScreen"),
        TextColor3 = Constants.Color.GRAY5,
        TextSize = Theme.textSize(21),
        Font = Theme.font(Enum.Font.SourceSans),
    }
    u7 = u7 + 1
    v3.LayoutOrder = u7
    v3.Size = UDim2.new(0, 280, 0, 42)
    v3.TextYAlignment = Enum.TextYAlignment.Top
    v3.ZIndex = ZIndex
    v2.subtitle = createElement_5("TextLabel", v3)
    local createElement_6 = Roact.createElement
    v3 = {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 120)}
    u7 = u7 + 1
    v3.LayoutOrder = u7
    v3.ZIndex = ZIndex
    v2.bottomSpacer = createElement_6("Frame", v3)

    return (createElement("Frame", v1, v2))
end

return v1