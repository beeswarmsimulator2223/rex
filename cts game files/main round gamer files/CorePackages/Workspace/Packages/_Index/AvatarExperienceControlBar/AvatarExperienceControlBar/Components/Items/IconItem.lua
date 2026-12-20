-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Items.IconItem
-- Decompile time: 14.98 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ReactOtter = require(Parent.ReactOtter)
local Tooltip = require(AvatarExperienceControlBar.Components.Tooltip)

require(AvatarExperienceControlBar.ControlBarTypes)

local FFlagAXAddToolTipToIconItemMenu = require(Parent.AvatarExperienceFlags).FFlagAXAddToolTipToIconItemMenu
local FFlagAXMigrateBuilderIcons = require(Parent.AvatarExperienceFlags).FFlagAXMigrateBuilderIcons
local isBuilderIcon = Foundation.Utility.isBuilderIcon
local IconVariant = Foundation.Enums.IconVariant
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local useHoverBinding = require(AvatarExperienceControlBar.Hooks.useHoverBinding)
local X = if not FFlagAXMigrateBuilderIcons then
    "icons/navigation/close"
else
    Foundation.Enums.IconName.X
local u46 = {dampingRatio = 1, frequency = 5}

return React.forwardRef(function(a1, a2)
    -- Line: 44
    -- upvalues: useSemanticTokens (val), useHoverBinding (val), ReactOtter (val), FFlagAXMigrateBuilderIcons (val)
    -- upvalues: X (val), IconVariant (val), React (val), u46 (val), FFlagAXAddToolTipToIconItemMenu (val)
    -- upvalues: Foundation (val), Tooltip (val), isBuilderIcon (val)
    -- types: a1: table
    local Icon_2, View_4, contentDisabledTransparency_3, createElement_7, createElement_8, v1, v2, v3, v4, v5, v6
    local u3 = useSemanticTokens()
    local v7, v8 = useHoverBinding()
    local v9, u11 = ReactOtter.useAnimatedBinding(0)
    local u13 = a1.isActive or false
    local size = if not a1.size then u3.defaultIconContainerSize else a1.size
    local iconSize = if not a1.iconSize then
        if not FFlagAXMigrateBuilderIcons then u3.defaultIconSize else u3.defaultLegacyIconSize
    else
        a1.iconSize
    local activeIcon = if not a1.activeIcon then X else a1.activeIcon
    local activeIconVariant = if not FFlagAXMigrateBuilderIcons then
        nil
    else
        if not a1.activeIconVariant then IconVariant.Regular else a1.activeIconVariant
    local activeIconSize = if not a1.activeIconSize then
        if activeIcon ~= X then iconSize else u3.closeIconSize
    else
        a1.activeIconSize
    local useEffect = React.useEffect
    local v10 = {u13, a1.animate}

    useEffect(
        function() -- Line: 64; upvalues: a1 (val), u11 (val), ReactOtter (upval), u13 (val), u46 (upval)
            local v1

            if a1.animate then
                v1 = if not u13 then 0 else 1
                u11(ReactOtter.spring(v1, u46))

                return
            end

            v1 = if not u13 then 0 else 1
            u11((ReactOtter.instant(v1)))
        end,
        v10
    )

    if not FFlagAXAddToolTipToIconItemMenu then
        local View_7, createElement_14, v11, v12
        local createElement_10 = React.createElement
        local View_5 = Foundation.View
        v10 = {tag = "radius-circle", Size = UDim2.new(0, size, 0, size), onStateChanged = v8}
        v10.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
        v10.onActivated = a1.onActivated
        v10.disabled = a1.disabled
        v10.ref = a2
        v10.LayoutOrder = a1.LayoutOrder
        v1 = {}
        local createElement_11 = React.createElement
        local View_6 = Foundation.View
        local v13 = {Size = UDim2.fromScale(1, 1)}
        v13.Visible = if not a1.isActive then true else if a1.animate then true else false
        v13.backgroundStyle = if not a1.disabled then
            v7:map(function(a1) -- Line: 210; upvalues: u3 (val)
                return {
                    Color3 = u3.hoverIconBackgroundStyle.Color3,
                    Transparency = if not a1 then 1 else u3.hoverIconBackgroundStyle.Transparency,
                }
            end)
        else
            nil
        v13.tag = if not FFlagAXMigrateBuilderIcons then
            "radius-circle position-center-center anchor-center-center clip"
        else
            {
                ["radius-circle position-center-center anchor-center-center clip"] = true,
                ["row align-x-center align-y-center"] = isBuilderIcon(a1.icon),
            }
        local v14 = {}

        if not FFlagAXMigrateBuilderIcons or not isBuilderIcon(a1.icon) then
            local createElement_13 = React.createElement
            local Image_3 = Foundation.Image
            v2 = {
                tag = "position-center-center anchor-center-center content-emphasis",
                Image = a1.icon,
                Size = v9:map(function(a1) -- Line: 241; upvalues: iconSize (val); types: a1: number
                    local v1 = math.round((1 - a1) * iconSize)
                    return UDim2.fromOffset(v1, v1)
                end),
            }
            v3 = {Color3 = u3.contentForegroundStyle.Color3}
            local contentDisabledTransparency_5 = if not a1.disabled then
                u3.contentForegroundStyle.Transparency
            else
                u3.contentDisabledTransparency
            v3.Transparency = contentDisabledTransparency_5
            v2.imageStyle = v3
            v12 = createElement_13(Image_3, v2)
        else
            local createElement_12 = React.createElement
            local Icon_3 = Foundation.Icon
            v2 = {
                tag = "position-center-center anchor-center-center content-emphasis",
                name = a1.icon,
                size = v9:map(function(a1) -- Line: 226; upvalues: iconSize (val); types: a1: number
                    return (math.round((1 - a1) * iconSize))
                end),
            }
            local iconVariant_2 = if not a1.iconVariant then
                IconVariant.Regular
            else
                a1.iconVariant
            v2.variant = iconVariant_2
            v3 = {Color3 = u3.contentForegroundStyle.Color3}
            local contentDisabledTransparency_4 = if not a1.disabled then
                u3.contentForegroundStyle.Transparency
            else
                u3.contentDisabledTransparency
            v3.Transparency = contentDisabledTransparency_4
            v2.style = v3
            v12 = createElement_12(Icon_3, v2)
        end

        v14.IconImage = v12
        v1.Icon = createElement_11(View_6, v13, v14)

        if u13 then
            createElement_14 = React.createElement
            View_7 = Foundation.View
            v13 = {
                Size = UDim2.fromScale(1, 1),
                GroupTransparency = v9:map(function(a1) -- Line: 257; types: a1: number
                    return 1 - a1
                end),
            }
            v13.backgroundStyle = if not a1.disabled then
                v7:map(function(a1) -- Line: 262; upvalues: u3 (val)
                    if a1 then
                        return u3.hoverIconBackgroundStyle
                    end

                    return u3.activeIconBackgroundStyle
                end)
            else
                nil
            v13.tag = if not FFlagAXMigrateBuilderIcons then
                "radius-circle position-center-center anchor-center-center clip"
            else
                {
                    ["radius-circle position-center-center anchor-center-center clip"] = true,
                    ["row align-x-center align-y-center"] = isBuilderIcon(activeIcon),
                }
            v14 = {}
            v12 = if not FFlagAXMigrateBuilderIcons or not isBuilderIcon(activeIcon) then
                React.createElement(
                    Foundation.Image,
                    {
                        tag = "position-center-center anchor-center-center clip content-emphasis",
                        Image = activeIcon,
                        Size = v9:map(function(a1) -- Line: 287; upvalues: activeIconSize (val); types: a1: number
                            local v1 = math.round(a1 * activeIconSize)
                            return UDim2.fromOffset(v1, v1)
                        end),
                    }
                )
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        tag = "position-center-center anchor-center-center clip content-emphasis",
                        name = activeIcon,
                        size = v9:map(function(a1) -- Line: 278; upvalues: iconSize (val); types: a1: number
                            return (math.round((1 - a1) * iconSize))
                        end),
                        variant = activeIconVariant,
                    }
                )
            v14.ActiveIconImage = v12
            v11 = createElement_14(View_7, v13, v14)
        elseif not a1.animate then
            v11 = nil
        else
            createElement_14 = React.createElement
            View_7 = Foundation.View
            v13 = {
                Size = UDim2.fromScale(1, 1),
                GroupTransparency = v9:map(function(a1) -- Line: 257; types: a1: number
                    return 1 - a1
                end),
            }
            v13.backgroundStyle = if not a1.disabled then
                v7:map(function(a1) -- Line: 262; upvalues: u3 (val)
                    if a1 then
                        return u3.hoverIconBackgroundStyle
                    end

                    return u3.activeIconBackgroundStyle
                end)
            else
                nil
            v13.tag = if not FFlagAXMigrateBuilderIcons then
                "radius-circle position-center-center anchor-center-center clip"
            else
                {
                    ["radius-circle position-center-center anchor-center-center clip"] = true,
                    ["row align-x-center align-y-center"] = isBuilderIcon(activeIcon),
                }
            v14 = {}
            v12 = if not FFlagAXMigrateBuilderIcons or not isBuilderIcon(activeIcon) then
                React.createElement(
                    Foundation.Image,
                    {
                        tag = "position-center-center anchor-center-center clip content-emphasis",
                        Image = activeIcon,
                        Size = v9:map(function(a1) -- Line: 287; upvalues: activeIconSize (val); types: a1: number
                            local v1 = math.round(a1 * activeIconSize)
                            return UDim2.fromOffset(v1, v1)
                        end),
                    }
                )
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        tag = "position-center-center anchor-center-center clip content-emphasis",
                        name = activeIcon,
                        size = v9:map(function(a1) -- Line: 278; upvalues: iconSize (val); types: a1: number
                            return (math.round((1 - a1) * iconSize))
                        end),
                        variant = activeIconVariant,
                    }
                )
            v14.ActiveIconImage = v12
            v11 = createElement_14(View_7, v13, v14)
        end

        v1.ActiveIcon = v11

        return createElement_10(View_5, v10, v1)
    end

    local createElement = React.createElement
    local View = Foundation.View
    v10 = {
        tag = "row align-x-center align-y-center",
        Size = UDim2.new(0, size, 0, size),
        LayoutOrder = a1.LayoutOrder,
    }
    v1 = {}
    local createElement_2 = React.createElement
    local toolTipConfig = a1.toolTipConfig
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v15 = {tag = "radius-circle", Size = UDim2.new(0, size, 0, size), onStateChanged = v8}
    v15.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v15.onActivated = a1.onActivated
    v15.disabled = a1.disabled
    v15.ref = a2
    v15.LayoutOrder = a1.LayoutOrder
    v2 = {}
    local createElement_4 = React.createElement
    local View_3 = Foundation.View
    local v16 = {Size = UDim2.fromScale(1, 1)}
    v16.Visible = if not a1.isActive then true else if a1.animate then true else false
    v16.backgroundStyle = if not a1.disabled then
        v7:map(function(a1) -- Line: 98; upvalues: u3 (val)
            return {
                Color3 = u3.hoverIconBackgroundStyle.Color3,
                Transparency = if not a1 then 1 else u3.hoverIconBackgroundStyle.Transparency,
            }
        end)
    else
        nil
    v16.tag = if not FFlagAXMigrateBuilderIcons then
        "radius-circle position-center-center anchor-center-center clip"
    else
        {
            ["radius-circle position-center-center anchor-center-center clip"] = true,
            ["row align-x-center align-y-center"] = isBuilderIcon(a1.icon),
        }
    local v17 = {}

    if not FFlagAXMigrateBuilderIcons or not isBuilderIcon(a1.icon) then
        local createElement_6 = React.createElement
        local Image = Foundation.Image
        v5 = {
            tag = "position-center-center anchor-center-center content-emphasis",
            Image = a1.icon,
            Size = v9:map(function(a1) -- Line: 129; upvalues: iconSize (val); types: a1: number
                local v1 = math.round((1 - a1) * iconSize)
                return UDim2.fromOffset(v1, v1)
            end),
        }
        v6 = {Color3 = u3.contentForegroundStyle.Color3}
        local contentDisabledTransparency_2 = if not a1.disabled then
            u3.contentForegroundStyle.Transparency
        else
            u3.contentDisabledTransparency
        v6.Transparency = contentDisabledTransparency_2
        v5.imageStyle = v6
        v4 = createElement_6(Image, v5)
    else
        local createElement_5 = React.createElement
        local Icon = Foundation.Icon
        v5 = {
            tag = "position-center-center anchor-center-center content-emphasis",
            name = a1.icon,
            size = v9:map(function(a1) -- Line: 114; upvalues: iconSize (val); types: a1: number
                return (math.round((1 - a1) * iconSize))
            end),
        }
        local iconVariant = if not a1.iconVariant then IconVariant.Regular else a1.iconVariant
        v5.variant = iconVariant
        v6 = {Color3 = u3.contentForegroundStyle.Color3}
        local contentDisabledTransparency = if not a1.disabled then
            u3.contentForegroundStyle.Transparency
        else
            u3.contentDisabledTransparency
        v6.Transparency = contentDisabledTransparency
        v5.style = v6
        v4 = createElement_5(Icon, v5)
    end

    v17.IconImage = v4
    v2.Icon = createElement_4(View_3, v16, v17)

    if u13 then
        createElement_7 = React.createElement
        View_4 = Foundation.View
        v16 = {
            Size = UDim2.fromScale(1, 1),
            GroupTransparency = v9:map(function(a1) -- Line: 145; types: a1: number
                return 1 - a1
            end),
        }
        v16.backgroundStyle = if not a1.disabled then
            v7:map(function(a1) -- Line: 150; upvalues: u3 (val)
                if a1 then
                    return u3.hoverIconBackgroundStyle
                end

                return u3.activeIconBackgroundStyle
            end)
        else
            nil
        v16.tag = if not FFlagAXMigrateBuilderIcons then
            "radius-circle position-center-center anchor-center-center clip"
        else
            {
                ["radius-circle position-center-center anchor-center-center clip"] = true,
                ["row align-x-center align-y-center"] = isBuilderIcon(activeIcon),
            }
        v17 = {}

        if not FFlagAXMigrateBuilderIcons or not isBuilderIcon(activeIcon) then
            v4 = React.createElement(
                Foundation.Image,
                {
                    tag = "position-center-center anchor-center-center clip content-emphasis",
                    Image = activeIcon,
                    Size = v9:map(function(a1) -- Line: 181; upvalues: activeIconSize (val); types: a1: number
                        local v1 = math.round(a1 * activeIconSize)
                        return UDim2.fromOffset(v1, v1)
                    end),
                }
            )
        else
            createElement_8 = React.createElement
            Icon_2 = Foundation.Icon
            v5 = {
                tag = "size-full-full position-center-center anchor-center-center content-emphasis",
                name = activeIcon,
                size = v9:map(function(a1) -- Line: 166; upvalues: iconSize (val); types: a1: number
                    return (math.round(a1 * iconSize))
                end),
                variant = activeIconVariant,
            }
            v6 = {Color3 = u3.contentForegroundStyle.Color3}
            contentDisabledTransparency_3 = if not a1.disabled then
                u3.contentForegroundStyle.Transparency
            else
                u3.contentDisabledTransparency
            v6.Transparency = contentDisabledTransparency_3
            v5.style = v6
            v4 = createElement_8(Icon_2, v5)
        end

        v17.ActiveIconImage = v4
        v3 = createElement_7(View_4, v16, v17)
    elseif not a1.animate then
        v3 = nil
    else
        createElement_7 = React.createElement
        View_4 = Foundation.View
        v16 = {
            Size = UDim2.fromScale(1, 1),
            GroupTransparency = v9:map(function(a1) -- Line: 145; types: a1: number
                return 1 - a1
            end),
        }
        v16.backgroundStyle = if not a1.disabled then
            v7:map(function(a1) -- Line: 150; upvalues: u3 (val)
                if a1 then
                    return u3.hoverIconBackgroundStyle
                end

                return u3.activeIconBackgroundStyle
            end)
        else
            nil
        v16.tag = if not FFlagAXMigrateBuilderIcons then
            "radius-circle position-center-center anchor-center-center clip"
        else
            {
                ["radius-circle position-center-center anchor-center-center clip"] = true,
                ["row align-x-center align-y-center"] = isBuilderIcon(activeIcon),
            }
        v17 = {}

        if not FFlagAXMigrateBuilderIcons or not isBuilderIcon(activeIcon) then
            v4 = React.createElement(
                Foundation.Image,
                {
                    tag = "position-center-center anchor-center-center clip content-emphasis",
                    Image = activeIcon,
                    Size = v9:map(function(a1) -- Line: 181; upvalues: activeIconSize (val); types: a1: number
                        local v1 = math.round(a1 * activeIconSize)
                        return UDim2.fromOffset(v1, v1)
                    end),
                }
            )
        else
            createElement_8 = React.createElement
            Icon_2 = Foundation.Icon
            v5 = {
                tag = "size-full-full position-center-center anchor-center-center content-emphasis",
                name = activeIcon,
                size = v9:map(function(a1) -- Line: 166; upvalues: iconSize (val); types: a1: number
                    return (math.round(a1 * iconSize))
                end),
                variant = activeIconVariant,
            }
            v6 = {Color3 = u3.contentForegroundStyle.Color3}
            contentDisabledTransparency_3 = if not a1.disabled then
                u3.contentForegroundStyle.Transparency
            else
                u3.contentDisabledTransparency
            v6.Transparency = contentDisabledTransparency_3
            v5.style = v6
            v4 = createElement_8(Icon_2, v5)
        end

        v17.ActiveIconImage = v4
        v3 = createElement_7(View_4, v16, v17)
    end

    v2.ActiveIcon = v3
    v1.TooltipIconItem = createElement_2(Tooltip, toolTipConfig, createElement_3(View_2, v15, v2))

    return createElement(View, v10, v1)
end)