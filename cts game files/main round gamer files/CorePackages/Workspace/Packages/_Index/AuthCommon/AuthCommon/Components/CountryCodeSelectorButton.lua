-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.CountryCodeSelectorButton
-- Decompile time: 2.50 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Roact = require(Parent.Roact)
local AppFonts = require(Parent.Style).AppFonts
local Colors = require(Parent.Style).Colors
local White = Colors.White
local Gray2 = Colors.Gray2
local v1 = Roact.PureComponent:extend("CountryCodeSelectorButton")
local Text = (require(Parent.AppCommonLib)).Text

function v1.init(a1) -- Line: 14
    function a1.selectionCallback() -- Line: 15; upvalues: a1 (val)
        if a1.props.ListButtonProps.SelectionCallback then
            a1.props.ListButtonProps.SelectionCallback(a1.props.Data)
        end
    end
end

function v1.render(a1) -- Line: 22; upvalues: Text (val), AppFonts (val), Roact (val), White (val), Gray2 (val)
    local v1 = a1.props.Data.localizedName or ""
    local v2 = "+" .. (a1.props.Data.prefix or "")
    local TextSize = a1.props.ListButtonProps.TextSize
    local v3 = Text.GetTextWidth(v2, AppFonts.default:getDefault(), TextSize)
    local createElement = Roact.createElement
    local v4 = {
        Size = a1.props.Size,
        BackgroundTransparency = 1,
        LayoutOrder = a1.props.LayoutOrder,
        Text = "",
    }
    v4[Roact.Event.Activated] = a1.selectionCallback

    return createElement(
        "TextButton",
        v4,
        {
            CountryName = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -v3, 1, 0),
                    Text = v1,
                    Font = AppFonts.default:getDefault(),
                    TextColor3 = White,
                    TextSize = TextSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
            CountryPrefix = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = v2,
                    Font = AppFonts.default:getDefault(),
                    TextColor3 = Gray2,
                    TextSize = TextSize,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }
            ),
        }
    )
end

return v1