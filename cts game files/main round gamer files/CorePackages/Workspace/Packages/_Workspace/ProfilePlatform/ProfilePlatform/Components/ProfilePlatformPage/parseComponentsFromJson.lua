-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.parseComponentsFromJson
-- Decompile time: 27.31 ms

local u607
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UserProfileHeader = require(ProfilePlatform.Components.UserProfileHeader)
local MeTabUserProfileHeader = require(ProfilePlatform.Components.UserProfileHeader.MeTabUserProfileHeader)
local About = require(ProfilePlatform.Components.About)
local ContactDescription = require(ProfilePlatform.Components.ContactDescription)
local CommunityProfileHeader = require(ProfilePlatform.Components.CommunityProfileHeader)
local CoverPhoto = require(ProfilePlatform.Components.CoverPhoto)
local CurrentlyWearing = require(ProfilePlatform.Components.CurrentlyWearing)
local Store = require(ProfilePlatform.Components.Store)
local ViewFullProfile = require(ProfilePlatform.Components.ViewFullProfile)
local ViewMore = require(ProfilePlatform.Components.ViewMore)
local ProfileTemplateSection = require(ProfilePlatform.Components.ProfileTemplateSection)
local profileTemplateSections = require(ProfilePlatform.Components.ProfileTemplateSection.profileTemplateSections)
local Inventory = require(ProfilePlatform.Components.Inventory)
local FavoriteExperiences = require(ProfilePlatform.Components.FavoriteExperiences)
local ContactProfileHeader = require(ProfilePlatform.Components.ContactProfileHeader)
local Experiences = require(ProfilePlatform.Components.Experiences)
local ExperiencesWideCarousel = require(ProfilePlatform.Components.ExperiencesWideCarousel)
local SocialLinks = require(ProfilePlatform.Components.SocialLinks)
local CommunityLocked = require(ProfilePlatform.Components.CommunityLocked)
local Events = require(ProfilePlatform.Components.Events)
local Announcements = require(ProfilePlatform.Components.Announcements)
local GroupForumsDiscovery = require(ProfilePlatform.Components.GroupForumsDiscovery)
local ProfileCompletion = require(ProfilePlatform.Components.ProfileCompletion)
local CurrentlyPlaying = require(ProfilePlatform.Components.CurrentlyPlaying)
local CTARow = require(ProfilePlatform.Components.CTARow)
local Moments = require(ProfilePlatform.Components.Moments)
local SeededPymkCarouselContainer = require(ProfilePlatform.Components.SeededPymkCarousel.SeededPymkCarouselContainer)
local Constants = require(Parent.ProfilePlatform.Common.Constants)
local Enums = require(Parent.ProfilePlatform.Common.Enums)
local getPeekViewOpenHeightByProfileType = require(ProfilePlatform.Utils.getPeekViewOpenHeightByProfileType)
local FFlagProfilePlatformEnableFavoriteExperiences = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableFavoriteExperiences)
local FFlagProfilePlatformEnableStore = require(Parent.SharedFlags).FFlagProfilePlatformEnableStore
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagProfilePlatformEnableInventory = require(Parent.SharedFlags).FFlagProfilePlatformEnableInventory
local FFlagAddCommunityLockedToCommunityProfile = require(Parent.SharedFlags).FFlagAddCommunityLockedToCommunityProfile
local FFlagExperiencesOnProfile = (require(Parent.SharedFlags)).FFlagExperiencesOnProfile
local FFlagEnableProfileCompletion = require(Parent.SharedFlags).FFlagEnableProfileCompletion
local FFlagProfilePlatformEnableLazyLoadingComponents = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableLazyLoadingComponents)
local FFlagAddEventsToCommunityProfile = require(ProfilePlatform.Flags.FFlagAddEventsToCommunityProfile)
local FFlagGroupAnnouncementsSdui = require(Parent.SharedFlags).FFlagGroupAnnouncementsSdui
local FFlagGroupForumsDiscoverySdui = require(Parent.SharedFlags).FFlagGroupForumsDiscoverySdui
local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagAboutBeforeActionClient = require(ProfilePlatform.Flags.FFlagAboutBeforeActionClient)
local FFlagProfilePlatformEnableMoments = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableMoments)
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagLuaProfileWebParity = require(Parent.SharedFlags).FFlagLuaProfileWebParity

