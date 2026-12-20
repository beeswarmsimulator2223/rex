-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.MenuButton
-- Decompile time: 2.35 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local GetTextSize = (require(Parent.Style)).GetTextSize
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle

return function(a1)
    -- Line: 24
    -- upvalues: useStyle (val), React (val), GetTextSize (val), Button (val), ButtonType (val)
    -- types: a1: table
    local v1 = useStyle()
    local Font = v1.Tokens.Typography.TitleLarge.Font
    local u12 = v1.Font.BaseSize * v1.Font.Header2.RelativeSize
    local useMemo = React.useMemo
    local v2 = {a1.text, Font, u12, a1.buttonWidth}
    local v3 = useMemo(
        function() -- Line: 30; upvalues: a1 (val), GetTextSize (upval), u12 (val), Font (val)
            if a1.buttonWidth then
                return a1.buttonWidth
            end

            return GetTextSize(a1.text, u12, Font, Vector2.new(10000, 10000)).X + 24
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = a1.AnchorPoint,
            LayoutOrder = a1.LayoutOrder,
            Position = a1.Position,
            Size = if not a1.buttonHeight then
                UDim2.new(0, v3, 1, 0)
            else
                UDim2.fromOffset(v3, a1.buttonHeight),
        },
        {
            ShowMoreButton = React.createElement(
                Button,
                {
                    buttonType = ButtonType.Secondary,
                    onActivated = a1.onActivated,
                    size = UDim2.fromScale(1, 1),
                    text = a1.text,
                }
            ),
        }
    )
end