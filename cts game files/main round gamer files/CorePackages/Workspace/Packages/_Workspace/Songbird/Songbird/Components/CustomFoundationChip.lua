-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.CustomFoundationChip
-- Decompile time: 5.07 ms

local Parent = script:FindFirstAncestor("Songbird").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local Icon = Foundation.Icon
local View = Foundation.View
local Text = Foundation.Text
local withDefaults = Foundation.Utility.withDefaults
local withCommonProps = Foundation.Utility.withCommonProps
local IconSize = Foundation.Enums.IconSize
local IconPosition = Foundation.Enums.IconPosition
local StateLayerMode = Foundation.Enums.StateLayerMode
local CursorType = Foundation.Enums.CursorType
local u31 = {isDisabled = false, isChecked = false}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 50
        -- upvalues: withDefaults (val), u31 (val), useTokens (val), useCursor (val), CursorType (val), React (val)
        -- upvalues: IconPosition (val), View (val), withCommonProps (val), StateLayerMode (val), Icon (val)
        -- upvalues: IconSize (val), Text (val)
        local u5 = withDefaults(a1, u31)
        local v1 = useTokens()
        local v2 = useCursor(CursorType.SmallPill)
        local useMemo = React.useMemo
        local v3 = {u5.icon}
        local v4 = useMemo(
            function() -- Line: 56; upvalues: u5 (val), IconPosition (upval)
                if typeof(u5.icon) == "string" then
                    return {name = u5.icon, position = IconPosition.Left}
                end

                return u5.icon
            end,
            v3
        )
        local Foreground = if not u5.isChecked then
            v1.Color.Content.Emphasis
        else
            v1.Color.ActionSubEmphasis.Foreground
        local createElement = React.createElement
        local v5 = withCommonProps(
            u5,
            {
                GroupTransparency = if not u5.isDisabled then nil else 0.5,
                selection = {Selectable = not u5.isDisabled, SelectionImageObject = v2},
                onActivated = u5.onActivated,
                isDisabled = u5.isDisabled,
                stateLayer = {mode = StateLayerMode.Inverse},
                tag = {
                    ["row gap-xsmall size-0-800 padding-medium auto-x align-y-center align-x-center clip radius-circle"] = true,
                    ["bg-action-sub-emphasis"] = u5.isChecked,
                    ["bg-shift-200"] = not u5.isChecked,
                },
                ref = a2,
            }
        )
        local v6 = {
            Icon = if not v4 then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        name = v4.name,
                        size = IconSize.Small,
                        style = Foreground,
                        LayoutOrder = if v4.position ~= IconPosition.Left then 3 else 1,
                    }
                ),
        }
        v6.Text = if not u5.text or u5.text == "" then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-x size-0-full shrink text-caption-large text-truncate-end",
                    Text = u5.text,
                    textStyle = Foreground,
                }
            )

        return createElement(View, v5, v6)
    end)
)