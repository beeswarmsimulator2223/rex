-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.PeopleUtility
-- Decompile time: 3.72 ms

local err
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local UserProfiles = require(Parent.UserProfiles)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
_, err = pcall(function() -- Line: 13
    return game:GetService("PlatformFriendsService")
end)
local UserProfileStore = UserProfiles.Stores.UserProfileStore

local function comparePeople(a1, a2) -- Line: 66; upvalues: Players (val); types: a1: userdata, a2: userdata
    local LocalPlayer = Players.LocalPlayer
    local v1 = a1.Name:lower()
    local v2 = a2.Name:lower()

    if a1 == LocalPlayer then
        v1 = " "
    end

    if a2 == LocalPlayer then
        v2 = " "
    end

    return v1 < v2
end

return {
    getInExperienceCombinedName = function(a1) -- Line: 20; upvalues: UserProfileStore (val); types: a1: table
        local v1 = {}

        for i, j in UserProfileStore.get().fetchNamesByUserIds(a1)(false).data do
            v1[a1[i]] = j.names.getInExperienceCombinedName
        end

        return v1
    end,
    getPlatformData = function(a1)
        -- Line: 34
        -- upvalues: UserProfileStore (val), FFlagUserProfilePlatformProfile (val)
        -- types: a1: table
        local v1
        local v2 = {}

        for i, j in UserProfileStore.get().fetchNamesByUserIds(a1, nil, FFlagUserProfilePlatformProfile)(false).data do
            v1 = a1[i]
            v2[v1] = {
                platformName = j.names.getPlatformName,
                platformProfileId = j.getPlatformProfileId,
            }
        end

        return v2
    end,
    canShowPlatformProfile = function(a1) -- Line: 51; upvalues: err (val); types: a1: string
        return game:GetEngineFeature("PlatformFriendsService")
            and game:GetEngineFeature("PlatformFriendsProfile")
                and err and err:IsProfileEnabled() and a1 and a1 ~= ""
    end,
    showPlatformProfile = function(a1) -- Line: 60; upvalues: err (val); types: a1: string
        local EngineFeature = game:GetEngineFeature("PlatformFriendsService")
            and game:GetEngineFeature("PlatformFriendsProfile")
                and err and err:IsProfileEnabled() and a1 and a1 ~= ""

        if EngineFeature then
            err:ShowProfile(a1)
        end
    end,
    comparePeople = comparePeople,
    sortPeople = function(a1) -- Line: 83; upvalues: comparePeople (val); types: a1: table
        table.sort(a1, comparePeople)
        return a1
    end,
    showPersonButtons = function(a1, a2) -- Line: 88; upvalues: Players (val); types: a1: userdata?, a2: number?
        local LocalPlayer = Players.LocalPlayer
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if LocalPlayer ~= nil then
                v1 = false

                if a1 ~= LocalPlayer then
                    v1 = false

                    if a2 > 0 then
                        v1 = 0 < LocalPlayer.UserId
                    end
                end
            end
        end

        return v1
    end,
}