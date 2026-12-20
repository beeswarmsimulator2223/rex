-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Text.Text
-- Decompile time: 5.60 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Interactable = require(Foundation.Components.Interactable)
local GuiObjectChildren = require(Foundation.Utility.GuiObjectChildren)

require(Foundation.Components.Types)

local indexBindable = require(Foundation.Utility.indexBindable)
local normalizeFontFace = require(Foundation.Utility.normalizeFontFace)
local useDefaultTags = require(Foundation.Utility.useDefaultTags)
local withDefaults = require(Foundation.Utility.withDefaults)
local withGuiObjectProps = require(Foundation.Utility.withGuiObjectProps)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)
local FontScales = require(script.Parent.FontScales)
local u54 = {AutoLocalize = false, AutoButtonColor = false, BorderSizePixel = 0, isDisabled = false}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 62
        -- upvalues: withDefaults (val), u54 (val), useDefaultTags (val), useStyleTags (val), React (val)
        -- upvalues: normalizeFontFace (val), ReactIs (val), FontScales (val), withGuiObjectProps (val)
        -- upvalues: indexBindable (val), Interactable (val), GuiObjectChildren (val)
        local u5 = withDefaults(a1, u54)
        local v1 = true

        if u5.onStateChanged == nil then
            v1 = true

            if u5.onActivated == nil then
                v1 = u5.onSecondaryActivated ~= nil
            end
        end

        local v2 = if u5.backgroundStyle == nil then
            "gui-object-defaults text-defaults text-size-defaults text-color-defaults"
        else
            "gui-object-defaults text-defaults text-size-defaults text-color-defaults x-default-transparency"

        if u5.fontStyle and u5.fontStyle.FontSize then
            v2 = v2 .. " x-default-text-size"
        end

        local v3 = useStyleTags((useDefaultTags(u5.tag, v2)))
        local useMemo = React.useMemo
        local v4 = {u5.fontStyle}
        local u39 = useMemo(
            function() -- Line: 75; upvalues: u5 (val), normalizeFontFace (upval)
                return normalizeFontFace(if u5.fontStyle == nil then nil else u5.fontStyle.Font)
            end,
            v4
        )
        local useMemo_2 = React.useMemo
        local v5 = {u39, u5.fontStyle}
        local v6 = useMemo_2(
            function() -- Line: 80; upvalues: u5 (val), u39 (val), ReactIs (upval), FontScales (upval)
                if u5.fontStyle ~= nil
                    and u5.fontStyle.LineHeight ~= nil
                    and u5.fontStyle.FontSize ~= nil
                    and u39 ~= nil then
                    local Family = if not ReactIs.isBinding(u39) then
                        u39.Family
                    else
                        u39:getValue().Family
                    local v1 = FontScales[Family]

                    if v1 == nil then
                        return 0
                    end

                    return (u5.fontStyle.FontSize / v1 * (u5.fontStyle.LineHeight * v1)
                        - u5.fontStyle.FontSize)
                        / 2
                end

                return 0
            end,
            v5
        )

        if u5.padding == nil and v6 ~= 0 then
            u5.padding = Vector2.new(0, v6)
        end

        v5 = withGuiObjectProps(
            u5,
            {
                AutoButtonColor = if (if not v1 then "TextLabel" else "TextButton") ~= "TextButton" then
                    nil
                else
                    u5.AutoButtonColor,
                FontFace = u39,
                LineHeight = if u5.fontStyle == nil then nil else u5.fontStyle.LineHeight,
                OpenTypeFeatures = u5.OpenTypeFeatures,
                RichText = u5.RichText,
                Text = u5.Text,
                TextColor3 = if not u5.textStyle then nil else indexBindable(u5.textStyle, "Color3"),
                TextTransparency = if not u5.textStyle then nil else indexBindable(u5.textStyle, "Transparency"),
                TextDirection = u5.TextDirection,
                TextScaled = u5.TextScaled,
                TextSize = if u5.fontStyle == nil then nil else u5.fontStyle.FontSize,
                TextTruncate = u5.TextTruncate,
                TextWrapped = u5.TextWrapped,
                TextXAlignment = u5.TextXAlignment,
                TextYAlignment = u5.TextYAlignment,
                ref = a2,
                [React.Tag] = v3,
            }
        )
        local v7 = v4

        if v1 then
            v7 = Interactable
            v5.component = v4
            v5.onActivated = u5.onActivated
            v5.onSecondaryActivated = u5.onSecondaryActivated
            v5.onStateChanged = u5.onStateChanged
            v5.stateLayer = u5.stateLayer
            v5.isDisabled = u5.isDisabled
            v5.cursor = u5.cursor
        end

        return React.createElement(v7, v5, GuiObjectChildren(u5))
    end)
)