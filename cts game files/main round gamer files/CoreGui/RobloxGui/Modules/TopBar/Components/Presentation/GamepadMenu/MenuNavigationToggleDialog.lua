-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadMenu.MenuNavigationToggleDialog
-- Decompile time: 7.34 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")

CoreGui:WaitForChild("RobloxGui")

local ReactUtils = require(CorePackages.Packages.ReactUtils)
local React = require(CorePackages.Packages.React)

require(CorePackages.Packages.UIBlox)

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local useEventConnection = ReactUtils.useEventConnection
local GetTextSize = require(CorePackages.Workspace.Packages.Style).GetTextSize
local useDesignTokens = require(CorePackages.Workspace.Packages.Style).useDesignTokens
local Parent = script.Parent.Parent.Parent.Parent
local Chrome = Parent.Parent.Chrome
local u74 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local GamepadConnector = if not FFlagEnableConsoleExpControls then
    require(Parent.Components.GamepadConnector)
else
    if not u74 then nil else require(Parent.Components.GamepadConnector)
local useObservableValue = require(Chrome.ChromeShared.Hooks.useObservableValue)
local Localization = (require(CorePackages.Workspace.Packages.InExperienceLocales)).Localization

return function(a1)
    -- Line: 42
    -- upvalues: useDesignTokens (val), UserInputService (val), React (val), LocalizationService (val)
    -- upvalues: useEventConnection (val), Localization (val), GetTextSize (val), u74 (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), useObservableValue (val), GamepadConnector (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local CaptionMedium = v1.Typography.CaptionMedium
    local Size_400 = v1.Size.Size_400
    local Size_150 = v1.Size.Size_150
    local Medium = v1.Radius.Medium
    local Size_600 = v1.Size.Size_600
    local OverMedia_0 = v1.Color.OverMedia.OverMedia_0
    local Color3 = v1.Color.Content.Emphasis.Color3
    local Size_100 = v1.Size.Size_100
    local ImageForKeyCode = if not game:GetEngineFeature("GetImageForKeyCode") then
        "rbxasset://textures/ui/Controls/DesignSystem/ButtonSelect@2x.png"
    else
        UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonSelect)
    local u39, u40 = React.useState(LocalizationService.RobloxLocaleId)

    useEventConnection(
        LocalizationService:GetPropertyChangedSignal("RobloxLocaleId"),
        function() -- Line: 59; upvalues: u40 (val), LocalizationService (upval)
            u40(LocalizationService.RobloxLocaleId)
        end
    )

    local v2 = {u39}
    local v3, v4 = React.useMemo(
        function() -- Line: 69; upvalues: Localization (upval), u39 (val)
            local v1 = Localization.new(u39)
            local success, err = pcall(v1.Format, v1, "CoreScripts.InGameMenu.VirtualCursorHintPreIcon")
            local success_2, err_2 = pcall(v1.Format, v1, "CoreScripts.InGameMenu.VirtualCursorHintPostIcon")
            local v2 = if not success then "Some experiences require pressing" else err

            if success_2 then
                return v2, err_2
            end

            return v2, "to toggle menu navigation"
        end,
        v2
    )
    local u56 = v3
    local u57 = v4
    local useMemo_2 = React.useMemo
    v2 = {CaptionMedium.FontSize, CaptionMedium.Font, u56, u57}
    v3, v4 = useMemo_2(
        function() -- Line: 82; upvalues: GetTextSize (upval), u56 (ref), CaptionMedium (val), u57 (ref)
            return (GetTextSize(u56, CaptionMedium.FontSize, CaptionMedium.Font, Vector2.new((1 / 0), (1 / 0)))),
                (GetTextSize(u57, CaptionMedium.FontSize, CaptionMedium.Font, Vector2.new((1 / 0), (1 / 0))))
        end,
        v2
    )
    v2 = nil

    if not u74 then
        v2 = nil
    elseif FFlagEnableConsoleExpControls then
        v2 = useObservableValue(GamepadConnector:getSelectedCoreObject())
    end

    local createElement = React.createElement
    local v5 = {
        BackgroundColor3 = OverMedia_0.Color3,
        BackgroundTransparency = OverMedia_0.Transparency,
        AutomaticSize = Enum.AutomaticSize.XY,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = a1.Position,
    }
    v5.Visible = if not u74 then true else if not FFlagEnableConsoleExpControls then true else v2 ~= nil

    return (createElement(
        "Frame",
        v5,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, Medium)}
            ),
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, Size_100),
                }
            ),
            LeftText = React.createElement(
                "TextLabel",
                {
                    TextWrapped = false,
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    Size = UDim2.fromOffset(v3.X, v3.Y),
                    Text = u56,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextColor3 = Color3,
                    FontFace = normalizeFontFace(CaptionMedium.Font),
                    TextSize = CaptionMedium.FontSize,
                }
            ),
            Icon = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 100,
                    Size = UDim2.fromOffset(Size_600, Size_600),
                    Image = ImageForKeyCode,
                }
            ),
            RightText = React.createElement(
                "TextLabel",
                {
                    TextWrapped = false,
                    BackgroundTransparency = 1,
                    LayoutOrder = 200,
                    Size = UDim2.fromOffset(v4.X, v4.Y),
                    Text = u57,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    TextColor3 = Color3,
                    FontFace = normalizeFontFace(CaptionMedium.Font),
                    TextSize = CaptionMedium.FontSize,
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, Size_150),
                    PaddingBottom = UDim.new(0, Size_150),
                    PaddingLeft = UDim.new(0, Size_400),
                    PaddingRight = UDim.new(0, Size_400),
                }
            ),
        }
    ))
end