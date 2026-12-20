-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.InExpDropdownWithPopover
-- Decompile time: 9.48 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Radius = Foundation.Enums.Radius
local Text = Foundation.Text
local View = Foundation.View
local SideModalDropdownButton = require(GenericAbuseReporting.Common.SideModalDropdownButton)
local u40 = {offset = 5, position = PopoverSide.Bottom}

return React.memo(function(a1)
    -- Line: 57
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), View (val), Text (val)
    -- upvalues: Icon (val), IconName (val), Popover (val), SideModalDropdownButton (val), PopoverAlign (val), u40 (val)
    -- upvalues: Radius (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local v1 = React.useRef(nil)
    local v2, u14 = React.useState(0)
    local onOpenChange = a1.onOpenChange
    local v3 = {onOpenChange}
    local u21 = React.useCallback(
        function(a1) -- Line: 67; upvalues: onOpenChange (val), u5 (val); types: a1: boolean
            if onOpenChange then
                onOpenChange(a1)
            end

            u5(a1)
        end,
        v3
    )
    local useMemo = React.useMemo
    local v4 = {a1.items, a1.value}
    local v5 = useMemo(
        function() -- Line: 74; upvalues: a1 (val)
            if a1.value == nil then
                return nil
            end

            for i, j in a1.items do
                if j.id == a1.value then
                    return j
                end
            end

            return nil
        end,
        v4
    )
    local v6 = {u4, u21}
    v3 = React.useCallback(
        function() -- Line: 86; upvalues: u21 (val), u4 (val)
            u21(not u4)
        end,
        v6
    )
    local v7 = {u21}
    local u41 = React.useCallback(
        function() -- Line: 90; upvalues: u21 (val)
            u21(false)
        end,
        v7
    )
    local v8 = {u41}
    v6 = React.useMemo(
        function() -- Line: 94; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u41 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(u41)}

            return v1
        end,
        v8
    )
    local text = if not v5 then a1.placeholder or "" else v5.text
    local items = a1.items
    local onItemChanged = a1.onItemChanged
    local value = a1.value

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y padding-top-xxsmall",
            ref = v1,
            onAbsoluteSizeChanged = function(a1) -- Line: 145; upvalues: u14 (val); types: a1: userdata
                u14(a1.AbsoluteSize.X)
            end,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Popover = React.createElement(
                Popover.Root,
                {isOpen = u4},
                {
                    Trigger = React.createElement(
                        SideModalDropdownButton,
                        {onActivated = v3, text = text}
                    ),
                    Anchor = React.createElement(
                        Popover.Anchor,
                        {anchorRef = v1}
                    ),
                    Menu = React.createElement(
                        Popover.Content,
                        {
                            hasArrow = false,
                            align = PopoverAlign.End,
                            side = u40,
                            onPressedOutside = u41,
                            radius = Radius.Medium,
                        },
                        React.createElement(
                            FocusRoot,
                            {
                                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ModerationOverlay,
                                isFocusable = u4,
                                isAutoFocusRoot = u4,
                                isIsolated = u4,
                                eventHandlers = v6,
                            },
                            {
                                Menu = React.createElement(
                                    View,
                                    {
                                        tag = "col align-x-center align-y-center gap-xsmall auto-y padding-xsmall stroke-default radius-medium",
                                        Size = UDim2.new(0, v2 - 2, 0, -2),
                                    },
                                    (React.useMemo(
                                        function()
                                            -- Line: 107
                                            -- upvalues: items (val), value (val), React (upval), View (upval)
                                            -- upvalues: u21 (val), onItemChanged (val), Text (upval), Icon (upval)
                                            -- upvalues: IconName (upval)
                                            local createElement, v1, v2, v3, v4, v5
                                            local v6 = {}
                                            local v7 = nil
                                            local v8 = nil

                                            for i, j in items, v7, v8 do
                                                local id = j.id
                                                v4 = id == value
                                                v5 = ("item-%*"):format((tostring(id)))
                                                createElement = React.createElement
                                                v1 = {
                                                    LayoutOrder = i,
                                                    onActivated = function()
                                                        -- Line: 114
                                                        -- upvalues: u21 (upval), onItemChanged (upval), id (val)
                                                        u21(false)
                                                        onItemChanged(id)
                                                    end,
                                                }
                                                v1.selection = {Selectable = true}
                                                v1.tag = {["row flex-between size-full-0 auto-y padding-small radius-medium"] = true, ["bg-shift-200"] = v4}
                                                v2 = {Text = React.createElement(
                                                    Text,
                                                    {
                                                        TextWrapped = true,
                                                        tag = "auto-xy",
                                                        LayoutOrder = 1,
                                                        Text = j.text,
                                                        TextXAlignment = Enum.TextXAlignment.Left,
                                                    }
                                                )}
                                                v3 = v4
                                                    and React.createElement(
                                                        Icon,
                                                        {LayoutOrder = 2, name = IconName.CheckLarge}
                                                    )
                                                    or nil
                                                v2.Check = v3
                                                v6[v5] = (createElement(View, v1, v2))
                                            end

                                            return v6
                                        end,
                                        {items, value, onItemChanged, u21}
                                    ))
                                ),
                            }
                        )
                    ),
                }
            ),
        }
    )
end)