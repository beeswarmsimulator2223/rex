-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.Prompts.EnhancedAvatarHeadsFtuxPrompt
-- Decompile time: 9.08 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AXPartialPageModal = require(AvatarExperienceCommon.Components.AXPartialPageModal.AXPartialPageModal)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local useFocusOnMountEffect = require(AvatarExperienceCommon.Hooks.useFocusOnMountEffect)
local u46 = {}
u46[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u46[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 29
    -- upvalues: useNavigation (val), useLocalization (val), React (val), ReactFocusNavigation (val), u46 (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusOnMountEffect (val), View (val)
    -- upvalues: Text (val), AXPartialPageModal (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u33
    local u2 = useNavigation()
    local v1 = useLocalization({
        confirmButtonText = "Feature.Avatar.Action.GotIt",
        enhancedAvatarHeadsTitle = "Feature.Avatar.Title.EnhancedAvatarHeads",
        enhancedAvatarHeadsMessage = "Feature.Avatar.Message.EnhancedAvatarHeads",
    })
    local params = u2.state.params or {}
    local onConfirm = a1.onConfirm

    if not onConfirm then
        onConfirm = params.onConfirm
    end

    local v2 = {u2}
    local u20 = React.useCallback(
        function() -- Line: 40; upvalues: u2 (val)
            u2.goBack()
        end,
        v2
    )
    local v3 = {onConfirm, u20}
    local u28 = React.useCallback(
        function() -- Line: 44; upvalues: u20 (val), onConfirm (val)
            u20()

            if onConfirm then
                onConfirm()
            end
        end,
        v3
    )
    v2, u33 = React.useState(false)
    local v4 = React.useRef(nil)
    local v5 = ReactFocusNavigation.useEventMap(u46, v4)
    local v6 = {u28}

    ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function() -- Line: 55; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u28 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 58; upvalues: u28 (upval)
                        a1.cancelled = true
                        u28()
                    end),
                }

                return v1
            end,
            v6
        ),
        v5
    )

    React.useEffect(
        function() -- Line: 67; upvalues: u33 (val)
            u33(true)
        end,
        {}
    )

    useFocusOnMountEffect(v4, 0.15)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            SelectionGroup = true,
            Size = UDim2.fromScale(1, 1),
            ref = v4,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        },
        {
            Modal = React.createElement(
                AXPartialPageModal,
                {
                    visible = v2,
                    onBackgroundPress = u28,
                    buttonStackProps = {
                        rowLayout = false,
                        buttons = {
                            {
                                props = {
                                    onActivated = u28,
                                    text = v1.confirmButtonText,
                                    variant = ButtonVariant.Emphasis,
                                    size = InputSize.Medium,
                                },
                            },
                        },
                    },
                },
                {
                    ViewFrame = React.createElement(
                        View,
                        {tag = "col align-x-left align-y-top size-full-0 auto-y padding-bottom-xxlarge"},
                        {
                            PromptBodyTitle = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy padding-bottom-small padding-top-medium text-heading-small text-wrap text-align-x-left",
                                    LayoutOrder = 1,
                                    Text = v1.enhancedAvatarHeadsTitle,
                                }
                            ),
                            PromptBodyText = React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-body-large text-wrap text-align-x-left",
                                    LayoutOrder = 2,
                                    Text = v1.enhancedAvatarHeadsMessage,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end