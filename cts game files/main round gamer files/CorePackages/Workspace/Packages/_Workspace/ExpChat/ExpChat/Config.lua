-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Config
-- Decompile time: 6.35 ms

local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local isTenFootInterface = (require(Parent.AppCommonLib)).isTenFootInterface
local Config = require(Parent.ExpChatShared).Config
local FFlagExpChatWindowLayoutRules = require(ExpChat.Flags.FFlagExpChatWindowLayoutRules)
local u23 = {ChatInputBarFont = Enum.Font.BuilderSansMedium}
u23.ChatInputBarFontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u23.ChatInputBarTextColor3 = Color3.fromRGB(255, 255, 255)
u23.ChatInputBarTextSize = 14
u23.ChatInputBarSpatialPanelTextSize = 18
u23.ChatInputBarTextStrokeColor = Color3.fromRGB(0, 0, 0)
u23.ChatInputBarTextStrokeTransparency = 0.5
u23.ChatInputBarPlaceholderColor = Color3.fromRGB(178, 178, 178)
u23.ChatInputBarBackgroundColor = Color3.fromRGB(25, 27, 29)
u23.ChatInputBarBackgroundTransparency = 0.2
u23.ChatInputBarBorderColor3 = Color3.fromRGB(255, 255, 255)
u23.ChatInputBarBorderTransparency = 0.8
u23.ChatInputBarDefaultFocusKeyCode = Enum.KeyCode.Slash
u23.ChatLayoutPosition = UDim2.new(0, 8, 0, 4)
u23.ChatLayoutAnchorPoint = Vector2.new(0, 0)
u23.ChatWindowSize = UDim2.fromScale(0.4, 0.25)
u23.ChatWindowFont = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u23.ChatWindowTextColor3 = Color3.fromRGB(255, 255, 255)
u23.ChatWindowTextSize = 18
u23.ChatWindowTextStrokeColor = Color3.fromRGB(0, 0, 0)
u23.ChatWindowSpatialPanelTextSize = 18
u23.ChatWindowTextStrokeTransparency = 0.5
u23.ChatWindowBackgroundColor3 = Color3.fromRGB(25, 27, 29)
u23.ChatWindowBackgroundTransparency = 0.3
u23.ChatWindowBackgroundFadeOutTime = 3.5
u23.ChatWindowTextFadeOutTime = 30
u23.ChatWindowMessageHideRootFadeThreshold = Config.ChatWindowMessageHideRootFadeThreshold
u23.ChatWindowMaxWidth = 475
u23.ChatWindowMaxHeight = 275
u23.ChatWindowScrollBarThickness = 8
u23.ChannelTabsSettings = {
    HorizontalBarHeight = 40,
    BackgroundTransparency = 0,
    TextSize = 14,
    TextStrokeTransparency = 1,
    DividerSize = 1,
    DividerTransparency = 0.7,
    BorderTransparency = 0,
    MinTabWidth = 72,
    DropdownIconContainerWidth = 55,
    DropdownIconPadding = 15,
    BackgroundColor3 = Color3.fromRGB(25, 27, 29),
    HoverBackgroundColor3 = Color3.fromRGB(125, 125, 125),
    FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
    TextColor3 = Color3.fromRGB(175, 175, 175),
    SelectedTabTextColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
    UnreadDotColor3 = Color3.fromRGB(255, 255, 255),
    DividerColor3 = Color3.fromRGB(255, 255, 255),
    BorderColor3 = Color3.fromRGB(100, 100, 100),
}
u23.DefaultChannelNames = Config.DefaultChannelNames
u23.MessageCharacterLimit = 200
u23.VERIFIED_EMOJI = utf8.char(57344)
u23.LOCK_EMOJI = utf8.char(128274)
u23.DOT_TEXT = utf8.char(8226)
u23.INTERPUNCT_TEXT = "●"
u23.TopBarVerticalOffset = GuiService:GetGuiInset().Y
u23.DefaultBubbleChatChildrenCustomizationProperties = {
    ImageLabel = {
        Image = "",
        SliceScale = 1,
        ImageColor3 = Color3.new(1, 1, 1),
        ImageRectOffset = Vector2.new(),
        ImageRectSize = Vector2.new(),
        ScaleType = Enum.ScaleType.Stretch,
        SliceCenter = Rect.new(Vector2.new(), Vector2.new()),
        TileSize = UDim2.fromScale(1, 1),
    },
    UIGradient = {
        Enabled = false,
        Rotation = 0,
        Color = ColorSequence.new(Color3.fromRGB(150, 150, 150), Color3.fromRGB(250, 250, 250)),
        Offset = Vector2.new(),
        Transparency = NumberSequence.new(0),
    },
    UICorner = {CornerRadius = UDim.new(0, 12)},
    UIPadding = {
        PaddingTop = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
    },
}
u23.DefaultBubbleChatMessagePropertiesInstanceSettings = {
    BackgroundTransparency = 0.1,
    TextSize = 16,
    BackgroundColor3 = Color3.fromRGB(250, 250, 250),
    FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
    TextColor3 = Color3.fromRGB(57, 59, 61),
}
u23.DefaultChatWindowMessagePropertiesInstanceSettings = {
    TextSize = 18,
    TextStrokeTransparency = 0.5,
    FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
}
u23.DefaultChatWindowChildrenCustomizationProperties = {
    UIGradient = {
        Enabled = false,
        Rotation = 0,
        Color = ColorSequence.new(Color3.fromRGB(150, 150, 150), Color3.fromRGB(250, 250, 250)),
        Offset = Vector2.new(),
        Transparency = NumberSequence.new(0),
    },
}
u23.AutocompleteEntryDefaultSizeY = 30
u23.AutocompleteFrameDefaultSizeY = 105
u23.AutocompleteSelectedColor = Color3.fromRGB(255, 255, 255)
u23.AutocompleteSelectedTransparency = 0.85
u23.ChatInputBarDefaultAutocompleteEnabled = false
u23.AvatarChatUISettings = {
    FrameHeight = 30,
    IconTransparency = 0.1,
    SingleIconCornerRadiusOffset = 8,
    DoubleIconCornerRadiusOffset = 10,
    IconSize = UDim2.fromOffset(24, 24),
    DoubleIconButtonSize = UDim2.fromOffset(38, 30),
    SingleIconButtonSize = UDim2.fromOffset(30, 30),
    DividerSize = UDim2.fromOffset(2, 18),
    DividerColor = Color3.fromHex("#BDBEBE"),
}
u23.Permissions = {CAMERA_ACCESS = "camera", MICROPHONE_ACCESS = "microphone"}
u23.EnableChatButtonBackgroundTransparency = 0
u23.EnableChatButtonBackgroundColor = Color3.fromRGB(51, 95, 255)
u23.EnableChatButtonFontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
u23.PresetTray = {
    DesktopHeight = 200,
    MobileHeight = 216,
    MinHeight = 100,
    MaxHeight = 216,
    ChatWindowPadding = 8,
    CompactWidthThreshold = 720,
    ButtonHeight = 32,
    TabHeight = 32,
    HandleWidth = 40,
    FlyOutWidth = 360,
    FlyOutHeight = 240,
    SlideSpring = {dampingRatio = 1, frequency = 3.5},
}
u23.PresetChat = {
    Icon = "lightning-bolt",
    EmojiIcon = "circle-face-emoji",
    IconVariant = "Regular",
    IconVariantActive = "Filled",
    ButtonWidth = 32,
}

if isTenFootInterface() then
    u23.ChatWindowSize = UDim2.fromScale(0.4, 0.4)
    u23.ChatWindowMaxWidth = 768
    u23.ChatWindowMaxHeight = 432
end

if not FFlagExpChatWindowLayoutRules then
    return u23
end

local u336 = table.clone(u23)

function u336.resetToDefaults() -- Line: 216; upvalues: u23 (val), u336 (val)
    for i, j in u23 do
        u336[i] = j
    end
end

return u336