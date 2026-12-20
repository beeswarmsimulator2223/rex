-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationCommon.TitleBarView
-- Decompile time: 6.33 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local GameTranslator = require(RobloxGui.Modules.GameTranslator)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local useLayoutValues = PlayerList.Common.useLayoutValues
local useStyle = UIBlox.Core.Style.useStyle
local u56 = {
    showDivider = false,
    showBackground = false,
    backgroundTransparency = 1,
    useCustomTextColor = false,
    headerPaddingLeft = 15,
}
u56.customTextColor = Color3.fromRGB(255, 255, 255)

return React.memo(function(a1)
    -- Line: 53
    -- upvalues: u56 (val), useLayoutValues (val), useStyle (val), React (val), RobloxTranslator (val)
    -- upvalues: normalizeFontFace (val), SignalsReact (val), GameTranslator (val), CoreGui (val), CorePackages (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = {}
    local v5 = a1

    for k, v in pairs(u56) do
        v3 = not (v5[k] == nil) and v5[k] or v
        v4[k] = v3
    end

    for k2, i in pairs(v5) do
        v4[k2] = i
    end

    v5 = v4
    local v6 = useLayoutValues()
    local v7 = useStyle()
    local v8 = {
        layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local entrySizeX = v5.entrySizeX

    if v5.isSmallTouchDevice then
        entrySizeX = v6.PlayerNameSizeXMobile
    end

    local customTextColor = v5.useCustomTextColor and v5.customTextColor
        or v7.Theme.TextMuted.Color
    local Transparency = if not v5.useCustomTextColor then
        v7.Theme.TextMuted.Transparency
    else
        0
    v8.playersHeader = React.createElement(
        "TextLabel",
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, entrySizeX, 1, 0),
            Text = RobloxTranslator:FormatByKey("InGame.PlayerList.Players"),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = normalizeFontFace(v7.Tokens.Typography.CaptionSmall.Font),
            TextSize = v6.TitleBarTextSize,
            TextTransparency = Transparency,
            TextColor3 = customTextColor,
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, v5.headerPaddingLeft)}
            ),
        }
    )

    for j, k3 in (SignalsReact.useSignalState(v5.gameStats.getAllData)) do
        if not (v6.MaxLeaderstats < k3.order(false)) then
            v1 = GameTranslator:TranslateGameText(CoreGui, j)
            v2 = "stat_" .. j
            v8[v2] = (React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = k3.order(false) + 1,
                    Size = UDim2.new(0, v6.StatEntrySizeX, 1, 0),
                    Text = v1,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    FontFace = normalizeFontFace(v7.Tokens.Typography.CaptionSmall.Font),
                    TextSize = v6.TitleBarTextSize,
                    TextTransparency = Transparency,
                    TextColor3 = customTextColor,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ))
        end
    end

    local Color = Color3.fromRGB(0, 0, 0)

    if v5.showBackground then
        Color = if not require(CorePackages.Workspace.Packages.Chrome).Enabled() then
            v7.Theme.BackgroundContrast.Color
        else
            v7.Theme.BackgroundUIContrast.Color
    end

    local v9 = {}

    if v5.showDivider then
        v9.Divider = React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Visible = v5.contentsVisible,
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
                BackgroundTransparency = v7.Theme.Divider.Transparency,
                BackgroundColor3 = v7.Theme.Divider.Color,
            }
        )
    end

    local createElement_5 = React.createElement
    local v10 = {BackgroundTransparency = 1, Visible = v5.contentsVisible}
    v1 = v5.showBackground and UDim2.new(0, 0, 0, -2) or UDim2.new(0, 0, 0, 0)
    v10.Position = v1
    v10.Size = UDim2.new(1, 0, 1, 0)
    v9.ChildrenFrame = createElement_5("Frame", v10, v8)

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = v5.size,
            LayoutOrder = v5.layoutOrder,
            BackgroundTransparency = v5.backgroundTransparency,
            BackgroundColor3 = Color,
        },
        v9
    )
end)