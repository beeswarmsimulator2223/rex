-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ActionBars.CustomizeActionBar
-- Decompile time: 1.53 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useContinueAction = require(AvatarWorkshop.Hooks.useContinueAction)
local ActionBar = require(script.Parent.ActionBar)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local PinAvatarContainer = require(AvatarWorkshop.Components.PinAvatar.PinAvatarContainer)

return function()
    -- Line: 16
    -- upvalues: useContinueAction (val), useLocalization (val), React (val), ActionBar (val), Foundation (val)
    -- upvalues: FFlagAXAvatarWorkshopPinning (val), PinAvatarContainer (val)
    return React.createElement(
        ActionBar,
        {
            actions = {
                {
                    key = "ContinueButton",
                    testId = "avatar-workshop-continue-button",
                    text = (useLocalization({continue = "Feature.AvatarSwitcher.Action.Continue"})).continue,
                    onActivated = useContinueAction(),
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                },
            },
            trailing = if not FFlagAXAvatarWorkshopPinning then nil else React.createElement(PinAvatarContainer),
        }
    )
end