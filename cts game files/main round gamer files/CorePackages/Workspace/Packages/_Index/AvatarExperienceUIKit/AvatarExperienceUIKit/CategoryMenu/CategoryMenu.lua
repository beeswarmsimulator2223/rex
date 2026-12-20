-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.CategoryMenu.CategoryMenu
-- Decompile time: 12.22 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Badge = Foundation.Badge
local Coachmark = Foundation.Coachmark
local IconButton = Foundation.IconButton
local View = Foundation.View
local BadgeVariant = Foundation.Enums.BadgeVariant
local InputSize = Foundation.Enums.InputSize
local IconVariant = Foundation.Enums.IconVariant
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local FFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlags.FFlagAXMigrateAllTabToSduiDev
local u36 = game:DefineFastFlag("AXCategoryMenuBadgePositionTokens2", false)
local TabGroup = require(AvatarExperienceUIKit.TabGroup.TabGroup)
local CategoryMenuButtonsLocationEnum = require(script.Parent.CategoryMenuButtonsLocationEnum)
local u46 = {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalFlex = Enum.UIFlexAlignment.Fill,
}
local u52 = {
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local u57 = {FlexMode = Enum.UIFlexMode.Fill}

local function CategoryMenuButtonGroup(a1)
    -- Line: 75
    -- upvalues: u36 (val), Foundation (val), React (val), FFlagAXMigrateAllTabToSduiDev (val), IconVariant (val)
    -- upvalues: View (val), IconButton (val), InputSize (val), Badge (val), BadgeVariant (val)
    -- types: a1: table
    local u6 = if not u36 then nil else Foundation.Hooks.useTokens()
    local BackgroundColor3 = a1.BackgroundColor3
    local BackgroundTransparency = a1.BackgroundTransparency
    local useMemo = React.useMemo
    local v1 = {a1.buttons, BackgroundColor3, BackgroundTransparency, u6}
    local v2 = useMemo(
        function()
            -- Line: 79
            -- upvalues: React (upval), a1 (val), u36 (upval), FFlagAXMigrateAllTabToSduiDev (upval)
            -- upvalues: IconVariant (upval), View (upval), IconButton (upval), InputSize (upval)
            -- upvalues: BackgroundColor3 (val), BackgroundTransparency (val), Badge (upval), BadgeVariant (upval)
            -- upvalues: u6 (val)
            local v1 = {
                FlexItem = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.None}
                ),
            }
            local createElement_2 = React.createElement
            local v2 = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
            v1.Layout = createElement_2("UIListLayout", v2)

            if a1.buttons then
                local Regular, badgeCount, createElement_3, createElement_4, createElement_5, createElement_6, v3, v4,
                    v5, v6, v7, v8, v9, v10, v11
                local v12 = nil
                v2 = nil

                for i, j in a1.buttons, v12, v2 do
                    v9 = ("Button-%*"):format(j.id)

                    if not u36 then
                        createElement_6 = React.createElement
                        v11 = {
                            onActivated = j.onActivated,
                            LayoutOrder = i,
                            icon = {name = j.icon, variant = IconVariant.Filled},
                            size = InputSize.Small,
                            isDisabled = j.isDisabled,
                            BackgroundColor3 = BackgroundColor3,
                            BackgroundTransparency = if BackgroundTransparency == nil then 1 else BackgroundTransparency,
                        }
                        v1[v9] = (createElement_6(IconButton, v11))
                    else
                        badgeCount = j.badgeCount
                        v10 = false

                        if typeof(badgeCount) == "number" then
                            v10 = badgeCount > 0
                        end

                        Regular = if not FFlagAXMigrateAllTabToSduiDev then
                            IconVariant.Filled
                        else
                            IconVariant.Regular
                        v3 = j.iconVariant or Regular
                        createElement_3 = React.createElement
                        v4 = {LayoutOrder = i, AutomaticSize = Enum.AutomaticSize.XY}
                        v5 = {}
                        createElement_4 = React.createElement
                        v7 = {
                            onActivated = j.onActivated,
                            icon = {name = j.icon, variant = v3},
                            size = InputSize.Medium,
                            isDisabled = j.isDisabled,
                            BackgroundColor3 = BackgroundColor3,
                            BackgroundTransparency = if BackgroundTransparency == nil then 1 else BackgroundTransparency,
                        }
                        v5.IconButton = createElement_4(IconButton, v7)

                        if not v10 then
                            v6 = nil
                        else
                            createElement_5 = React.createElement
                            v7 = {
                                ZIndex = 2,
                                text = if not (badgeCount > 99) then tostring(badgeCount) else "99+",
                                variant = BadgeVariant.Contrast,
                                AnchorPoint = Vector2.new(1, 0),
                            }
                            v8 = if not u6 then
                                UDim2.new(1, 0, 0, -4)
                            else
                                UDim2.new(1, u6.Gap.XXSmall, 0, -u6.Gap.XXSmall)
                            v7.Position = v8
                            v6 = createElement_5(Badge, v7)
                        end

                        v5.CountBadge = v6
                        v1[v9] = (createElement_3(View, v4, v5))
                    end
                end
            end

            return v1
        end,
        v1
    )
    local v3 = nil

    if u36 then
        local paddingRight = a1.paddingRight
        local v4 = {paddingRight}
        v3 = React.useMemo(
            function() -- Line: 154; upvalues: paddingRight (val)
                if paddingRight then
                    return {right = paddingRight}
                end

                return nil
            end,
            v4
        )
    end

    return React.createElement(
        View,
        {
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = a1.LayoutOrder,
            padding = v3,
        },
        v2
    )