local function orderWithAboutBeforeActions(a1)
    -- Line: 59
    -- upvalues: FFlagAboutBeforeActionClient (val), Enums (val), FFlagProfilePlatformAddCurrentlyPlaying (val)
    -- upvalues: Cryo (val)
    -- types: a1: table
    if not FFlagAboutBeforeActionClient then
        return a1
    end

    local v1 = nil
    local v2 = nil
    local v3 = nil

    for i, v in ipairs(a1) do
        if v == Enums.Components.About then
            v1 = i
        elseif v == Enums.Components.Actions then
            v2 = i
        elseif FFlagProfilePlatformAddCurrentlyPlaying and v == Enums.Components.CurrentlyPlaying then
            v3 = i
        end
    end

    if v1 ~= nil and v2 ~= nil and not (v1 < v2) then
        local v4, v5
        local v6 = Cryo.List.join(
            {},
            a1
        )

        if FFlagProfilePlatformAddCurrentlyPlaying and v3 then
            v4 = v6[v1]
            v5 = v6[v3]
            local v7 = v6[v2]
            v6[v3] = v4
            v6[v2] = v5
            v6[v1] = v7

            return v6
        end

        v4 = v6[v2]
        v5 = v6[v1]
        v6[v1] = v4
        v6[v2] = v5

        return v6
    end

    return a1
end

local function moveMomentsToTop(a1) -- Line: 87; upvalues: Enums (val), Cryo (val); types: a1: table
    local v1 = nil

    for i, v in ipairs(a1) do
        if v == Enums.Components.Moments then
            v1 = i
            break
        end
    end

    if v1 == nil then
        return a1
    end

    local v2 = Cryo.List.join(
        {},
        a1
    )
    table.remove(v2, v1)

    local v3 = 1

    for i2, i3 in ipairs(v2) do
        if i3 == Enums.Components.CurrentlyWearing then
            v3 = i2
            break
        end
    end

    table.insert(v2, v3, Enums.Components.Moments)

    return v2
end

local u203 = {
    [Enums.Components.UserProfileHeader] = UserProfileHeader,
    [Enums.Components.CurrentlyWearing] = CurrentlyWearing,
    [Enums.Components.Actions] = CTARow,
}
local v1 = if not FFlagExperiencesOnProfile then Experiences else ExperiencesWideCarousel
u203[Enums.Components.Experiences] = v1
u203[Enums.Components.ViewFullProfile] = ViewFullProfile
u203[Enums.Components.About] = About.About
v1 = if not FFlagProfilePlatformEnableFavoriteExperiences then nil else FavoriteExperiences
u203[Enums.Components.FavoriteExperiences] = v1
v1 = if not FFlagProfilePlatformEnableInventory then nil else Inventory
u203[Enums.Components.Inventory] = v1
v1 = if not FFlagProfilePlatformEnableStore then nil else Store
u203[Enums.Components.Store] = v1
v1 = if not FFlagEnableProfileCompletion then nil else ProfileCompletion
u203[Enums.Components.ProfileCompletion] = v1
v1 = if not FFlagProfilePlatformAddCurrentlyPlaying then nil else CurrentlyPlaying
u203[Enums.Components.CurrentlyPlaying] = v1
v1 = if not FFlagProfilePlatformEnableMoments then nil else Moments
u203[Enums.Components.Moments] = v1
v1 = if not FFlagProfilePlatformSeededPymk then nil else SeededPymkCarouselContainer
u203[Enums.Components.SeededPymk] = v1
local u336 = {
    [Enums.Components.CoverPhoto] = CoverPhoto,
    [Enums.Components.CommunityProfileHeader] = CommunityProfileHeader,
}
u336[Enums.Components.About] = About.About
u336[Enums.Components.Actions] = CTARow
u336[Enums.Components.Experiences] = Experiences
u336[Enums.Components.Store] = Store
u336[Enums.Components.SocialLinks] = SocialLinks
u336[Enums.Components.ViewFullProfile] = ViewFullProfile
local v2 = if not FFlagAddCommunityLockedToCommunityProfile then nil else CommunityLocked
u336[Enums.Components.CommunityLocked] = v2
v2 = if not FFlagAddEventsToCommunityProfile then nil else Events
u336[Enums.Components.Events] = v2
v2 = if not FFlagGroupAnnouncementsSdui then nil else Announcements
u336[Enums.Components.Announcements] = v2
v2 = if not FFlagGroupForumsDiscoverySdui then nil else GroupForumsDiscovery
u336[Enums.Components.GroupForumsDiscovery] = v2
local u521 = {
    [Enums.Components.ContactProfileHeader] = ContactProfileHeader,
    [Enums.Components.ContactDescription] = ContactDescription,
    [Enums.Components.Actions] = CTARow,
}

