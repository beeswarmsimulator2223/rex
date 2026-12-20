-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ControlsPage.ControlEntry
-- Decompile time: 6.47 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Parent = script.Parent.Parent.Parent
local GlobalConfig = require(Parent.GlobalConfig)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local KeyLabel = UIBlox.App.Menu.KeyLabel
local PointerLabel = require(Parent.Components.PointerLabel)
local Divider = require(Parent.Components.Divider)
local withLocalization = require(Parent.Localization.withLocalization)
local u47 = t.strictInterface({
    actionDescription = t.string,
    inputs = t.table,
    isList = t.optional(t.boolean),
    hasDivider = t.boolean,
    LayoutOrder = t.integer,
})

local function renderHorizontalSpacer(a1, a2, a3) -- Line: 30; upvalues: Roact (val), ThemedTextLabel (val)
    return Roact.createElement(
        ThemedTextLabel,
        {
            themeKey = "TextEmphasis",
            fontKey = "Header1",
            Text = a1,
            Size = a3 and UDim2.new(0, 19, 0, 24) or UDim2.new(0, 19, 0, 16),
            TextYAlignment = a3 and Enum.TextYAlignment.Bottom,
            LayoutOrder = a2,
        }
    )
end

local function renderKey(a1, a2) -- Line: 44; upvalues: Roact (val), KeyLabel (val), PointerLabel (val)
    if a1.EnumType == Enum.KeyCode then
        return Roact.createElement(
            KeyLabel,
            {textThemeKey = "TextEmphasis", keyCode = a1, LayoutOrder = a2}
        )
    end

    return Roact.createElement(
        PointerLabel,
        {input = a1, LayoutOrder = a2}
    )
end

local function renderInputIconContainer(a1, a2)
    -- Line: 60
    -- upvalues: Roact (val), renderKey (val), renderHorizontalSpacer (val), ThemedTextLabel (val)
    local v1, v2, v3
    local v4 = {
        ListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, if a2 then 0 else 7),
            }
        ),
    }
    local v5 = 1
    local v6, v7 = a2, a1

    for i, v in ipairs(a1) do
        if typeof(v) == "table" then
            for i2, i3 in ipairs(v) do
                v2 = string.format("%d_%d", i, i2)
                v3 = "groupedInput" .. v2
                v4[v3] = (renderKey(i3, v5))
                v5 = v5 + 1

                if i2 < #v then
                    v3 = "groupedDivider" .. v2
                    v4[v3] = (Roact.createElement(
                        ThemedTextLabel,
                        {
                            themeKey = "TextEmphasis",
                            fontKey = "Header1",
                            Text = "+",
                            Size = UDim2.new(0, 19, 0, 16),
                            LayoutOrder = v5,
                        }
                    ))
                    v5 = v5 + 1
                end
            end
        else
            v1 = "input" .. i
            v4[v1] = (renderKey(v, v5))
            v5 = v5 + 1

            if v6 and i == #v7 then
                v4.Elipses = renderHorizontalSpacer("...", v5, true)
            end
        end

        if not v6 and i < #v7 then
            v1 = "divider" .. i
            v4[v1] = (Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextEmphasis",
                    fontKey = "Header1",
                    Text = "/",
                    Size = UDim2.new(0, 19, 0, 16),
                    LayoutOrder = v5,
                }
            ))
            v5 = v5 + 1
        end
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 1, 0),
            Position = UDim2.new(1, 0, 0, 0),
        },
        v4
    )
end

return function(a1)
    -- Line: 115
    -- upvalues: GlobalConfig (val), u47 (val), withLocalization (val), Roact (val), ThemedTextLabel (val)
    -- upvalues: Divider (val), renderInputIconContainer (val)
    if GlobalConfig.propValidation then
        assert((u47(a1)))
    end

    return withLocalization({actionDescription = a1.actionDescription})(function(a1_2)
        -- Line: 122
        -- upvalues: Roact (upval), a1 (val), ThemedTextLabel (upval), Divider (upval), renderInputIconContainer (upval)
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, 50),
        }
        local v2 = {
            ActionLabel = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Header2",
                    themeKey = "TextEmphasis",
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(0, 200, 0, 22),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Text = a1_2.actionDescription,
                }
            ),
        }
        local hasDivider = a1.hasDivider
            and Roact.createElement(
                Divider,
                {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1)}
            )
        v2.Divider = hasDivider
        v2.Inputs = renderInputIconContainer(a1.inputs, a1.isList)

        return createElement("Frame", v1, v2)
    end)
end