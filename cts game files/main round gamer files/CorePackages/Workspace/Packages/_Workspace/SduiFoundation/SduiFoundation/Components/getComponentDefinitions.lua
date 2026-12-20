-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.getComponentDefinitions
-- Decompile time: 13.61 ms

local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local Parent = SduiFoundation.Parent
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiParsers = SduiCoreSystem.SduiParsers
local t = require(Parent.t)
local parseBooleanProp_ = SduiParsers.parseBooleanProp_
local parseCallbackProp_ = SduiParsers.parseCallbackProp_
local parseColorTokenProp_ = SduiParsers.parseColorTokenProp_
local parseIconProp_ = SduiParsers.parseIconProp_
local parseIntegerProp_ = SduiParsers.parseIntegerProp_
local parseNumberProp_ = SduiParsers.parseNumberProp_
local parseStringProp_ = SduiParsers.parseStringProp_
local parseUDimProp_ = SduiParsers.parseUDimProp_
local parseUDim2Prop_ = SduiParsers.parseUDim2Prop_
local parseVector2Prop_ = SduiParsers.parseVector2Prop_
local getLuaTableEnumParser = SduiParsers.getLuaTableEnumParser
local FFlagSduiCheckboxComponent = require(SduiFoundation.Flags.FFlagSduiCheckboxComponent)
local FFlagSduiFoundationFloatingBanner = require(SduiFoundation.Flags.FFlagSduiFoundationFloatingBanner)
local FFlagSduiFoundationRating = require(SduiFoundation.Flags.FFlagSduiFoundationRating)
local FFlagSduiFoundationStatusBadge = require(SduiFoundation.Flags.FFlagSduiFoundationStatusBadge)
local FFlagSduiFoundationStatusIndicator = require(SduiFoundation.Flags.FFlagSduiFoundationStatusIndicator)
local FFlagMigrateSduiButton = require(Parent.SharedFlags).FFlagMigrateSduiButton
local FFlagMigrateSduiChip = require(Parent.SharedFlags).FFlagMigrateSduiChip
local FFlagMigrateSduiIcon = require(Parent.SharedFlags).FFlagMigrateSduiIcon
local FFlagMigrateSduiSkeleton = require(Parent.SharedFlags).FFlagMigrateSduiSkeleton
local FFlagSduiChipAccessoryProps = require(Parent.SharedFlags).FFlagSduiChipAccessoryProps
local FFlagSduiTabs = (require(Parent.SharedFlags)).FFlagSduiTabs

