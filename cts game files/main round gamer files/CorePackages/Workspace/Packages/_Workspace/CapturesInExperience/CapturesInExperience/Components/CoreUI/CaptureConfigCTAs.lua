-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.CaptureConfigCTAs
-- Decompile time: 10.87 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLocalization = Localization.Hooks.useLocalization
local useStyle = UIBlox.Core.Style.useStyle
local CapturesContext = require(Parent_2.Context.CapturesContext)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local OnOffButton = require(Parent_2.Components.CoreUI.OnOffButton)
local VideoCaptureCTA = require(Parent_2.Components.CoreUI.VideoCaptureCTA)
local useKeyboardEnabled = require(Parent_2.Hooks.useKeyboardEnabled)
local u63 = UDim.new(0, 8)
local u69 = if (UserInputService:GetPlatform()) ~= Enum.Platform.OSX then "Alt" else "Opt"

return (CapturesPolicy.connect(function(a1) -- Line: 226
    return {eligibleForVideoCapture = a1.eligibleForVideoCapture()}
end)(function(a1)
    -- Line: 44
    -- upvalues: useStyle (val), React (val), CapturesContext (val), GuiService (val), useLocalization (val), u69 (val)
    -- upvalues: UserInputService (val), useKeyboardEnabled (val), GetTextSize (val), u63 (val), normalizeFontFace (val)
    -- upvalues: OnOffButton (val), VideoCaptureCTA (val)
    -- types: a1: table
    local v1
    local v2 = useStyle()
    local chromeEnabled = React.useContext(CapturesContext).chromeEnabled
    local v3, u15 = React.useState(Vector2.new(0, 0))
    local v4, u21 = React.useState(GuiService.PreferredTextSize)

    React.useEffect(
        function() -- Line: 51; upvalues: u21 (val), GuiService (upval)
            local u9 = (GuiService:GetPropertyChangedSignal("PreferredTextSize")):Connect(function()
                -- Line: 52
                -- upvalues: u21 (upval), GuiService (upval)
                u21(GuiService.PreferredTextSize)
            end)
            return function() -- Line: 58; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
        {}
    )

    local v5 = useLocalization({
        capturesTitle = "Feature.Captures.Title.Captures",
        educationalText = "Feature.Captures.Label.EducationalText",
        hotkeyEducationalText = {
            "Feature.Captures.Label.HotkeyEducationalText",
            keyOne = u69,
            keyTwo = UserInputService:GetStringForKeyCode(Enum.KeyCode.One),
        },
    })
    local hotkeyEducationalText = if not useKeyboardEnabled() then
        v5.educationalText
    else
        v5.hotkeyEducationalText
    local Color = v2.Theme.BackgroundDefault.Color
    local Transparency = v2.Theme.BackgroundDefault.Transparency
    local Color_2 = v2.Theme.TextDefault.Color
    local Font = v2.Tokens.Typography.BodySmall.Font
    local u61 = v2.Font.BaseSize * v2.Font.CaptionBody.RelativeSize
    local Color_3 = v2.Theme.TextEmphasis.Color
    local Font_2 = v2.Tokens.Typography.TitleLarge.Font
    local v6 = v2.Font.BaseSize * v2.Font.Header2.RelativeSize
    local v7 = React.useCallback(
        function(a1_2) -- Line: 89; upvalues: u15 (val), a1 (val)
            u15(a1_2.AbsoluteSize)

            if a1.onAbsoluteSizeChanged then
                a1.onAbsoluteSizeChanged(a1_2.AbsoluteSize)
            end
        end,
        {}
    )
    local v8 = {Font, u61, v4, hotkeyEducationalText}
    local v9 = React.useMemo(
        function() -- Line: 96; upvalues: GetTextSize (upval), hotkeyEducationalText (val), u61 (val), Font (val)
            return GetTextSize(hotkeyEducationalText, u61, Font, Vector2.new(10000, 10000)).X
        end,
        v8
    )
    local X = v3.X
    v8 = v9 < X - 224 - 24
    local v10 = 20

    if not v8 and not (v9 < X - 24) then
        v10 = GetTextSize(hotkeyEducationalText, u61, Font, Vector2.new(X - 24, 10000)).Y
            + 10
    end

    local createElement = React.createElement
    local v11 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color,
        BackgroundTransparency = Transparency,
        BorderSizePixel = 0,
        LayoutOrder = a1.LayoutOrder,
        Size = UDim2.fromScale(1, 0),
        [React.Change.AbsoluteSize] = v7,
    }
    local v12 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = u63}
        ),
    }
    local createElement_3 = React.createElement
    local v13 = {
        PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 12),
    }
    v12.UIPadding = createElement_3("UIPadding", v13)
    v12.Layout = if chromeEnabled then
        nil
    else
        React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        )

    if chromeEnabled then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v13 = {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Color,
            BackgroundTransparency = Transparency,
            Size = UDim2.fromScale(1, 0),
        }
        local v14 = {
            TextFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                        }
                    ),
                    Title = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            FontFace = normalizeFontFace(Font_2),
                            Size = UDim2.new(1, 0, 0, 30),
                            Text = v5.capturesTitle,
                            TextColor3 = Color_3,
                            TextSize = v6,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                    EducationalLabel = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            TextWrapped = true,
                            FontFace = normalizeFontFace(Font),
                            Size = UDim2.new(1, 0, 0, v10),
                            Text = hotkeyEducationalText,
                            TextColor3 = Color_2,
                            TextSize = u61,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                }
            ),
        }
        local createElement_10 = React.createElement
        local v15 = {BackgroundTransparency = 1}
        local v16 = if not v8 then Vector2.new(1, 0) else Vector2.new(1, 0.5)
        v15.AnchorPoint = v16
        v16 = if not v8 then UDim2.new(1, 0, 0, -10) else UDim2.fromScale(1, 0.5)
        v15.Position = v16
        v15.Size = UDim2.fromOffset(224, 44)
        v14.CapturesToggleFrame = createElement_10(
            "Frame",
            v15,
            {
                OnOffButton = React.createElement(
                    OnOffButton,
                    {height = 44, width = 224}
                ),
            }
        )
        v1 = createElement_5("Frame", v13, v14)
    end

    v12.CapturesToggleCTA = v1
    v12.Space = if not a1.eligibleForVideoCapture or chromeEnabled then
        nil
    else
        React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(0, 0, 0, 20),
            }
        )
    v12.VideoCaptureCTA = if not a1.eligibleForVideoCapture then
        nil
    else
        React.createElement(
            VideoCaptureCTA,
            {LayoutOrder = 3, closeSettingsMenu = a1.closeSettingsMenu}
        )

    return createElement("Frame", v11, v12)
end))