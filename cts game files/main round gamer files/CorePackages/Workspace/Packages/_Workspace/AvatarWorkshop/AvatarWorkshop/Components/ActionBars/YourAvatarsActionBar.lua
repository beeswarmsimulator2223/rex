-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ActionBars.YourAvatarsActionBar
-- Decompile time: 2.63 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Screens = require(AvatarWorkshop.Navigation.Screens)
local useContinueAction = require(AvatarWorkshop.Hooks.useContinueAction)
local useNavigation = require(AvatarWorkshop.Hooks.useNavigation)
local ActionBar = require(script.Parent.ActionBar)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local PinAvatarContainer = require(AvatarWorkshop.Components.PinAvatar.PinAvatarContainer)

return function()
    -- Line: 18
    -- upvalues: useNavigation (val), useContinueAction (val), useLocalization (val), React (val), Screens (val)
    -- upvalues: ActionBar (val), Foundation (val), FFlagAXAvatarWorkshopPinning (val), PinAvatarContainer (val)
    local u1 = useNavigation()
    local v1 = useContinueAction()
    local v2 = useLocalization({
        continue = "Feature.AvatarSwitcher.Action.Continue",
        editAvatar = "Feature.AvatarWorkshop.Action.EditAvatar",
    })

    return React.createElement(
        ActionBar,
        {
            actions = {
                {
                    key = "ContinueButton",
                    testId = "avatar-workshop-continue-button",
                    text = v2.continue,
                    onActivated = v1,
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                },
                {
                    key = "EditAvatarButton",
                    testId = "avatar-workshop-edit-avatar-button",
                    text = v2.editAvatar,
                    onActivated = React.useCallback(
                        function() -- Line: 26; upvalues: u1 (val), Screens (upval)
                            u1.navigate(Screens.Workshop.Customize)
                        end,
                        {u1}
                    ),
                    variant = Foundation.Enums.ButtonVariant.Standard,
                },
            },
            trailing = if not FFlagAXAvatarWorkshopPinning then nil else React.createElement(PinAvatarContainer),
        }
    )
end