-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.parseSectionsFromData
-- Decompile time: 3.71 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local Sections = require(script.Parent.Sections)
local u27 = {
    description = Sections.AboutDescription,
    socialLinks = Sections.SocialLinks,
    nameHistory = Sections.NameHistory,
    joinDateTime = Sections.JoinYear,
}
local u28 = {"description", "socialLinks", "nameHistory", "joinDateTime"}
local u33 = {"description"}

return function(a1, a2, a3)
    -- Line: 38
    -- upvalues: Enums (val), u33 (val), u28 (val), u27 (val), React (val), FFlagTrustedFriendStarEnabled (val)
    -- types: a3: string?
    local createElement, v1, v2, v3
    local v4 = if a2 ~= Enums.ProfileTypes.Contact then u28 else u33
    local v5 = {}
    local v6, v7, v8 = a1, a3, a2

    for i, v in ipairs(v4) do
        v1 = u27[v]
        v2 = v6[v]

        if v1 then
            createElement = React.createElement
            v3 = {layoutOrder = i, [v] = v2, ["name"] = v7}
            v3.isUserProfile = if not FFlagTrustedFriendStarEnabled then
                nil
            else
                v8 == Enums.ProfileTypes.User

            table.insert(v5, (createElement(v1, v3)))
        end
    end

    return v5
end