return function()
    -- Line: 36
    -- upvalues: SduiComponentType (val), FFlagMigrateSduiButton (val), SduiFoundation (val), parseVector2Prop_ (val)
    -- upvalues: getLuaTableEnumParser (val), Foundation (val), parseIconProp_ (val), parseNumberProp_ (val)
    -- upvalues: parseBooleanProp_ (val), parseIntegerProp_ (val), parseCallbackProp_ (val), parseUDim2Prop_ (val)
    -- upvalues: parseStringProp_ (val), parseUDimProp_ (val), FFlagSduiCheckboxComponent (val)
    -- upvalues: FFlagMigrateSduiChip (val), FFlagSduiChipAccessoryProps (val), t (val)
    -- upvalues: FFlagSduiFoundationFloatingBanner (val), FFlagMigrateSduiIcon (val), parseColorTokenProp_ (val)
    -- upvalues: FFlagSduiFoundationRating (val), FFlagMigrateSduiSkeleton (val), FFlagSduiFoundationStatusBadge (val)
    -- upvalues: FFlagSduiFoundationStatusIndicator (val), FFlagSduiTabs (val)
    local v1
    local v2 = {}
    local Button = SduiComponentType.Button

    if not FFlagMigrateSduiButton then
        v1 = nil
    else
        v1 = {
            getLazyComponent = function() -- Line: 40; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiButton)
            end,
        }
        v1.propParsers = {
            anchorPoint = parseVector2Prop_,
            cursorType = getLuaTableEnumParser(Foundation.Enums.CursorType, "string"),
            fillBehavior = getLuaTableEnumParser(Foundation.Enums.FillBehavior, "string"),
            icon = parseIconProp_,
            inputDelay = parseNumberProp_,
            isDisabled = parseBooleanProp_,
            isLoading = parseBooleanProp_,
            layoutOrder = parseIntegerProp_,
            onActivated = parseCallbackProp_,
            position = parseUDim2Prop_,
            selectable = parseBooleanProp_,
            size = getLuaTableEnumParser(Foundation.Enums.InputSize, "string"),
            tag = parseStringProp_,
            testId = parseStringProp_,
            text = parseStringProp_,
            variant = getLuaTableEnumParser(Foundation.Enums.ButtonVariant, "string"),
            visible = parseBooleanProp_,
            width = parseUDimProp_,
            zIndex = parseNumberProp_,
        }
    end

    v2[Button] = v1
    local Checkbox = SduiComponentType.Checkbox
    v1 = if not FFlagSduiCheckboxComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 69; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiCheckbox)
            end,
        }
    v2[Checkbox] = v1
    local Chip = SduiComponentType.Chip

    if not FFlagMigrateSduiChip then
        v1 = nil
    else
        v1 = {
            getLazyComponent = function() -- Line: 76; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiChip)
            end,
        }
        v1.propParsers = {
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            text = parseStringProp_,
            leadingIconName = parseStringProp_,
            leadingIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            leadingIsCircular = parseBooleanProp_,
            leadingOnActivated = parseCallbackProp_,
            trailingIconName = parseStringProp_,
            trailingIconVariant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            trailingIsCircular = parseBooleanProp_,
            trailingOnActivated = parseCallbackProp_,
            onActivated = parseCallbackProp_,
            isChecked = parseBooleanProp_,
            size = getLuaTableEnumParser(Foundation.Enums.ChipSize, "string"),
        }
        v1.propInterface = if not FFlagSduiChipAccessoryProps then
            nil
        else
            {
                leading = t.optional(t.table),
                trailing = t.optional(t.table),
            }
    end

    v2[Chip] = v1
    local FloatingBanner = SduiComponentType.FloatingBanner
    v1 = if not FFlagSduiFoundationFloatingBanner then
        nil
    else
        {
            getLazyComponent = function() -- Line: 107; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiFloatingBanner)
            end,
        }
    v2[FloatingBanner] = v1
    local Icon = SduiComponentType.Icon

    if not FFlagMigrateSduiIcon then
        v1 = nil
    else
        v1 = {
            getLazyComponent = function() -- Line: 114; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiIcon)
            end,
        }
        v1.propParsers = {
            name = getLuaTableEnumParser(Foundation.Enums.IconName, "string"),
            style = parseColorTokenProp_,
            size = getLuaTableEnumParser(Foundation.Enums.IconSize, "string"),
            variant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
            anchorPoint = parseVector2Prop_,
            layoutOrder = parseIntegerProp_,
            position = parseUDim2Prop_,
            visible = parseBooleanProp_,
            zIndex = parseNumberProp_,
            testId = parseStringProp_,
        }
    end

    v2[Icon] = v1
    local Rating = SduiComponentType.Rating
    v2[Rating] = if not FFlagSduiFoundationRating then
        nil
    else
        {
            getLazyComponent = function() -- Line: 134; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiRating)
            end,
        }
    local Skeleton = SduiComponentType.Skeleton
    v2[Skeleton] = if not FFlagMigrateSduiSkeleton then
        nil
    else
        {
            getLazyComponent = function() -- Line: 141; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiSkeleton)
            end,
        }
    local StatusBadge = SduiComponentType.StatusBadge
    v2[StatusBadge] = if not FFlagSduiFoundationStatusBadge then
        nil
    else
        {
            getLazyComponent = function() -- Line: 148; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiStatusBadge)
            end,
        }
    local StatusIndicator = SduiComponentType.StatusIndicator
    v2[StatusIndicator] = if not FFlagSduiFoundationStatusIndicator then
        nil
    else
        {
            getLazyComponent = function() -- Line: 155; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiStatusIndicator)
            end,
        }
    local Tabs = SduiComponentType.Tabs
    v2[Tabs] = if not FFlagSduiTabs then
        nil
    else
        {
            getLazyComponent = function() -- Line: 162; upvalues: SduiFoundation (upval)
                return require(SduiFoundation.Components.SduiTabs)
            end,
        }

    return v2
end