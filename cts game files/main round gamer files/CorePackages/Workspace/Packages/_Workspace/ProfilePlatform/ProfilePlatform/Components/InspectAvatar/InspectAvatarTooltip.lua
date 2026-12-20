-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.InspectAvatarTooltip
-- Decompile time: 15.70 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useInspectAvatarTooltip = require(script.Parent.useInspectAvatarTooltip)
local FFlagProfileInspectAndBuyTooltipGamepadFocus = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyTooltipGamepadFocus)
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Radius = Foundation.Enums.Radius
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ButtonVariant = Foundation.Enums.ButtonVariant

return (React.forwardRef(function(a1, a2)
    -- Line: 36
    -- upvalues: useTokens (val), useInspectAvatarTooltip (val), useLocalization (val), React (val)
    -- upvalues: FFlagProfileInspectAndBuyTooltipGamepadFocus (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Popover (val), PopoverSide (val), PopoverAlign (val)
    -- upvalues: Radius (val), View (val), Text (val), IconButton (val), IconName (val), IconSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = useInspectAvatarTooltip()
    local v2 = useLocalization({
        title = "Feature.Profile.Header.InspectAndBuy.Tooltip",
        body = "Feature.Profile.Description.InspectAndBuy",
    })
    local useImperativeHandle = React.useImperativeHandle
    local v3 = {u5.onDismiss}

    useImperativeHandle(
        a2,
        function() -- Line: 44; upvalues: u5 (val)
            return {onDismiss = u5.onDismiss}
        end,
        v3
    )

    local v4 = nil

    if FFlagProfileInspectAndBuyTooltipGamepadFocus then
        v4 = useAppFocusRoot({
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = u5.showTooltip,
        })
    end

    return React.createElement(
        Popover.Root,
        {isOpen = u5.showTooltip},
        {
            Anchor = React.createElement(
                Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
            Content = React.createElement(
                Popover.Content,
                {
                    hasArrow = true,
                    side = PopoverSide.Right,
                    align = PopoverAlign.Center,
                    radius = Radius.Medium,
                    backgroundStyle = v1.Color.System.Contrast,
                },
                {
                    Layout = React.createElement(
                        View,
                        {
                            tag = "col gap-xsmall auto-y padding-medium",
                            Size = UDim2.fromOffset(160, 0),
                            ref = if not FFlagProfileInspectAndBuyTooltipGamepadFocus then nil else v4,
                        },
                        {
                            Header = React.createElement(
                                View,
                                {
                                    tag = "row flex-between align-y-center size-full-0 auto-y",
                                    LayoutOrder = 1,
                                },
                                {
                                    Title = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-title-large content-inverse-emphasis",
                                            Text = v2.title,
                                        }
                                    ),
                                    CloseButton = React.createElement(
                                        IconButton,
                                        {
                                            icon = IconName.X,
                                            size = IconSize.Small,
                                            onActivated = u5.onDismiss,
                                            variant = ButtonVariant.OverMedia,
                                        }
                                    ),
                                }
                            ),
                            Body = React.createElement(
                                Text,
                                {
                                    tag = "size-full-0 auto-y text-body-medium content-inverse-default",
                                    TextWrapped = true,
                                    LayoutOrder = 2,
                                    Text = v2.body,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end))