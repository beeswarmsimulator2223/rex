-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow.SocialChipCountsRowContainer
-- Decompile time: 8.89 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)

require(ProfilePlatform.Common.Types)

local Foundation = require(Parent.Foundation)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useAreWebViewsSupported = require(ProfilePlatform.Hooks.useAreWebViewsSupported)
local ChipGroup = require(ProfilePlatform.Components.ChipGroup).ChipGroup
local useLocalUserId = RobloxAppHooks.useLocalUserId
local useSignalProfileInsightsByUserId = require(Parent.ProfileInsights).useSignalProfileInsightsByUserId
local Parent_2 = script.Parent
local useSocialCountsData = require(Parent_2.hooks.useSocialCountsData)
local useSocialCountsActions = require(Parent_2.hooks.useSocialCountsActions)
local useSchoolChip = require(Parent_2.hooks.useSchoolChip)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local ChipSize = Foundation.Enums.ChipSize
local SharedFlags = require(Parent.SharedFlags)
local FFlagAddIEMProfilePage = SharedFlags.FFlagAddIEMProfilePage
local FFlagEnableSocialTabsPage = SharedFlags.FFlagEnableSocialTabsPage
local FFlagProfilePlatformEnableSchoolChip = SharedFlags.FFlagProfilePlatformEnableSchoolChip
local FFlagProfilePlatformGracefulVisibility = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)
local FFlagSocialTabsPageIxpEnabled = require(ProfilePlatform.Flags.FFlagSocialTabsPageIxpEnabled)
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow

return function(a1)
    -- Line: 45
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val), useAreWebViewsSupported (val)
    -- upvalues: useLocalUserId (val), useDynamicSizeMargin (val), FFlagAddIEMProfilePage (val)
    -- upvalues: useSignalProfileInsightsByUserId (val), useSocialCountsData (val), useSocialCountsActions (val)
    -- upvalues: FFlagEnableSocialTabsPage (val), FFlagSocialTabsPageIxpEnabled (val)
    -- upvalues: FFlagProfilePlatformEnableSchoolChip (val), useSchoolChip (val), React (val), Enums (val)
    -- upvalues: FFlagProfilePlatformGracefulVisibility (val), ChipSize (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: ChipGroup (val)
    -- types: a1: table
    local v1
    local v2 = useProfileWrapperContext()
    local v3 = useProfileAnalyticsContext()
    local v4 = useAreWebViewsSupported()
    local v5 = useLocalUserId()
    local v6, v7 = useDynamicSizeMargin()
    local profileId = v2.profileId
    local source = if not FFlagAddIEMProfilePage then nil else v2.sourceInfo.source
    local v8 = useSignalProfileInsightsByUserId({rankingStrategy = "tc_info_boost", userId = profileId})
    local mutualFriends = if not v8 then
        {}
    else
        if not v8.mutualFriends then {} else v8.mutualFriends
    local v9 = {}

    for i, v in ipairs(mutualFriends) do
        table.insert(v9, v.id)
    end

    local u54 = useSocialCountsData(profileId, profileId == tostring(v5), v4, v9)
    local v10 = if not FFlagSocialTabsPageIxpEnabled then nil else v4
    local u82 = useSocialCountsActions(profileId, v1, v3, v9, if not FFlagEnableSocialTabsPage then nil else a1.title, v10)
    local u90 = nil

    if FFlagProfilePlatformEnableSchoolChip then
        u90 = useSchoolChip(v3)
    end

    return (React.createElement(
        "Frame",
        {
            LayoutOrder = a1.layoutOrder,
            Size = a1.size,
            BackgroundTransparency = 1,
            [React.Change.AbsoluteSize] = v7,
            ["AutomaticSize"] = Enum.AutomaticSize.Y,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, v6), PaddingRight = UDim.new(0, v6)}
            ),
            ChipGroup = React.createElement(
                ChipGroup,
                {
                    scrollingEnabledOverride = true,
                    chips = React.useMemo(
                        function()
                            -- Line: 87
                            -- upvalues: FFlagAddIEMProfilePage (upval), source (val), Enums (upval)
                            -- upvalues: FFlagProfilePlatformEnableSchoolChip (upval), u90 (ref), u54 (val)
                            -- upvalues: FFlagProfilePlatformGracefulVisibility (upval), u82 (val), ChipSize (upval)
                            -- upvalues: FFlagLuaAppAddTestIdsForArrow (upval)
                            local isDisabled, v1
                            local v2 = {}
                            local v3 = FFlagAddIEMProfilePage
                                and source == Enums.Sources.InExperienceProfile

                            if FFlagProfilePlatformEnableSchoolChip and u90 and not v3 then
                                table.insert(v2, u90)
                            end

                            for i, v in ipairs(u54) do
                                if v.fieldName ~= "mutualFriendsCount" or tonumber(v.count) ~= 0 then
                                    isDisabled = FFlagProfilePlatformGracefulVisibility

                                    if isDisabled then
                                        isDisabled = false

                                        if v.fieldName == "friendsCount" then
                                            isDisabled = v.isDisabled
                                        end
                                    end

                                    v1 = {
                                        count = v.count,
                                        text = v.text,
                                        layoutOrder = v.layoutOrder,
                                    }
                                    v1.onActivated = if isDisabled then
                                        nil
                                    else
                                        if not FFlagAddIEMProfilePage then
                                            u82[v.fieldName]
                                        else
                                            if source ~= Enums.Sources.InExperienceProfile then
                                                u82[v.fieldName]
                                            else
                                                nil
                                    v1.isDisabled = v.isDisabled
                                    v1.size = ChipSize.Medium
                                    v1.leading = v.leading
                                    v1.testId = if not FFlagLuaAppAddTestIdsForArrow then
                                        nil
                                    else
                                        ("--profile-social-count-%*"):format(v.fieldName)

                                    table.insert(v2, v1)
                                end
                            end

                            return v2
                        end,
                        {u54, u82, u90, source}
                    ),
                    automaticSize = Enum.AutomaticSize.Y,
                    size = UDim2.new(1, 0, 0, 32),
                    layoutOrder = a1.layoutOrder,
                }
            ),
        }
    ))
end