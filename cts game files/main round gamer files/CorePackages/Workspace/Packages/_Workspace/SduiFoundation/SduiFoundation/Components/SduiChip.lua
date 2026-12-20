-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiChip
-- Decompile time: 5.73 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local Chip = Foundation.Chip
local FFlagSduiChipAccessoryProps = require(Parent.SharedFlags).FFlagSduiChipAccessoryProps
local FFlagSduiChipSizeAndVariant = (require(Parent.SharedFlags)).FFlagSduiChipSizeAndVariant

return React.memo(function(a1)
    -- Line: 66
    -- upvalues: FFlagSduiChipAccessoryProps (val), React (val), Chip (val), FFlagSduiChipSizeAndVariant (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local anchorPoint = a1.anchorPoint
    local position = a1.position
    local leading = nil

    if not FFlagSduiChipAccessoryProps then
        if a1.leadingIconName then
            leading = if a1.leadingIconVariant or a1.leadingIsCircular then
                {
                    iconName = a1.leadingIconName,
                    iconVariant = a1.leadingIconVariant,
                    isCircular = a1.leadingIsCircular,
                    onActivated = a1.leadingOnActivated,
                }
            else
                if not a1.leadingOnActivated then
                    a1.leadingIconName
                else
                    {
                        iconName = a1.leadingIconName,
                        iconVariant = a1.leadingIconVariant,
                        isCircular = a1.leadingIsCircular,
                        onActivated = a1.leadingOnActivated,
                    }
        end
    elseif a1.leading then
        leading = a1.leading
    elseif a1.leadingIconName then
        leading = if a1.leadingIconVariant or a1.leadingIsCircular then
            {
                iconName = a1.leadingIconName,
                iconVariant = a1.leadingIconVariant,
                isCircular = a1.leadingIsCircular,
                onActivated = a1.leadingOnActivated,
            }
        else
            if not a1.leadingOnActivated then
                a1.leadingIconName
            else
                {
                    iconName = a1.leadingIconName,
                    iconVariant = a1.leadingIconVariant,
                    isCircular = a1.leadingIsCircular,
                    onActivated = a1.leadingOnActivated,
                }
    end

    local trailing = nil

    if not FFlagSduiChipAccessoryProps then
        if a1.trailingIconName then
            trailing = if a1.trailingIconVariant or a1.trailingIsCircular then
                {
                    iconName = a1.trailingIconName,
                    iconVariant = a1.trailingIconVariant,
                    isCircular = a1.trailingIsCircular,
                    onActivated = a1.trailingOnActivated,
                }
            else
                if not a1.trailingOnActivated then
                    a1.trailingIconName
                else
                    {
                        iconName = a1.trailingIconName,
                        iconVariant = a1.trailingIconVariant,
                        isCircular = a1.trailingIsCircular,
                        onActivated = a1.trailingOnActivated,
                    }
        end
    elseif a1.trailing then
        trailing = a1.trailing
    elseif a1.trailingIconName then
        trailing = if a1.trailingIconVariant or a1.trailingIsCircular then
            {
                iconName = a1.trailingIconName,
                iconVariant = a1.trailingIconVariant,
                isCircular = a1.trailingIsCircular,
                onActivated = a1.trailingOnActivated,
            }
        else
            if not a1.trailingOnActivated then
                a1.trailingIconName
            else
                {
                    iconName = a1.trailingIconName,
                    iconVariant = a1.trailingIconVariant,
                    isCircular = a1.trailingIsCircular,
                    onActivated = a1.trailingOnActivated,
                }
    end

    local createElement = React.createElement
    local v1 = {
        text = a1.text,
        leading = leading,
        trailing = trailing,
        onActivated = a1.onActivated,
        isChecked = a1.isChecked,
        Selectable = a1.selectable,
    }
    local chipSize = if not FFlagSduiChipSizeAndVariant then a1.size else a1.chipSize
    v1.size = chipSize
    v1.variant = if not FFlagSduiChipSizeAndVariant then nil else a1.variant
    v1.LayoutOrder = layoutOrder
    v1.AnchorPoint = anchorPoint
    v1.Position = position

    return createElement(Chip, v1)
end)