-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.OperationRow
-- Decompile time: 1.58 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local u18 = UDim.new(0, 3)
local u19 = {}
u19.snt = {background = Color3.fromRGB(16, 32, 16), text = Color3.fromRGB(120, 220, 110)}
u19.srv = {background = Color3.fromRGB(16, 30, 42), text = Color3.fromRGB(110, 185, 240)}
u19.op = {background = Color3.fromRGB(28, 22, 44), text = Color3.fromRGB(180, 150, 240)}

return function(a1) -- Line: 34; upvalues: u19 (val), Roact (val), Constants (val), u18 (val); types: a1: table
    local v1 = u19[a1.tag]
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            LayoutOrder = a1.layoutOrder,
        },
        {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6),
                }
            ),
            Timestamp = Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Text = a1.timestampText,
                    Size = UDim2.new(0, 66, 1, 0),
                    Font = Constants.Font.MainWindow,
                    TextSize = Constants.DefaultFontSize.MainWindow + -2,
                    TextColor3 = Constants.Color.BorderGray,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Tag = Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 30, 0, 16),
                    BackgroundColor3 = v1.background,
                },
                {
                    Corner = Roact.createElement(
                        "UICorner",
                        {CornerRadius = u18}
                    ),
                    Label = Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            Text = a1.tag,
                            Size = UDim2.new(1, 0, 1, 0),
                            Font = Constants.Font.MainWindow,
                            TextSize = Constants.DefaultFontSize.MainWindow + -3,
                            TextColor3 = v1.text,
                            TextXAlignment = Enum.TextXAlignment.Center,
                        }
                    ),
                }
            ),
            Name = Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    Text = a1.name,
                    Size = UDim2.new(1, -108, 1, 0),
                    Font = Constants.Font.MainWindow,
                    TextSize = Constants.DefaultFontSize.MainWindow,
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        }
    )
end