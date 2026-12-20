-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.MeTabUserProfileHeader
-- Decompile time: 8.56 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local Enums = require(ProfilePlatform.Common.Enums)
local Constants = require(ProfilePlatform.Common.Constants)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local SocialChipCountsRowContainer = require(ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow).SocialChipCountsRowContainer
local CTARow = require(ProfilePlatform.Components.CTARow)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableFontStylisticAlternativesOnSocialScreens = SharedFlags.FFlagEnableFontStylisticAlternativesOnSocialScreens
local FFlagEnableSocialTabsPage = SharedFlags.FFlagEnableSocialTabsPage

return function(a1)
    -- Line: 54
    -- upvalues: useTokens (val), useProfileWrapperContext (val), useProfileFormFactor (val), Enums (val)
    -- upvalues: useProfileJsonComponent (val), FFlagEnableFontStylisticAlternativesOnSocialScreens (val)
    -- upvalues: Constants (val), React (val), View (val), UserTile (val), LayoutMode (val), CTARow (val)
    -- upvalues: HorizontalPageMargin (val), SocialChipCountsRowContainer (val), FFlagEnableSocialTabsPage (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useProfileWrapperContext()
    local v3 = useProfileFormFactor()
    local profileId = v2.profileId
    local v4 = v3.formFactor == Enums.ProfileFormFactor.Wide
    local v5 = useProfileJsonComponent(Enums.Components.UserProfileHeader) or {}
    local names = v5.names or {}
    local v6 = names.username or ""
    local v7 = v5.counts ~= nil
    local v8 = if v6 == "" then
        nil
    else
        if not FFlagEnableFontStylisticAlternativesOnSocialScreens then
            "@" .. v6
        else
            ("<font features=\"zero, ss03\">@%*</font>"):format(v6)
    local AVATAR_HEADSHOT_HEIGHT = if not v4 then Constants.AVATAR_HEADSHOT_HEIGHT else 128
    local createElement = React.createElement
    local v9 = {LayoutOrder = 1, tag = {grow = v4, ["size-full-0"] = not v4}}
    local v10 = if not v4 then
        UDim2.new(1, 0, 0, AVATAR_HEADSHOT_HEIGHT)
    else
        UDim2.fromOffset(0, AVATAR_HEADSHOT_HEIGHT)
    v9.Size = v10
    v10 = {}
    local createElement_2 = React.createElement
    local v11 = {
        userId = profileId,
        title = names.primaryName or "",
        subtitle = v8,
        isPremium = v5.isPremium,
        isVerified = v5.isVerified,
        isRobloxAdmin = v5.isRobloxAdmin,
        layoutMode = LayoutMode.wide,
    }
    local HeadingLarge = if not v4 then
        v1.Typography.HeadingSmall
    else
        v1.Typography.HeadingLarge
    v11.titleStyle = HeadingLarge
    local BodyLarge = if not v4 then v1.Typography.BodyMedium else v1.Typography.BodyLarge
    v11.subtitleStyle = BodyLarge
    v10.UserTile = createElement_2(UserTile, v11)
    local v12 = createElement(View, v9, v10)
    local v13 = React.createElement(
        View,
        {LayoutOrder = 2, tag = {["grow auto-y"] = v4, ["size-full-0 auto-y"] = not v4}},
        {
            Actions = React.createElement(
                CTARow,
                {layoutOrder = 1}
            ),
        }
    )
    local createElement_4 = React.createElement
    local v14 = {
        tag = {["col size-full-0 auto-y"] = true, ["gap-xxlarge"] = v4, ["gap-large"] = not v4},
        LayoutOrder = a1.layoutOrder,
    }
    local v15 = {
        HeaderBlock = React.createElement(
            HorizontalPageMargin,
            {
                backgroundTransparency = 1,
                useAutomaticSizing = true,
                layoutOrder = 1,
                size = UDim2.new(1, 0, 0, 0),
            },
            {
                Row = React.createElement(
                    View,
                    {
                        tag = {
                            ["row align-y-center gap-medium size-full-0 auto-y"] = v4,
                            ["col gap-medium size-full-0 auto-y"] = not v4,
                        },
                    },
                    {Identity = v12, Actions = v13}
                ),
            }
        ),
    }
    v15.SocialCountsRow = if not v7 then
        nil
    else
        React.createElement(
            SocialChipCountsRowContainer,
            {
                layoutOrder = 2,
                size = UDim2.fromScale(1, 0),
                title = if not FFlagEnableSocialTabsPage then nil else ("@%*"):format(v6),
            }
        )

    return createElement_4(View, v14, v15)
end