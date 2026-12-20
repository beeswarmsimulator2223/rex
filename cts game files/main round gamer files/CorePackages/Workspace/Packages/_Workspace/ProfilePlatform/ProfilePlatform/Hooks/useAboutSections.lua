-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useAboutSections
-- Decompile time: 9.81 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local parseSectionsFromData = require(ProfilePlatform.Components.About.parseSectionsFromData)
local AboutBadges = require(ProfilePlatform.Components.About.Sections.AboutBadges)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = (require(Parent.SharedFlags)).FFlagTrustedFriendStarEnabled

return function()
    -- Line: 13
    -- upvalues: useProfileWrapperContext (val), useProfileJsonComponent (val), Enums (val)
    -- upvalues: FFlagTrustedFriendStarEnabled (val), React (val), parseSectionsFromData (val), AboutBadges (val)
    -- upvalues: FFlagProfileAboutDetailsUseSheet (val)
    local u16
    local u1 = useProfileWrapperContext()
    local profileType = u1.profileType
    local u8 = useProfileJsonComponent(Enums.Components.About)

    if not u8 then
        u8 = {}
    end

    if not FFlagTrustedFriendStarEnabled then
        u16 = nil
    else
        u16 = useProfileJsonComponent(Enums.Components.UserProfileHeader)

        if not u16 then
            u16 = {}
        end
    end

    local useMemo = React.useMemo
    local v1 = {}
    local name = u8.name
    local profileId = u1.profileId
    v1[1] = u8
    v1[2] = profileType
    v1[3] = name
    v1[4] = profileId
    v1[5] = if not FFlagTrustedFriendStarEnabled then nil else u16
    local v2 = useMemo(
        function()
            -- Line: 22
            -- upvalues: parseSectionsFromData (upval), u8 (val), profileType (val), Enums (upval)
            -- upvalues: FFlagTrustedFriendStarEnabled (upval), React (upval), AboutBadges (upval), u1 (val), u16 (val)
            local v1 = parseSectionsFromData(u8, profileType, if profileType ~= Enums.ProfileTypes.User or not u8.name then u8.name or "" else ("@%*"):format(u8.name))

            if FFlagTrustedFriendStarEnabled and profileType == Enums.ProfileTypes.User then
                table.insert(
                    v1,
                    1,
                    (React.createElement(
                        AboutBadges,
                        {
                            layoutOrder = 0,
                            userId = tostring(u1.profileId),
                            isVerified = u16.isVerified,
                            isRobloxAdmin = u16.isRobloxAdmin,
                        }
                    ))
                )
            end

            return v1
        end,
        v1
    )

    return {
        aboutDetails = u8,
        aboutSections = v2,
        profileName = if not FFlagProfileAboutDetailsUseSheet then
            nil
        else
            if profileType ~= Enums.ProfileTypes.User or not u8.name then
                u8.name
            else
                ("@%*"):format(u8.name),
    }
end