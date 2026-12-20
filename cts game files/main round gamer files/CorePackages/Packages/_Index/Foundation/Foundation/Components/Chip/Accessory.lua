-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Chip.Accessory
-- Decompile time: 5.49 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local uiblox = require(Parent.BuilderIcons).Migration.uiblox
local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)
local View = require(Foundation.Components.View)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)
local useCumulativeBackground = require(Foundation.Utility.useCumulativeBackground)
local useTokens = require(Foundation.Providers.Style.useTokens)
local isMigrated = iconMigrationUtils.isMigrated
local isBuilderOrMigratedIcon = iconMigrationUtils.isBuilderOrMigratedIcon
local AvatarGroup = require(Foundation.Components.AvatarGroup)

require(Foundation.Enums.AvatarGroupType)

local useBackgroundStyle = require(Foundation.Providers.Style.BackgroundStyleContext).useBackgroundStyle
require(Foundation.Components.Types)

local useAccessoryVariants = require(script.Parent.useAccessoryVariants)
require(Foundation.Enums.ChipSize)

local ReactionName = require(Foundation.Enums.ReactionName)
local u72 = {
    [ReactionName.Heart] = "reactions/heart",
    [ReactionName.Fire] = "reactions/fire",
    [ReactionName.LaughJoy] = "reactions/laughJoy",
    [ReactionName.Skull] = "reactions/skull",
    [ReactionName.Wow] = "reactions/wow",
    [ReactionName.Crying] = "reactions/crying",
    [ReactionName.ThumbsUp] = "reactions/thumbsUp",
}

local function AvatarGroupWrapper(a1)
    -- Line: 92
    -- upvalues: useBackgroundStyle (val), useCumulativeBackground (val), React (val), AvatarGroup (val)
    -- types: a1: table
    local v1 = useBackgroundStyle()
    local v2 = table.clone(a1.config.props)
    v2.size = a1.size
    v2.backplateStyle = useCumulativeBackground(v1, a1.chipBackgroundStyle)

    return React.createElement(AvatarGroup, v2)
end

return React.memo(function(a1)
    -- Line: 100
    -- upvalues: useTokens (val), React (val), useAccessoryVariants (val), AvatarGroupWrapper (val), Image (val)
    -- upvalues: u72 (val), View (val), isBuilderOrMigratedIcon (val), Icon (val), isMigrated (val), uiblox (val)
    -- types: a1: table
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.config}
    local v3 = useMemo(
        function() -- Line: 102; upvalues: a1 (val)
            if type(a1.config) == "string" then
                return {isCircular = false, iconName = a1.config}
            end

            return a1.config
        end,
        v2
    )
    local v4 = useAccessoryVariants(v1, a1.size, a1.isLeading, v3.type == "AvatarGroup", a1.isIconOnly)

    if v3.type == "AvatarGroup" then
        v2 = React.createElement(AvatarGroupWrapper, a1)
    elseif v3.type == "ReactionGroup" then
        local createElement, v5
        local v6 = {}

        for i = 1, (math.min(#v3.reactions, 3)) do
            createElement = React.createElement
            v5 = {
                key = i,
                Image = u72[v3.reactions[i]],
                Size = v4.accessory.Size,
                LayoutOrder = i,
                testId = ("%*--reaction-%*"):format(a1.testId, i),
            }
            v6[i] = (createElement(Image, v5))
        end

        v2 = React.createElement(
            View,
            {
                tag = "row align-y-center auto-xy",
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = v4.reactions.gap,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                },
                testId = ("%*--reaction-group"):format(a1.testId),
            },
            v6
        )
    elseif not isBuilderOrMigratedIcon(v3.iconName) then
        v2 = React.createElement(
            Image,
            {
                Image = v3.iconName,
                Size = v4.accessory.Size,
                imageStyle = a1.contentStyle,
            }
        )
    else
        local createElement_3 = React.createElement
        local v7 = {}
        local name = if not isMigrated(v3.iconName) then
            v3.iconName
        else
            uiblox[v3.iconName].name
        v7.name = name
        local variant = if not isMigrated(v3.iconName) then
            v3.iconVariant
        else
            uiblox[v3.iconName].variant
        v7.variant = variant
        v7.size = v4.accessory.Size.Y.Offset
        v7.style = a1.contentStyle
        v2 = createElement_3(Icon, v7)
    end

    return React.createElement(
        View,
        {
            tag = "auto-xy",
            padding = v4.accessory.padding,
            onActivated = v3.onActivated,
            isDisabled = a1.isDisabled,
            LayoutOrder = if not a1.isLeading then 3 else 1,
            testId = a1.testId,
        },
        v2
    )
end)