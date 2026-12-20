-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.CallbackInputBoxWithIcon
-- Decompile time: 2.16 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact
local CallbackInputBox = require(script.Parent.CallbackInputBox)
local v1 = Roact.PureComponent:extend("CallbackInputBoxWithIcon")
v1.defaultProps = {
    backgroundTransparency = 0,
    borderThickness = 0,
    borderTransparency = 1,
    cornerRadius = 0,
    iconCellWidth = 60,
    iconSize = 24,
    iconTransparency = 0,
    iconImage = "rbxasset://textures/ui/LuaChat/icons/ic-search.png",
    inputTextSize = 14,
    inputTextTransparency = 0,
    placeholderTextTransparency = 0.6,
    placeholderText = "Test placeholder text",
    clearIcon = "rbxasset://textures/ui/LuaChat/icons/ic-close-white.png",
    backgroundColor3 = Color3.new(1, 1, 1),
    iconColor3 = Color3.new(1, 1, 1),
    inputTextFont = Enum.Font.BuilderSans,
    inputTextColor3 = Color3.new(1, 0, 1),
    inputTextYAlignment = Enum.TextYAlignment.Center,
    inputTextXAlignment = Enum.TextXAlignment.Left,
    placeholderTextColor3 = Color3.new(1, 0, 0),
    clearIconColor3 = Color3.new(1, 1, 0),
}

function v1.render(a1) -- Line: 40; upvalues: Roact (val), CallbackInputBox (val)
    local iconCellWidth = a1.props.iconCellWidth
    local iconSize = a1.props.iconSize

    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = a1.props.backgroundTransparency,
            BackgroundColor3 = a1.props.backgroundColor3,
            Size = UDim2.new(1, 0, 1, 0),
        },
        {
            UIStroke = Roact.createElement(
                "UIStroke",
                {
                    Thickness = a1.props.borderThickness,
                    Color = a1.props.borderColor,
                    Transparency = a1.props.borderTransparency,
                }
            ),
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.props.cornerRadius)}
            ),
            layout = Roact.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, iconCellWidth / 4),
                }
            ),
            padding = Roact.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, iconCellWidth / 4)}
            ),
            icon = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, iconSize, 0, iconSize),
                    ImageColor3 = a1.props.iconColor3,
                    ImageTransparency = a1.props.iconTransparency,
                    Image = a1.props.iconImage,
                }
            ),
            inputBoxContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.new(1, -iconSize - iconCellWidth / 4, 1, 0),
                },
                {
                    padding = Roact.createElement(
                        "UIPadding",
                        {PaddingRight = UDim.new(0, iconCellWidth / 4)}
                    ),
                    inputBox = Roact.createElement(CallbackInputBox, a1.props),
                }
            ),
        }
    )
end

return v1