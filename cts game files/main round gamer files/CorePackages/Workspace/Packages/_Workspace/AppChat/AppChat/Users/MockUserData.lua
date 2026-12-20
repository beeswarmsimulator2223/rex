-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Users.MockUserData
-- Decompile time: 6.38 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local PresenceType = require(AppChat.Http.RoduxPresence).Enums.PresenceType
local u18 = {}
u18["1"] = {
    id = "1",
    username = "username1",
    displayName = "displayName1",
    combinedName = "combinedName1",
    alias = "alias1",
    presenceText = "Online",
    lastLocation = "TestLocation",
    presenceType = PresenceType.Online,
}
u18["2"] = {
    id = "2",
    username = "username2",
    displayName = "displayName2",
    combinedName = "combinedName2",
    alias = "alias2",
    presenceText = "Studio - Testing",
    lastLocation = "Studio - Testing",
    presenceType = PresenceType.InGame,
}
u18["3"] = {
    id = "3",
    username = "username3",
    displayName = "displayName3",
    combinedName = "combinedName3",
    alias = "alias3",
    presenceText = "Offline",
    presenceType = PresenceType.Offline,
}
u18["4"] = {
    id = "4",
    username = "username4",
    displayName = "displayName4",
    combinedName = "combinedName4",
    alias = "alias4",
    presenceText = "Online",
    lastLocation = "TestLocation",
    presenceType = PresenceType.Online,
}
u18["1989"] = {
    id = "1989",
    username = "username",
    displayName = "Test Display Name",
    combinedName = "Test Primary Name",
    alias = "Test Primary Name",
    presenceText = "Online",
    lastLocation = "TestLocation",
    presenceType = PresenceType.Online,
}
u18["1969"] = {
    id = "1969",
    username = "username",
    displayName = "ClementOrange",
    combinedName = "OrangeClement",
    alias = "OrangeClement",
    presenceText = "Studio - Testing",
    lastLocation = "Studio - Testing",
    presenceType = PresenceType.InGame,
}
u18["1949"] = {
    id = "1949",
    username = "username",
    displayName = "PineAzure",
    combinedName = "AzurePine",
    alias = "AzurePine",
    presenceText = "Offline",
    presenceType = PresenceType.Offline,
}
u18["422502"] = {
    id = "422502",
    username = "username",
    displayName = "TestUserB",
    combinedName = "TestUserB",
    alias = "(alias)",
    presenceText = "Studio - Testing",
    lastLocation = "Studio - Testing",
    presenceType = PresenceType.InGame,
}

function createMockUserProfile(a1) -- Line: 107; upvalues: Signals (val)
    local createSignal = Signals.createSignal
    return {
        userId = a1.id,
        names = {
            getUsername = createSignal(a1.username or ""),
            getDisplayName = createSignal(a1.displayName or ""),
            getCombinedName = createSignal(a1.combinedName or ""),
            getInExperienceCombinedName = createSignal(a1.combinedName or ""),
            getPlatformName = createSignal(a1.combinedName or ""),
            getAlias = createSignal(a1.alias or ""),
        },
        getPlatformProfileId = createSignal(""),
    }
end

function createMockUserProfileStore() -- Line: 133; upvalues: u18 (val), Cryo (val), Signals (val)
    local u0 = {}

    for k, v in pairs(u18) do
        u0[k] = (createMockUserProfile(v))
    end

    return {
        fetchNamesByUserIds = function(a1) -- Line: 141; upvalues: Cryo (upval), u0 (val), u18 (upval), Signals (upval)
            return Signals.createSignal({
                status = "success",
                data = Cryo.List.filterMap(
                    a1,
                    function(a1) -- Line: 142; upvalues: u0 (upval), u18 (upval)
                        local v1 = u0[a1]

                        if not v1 and u18[a1] then
                            v1 = createMockUserProfile(u18[a1])
                            u0[a1] = v1
                        end

                        return v1
                    end
                ),
            })
        end,
        invalidateCachedNamesForUserIds = function() -- Line: 164
        end,
    }
end

function useMockProfileNames(a1) -- Line: 169; upvalues: u18 (val)
    local v1
    local v2 = {}
    local v3 = false

    for i, j in a1 do
        v1 = u18[tostring(j)]

        if not v1 then
            v3 = true
        else
            v2[v1.id] = {combinedName = v1.combinedName, username = v1.username}
        end
    end

    return {status = if not v3 then "Ready" else "Failed", namesByUserId = v2}
end

function createMockPresenceData() -- Line: 191; upvalues: u18 (val)
    local v1
    local v2 = {}

    for k, v in pairs(u18) do
        v1 = {userPresenceType = v.presenceType, lastLocation = v.lastLocation}
        v2[k] = v1
    end

    return v2
end

function createMockApolloProfiles() -- Line: 205; upvalues: u18 (val)
    local v1
    local v2 = {}

    for k, v in pairs(u18) do
        v1 = {
            combinedName = v.combinedName,
            alias = v.alias,
            displayName = v.displayName,
            username = v.username,
            platformName = v.combinedName,
        }
        v2[k] = v1
    end

    return v2
end

function getUserProfilesFetchData() -- Line: 222; upvalues: Cryo (val), u18 (val)
    return Cryo.List.map(
        u18,
        function(a1) -- Line: 223
            return a1
        end
    )
end

return {
    USERS = u18,
    createMockUserProfile = createMockUserProfile,
    createMockUserProfileStore = createMockUserProfileStore,
    useMockProfileNames = useMockProfileNames,
    createMockPresenceData = createMockPresenceData,
    createMockApolloProfiles = createMockApolloProfiles,
    getUserProfilesFetchData = getUserProfilesFetchData,
}