-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlLayouts.KeyboardControls
-- Decompile time: 2.68 ms

local CorePackages = game:GetService("CorePackages")
local Roact = (require(CorePackages.Packages.InGameMenuDependencies)).Roact
local Parent = script.Parent.Parent.Parent.Parent
local Controls = require(Parent.Resources.Controls)
local ControlLayoutContainer = require(script.Parent.Parent.ControlLayoutContainer)
local PaddedScrollFrame = require(Parent.Components.PaddedScrollFrame)
local ControlEntry = require(script.Parent.Parent.ControlEntry)
local ControlEntryHeader = require(script.Parent.Parent.ControlEntryHeader)

return function(a1)
    -- Line: 26
    -- upvalues: Roact (val), Controls (val), ControlEntryHeader (val), ControlEntry (val), ControlLayoutContainer (val)
    -- upvalues: PaddedScrollFrame (val)
    local title, v1, v2
    local v3 = {
        ListLayout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    v3.Padding = Roact.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 95), PaddingRight = UDim.new(0, 95)}
    )
    v3.SizeConstraint = Roact.createElement(
        "UISizeConstraint",
        {MaxSize = Vector2.new(1090, (1 / 0)), MinSize = Vector2.new(150, 0)}
    )
    local v4 = 0
    local v5 = 0
    local v6 = 1

    for i, v in ipairs(Controls.keybinds) do
        title = v.title
        v4 = v4 + 1
        v1 = title .. "_header"
        v3[v1] = (Roact.createElement(
            ControlEntryHeader,
            {title = title, LayoutOrder = v6}
        ))
        v6 = v6 + 1

        for i2, i3 in ipairs(v.controls) do
            v5 = v5 + 1
            v2 = title .. "_" .. i2
            v3[v2] = (Roact.createElement(
                ControlEntry,
                {
                    LayoutOrder = v6,
                    actionDescription = i3.desc,
                    inputs = i3.inputs,
                    isList = i3.list,
                    hasDivider = i2 ~= #v.controls,
                }
            ))
            v6 = v6 + 1
        end
    end

    return Roact.createElement(
        ControlLayoutContainer,
        {titleText = "CoreScripts.InGameMenu.Controls.KeyboardAndMouseTitle"},
        {
            ScrollContent = Roact.createElement(
                PaddedScrollFrame,
                {
                    CanvasSize = UDim2.new(0, 0, 0, v4 * 45 + v5 * 50),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    Size = UDim2.new(1, 0, 1, -130),
                },
                {
                    ListContainer = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            AnchorPoint = Vector2.new(0.5, 0),
                            Position = UDim2.new(0.5, 0, 0, 0),
                        },
                        v3
                    ),
                }
            ),
        }
    )
end