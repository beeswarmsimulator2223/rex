-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.View.View
-- Decompile time: 7.75 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Logger = require(Foundation.Utility.Logger)
local Interactable = require(Foundation.Components.Interactable)
local Flags = require(Foundation.Utility.Flags)
local GuiObjectChildren = require(Foundation.Utility.GuiObjectChildren)

require(Foundation.Components.Types)

local useDefaultTags = require(Foundation.Utility.useDefaultTags)
local withDefaults = require(Foundation.Utility.withDefaults)
local withGuiObjectProps = require(Foundation.Utility.withGuiObjectProps)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)

require(Foundation.Enums.ControlState)

local u50 = {AutoLocalize = false, BorderSizePixel = 0, isDisabled = false}
u50.layout = {SortOrder = Enum.SortOrder.LayoutOrder}
local u53 = false

return (React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 46
        -- upvalues: withDefaults (val), u50 (val), useDefaultTags (val), useStyleTags (val), Flags (val), React (val)
        -- upvalues: u53 (ref), Logger (val), withGuiObjectProps (val), Interactable (val), GuiObjectChildren (val)
        local u47, v1, v2
        local u5 = withDefaults(a1, u50)
        local v3 = useStyleTags((useDefaultTags(u5.tag, if u5.backgroundStyle == nil then "gui-object-defaults" else "gui-object-defaults x-default-transparency")))
        local u24 = true

        if u5.onStateChanged == nil then
            u24 = true

            if u5.onActivated == nil then
                u24 = u5.onSecondaryActivated ~= nil
            end
        end

        if not Flags.FoundationViewMemoizationChanges then
            local useMemo = React.useMemo
            v1 = {u5.GroupTransparency}
            u47 = useMemo(
                function() -- Line: 65; upvalues: u5 (val)
                    if u5.GroupTransparency == nil then
                        return false
                    end

                    if type(u5.GroupTransparency) == "table" then
                        return true
                    end

                    return 0 < u5.GroupTransparency
                end,
                v1
            )
        else
            v2 = false

            if u5.GroupTransparency ~= nil then
                v2 = true

                if type(u5.GroupTransparency) ~= "table" then
                    v2 = 0 < u5.GroupTransparency
                end
            end

            u47 = v2
        end

        if not Flags.FoundationViewMemoizationChanges then
            local v4 = {u47, u24}
            v2 = React.useMemo(
                function() -- Line: 93; upvalues: u47 (ref), u24 (val), u5 (val), Logger (upval)
                    if not u47 then
                        if u24 then
                            return "ImageButton"
                        end

                        return "Frame"
                    end

                    if u24 and not u5.isDisabled then
                        Logger:warning("Some state changes are not supported with GroupTransparency")
                    end

                    return "CanvasGroup"
                end,
                v4
            )
        else
            v2 = if not u47 then if not u24 then "Frame" else "ImageButton" else "CanvasGroup"

            if u47 and u24 and not u5.isDisabled and not u53 then
                u53 = true
                Logger:warning("Some state changes are not supported with GroupTransparency")
            end
        end

        local v5 = withGuiObjectProps(
            u5,
            {
                AutoButtonColor = if v2 ~= "ImageButton" then nil else false,
                GroupTransparency = if not u47 then nil else u5.GroupTransparency,
                ref = a2,
                [React.Tag] = v3,
            }
        )
        v1 = v2

        if u24 then
            v1 = Interactable
            v5.component = v2
            v5.onActivated = u5.onActivated
            v5.onSecondaryActivated = u5.onSecondaryActivated
            v5.onStateChanged = u5.onStateChanged
            v5.stateLayer = u5.stateLayer
            v5.isDisabled = u5.isDisabled
            v5.cursor = u5.cursor
        end

        return (React.createElement(v1, v5, (GuiObjectChildren(u5))))
    end))
))