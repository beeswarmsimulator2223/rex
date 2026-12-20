-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.IconOnlyMenu
-- Decompile time: 7.79 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)

require(AvatarExperienceControlBar.ControlBarTypes)

local IconItem = require(AvatarExperienceControlBar.Components.Items.IconItem)
local ImageItem = require(AvatarExperienceControlBar.Components.Items.ImageItem)
local ImageItemWithTooltip = require(AvatarExperienceControlBar.Components.Items.ImageItemWithTooltip)
local ColorItem = require(AvatarExperienceControlBar.Components.Items.ColorItem)
local FFlagAXAddToolTipToIconItemMenu = require(Parent.AvatarExperienceFlags).FFlagAXAddToolTipToIconItemMenu
local FFlagAXMigrateBuilderIcons = require(Parent.AvatarExperienceFlags).FFlagAXMigrateBuilderIcons
local FFlagAXResetAvatarButton = require(Parent.AvatarExperienceFlags).FFlagAXResetAvatarButton
local FFlagMeProfileEntryTooltipEnabled = (require(Parent.AvatarExperienceFlags)).FFlagMeProfileEntryTooltipEnabled

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 29
        -- upvalues: useSemanticTokens (val), React (val), FFlagAXResetAvatarButton (val)
        -- upvalues: FFlagMeProfileEntryTooltipEnabled (val), ImageItemWithTooltip (val), ImageItem (val)
        -- upvalues: IconItem (val), FFlagAXMigrateBuilderIcons (val), FFlagAXAddToolTipToIconItemMenu (val)
        -- upvalues: ColorItem (val), Foundation (val)
        -- types: a1: table
        local u3 = useSemanticTokens()
        local useCallback = React.useCallback
        local v1 = {if not FFlagAXAddToolTipToIconItemMenu then nil else a1.activeItemId}
        local u15 = useCallback(
            function(a1_2)
                -- Line: 32
                -- upvalues: FFlagAXResetAvatarButton (upval), React (upval), FFlagMeProfileEntryTooltipEnabled (upval)
                -- upvalues: ImageItemWithTooltip (upval), ImageItem (upval), IconItem (upval)
                -- upvalues: FFlagAXMigrateBuilderIcons (upval), FFlagAXAddToolTipToIconItemMenu (upval), a1 (val)
                -- upvalues: ColorItem (upval), Foundation (upval)
                -- types: a1_2: table
                local item = a1_2.item
                local isActive = a1_2.isActive
                local onItemActivated = a1_2.onItemActivated
                local v1 = if not FFlagAXResetAvatarButton then
                    function() -- Line: 45; upvalues: onItemActivated (val), item (val)
                        if onItemActivated then
                            onItemActivated(item.id)
                        end

                        if item.onActivated then
                            item.onActivated()
                        end
                    end
                else
                    if item.type ~= "divider" then
                        function() -- Line: 45; upvalues: onItemActivated (val), item (val)
                            if onItemActivated then
                                onItemActivated(item.id)
                            end

                            if item.onActivated then
                                item.onActivated()
                            end
                        end
                    else
                        nil

                if item.type == "image" then
                    return React.createElement(
                        if not FFlagMeProfileEntryTooltipEnabled then ImageItem else if not item.toolTipConfig then ImageItem else ImageItemWithTooltip,
                        {
                            thumbnailUrl = item.thumbnailUrl,
                            isActive = isActive,
                            onActivated = v1,
                            disabled = item.disabled,
                            ref = item.ref,
                            enableFocusAnimation = item.enableFocusAnimation,
                            Visible = item.visible,
                            LayoutOrder = a1_2.index,
                            hideIndicator = item.hideIndicator,
                            toolTipConfig = if not FFlagMeProfileEntryTooltipEnabled then nil else item.toolTipConfig,
                        }
                    )
                end

                if item.type ~= "icon" then
                    if item.type == "color" then
                        return React.createElement(
                            ColorItem,
                            {
                                colors = item.colors,
                                colorSize = item.colorSize,
                                isActive = item.isActive,
                                size = item.size,
                                onActivated = v1,
                                disabled = item.disabled,
                                ref = item.ref,
                                Visible = item.visible,
                                LayoutOrder = a1_2.index,
                                Selectable = item.Selectable,
                            }
                        )
                    end

                    if FFlagAXResetAvatarButton and item.type == "divider" then
                        return React.createElement(
                            Foundation.Divider,
                            {
                                variant = item.variant,
                                ref = item.ref,
                                Visible = item.visible,
                                LayoutOrder = a1_2.index,
                            }
                        )
                    end

                    return nil
                end

                local createElement_2 = React.createElement
                local v2 = IconItem
                local v3 = {
                    icon = item.icon,
                    activeIcon = item.activeIcon,
                    iconSize = item.iconSize,
                }
                v3.iconVariant = if not FFlagAXMigrateBuilderIcons then nil else item.iconVariant
                v3.activeIconVariant = if not FFlagAXMigrateBuilderIcons then
                    nil
                else
                    item.activeIconVariant
                v3.isActive = isActive
                v3.animate = not item.disableAnimation
                v3.onActivated = v1
                v3.disabled = item.disabled
                v3.toolTipConfig = if not FFlagAXAddToolTipToIconItemMenu then
                    item.toolTipConfig
                else
                    if a1.activeItemId == "" then
                        item.toolTipConfig
                    else
                        if not item.toolTipConfig then item.toolTipConfig else nil
                v3.ref = item.ref
                v3.Visible = item.visible
                v3.LayoutOrder = a1_2.index

                return createElement_2(v2, v3)
            end,
            v1
        )

        return React.createElement(
            Foundation.View,
            {
                tag = "auto-xy radius-circle padding-xsmall",
                backgroundStyle = u3.menuBackgroundStyle,
                ref = a2,
                Visible = #a1.items > 0,
                LayoutOrder = a1.LayoutOrder,
                onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                Position = a1.Position,
            },
            (React.useMemo(
                function() -- Line: 116; upvalues: React (upval), a1 (val), u3 (val), u15 (val)
                    local isActive, v1
                    local v2 = {
                        IconOnlyMenuListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = if a1.direction ~= "horizontal" then
                                    Enum.FillDirection.Vertical
                                else
                                    Enum.FillDirection.Horizontal,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, u3.iconOnlyMenuItemGap),
                            }
                        ),
                    }
                    local v3 = nil
                    local v4 = nil

                    for i, j in a1.items, v3, v4 do
                        isActive = if j.type ~= "divider" then
                            if j.isActive == nil then
                                j.id == a1.activeItemId
                            else
                                j.isActive
                        else
                            nil
                        v1 = ("MenuItem-%*"):format(j.id)
                        v2[v1] = (u15({
                            item = j,
                            isActive = isActive,
                            onItemActivated = a1.onItemActivated,
                            index = i,
                        }))
                    end

                    return v2
                end,
                {
                    a1.items,
                    a1.activeItemId,
                    a1.onItemActivated,
                    a1.direction,
                    u15,
                }
            ))
        )
    end)
)