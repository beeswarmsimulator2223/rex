-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.DropdownMenu
-- Decompile time: 5.58 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local t = require(CorePackages.Packages.t)
local ArgCheck = require(CorePackages.Workspace.Packages.ArgCheck)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle
local BaseMenu = UIBlox.App.Menu.BaseMenu
local u44 = Images["icons/actions/truncationExpand_small"]
local u54 = ArgCheck.wrap(
    t.strictInterface({
        buttonSize = t.UDim2,
        dropdownList = t.table,
        selectedIndex = t.number,
        onSelection = t.callback,
        layoutOrder = t.number,
    })
)

return function(a1)
    -- Line: 47
    -- upvalues: u54 (val), useStyle (val), React (val), Roact (val), normalizeFontFace (val), ImageSetLabel (val)
    -- upvalues: u44 (val), BaseMenu (val)
    -- types: a1: table
    assert((u54(a1)))

    local v1 = useStyle()
    local CaptionHeader = v1.Font.CaptionHeader
    local v2 = CaptionHeader.RelativeSize * v1.Font.BaseSize
    local ControlInputBackground = if not v1.UIBloxThemeEnabled then
        Color3.fromRGB(79, 84, 95)
    else
        v1.color("ControlInputBackground")
    local u26, u27 = React.useState(false)
    local v3, u32 = React.useState({})
    local v4 = React.useCallback(function() -- Line: 60; upvalues: u27 (val), u26 (val)
        u27(not u26)
    end)
    local useEffect = React.useEffect
    local v5 = {a1.dropdownList, a1.selectedIndex}

    useEffect(
        function() -- Line: 64; upvalues: a1 (val), CaptionHeader (val), u27 (val), u32 (val)
            local v1
            local v2 = {}

            for k, v in pairs(a1.dropdownList) do
                v1 = {
                    leftPaddingOffset = -12,
                    selectedIconPaddingRight = 12,
                    text = v,
                    fontStyle = {Font = CaptionHeader.Font, RelativeSize = CaptionHeader.RelativeSize},
                    onActivated = function() -- Line: 73; upvalues: a1 (upval), k (val), u27 (upval)
                        a1.onSelection(k)
                        u27(false)
                    end,
                    selected = k == a1.selectedIndex,
                }
                v2[k] = v1
            end

            u32(v2)
        end,
        v5
    )

    local createElement = Roact.createElement
    v5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = a1.buttonSize,
        LayoutOrder = a1.layoutOrder,
    }
    local v6 = {
        SpawnButton = Roact.createElement(
            "TextButton",
            {
                Size = UDim2.new(1, 0, 1, 0),
                Text = a1.dropdownList[a1.selectedIndex],
                TextColor3 = Color3.new(1, 1, 1),
                TextSize = v2,
                FontFace = normalizeFontFace(v1.Tokens.Typography.CaptionLarge.Font),
                TextXAlignment = Enum.TextXAlignment.Left,
                BackgroundColor3 = ControlInputBackground,
                BackgroundTransparency = 0,
                LayoutOrder = a1.layoutOrder,
                [Roact.Event.Activated] = v4,
            },
            {
                UICorner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 4)}
                ),
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 12)}
                ),
                UIStroke = Roact.createElement(
                    "UIStroke",
                    {
                        Thickness = 1,
                        Transparency = 0.8,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Color = Color3.new(1, 1, 1),
                    }
                ),
                Arrow = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Image = u44,
                        Size = UDim2.new(0, 16, 0, 16),
                        Position = UDim2.new(1, -28, 0.5, -8),
                    }
                ),
            }
        ),
    }
    local v7 = u26
        and Roact.createElement(
            BaseMenu,
            {
                layoutOrder = 2,
                elementHeight = 40,
                showDropShadow = true,
                buttonProps = v3,
                position = UDim2.new(0, 0, 1, 6),
                background = {Color = ControlInputBackground},
            }
        )
    v6.Dropdown = v7

    return createElement("Frame", v5, v6)
end