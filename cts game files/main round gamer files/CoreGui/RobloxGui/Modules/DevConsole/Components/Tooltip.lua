-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Tooltip
-- Decompile time: 1.94 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local MainWindowHeader = Constants.Font.MainWindowHeader
local MainWindowHeader_2 = Constants.DefaultFontSize.MainWindowHeader
local Text = Constants.Color.Text
local UnselectedGray = Constants.Color.UnselectedGray
local Padding = Constants.Tooltip.Padding
local Offset = Constants.Tooltip.Offset
local MaxWidth = Constants.Tooltip.MaxWidth
local Delay = Constants.Tooltip.Delay

return function(a1)
    -- Line: 21
    -- upvalues: React (val), Delay (val), Roact (val), CoreGui (val), MainWindowHeader_2 (val), Text (val)
    -- upvalues: MainWindowHeader (val), Offset (val), UnselectedGray (val), Padding (val), MaxWidth (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local text = a1.text
    local pos = a1.pos
    local v2 = {text, pos}

    React.useEffect(
        function() -- Line: 26; upvalues: u5 (val), Delay (upval)
            u5(false)

            local u3 = false
            task.delay(
                Delay,
                function() -- Line: 29; upvalues: u3 (ref), u5 (upval)
                    if u3 then
                        return
                    end

                    u5(true)
                end
            )

            return function() -- Line: 35; upvalues: u3 (ref)
                u3 = true
            end
        end,
        v2
    )

    return Roact.createElement(
        Roact.Portal,
        {target = CoreGui},
        {
            TooltipContainer = Roact.createElement(
                "ScreenGui",
                {DisplayOrder = 20, IgnoreGuiInset = true, OnTopOfCoreBlur = true, Enabled = v1},
                {
                    Tooltip = Roact.createElement(
                        "TextLabel",
                        {
                            TextWrapped = true,
                            BackgroundTransparency = 0,
                            BorderSizePixel = 0,
                            Text = text,
                            TextSize = MainWindowHeader_2,
                            TextColor3 = Text,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Font = MainWindowHeader,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Position = pos + Offset,
                            BackgroundColor3 = UnselectedGray,
                        },
                        {
                            Padding = Roact.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = Padding,
                                    PaddingBottom = Padding,
                                    PaddingLeft = Padding,
                                    PaddingRight = Padding,
                                }
                            ),
                            SizeConstraint = Roact.createElement(
                                "UISizeConstraint",
                                {MaxSize = Vector2.new(MaxWidth, (1 / 0))}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end