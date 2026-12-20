-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.InspectAvatarShopChip
-- Decompile time: 4.58 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRevealProgress = require(ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.useRevealProgress)
local Chip = Foundation.Chip
local View = Foundation.View
local usePreferences = Foundation.Hooks.usePreferences
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName
local u33 = {"ShopChip"}

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), React (val), Chip (val), IconName (val), ChipSize (val), ChipVariant (val)
    -- upvalues: usePreferences (val), useRevealProgress (val), u33 (val), View (val)
    -- types: a1: table
    local v1 = useLocalization({label = "Feature.Profile.Header.InspectAndBuy.Tooltip"})
    local v2 = React.createElement(
        Chip,
        {
            testId = "InspectAvatarShopChip",
            text = v1.label,
            leading = IconName.ShoppingCart,
            size = ChipSize.Small,
            variant = ChipVariant.Utility,
            onActivated = a1.onActivated,
        }
    )
    local progress = useRevealProgress({
        ids = u33,
        isShown = a1.isReady,
        isInstant = usePreferences().reducedMotion == true,
    }).progress
    local fade = a1.fade
    local v3 = {progress, fade}
    local u37 = React.useMemo(
        function() -- Line: 44; upvalues: progress (val), fade (val), React (upval)
            local v1 = progress:map(function(a1) -- Line: 45; types: a1: table
                return 1 - (a1.ShopChip or 0)
            end)

            if fade then
                return (React.joinBindings({hidden = v1, fade = fade}):map(function(a1) -- Line: 50; types: a1: table
                    return (math.max(a1.hidden, a1.fade))
                end))
            end

            return v1
        end,
        v3
    )

    return React.createElement(
        View,
        {
            tag = "anchor-bottom-right auto-xy radius-circle bg-over-media-100",
            ZIndex = 5,
            Position = UDim2.new(1, -12, 1, -(12 + (a1.bottomInset or 0))),
            GroupTransparency = u37,
            Visible = React.useMemo(
                function() -- Line: 55; upvalues: u37 (val)
                    return u37:map(function(a1) -- Line: 56; types: a1: number
                        return a1 < 0.99
                    end)
                end,
                {u37}
            ),
        },
        {Chip = v2}
    )
end