end

return React.forwardRef(function(a1, a2)
    -- Line: 205
    -- upvalues: React (val), Foundation (val), FFlagAXCategoryMenuVisualFixes (val)
    -- upvalues: CategoryMenuButtonsLocationEnum (val), u36 (val), View (val), u52 (val), u46 (val)
    -- upvalues: CategoryMenuButtonGroup (val), u57 (val), TabGroup (val), Coachmark (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val)
    -- types: a1: table
    local v1
    local u5 = React.useRef(nil)
    local v2 = Foundation.Hooks.useTokens()
    local v3 = nil

    if FFlagAXCategoryMenuVisualFixes then
        local u15 = React.useRef(nil)
        v3 = u15
        local u20 = React.useRef(false)
        local useEffect = React.useEffect
        local v4 = {a1.activeCategoryId}

        useEffect(
            function() -- Line: 218; upvalues: u20 (val), u15 (val)
                if not u20.current then
                    u20.current = true
                    return
                end

                local current = u15.current

                if current then
                    current.setOffset(0)
                end
            end,
            v4
        )
    end

    local activeTooltipIdx = a1.activeTooltipIdx
    local tooltips = a1.tooltips
    local u31 = if not activeTooltipIdx then
        nil
    else
        if not tooltips then nil else tooltips[activeTooltipIdx]
    local useMemo = React.useMemo
    local v5 = {a1.categories, u31}
    local v6 = useMemo(
        function() -- Line: 233; upvalues: u31 (val), a1 (val), u5 (val)
            local v1
            local v2 = {}

            if not u31 then
                return a1.categories
            end

            for i, j in a1.categories do
                if j.id ~= u31.anchorId then
                    table.insert(v2, j)
                else
                    v1 = table.clone(j)
                    v1.ref = u5

                    table.insert(v2, v1)
                end
            end

            return v2
        end,
        v5
    )
    local categoryBackgroundStyle = if not a1.categoryBackgroundStyle then
        v2.Color.Common.NavigationBar
    else
        a1.categoryBackgroundStyle
    local subcategoryBackgroundStyle = if not a1.subcategoryBackgroundStyle then
        v2.Color.Common.NavigationBar
    else
        a1.subcategoryBackgroundStyle
    local buttonsLocation = if not a1.buttonsLocation then
        CategoryMenuButtonsLocationEnum.SubcategoriesStart
    else
        a1.buttonsLocation
    local v7 = if not a1.buttons then false else #a1.buttons > 0
    local v8 = if not u36 then nil else UDim.new(0, v2.Padding.Medium)
    local subcategories = a1.subcategories
    local v9 = (if not subcategories then false else #subcategories > 0) or v7
    local createElement = React.createElement
    local v10 = {
        ref = a2,
        Position = a1.Position,
        LayoutOrder = a1.LayoutOrder,
        ZIndex = a1.ZIndex,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        layout = u52,
    }
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        layout = u46,
    }
    local v13 = {
        ButtonsStart = if not v7 or buttonsLocation ~= CategoryMenuButtonsLocationEnum.CategoriesStart then
            nil
        else
            React.createElement(
                CategoryMenuButtonGroup,
                {
                    LayoutOrder = 1,
                    buttons = a1.buttons,
                    BackgroundColor3 = categoryBackgroundStyle.Color3,
                    BackgroundTransparency = categoryBackgroundStyle.Transparency,
                }
            ),
        Categories = React.createElement(
            View,
            {
                LayoutOrder = 2,
                Size = UDim2.new(0, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                flexItem = u57,
            },
            {
                TabGroup = React.createElement(
                    TabGroup,
                    {
                        items = v6,
                        activeTabId = a1.activeCategoryId,
                        onTabActivated = a1.onCategoryActivated,
                        tabFontStyle = a1.categoryFontStyle,
                        tabPadding = a1.categoryPadding,
                        tabTextStyle = a1.categoryTextStyle,
                        tabActiveTextStyle = a1.categoryActiveTextStyle,
                        BackgroundColor3 = categoryBackgroundStyle.Color3,
                        BackgroundTransparency = categoryBackgroundStyle.Transparency,
                    }
                ),
            }
        ),
    }
    v13.ButtonsEnd = if not v7 or buttonsLocation ~= CategoryMenuButtonsLocationEnum.CategoriesEnd then
        nil
    else
        React.createElement(
            CategoryMenuButtonGroup,
            {
                LayoutOrder = 3,
                buttons = a1.buttons,
                BackgroundColor3 = categoryBackgroundStyle.Color3,
                BackgroundTransparency = categoryBackgroundStyle.Transparency,
                paddingRight = v8,
            }
        )
    v11.CategoryRow = createElement_2(View, v12, v13)

    if not v9 then
        v1 = nil
    else
        local v14
        local createElement_7 = React.createElement
        v12 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            layout = u46,
        }
        v13 = {
            ButtonsStart = if not v7 or buttonsLocation ~= CategoryMenuButtonsLocationEnum.SubcategoriesStart then
                nil
            else
                React.createElement(
                    CategoryMenuButtonGroup,
                    {
                        LayoutOrder = 1,
                        buttons = a1.buttons,
                        BackgroundColor3 = subcategoryBackgroundStyle.Color3,
                        BackgroundTransparency = subcategoryBackgroundStyle.Transparency,
                    }
                ),
        }
        v13.Subcategories = if not v14 then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(0, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    flexItem = u57,
                },
                {
                    TabGroup = React.createElement(
                        TabGroup,
                        {
                            items = subcategories or {},
                            activeTabId = a1.activeSubcategoryId,
                            onTabActivated = a1.onSubcategoryActivated,
                            tabFontStyle = a1.subcategoryFontStyle,
                            tabPadding = a1.subcategoryPadding,
                            tabTextStyle = a1.subcategoryTextStyle,
                            tabActiveTextStyle = a1.subcategoryActiveTextStyle,
                            BackgroundColor3 = subcategoryBackgroundStyle.Color3,
                            BackgroundTransparency = subcategoryBackgroundStyle.Transparency,
                            controllerRef = v3,
                        }
                    ),
                }
            )
        v13.ButtonsEnd = if not v7
            or buttonsLocation ~= CategoryMenuButtonsLocationEnum.SubcategoriesEnd then
            nil
        else
            React.createElement(
                CategoryMenuButtonGroup,
                {
                    LayoutOrder = 3,
                    buttons = a1.buttons,
                    BackgroundColor3 = subcategoryBackgroundStyle.Color3,
                    BackgroundTransparency = subcategoryBackgroundStyle.Transparency,
                    paddingRight = v8,
                }
            )
        v1 = createElement_7(View, v12, v13)
    end

    v11.SubcategoryRow = v1

    if not u31 then
        v1 = nil
    else
        local createElement_12 = React.createElement
        v12 = {LayoutOrder = 3, title = u31.title, text = u31.text, isOpen = u31.isOpen}
        local side = u31.side or PopoverSide.Bottom
        v12.side = side
        local align = u31.align or PopoverAlign.Center
        v12.align = align
        v12.anchorRef = u5
        v12.onClose = u31.onClose
        v12.actions = u31.actions
        v1 = createElement_12(Coachmark, v12)
    end

    v11.ToolTip = v1

    return createElement(View, v10, v11)
end)