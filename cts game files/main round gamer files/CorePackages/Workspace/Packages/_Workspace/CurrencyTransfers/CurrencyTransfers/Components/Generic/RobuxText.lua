-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.RobuxText
-- Decompile time: 5.41 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local View = Foundation.View
local Text = Foundation.Text
local getIconRichText = Foundation.Utility.getIconRichText
local useTokens = Foundation.Hooks.useTokens
local GetFFlagCurrencyTransferCenterRobuxIcon = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferCenterRobuxIcon)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), formatNumber (val), LocalizationService (val)
    -- upvalues: GetFFlagCurrencyTransferCenterRobuxIcon (val), useTokens (val), Icon (val), Text (val), View (val)
    -- upvalues: getIconRichText (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.amount, LocalizationService.RobloxLocaleId}
    local v2 = useMemo(
        function() -- Line: 26; upvalues: formatNumber (upval), LocalizationService (upval), a1 (val)
            return formatNumber(LocalizationService.RobloxLocaleId, a1.amount or 0)
        end,
        v1
    )

    if not GetFFlagCurrencyTransferCenterRobuxIcon() then
        return React.createElement(
            View,
            {tag = "row align-x-center align-y-center auto-xy", LayoutOrder = a1.layoutOrder},
            {
                RobuxIcon = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-heading-large content-emphasis text-align-x-center",
                        RichText = true,
                        LayoutOrder = 1,
                        Text = getIconRichText("robux"),
                    }
                ),
                Spacer = React.createElement(
                    View,
                    {tag = "auto-xy", LayoutOrder = 2, Size = UDim2.new(0, 4, 0, 0)}
                ),
                RobuxAmount = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-display-small content-emphasis text-align-x-center",
                        LayoutOrder = 3,
                        Text = v2,
                    }
                ),
            }
        )
    end

    local v3 = useTokens()
    local FontSize = v3.Typography.HeadingLarge.FontSize
    local v4 = math.round(FontSize)
    local v5 = math.round(v3.Typography.DisplaySmall.FontSize)

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, v5),
            LayoutOrder = a1.layoutOrder,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
            IconWrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(v4, v5),
                },
                {
                    RobuxIcon = React.createElement(
                        Icon,
                        {
                            name = "robux",
                            size = FontSize,
                            style = v3.Color.Content.Emphasis,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 0.5, 4),
                        }
                    ),
                }
            ),
            RobuxAmount = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = v2,
                    fontStyle = v3.Typography.DisplaySmall,
                    textStyle = v3.Color.Content.Emphasis,
                    Size = UDim2.fromOffset(0, v5),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextXAlignment = Enum.TextXAlignment.Center,
                }
            ),
        }
    ))
end