if not FFlagAXEnableProfileTab then
    u607 = nil
else
    local join = Cryo.Dictionary.join
    local v3 = {[Enums.Components.UserProfileHeader] = MeTabUserProfileHeader}
    v3[Enums.Components.Actions] = Cryo.None
    u607 = join(u203, v3)
end

return function(a1, a2, a3, a4, a5)
    -- Line: 165
    -- upvalues: React (val), Constants (val), Cryo (val), getPeekViewOpenHeightByProfileType (val), Enums (val)
    -- upvalues: FFlagAXEnableProfileTab (val), u607 (val), u203 (val), u336 (val), u521 (val)
    -- upvalues: FFlagAboutBeforeActionClient (val), orderWithAboutBeforeActions (val)
    -- upvalues: FFlagProfilePlatformEnableMoments (val), moveMomentsToTop (val), FFlagLuaProfileWebParity (val)
    -- upvalues: profileTemplateSections (val), ProfileTemplateSection (val)
    -- upvalues: FFlagProfilePlatformEnableLazyLoadingComponents (val), ViewMore (val)
    -- types: a4: string?, a5: boolean?
    local v1
    local v2 = a2 or {}
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, Constants.PAGE_PADDING),
            }
        ),
    }

    if Cryo.isEmpty(v2) then
        v3.loadingView = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, getPeekViewOpenHeightByProfileType(a3)),
            }
        )
        return v3
    end

    local v4 = {}

    if a3 == Enums.ProfileTypes.User then
        v4 = if not FFlagAXEnableProfileTab then u203 else if not a5 then u203 else u607
    elseif a3 == Enums.ProfileTypes.Community then
        v4 = u336
    elseif a3 == Enums.ProfileTypes.Contact then
        v4 = u521
    end

    local v5 = if not FFlagAboutBeforeActionClient then
        v2
    else
        if a3 ~= Enums.ProfileTypes.User then v2 else orderWithAboutBeforeActions(v2)

    if FFlagProfilePlatformEnableMoments
        and a3 == Enums.ProfileTypes.User
        and a4 == Enums.Sources.MomentsFeed then
        v5 = moveMomentsToTop(v5)
    end

    local v6 = v5
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in v6, v7, v8 do
        if not FFlagLuaProfileWebParity or not profileTemplateSections[j] then
            v1 = v4[j]

            if not FFlagProfilePlatformEnableLazyLoadingComponents then
                if v1 ~= nil then
                    v3[j] = (React.createElement(
                        v1,
                        {layoutOrder = i}
                    ))
                end
            elseif v1 ~= nil and v9[j] ~= nil then
                v3[j] = (React.createElement(
                    v1,
                    {layoutOrder = i}
                ))
            end
        elseif v9[j] then
            v3[j] = (React.createElement(
                ProfileTemplateSection,
                {section = j, layoutOrder = i}
            ))
        end
    end

    if FFlagLuaProfileWebParity then
        v6 = table.find(v5, Enums.Components.ViewMore)

        if v6 then
            v7 = {}
            local v10 = v6 + 1
            v8 = #v5

            for k = v10, v8 do
                v1 = v5[k]
                v7[v1] = v3[v1]
                v3[v1] = nil
            end

            if next(v7) then
                v3[Enums.Components.ViewMore] = (React.createElement(
                    ViewMore,
                    {layoutOrder = v6},
                    v7
                ))
            end
        end
    end

    return v3
end