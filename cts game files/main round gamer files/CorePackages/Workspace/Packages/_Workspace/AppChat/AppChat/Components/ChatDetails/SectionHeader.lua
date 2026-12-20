-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.SectionHeader
-- Decompile time: 2.28 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactFitComponents = require(Parent.LuaSocialLibrariesDeps).RoactFitComponents
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local u22 = {Text = "Default Title", LayoutOrder = 0, marginTop = 8, marginBottom = 14}
u22.style = require(AppChat.SocialLibraries).Components.TestStyle

function SectionHeader(a1)
    -- Line: 30
    -- upvalues: Cryo (val), u22 (val), React (val), RoactFitComponents (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u22, a1)
    local style = v1.style
    local Theme = style.Theme
    local Font = style.Font

    return React.createElement(
        RoactFitComponents.FitFrameVertical,
        {
            BackgroundTransparency = 1,
            LayoutOrder = v1.LayoutOrder,
            width = UDim.new(1, 0),
            margin = {left = 12, right = 0, top = v1.marginTop, bottom = v1.marginBottom},
        },
        {
            SectionHeader = React.createElement(
                RoactFitComponents.FitTextLabel,
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    width = RoactFitComponents.FitTextLabel.Width.FitToText,
                    Text = v1.Text,
                    TextColor3 = Theme.TextDefault.Color,
                    TextSize = Font.CaptionHeader.RelativeSize * Font.BaseSize,
                    Font = Font.CaptionHeader.Font,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AnchorPoint = Vector2.new(0, 1),
                }
            ),
        }
    )
end

return memo(SectionHeader)