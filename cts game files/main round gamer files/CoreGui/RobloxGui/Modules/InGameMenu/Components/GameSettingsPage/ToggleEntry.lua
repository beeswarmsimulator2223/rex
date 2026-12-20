-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.ToggleEntry
-- Decompile time: 3.52 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local ToggleSwitch = require(Parent.Components.ToggleSwitch)
local InputLabel = require(script.Parent.InputLabel)
local DeveloperLockLabel = require(script.Parent.DeveloperLockLabel)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local v1 = Roact.PureComponent:extend("ToggleEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    labelKey = t.string,
    lockedToOff = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    subtextEnabled = t.optional(t.boolean),
    subtextKey = t.optional(t.string),
    checked = t.boolean,
    onToggled = t.callback,
    buttonRef = t.optional(t.table),
    NextSelectionUp = t.optional(t.union(t.Instance, t.table)),
})

function v1.init(a1) -- Line: 31
    a1.state = {isSelectable = true}
end

function v1.render(a1)
    -- Line: 37
    -- upvalues: Roact (val), GuiService (val), InputLabel (val), DeveloperLockLabel (val), withLocalization (val)
    -- upvalues: ThemedTextLabel (val), ToggleSwitch (val)
    local buttonRef = a1.props.buttonRef

    if not buttonRef then
        buttonRef = Roact.createRef()
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = a1.props.LayoutOrder,
        Size = UDim2.new(1, 0, 0, 56),
        Selectable = a1.state.isSelectable,
    }

    v1[Roact.Event.SelectionGained] = function() -- Line: 45; upvalues: GuiService (upval), buttonRef (val), a1 (val)
        GuiService.SelectedCoreObject = buttonRef:getValue()
        a1:setState({isSelectable = false})
    end

    local v2 = {
        Padding = Roact.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 30), PaddingLeft = UDim.new(0, 24)}
        ),
        ControlLabel = Roact.createElement(
            InputLabel,
            {localizationKey = a1.props.labelKey}
        ),
    }
    local lockedToOff = a1.props.lockedToOff
        and Roact.createElement(
            DeveloperLockLabel,
            {
                Size = UDim2.new(1, -72, 0.25, 0),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
            }
        )
    v2.LockedLabel = lockedToOff
    local subtextEnabled = a1.props.subtextEnabled
        and withLocalization({text = a1.props.subtextKey})(function(a1)
            -- Line: 66
            -- upvalues: Roact (upval), ThemedTextLabel (upval)
            return Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextDefault",
                    fontKey = "CaptionBody",
                    TextTransparency = 0.5,
                    Text = a1.text,
                    Size = UDim2.new(1, -72, 0.25, 0),
                    Position = UDim2.new(0, 0, 1, 0),
                    AnchorPoint = Vector2.new(0, 1),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                }
            )
        end)
    v2.SubtextLabel = subtextEnabled
    local createElement_5 = Roact.createElement
    local v3 = {Position = UDim2.new(1, 0, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5)}
    local checked = a1.props.checked and not a1.props.lockedToOff
    v3.checked = checked
    v3.onToggled = a1.props.onToggled
    local lockedToOff_2 = a1.props.lockedToOff or a1.props.isDisabled
    v3.disabled = lockedToOff_2
    v3.buttonRef = buttonRef

    function v3.onSelectionLost() -- Line: 86; upvalues: a1 (val)
        a1:setState({isSelectable = true})
    end

    function v3.onSelectionGained() -- Line: 91; upvalues: a1 (val)
        a1:setState({isSelectable = false})
    end

    v3.NextSelectionUp = a1.props.NextSelectionUp
    v2.Toggle = createElement_5(ToggleSwitch, v3)

    return createElement("Frame", v1, v2)
end

return v1