-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.Modals.RespawnLaterDialog
-- Decompile time: 3.71 ms

local SessionService = game:GetService("SessionService")
local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = (require(Parent.AvatarExperienceNavigation)).Enums.UnifiedLoggingSurface

return function(a1)
    -- Line: 30
    -- upvalues: React (val), useLocalization (val), addUnifiedEventLogging (val), UnifiedEventLogEnums (val)
    -- upvalues: UnifiedLoggingSurface (val), SessionService (val), Dialog (val), DialogSize (val), Orientation (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1 = useLocalization({
        headerText = "Feature.AvatarSwitcher.Heading.RespawnToSwitch",
        contentText = "Feature.AvatarSwitcher.Message.RespawnNotAllowed",
        continueText = "Feature.AvatarSwitcher.Action.OK",
    })

    React.useEffect(
        function()
            -- Line: 39
            -- upvalues: addUnifiedEventLogging (upval), u4 (val), UnifiedEventLogEnums (upval)
            -- upvalues: UnifiedLoggingSurface (upval), SessionService (upval)
            addUnifiedEventLogging(
                u4,
                {
                    elementName = "DEFER_SWITCH_AVATAR_RESPAWN_DISABLED_BUTTON",
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                    surface = UnifiedLoggingSurface.IN_EXPERIENCE_AVATAR_SWITCHER,
                },
                {sessionTagName = SessionService:GetSessionTag("level2a")}
            )
        end,
        {}
    )

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            hasBackdrop = true,
            size = DialogSize.Small,
            onClose = a1.onClose,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = v1.headerText}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                nil,
                {
                    DialogText = React.createElement(
                        Dialog.Text,
                        {Text = v1.contentText}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    orientation = Orientation.Vertical,
                    actions = {
                        {
                            text = v1.continueText,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onDefer,
                            ref = u4,
                        },
                    },
                }
            ),
        }
    )
end