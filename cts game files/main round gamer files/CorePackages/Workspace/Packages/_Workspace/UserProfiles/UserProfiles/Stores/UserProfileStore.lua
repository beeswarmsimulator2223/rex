-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Stores.UserProfileStore
-- Decompile time: 57.47 ms

local v1
local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local Lumberyak = require(Parent.Lumberyak)
local SharedFlags = require(Parent.SharedFlags)
local FFlagUserProfilePlatformProfile = SharedFlags.FFlagUserProfilePlatformProfile
local PlatformProfileRequest = require(Parent.GraphQLServer.PlatformProfileRequest)
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local u29 = game:DefineFastString("UserProfileStoreMaxLoggingLevel", Lumberyak.Logger.Levels.Error)
local u35 = game:DefineFastInt("UserProfileStoreHttpTimeout", 1500)
local FIntUserProfileStoreBatchSize = SharedFlags.FIntUserProfileStoreBatchSize
local u42 = game:DefineFastInt("UserProfileStoreQueueProcessDelay", 1)
local FFlagEnableVerifiedBadgeStore = SharedFlags.FFlagEnableVerifiedBadgeStore
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local UserProfileModel = require(script.Parent.UserProfileModel)
local FFlagUserProfileStoreSplitPlatformFields_2 = require(UserProfiles.Flags.FFlagUserProfileStoreSplitPlatformFields)
local u54 = FFlagUserProfilePlatformProfile and FFlagUserProfileStoreSplitPlatformFields_2
local u57 = createComputed(function(a1)
    -- Line: 43
    -- upvalues: Parent (val), Lumberyak (val), u29 (val), u35 (val), FFlagEnableVerifiedBadgeStore (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), UserProfileModel (val), FIntUserProfileStoreBatchSize (val)
    -- upvalues: FFlagUserProfilePlatformProfile (val), PlatformProfileRequest (val), u54 (val), createSignal (val)
    -- upvalues: u42 (val), createComputed (val)
    local performBatchFetch
    local UrlBuilder = require(Parent.UrlBuilder)
    local UrlBuilder_2 = UrlBuilder.UrlBuilder
    local UrlBase = UrlBuilder.UrlBase
    local u12 = Lumberyak.Logger.new(nil, "UserProfileStore")

    u12:setContext({prefix = "[UserProfileStore] "})

    u12:addSink({
        maxLevel = u29,
        log = function(a1, a2, a3) -- Line: 61
        end,
    })

    local HttpService = game:GetService("HttpService")
    local u32 = UrlBuilder_2.new({path = "user-profile-api/v1/user/profiles/get-profiles", base = UrlBase.APIS})()
    local u33 = u35
    local u34 = {
        USERNAME = "names.username",
        DISPLAY_NAME = "names.displayName",
        COMBINED_NAME = "names.combinedName",
        IN_EXPERIENCE_COMBINED_NAME = "names.inExperienceCombinedName",
        PLATFORM_NAME = "names.platformName",
        CONTACT_NAME = "names.contactName",
        ALIAS = "names.alias",
        PLATFORM_PROFILE_ID = "platformProfileId",
        IS_VERIFIED = if not FFlagEnableVerifiedBadgeStore then nil else "isVerified",
    }
    u34.HAS_ROBLOX_SUBSCRIPTION = if not FFlagEnableBlackbirdCheck then nil else "hasRobloxSubscription"
    local u45 = {}
    local u46 = {}
    local u47 = {}
    local u48 = false

    local function getOrCreateByUserId(a1)
        -- Line: 92
        -- upvalues: u45 (val), u12 (val), UserProfileModel (upval)
        -- types: a1: string
        local v1 = u45[a1]

        if v1 ~= nil then
            u12:trace("Found profile: {}", a1)
            return v1
        end

        u12:trace("Creating profile: {}", a1)

        v1 = UserProfileModel.create(a1)
        u45[a1] = v1

        return v1
    end

    local u52 = {u34.PLATFORM_NAME, u34.PLATFORM_PROFILE_ID}
    local v1 = table.clone(u52)

    table.sort(v1)

    local u64 = table.concat(v1, ",")

    function performBatchFetch(a1, a2, a3, a4)
        -- Line: 110
        -- upvalues: u12 (val), u46 (val), FIntUserProfileStoreBatchSize (upval)
        -- upvalues: FFlagUserProfilePlatformProfile (upval), PlatformProfileRequest (upval), HttpService (val)
        -- upvalues: u32 (val), u33 (val), u45 (val), UserProfileModel (upval), u54 (upval), u64 (val)
        -- upvalues: performBatchFetch (val)
        -- types: a1: table, a2: string, a3: table, a4: boolean
        local u122

        if #a1 == 0 then
            local callback, v1, v2, v3, v4
            u12:trace("No more ids to fetch. Setting result.")

            for i2, v in ipairs(a3) do
                v4 = {}
                v1 = u46[a2]

                for k, n in v.userIds do
                    v3 = v1[n]

                    if not v3 then
                        u12:debug("Expected cached profile: {}", n)
                    else
                        u12:trace("Found cached profile: {}", n)
                        table.insert(v4, v3)
                    end
                end

                v2 = {status = if not a4 then "failed" else "success", data = v4}
                v.setResult(v2)

                callback = v.callback

                if callback ~= nil then
                    callback(v2)
                end
            end

            return
        end

        local u82 = {}
        local v5 = #a1

        if not (FIntUserProfileStoreBatchSize < v5) then
            u122 = a1
        else
            u122 = {}
            v5 = FIntUserProfileStoreBatchSize

            for i = 1, v5 do
                table.insert(u122, a1[i])
            end

            local v6 = FIntUserProfileStoreBatchSize + 1
            v5 = #a1

            for j = v6, v5 do
                table.insert(u82, a1[j])
            end
        end

        local u130 = string.split(a2, ",")
        local v7 = nil

        if FFlagUserProfilePlatformProfile and PlatformProfileRequest.hasPlatformFields(u130) then
            v7 = true
        end

        local u148 = HttpService:JSONEncode({userIds = u122, fields = u130, includePlatformProfile = v7})
        u12:debug("Fetching: {}", u148)

        ;(HttpService:RequestInternal({
            Method = "POST",
            Priority = 0,
            Url = u32,
            Body = u148,
            Timeout = u33,
            CachePolicy = Enum.HttpCachePolicy.None,
            Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            RequestType = Enum.HttpRequestType.Default,
        })):Start(function(a1, a2_2)
            -- Line: 185
            -- upvalues: HttpService (upval), u12 (upval), u148 (val), FFlagUserProfilePlatformProfile (upval)
            -- upvalues: PlatformProfileRequest (upval), u130 (val), u46 (upval), a2 (val), u45 (upval)
            -- upvalues: UserProfileModel (upval), u54 (upval), u64 (upval), u122 (ref), performBatchFetch (upval)
            -- upvalues: u82 (val), a3 (val), a4 (val)
            if a1 ~= true then
                u12:error("Error fetching")
            else
                local Body = a2_2.Body

                if Body ~= nil then
                    local err
                    _, err = pcall(function() -- Line: 189; upvalues: HttpService (upval), Body (val)
                        return HttpService:JSONDecode(Body)
                    end)

                    if err ~= nil then
                        u12:trace("Fetched: {}\nresponse: {}", u148, Body)

                        local profileDetails = err.profileDetails

                        if profileDetails ~= nil then
                            local v1, v2

                            if FFlagUserProfilePlatformProfile then
                                profileDetails = PlatformProfileRequest.normalizeProfiles(profileDetails, u130)
                            end

                            local v3 = u46[a2]

                            for i, v in ipairs(profileDetails) do
                                v1 = tostring(v.userId)
                                v2 = u45[v1]

                                if v2 == nil then
                                    u12:trace("Creating profile: {}", v1)

                                    v2 = UserProfileModel.create(v1)
                                    u45[v1] = v2
                                else
                                    u12:trace("Found profile: {}", v1)
                                end

                                if v then
                                    u12:trace("Updating profile: {}", v1)
                                    UserProfileModel.update(v2, v)
                                end

                                v3[v1] = v2
                            end

                            if u54 and a2 == u64 then
                                local v4 = nil
                                local v5 = nil

                                for i2, j in u122, v4, v5 do
                                    if v3[j] == nil then
                                        v1 = u45[j]

                                        if v1 == nil then
                                            u12:trace("Creating profile: {}", j)

                                            v1 = UserProfileModel.create(j)
                                            u45[j] = v1
                                        else
                                            u12:trace("Found profile: {}", j)
                                        end

                                        UserProfileModel.update(
                                            v1,
                                            PlatformProfileRequest.normalizeProfiles(
                                                {{userId = j}},
                                                u130
                                            )[1]
                                        )

                                        v3[j] = v1
                                    end
                                end
                            end
                        end
                    end
                end
            end

            performBatchFetch(u82, a2, a3, if a1 ~= false then a4 else false)
        end)
    end

    local function processQueuedRequests()
        -- Line: 233
        -- upvalues: u47 (ref), u12 (val), u46 (val), performBatchFetch (val)
        local v1, v2, v3, v4

        for k, v in pairs(u47) do
            u12:trace("Processing requests ({}) for fields: {}", #v, k)

            v2 = {}
            v3 = {}
            v4 = u46[k]

            for i, i2 in ipairs(v) do
                for i3, j in ipairs(i2.userIds) do
                    if v2[j] == nil then
                        v2[j] = j

                        if v4[j] == nil then
                            table.insert(v3, j)
                        end
                    end
                end
            end

            v1 = table.clone(v)
            performBatchFetch(v3, k, v1, true)
        end

        u47 = {}
    end

    local function fetchByUserIds(a1, a2, a3)
        -- Line: 255
        -- upvalues: u46 (val), u45 (val), u12 (val), UserProfileModel (upval), createSignal (upval), u47 (ref)
        -- upvalues: u48 (ref), FFlagEnableBlackbirdCheck (upval), processQueuedRequests (val), u42 (upval)
        -- types: a1: table, a2: table, a3: function?
        local v1, v2
        table.sort(a2)

        local v3 = table.concat(a2, ",")
        local v4 = u46[v3]

        if v4 == nil then
            u46[v3] = {}
        end

        local v5 = {}
        local v6 = false
        local v7 = a1
        local v8 = nil
        local v9 = nil
        local v10 = a3

        for i, j in v7, v8, v9 do
            v1 = v4[j]

            if v1 == nil and v6 == false then
                v6 = true
            end

            v2 = v1

            if not v2 then
                v2 = u45[j]

                if v2 == nil then
                    u12:trace("Creating profile: {}", j)

                    v2 = UserProfileModel.create(j)
                    u45[j] = v2
                else
                    u12:trace("Found profile: {}", j)
                end
            end

            table.insert(v5, v2)
        end

        if v6 == false then
            u12:trace("All requested profiles are cached. Calling back early")

            v7 = {status = "success", data = v5}
            v8 = createSignal(v7)

            if v10 ~= nil then
                v10(v7)
            end

            return v8
        end

        v7 = {status = "fetching", data = v5}
        v8, v9 = createSignal(v7)
        local v11 = u47[v3]

        if v11 == nil then
            u47[v3] = {}
        end

        table.insert(
            v11,
            {userIds = v12, getResult = v8, setResult = v9, callback = v10}
        )

        if not u48 then
            u48 = true

            if not FFlagEnableBlackbirdCheck then
                task.delay(
                    u42,
                    function() -- Line: 323; upvalues: processQueuedRequests (upval), u48 (upval)
                        processQueuedRequests()

                        u48 = false
                    end
                )
            else
                task.defer(function() -- Line: 318; upvalues: processQueuedRequests (upval), u48 (upval)
                    processQueuedRequests()

                    u48 = false
                end)
            end
        end

        if v10 ~= nil then
            v10(v7)
        end

        return v8
    end

    local function getNameFields(a1)
        -- Line: 335
        -- upvalues: u34 (val), FFlagUserProfilePlatformProfile (upval), u54 (upval)
        -- upvalues: FFlagEnableVerifiedBadgeStore (upval), FFlagEnableBlackbirdCheck (upval)
        -- types: a1: boolean?
        local v1 = {
            u34.COMBINED_NAME,
            u34.DISPLAY_NAME,
            u34.USERNAME,
            u34.IN_EXPERIENCE_COMBINED_NAME,
            u34.CONTACT_NAME,
            u34.ALIAS,
        }

        if not FFlagUserProfilePlatformProfile or a1 and not u54 then
            table.insert(v1, u34.PLATFORM_NAME)
            table.insert(v1, u34.PLATFORM_PROFILE_ID)
        end

        if FFlagEnableVerifiedBadgeStore then
            table.insert(v1, u34.IS_VERIFIED)
        end

        if FFlagEnableBlackbirdCheck then
            table.insert(v1, u34.HAS_ROBLOX_SUBSCRIPTION)
        end

        return v1
    end

    local function getPlatformFields() -- Line: 361; upvalues: u52 (val)
        return table.clone(u52)
    end

    local function combineFetchResults(a1, a2) -- Line: 365; types: a1: table, a2: table
        local v1 = "success"

        if a1.status == "fetching" or a2.status == "fetching" then
            v1 = "fetching"
        elseif a1.status == "failed" or a2.status == "failed" then
            v1 = "failed"
        end

        return {status = v1, data = a1.data}
    end

    local function fetchNamesAndPlatformFieldsByUserIds(a1, a2)
        -- Line: 379
        -- upvalues: fetchByUserIds (val), getNameFields (val), u52 (val), createComputed (upval)
        -- types: a1: table, a2: function?
        local u2 = nil
        local u3 = nil
        local u4 = nil

        local function report() -- Line: 386; upvalues: a2 (val), u2 (ref), u3 (ref), u4 (ref)
            if a2 ~= nil and u2 ~= nil and u3 ~= nil then
                local v1 = u2
                local v2 = u3
                local v3 = "success"

                if v1.status == "fetching" or v2.status == "fetching" then
                    v3 = "fetching"
                elseif v1.status == "failed" or v2.status == "failed" then
                    v3 = "failed"
                end

                local v4 = {status = v3, data = v1.data}

                if v4.status ~= u4 then
                    u4 = v4.status
                    a2(v4)
                end
            end
        end

        local u12 = fetchByUserIds(
            a1,
            getNameFields(false),
            function(a1) -- Line: 397; upvalues: u2 (ref), a2 (val), u3 (ref), u4 (ref)
                u2 = a1

                if a2 ~= nil and u2 ~= nil then
                    if u3 == nil then
                        return
                    end

                    local v1 = u2
                    local v2 = u3
                    local v3 = "success"

                    if v1.status == "fetching" or v2.status == "fetching" then
                        v3 = "fetching"
                    elseif v1.status == "failed" or v2.status == "failed" then
                        v3 = "failed"
                    end

                    local v4 = {status = v3, data = v1.data}

                    if v4.status ~= u4 then
                        u4 = v4.status
                        a2(v4)
                    end
                end
            end
        )
        local u19 = fetchByUserIds(
            a1,
            table.clone(u52),
            function(a1) -- Line: 401; upvalues: u3 (ref), a2 (val), u2 (ref), u4 (ref)
                u3 = a1

                if a2 ~= nil and u2 ~= nil then
                    if u3 == nil then
                        return
                    end

                    local v1 = u2
                    local v2 = u3
                    local v3 = "success"

                    if v1.status == "fetching" or v2.status == "fetching" then
                        v3 = "fetching"
                    elseif v1.status == "failed" or v2.status == "failed" then
                        v3 = "failed"
                    end

                    local v4 = {status = v3, data = v1.data}

                    if v4.status ~= u4 then
                        u4 = v4.status
                        a2(v4)
                    end
                end
            end
        )

        return (createComputed(function(a1) -- Line: 406; upvalues: u12 (val), u19 (val)
            local v1 = u12(a1)
            local v2 = u19(a1)
            local v3 = "success"

            if v1.status == "fetching" or v2.status == "fetching" then
                v3 = "fetching"
            elseif v1.status == "failed" or v2.status == "failed" then
                v3 = "failed"
            end

            return {status = v3, data = v1.data}
        end))
    end

    local function invalidateCachedProfiles(a1, a2) -- Line: 436; upvalues: u46 (val); types: a1: table, a2: table?
        table.sort(a1)

        local v1 = u46[(table.concat(a1, ","))]

        if v1 == nil or a2 == nil then
            return
        end

        for i, j in a2 do
            v1[j] = nil
        end
    end

    return {
        fetchNamesByUserIds = function(a1, a2, a3)
            -- Line: 411
            -- upvalues: u54 (upval), fetchNamesAndPlatformFieldsByUserIds (val), fetchByUserIds (val)
            -- upvalues: getNameFields (val)
            -- types: a1: table, a2: function?, a3: boolean?
            if u54 and a3 then
                return fetchNamesAndPlatformFieldsByUserIds(a1, a2)
            end

            return (fetchByUserIds(a1, getNameFields(a3), a2))
        end,
        updateFromHydration = function(a1) -- Line: 422; upvalues: u45 (val), u12 (val), UserProfileModel (upval); types: a1: table
            local v1, v2
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                v2 = u45[if j.userId == nil then i else tostring(j.userId)]

                if v2 == nil then
                    u12:trace("Creating profile: {}", v1)

                    u45[v1] = (UserProfileModel.create(v1))
                else
                    u12:trace("Found profile: {}", v1)
                end

                UserProfileModel.update(
                    v2,
                    {
                        names = {username = j.username, displayName = j.displayName},
                        isVerified = j.isVerified,
                    }
                )
            end
        end,
        getProfileByUserId = function(a1) -- Line: 478; upvalues: u45 (val); types: a1: string
            return u45[a1]
        end,
        invalidateCachedNamesForUserIds = function(a1)
            -- Line: 454
            -- upvalues: u54 (upval), invalidateCachedProfiles (val), getNameFields (val), u52 (val)
            -- upvalues: FFlagUserProfilePlatformProfile (upval), u34 (val)
            -- types: a1: table
            if u54 then
                invalidateCachedProfiles(getNameFields(false), a1)
                invalidateCachedProfiles(table.clone(u52), a1)

                return
            end

            if not FFlagUserProfilePlatformProfile then
                invalidateCachedProfiles(
                    {
                        u34.COMBINED_NAME,
                        u34.DISPLAY_NAME,
                        u34.USERNAME,
                        u34.IN_EXPERIENCE_COMBINED_NAME,
                        u34.CONTACT_NAME,
                        u34.ALIAS,
                        u34.PLATFORM_NAME,
                        u34.PLATFORM_PROFILE_ID,
                    },
                    a1
                )
                return
            end

            invalidateCachedProfiles(getNameFields(false), a1)
            invalidateCachedProfiles(getNameFields(true), a1)
        end,
    }
end)

return {
    get = function() -- Line: 491; upvalues: u57 (val)
        return u57(false)
    end,
}