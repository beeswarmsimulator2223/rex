-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.VideoInfo.StatusChip
-- Decompile time: 4.34 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local Badge = Foundation.Badge
local Chip = Foundation.Chip
local View = Foundation.View
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeSize = Foundation.Enums.BadgeSize
local BadgeVariant = Foundation.Enums.BadgeVariant
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local useLocalization = Localization.Hooks.useLocalization
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local u44 = {partnerContent = "Feature.Moments.Label.RobloxPartnerContent"}

local function noop() -- Line: 46
end

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: useLocalization (val), u44 (val), MomentContext (val), React (val), View (val), Chip (val)
    -- upvalues: ChipSize (val), ChipVariant (val), BuilderIcons (val), noop (val)
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), Badge (val), BadgeVariant (val), BadgeSize (val)
    -- upvalues: BadgeShape (val)
    -- types: a1: table
    local isSponsored
    local v1 = useLocalization(u44)
    local v2 = MomentContext.useMoment().store.getData(false)

    if v2.kind == "ad" then
        return React.createElement(
            View,
            {tag = "row align-x-left auto-xy", LayoutOrder = a1.LayoutOrder},
            {
                Chip = React.createElement(
                    Chip,
                    {
                        text = "Ad",
                        size = ChipSize.Small,
                        variant = ChipVariant.Standard,
                        trailing = {iconName = BuilderIcons.Icon.CircleI, onActivated = noop},
                        onActivated = noop,
                    }
                ),
            }
        )
    end

    if v2.kind == "experience" and v2.isOfficialContent then
        return nil
    end

    if not FFlagMomentsRenderAvatarPostsInFeed then
        isSponsored = v2.isSponsored == true
    else
        isSponsored = false

        if v2.kind == "experience" then
            isSponsored = v2.isSponsored
        end
    end

    if not isSponsored then
        return nil
    end

    local partnerContent = v1.partnerContent

    return React.createElement(
        View,
        {tag = "row align-x-left auto-xy", LayoutOrder = a1.LayoutOrder},
        {
            Badge = React.createElement(
                Badge,
                {
                    text = if partnerContent == nil then
                        "Roblox Partner Content"
                    else
                        if partnerContent == "" then "Roblox Partner Content" else partnerContent,
                    variant = BadgeVariant.Neutral,
                    size = BadgeSize.Small,
                    shape = BadgeShape.Box,
                }
            ),
        }
    )
end)