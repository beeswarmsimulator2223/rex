-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.FriendsErrorPage
-- Decompile time: 1.98 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(ShareGame.Constants)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u34 = require(ShareGame.getTranslator)()
local v1 = Roact.PureComponent:extend("FriendsErrorPage")

function v1.render(a1) -- Line: 17; upvalues: Roact (val), u34 (val), Constants (val), Theme (val)
    local LayoutOrder = a1.props.LayoutOrder
    local ZIndex = a1.props.ZIndex
    local u5 = 0

    local function incrementLayoutOrder() -- Line: 22; upvalues: u5 (ref)
        u5 = u5 + 1
        return u5
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        LayoutOrder = LayoutOrder,
        ZIndex = ZIndex,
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
        TextTransparency = 0.22,
        TextWrapped = true,
        Text = u34:FormatByKey("Feature.SettingsHub.Label.LoadingFriendsListFailed"),
        TextColor3 = Constants.Color.GRAY5,
        TextSize = Theme.textSize(21),
        Font = Theme.font(Enum.Font.SourceSans),
    }
    u5 = u5 + 1
    v3.LayoutOrder = u5
    v3.Size = UDim2.new(0, 280, 0, 42)
    v3.TextYAlignment = Enum.TextYAlignment.Top
    v3.ZIndex = ZIndex
    v2.subtitle = createElement_3("TextLabel", v3)

    return (createElement("Frame", v1, v2))
end

return v1