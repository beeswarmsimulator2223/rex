-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Components.Overscan10ft.Overscan
-- Decompile time: 4.75 ms

local CorePackages = game:GetService("CorePackages")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useDesignTokens = require(CorePackages.Workspace.Packages.Style).useDesignTokens
local useStyle = UIBlox.Core.Style.useStyle
local GlobalSettings = require(Modules.Shell.GlobalSettings)
local LocalizedStrings = require(Modules.Shell.LocalizedStrings)
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local useNavigation = require(CorePackages.Workspace.Packages.Navigation).useNavigation
local ControllerHint = require(Modules.Shell.Components.Overscan.ControllerHint)
local Edges = require(script.Parent.Edges)

return function(a1)
    -- Line: 29
    -- upvalues: useNavigation (val), useLocalization (val), useDesignTokens (val), useStyle (val), React (val)
    -- upvalues: normalizeFontFace (val), GlobalSettings (val), LocalizedStrings (val), ControllerHint (val)
    -- upvalues: ButtonStack (val), ButtonType (val), Edges (val)
    -- types: a1: table
    local v1 = useNavigation()
    local onUnmount = a1.onUnmount or v1.goBack
    local v2 = useLocalization({accept = "CommonUI.Controls.Action.Accept", cancel = "CommonUI.Controls.Action.Cancel"})
    local v3 = useDesignTokens(function(a1) -- Line: 39
        return {buttonHeight = a1.Size.Size_1200, marginBetween = a1.Size.Size_300}
    end)
    local v4 = useStyle()
    local u16 = React.useRef(nil)

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 1,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = a1.BackgroundTransparency,
            BackgroundColor3 = Color3.new(0.011764705882352941, 0.011764705882352941, 0.011764705882352941),
        },
        {
            React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 1,
                    Image = "rbxasset://textures/ui/Shell/ScreenAdjustment/Background.png",
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.new(0.011764705882352941, 0.011764705882352941, 0.011764705882352941),
                    Visible = a1.ImageVisible,
                }
            ),
            Title = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 230, 0, 205),
                    FontFace = normalizeFontFace(GlobalSettings.LightFont),
                    FontSize = GlobalSettings.HeaderSize,
                    TextColor3 = GlobalSettings.WhiteTextColor,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = LocalizedStrings:LocStringUA("Xbox.Old.ScreenSizeWord"),
                }
            ),
            Prompt = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 230, 0, 243),
                    FontFace = normalizeFontFace(GlobalSettings.RegularFont),
                    FontSize = GlobalSettings.ButtonSize,
                    TextColor3 = GlobalSettings.WhiteTextColor,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Text = LocalizedStrings:LocStringUA("Xbox.Old.ResizeScreenPrompt"),
                }
            ),
            Controller = React.createElement(ControllerHint),
            Actions = React.createElement(
                "Frame",
                {
                    Size = UDim2.fromScale(0.4, 0),
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -201),
                },
                {
                    React.createElement(
                        ButtonStack,
                        {
                            buttonHeight = v3.buttonHeight,
                            marginBetween = v3.marginBetween,
                            forcedFillDirection = Enum.FillDirection.Horizontal,
                            buttons = {
                                {
                                    buttonType = ButtonType.Secondary,
                                    props = {
                                        text = v2.cancel,
                                        fontStyle = v4.Font.Header1,
                                        onActivated = onUnmount,
                                    },
                                },
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {
                                        text = v2.accept,
                                        fontStyle = v4.Font.Header1,
                                        onActivated = function() -- Line: 110; upvalues: u16 (val)
                                            if u16.current then
                                                u16.current.onAccept()
                                            end
                                        end,
                                    },
                                },
                            },
                        }
                    ),
                }
            ),
            EdgeSelector = React.createElement(
                Edges,
                {onSetEdges = onUnmount, ref = u16}
            ),
        }
    )
end