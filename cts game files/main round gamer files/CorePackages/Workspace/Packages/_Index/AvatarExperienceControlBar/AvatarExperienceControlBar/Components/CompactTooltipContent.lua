-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.CompactTooltipContent
-- Decompile time: 3.44 ms

local Parent = script:FindFirstAncestor("AvatarExperienceControlBar").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u22 = {Selectable = false}
local u23 = {}
u23[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u23[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 23
    -- upvalues: Foundation (val), React (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: ReactFocusNavigation (val), u23 (val), u22 (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = Foundation.Hooks.useScaledValue(296)
    local Size_800 = if not (a1.onDismiss ~= nil) then 0 else v2.Size.Size_800
    local XSmall = if not v1 then 0 else v2.Gap.XSmall
    local u35 = v3 - v2.Padding.Medium * 2 - Size_800 - XSmall
    local v4 = {u35}
    local v5 = React.useMemo(
        function() -- Line: 30; upvalues: u35 (val)
            return {MaxSize = Vector2.new(u35, (1 / 0))}
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v6 = {a1.onDismiss}
    v6 = ReactFocusNavigation.useEventHandlerMap(
        useMemo_2(
            function() -- Line: 36; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a1 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1_2) -- Line: 39; upvalues: a1 (upval)
                        if a1.onDismiss then
                            a1.onDismiss()
                            a1_2:cancel()
                        end
                    end),
                }

                return v1
            end,
            v6
        ),
        (ReactFocusNavigation.useEventMap(u23))
    )

    return React.createElement(
        Foundation.View,
        {
            selectionGroup = false,
            tag = "row align-y-center gap-xsmall auto-xy padding-medium",
            testId = "--control-bar-compact-tooltip",
            ref = v6,
            selection = u22,
        },
        {
            Body = React.createElement(
                Foundation.Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-body-medium text-wrap text-align-x-left content-inverse-default",
                    Text = a1.bodyText,
                    sizeConstraint = v5,
                }
            ),
            CloseSlot = if not v1 then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        LayoutOrder = 2,
                        Size = UDim2.fromOffset(Size_800, v2.Size.Size_500 + v2.Size.Size_50),
                    },
                    {
                        Close = React.createElement(
                            Foundation.View,
                            {
                                tag = "position-center-center anchor-center-center size-800-800 radius-medium",
                                testId = "--control-bar-tooltip-close",
                                onActivated = a1.onDismiss,
                                stateLayer = {mode = Foundation.Enums.StateLayerMode.Inverse},
                                selection = {Selectable = true},
                            },
                            {
                                Icon = React.createElement(
                                    Foundation.Icon,
                                    {
                                        name = Foundation.Enums.IconName.X,
                                        size = Foundation.Enums.IconSize.Medium,
                                        style = v2.Inverse.Content.Emphasis,
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                    }
                                ),
                            }
                        ),
                    }
                ),
        }
    )
end