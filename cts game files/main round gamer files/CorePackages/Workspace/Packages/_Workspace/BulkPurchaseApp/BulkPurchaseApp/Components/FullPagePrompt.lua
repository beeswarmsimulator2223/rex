-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.FullPagePrompt
-- Decompile time: 6.95 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent.RobloxAppEnums).UiMode
local UIBlox = require(Parent.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local useCursor = UIBlox.App.SelectionCursor.useCursor
local useScreenSize = require(Parent.EconomyCommonCoreScriptHooks).useScreenSize
local constants = require(BulkPurchaseApp.constants)
local useCloseOnEscapeEffect = require(BulkPurchaseApp.Hooks.useCloseOnEscapeEffect)
local FFlagBulkPurchaseCloseOnEscape = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseCloseOnEscape)
local Scrim = require(script.Parent.Scrim)
local Box = require(script.Parent.Box)

local function CloseButton(a1)
    -- Line: 26
    -- upvalues: useDesignTokens (val), useCursor (val), React (val), ImageSetLabel (val), Images (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2 = useCursor(UDim.new(0, v1.Radius.Medium), 0)
    local createElement = React.createElement
    local v3 = {
        Size = UDim2.fromOffset(v1.Size.Size_900, v1.Size.Size_900),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    v3[React.Event.Activated] = a1.onActivated
    v3.Text = ""
    v3[React.Tag] = "data-testid=BulkPurchaseApp_FullPagePromptCloseButton"
    v3.SelectionImageObject = v2
    v3.Position = UDim2.fromScale(1, 0.5)
    v3.AnchorPoint = Vector2.new(0.5, 0.5)

    return createElement(
        "TextButton",
        v3,
        React.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(v1.Size.Size_700, v1.Size.Size_700),
                Image = Images["icons/navigation/close"],
                ImageColor3 = v1.Color.Content.Emphasis.Color3,
                ImageTransparency = v1.Color.Content.Emphasis.Transparency,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
            }
        )
    )
end

local function u62(a1) -- Line: 55
    return {
        background = a1.Color.Surface.Surface_0.Color3,
        padding = a1.Size.Size_600,
        cornerRadius = a1.Radius.Medium,
        headerFontStyle = a1.Typography.HeadingSmall,
        headerColorStyle = a1.Color.Content.Emphasis,
        headerMarginBottom = a1.Size.Size_800,
        headerHeight = a1.Size.Size_700,
    }
end

return (React.forwardRef(function(a1, a2)
    -- Line: 73
    -- upvalues: FFlagBulkPurchaseCloseOnEscape (val), useCloseOnEscapeEffect (val), useScreenSize (val)
    -- upvalues: useDesignTokens (val), u62 (val), useUiModeInfo (val), UiMode (val), constants (val), React (val)
    -- upvalues: Scrim (val), Box (val), StyledTextLabel (val), CloseButton (val)
    -- types: a1: table
    if FFlagBulkPurchaseCloseOnEscape then
        useCloseOnEscapeEffect("BulkPurchaseCloseFullPagePrompt", a1.onClose)
    end

    local v1 = useScreenSize()
    local v2 = useDesignTokens(u62)
    local v3 = useUiModeInfo()
    local MAX_WIDTH = if v3.uiMode ~= UiMode.TenFoot then
        constants.MAX_WIDTH
    else
        constants.MAX_WIDTH * constants.TEN_FOOT_MULTIPLIER
    local MAX_HEIGHT = if v3.uiMode ~= UiMode.TenFoot then
        constants.MAX_HEIGHT
    else
        constants.MAX_HEIGHT * constants.TEN_FOOT_MULTIPLIER
    local v4 = false

    if v1.X < constants.MOBILE_BREAKPOINT then
        v4 = v1.X < v1.Y
    end

    return React.createElement(
        Scrim,
        {ref = a2},
        React.createElement(
            Box,
            {
                BorderSizePixel = 0,
                padding = {v2.padding, v2.padding, v2.padding, v2.padding},
                cornerRadius = UDim.new(0, v2.cornerRadius),
                Size = UDim2.new(if not v4 then 0 else 1, if not v4 then math.min(MAX_WIDTH, v1.X) else 0, 0, (math.min(MAX_HEIGHT, v1.Y))),
                BackgroundColor3 = v2.background,
                Position = UDim2.fromScale(0.5, if not v4 then 0.5 else 1),
                AnchorPoint = Vector2.new(0.5, if not v4 then 0.5 else 1),
            },
            {
                Header = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, v2.headerHeight),
                    },
                    React.createElement(
                        StyledTextLabel,
                        {
                            fontStyle = v2.headerFontStyle,
                            colorStyle = v2.headerColorStyle,
                            textXAlignment = Enum.TextXAlignment.Center,
                            textYAlignment = Enum.TextYAlignment.Center,
                            text = a1.title,
                            size = UDim2.new(1, 0, 1, 0),
                        }
                    ),
                    React.createElement(
                        CloseButton,
                        {onActivated = a1.onClose}
                    )
                ),
                Content = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, -v2.headerHeight - v2.headerMarginBottom),
                        Position = UDim2.fromOffset(0, v2.headerHeight + v2.headerMarginBottom),
                    },
                    a1.children
                ),
            }
        )
    )
end))