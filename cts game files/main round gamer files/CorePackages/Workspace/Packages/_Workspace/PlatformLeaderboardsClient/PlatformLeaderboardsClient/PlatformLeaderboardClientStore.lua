-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlatformLeaderboardsClient.PlatformLeaderboardsClient.PlatformLeaderboardClientStore
-- Decompile time: 23.21 ms

local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local IXPService = game:GetService("IXPService")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local u35 = game:DefineFastInt("PlatformLeaderboardPushWaitTimeoutSeconds", 30)
local u41 = game:DefineFastFlag("PlatformLeaderboardsExposure2Enabled_V2", false)
local u47 = game:DefineFastString("PlatformLeaderboardsExposure2Layer", "Social.PlatformLeaderboardsExposure2")
local u53 = game:DefineFastFlag("PlatformLeaderboardLocalizedUnitEnabled", false)
local u59 = game:DefineFastFlag("PlatformLeaderboardBadgeMetadataEnabled", false)
local u65 = game:DefineFastFlag("PlatformLeaderboardsIXPNoLeaderboardsShown_V3", false)
local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)
local Url = require(Parent.CoreScriptsCommon).Url
local createSignalMap = (require(Parent.CoreScriptsRoactCommon)).Utilities.createSignalMap

local function getPlayerPermissionsModule() -- Line: 85; upvalues: CoreGui (val)
    local success, err = pcall(function() -- Line: 86; upvalues: CoreGui (upval)
        return require((CoreGui:WaitForChild("RobloxGui")).Modules.PlayerPermissionsModule)
    end)

    if success then
        return err
    end

    return nil
end

local function resolveIsLocalPlayerCreator() -- Line: 93; upvalues: Players (val), CoreGui (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return false
    end

    local success, err = pcall(function() -- Line: 86; upvalues: CoreGui (upval)
        return require((CoreGui:WaitForChild("RobloxGui")).Modules.PlayerPermissionsModule)
    end)
    local u8 = if not success then nil else err

    if not u8 then
        return false
    end

    local success_2, err_2 = pcall(function() -- Line: 102; upvalues: u8 (val), LocalPlayer (val)
        return u8.CanPlayerManagePlaceAsync(LocalPlayer)
    end)

    return success_2 and err_2 == true
end

local u83 = {}
u83.__index = u83

function u83.new()
    -- Line: 143
    -- upvalues: Signals (val), u59 (val), createSignalMap (val), u83 (val), RobloxReplicatedStorage (val), u35 (val)
    local v1
    local v2, v3 = Signals.createSignal(false)
    local v4, v5 = Signals.createSignal(nil)
    local v6, v7 = Signals.createSignal(nil)
    local v8, v9 = Signals.createSignal(nil)
    local v10, v11 = Signals.createSignal(nil)
    local v12, v13 = Signals.createSignal(nil)
    local v14, v15 = Signals.createSignal(nil)
    local v16, v17 = Signals.createSignal(nil)
    local v18 = nil
    local v19 = nil
    local v20 = nil
    local v21 = nil

    if u59 then
        local v22
        v22, v1 = Signals.createSignal(nil)
        v18 = v22
        v19 = v1
        v22, v1 = Signals.createSignal(nil)
        v20 = v22
        v21 = v1
    end

    v1 = {
        getHasActiveLeaderboard = v2,
        globalEntries = createSignalMap(),
        friendsEntries = createSignalMap(),
        getGlobalLastRefreshedAt = v4,
        getFriendsLastRefreshedAt = v6,
        getUserScore = v8,
        getUserRank = v10,
        getUnit = v12,
        getUserFriendRank = v14,
        getUserFriendScore = v16,
        getUserIsVerified = v18,
        getUserHasRobloxSubscription = v20,
        _setHasActiveLeaderboard = v3,
        _setGlobalLastRefreshedAt = v5,
        _setFriendsLastRefreshedAt = v7,
        _setUserScore = v9,
        _setUserRank = v11,
        _setUnit = v13,
        _setUserFriendRank = v15,
        _setUserFriendScore = v17,
        _setUserIsVerified = v19,
        _setUserHasRobloxSubscription = v21,
        _globalEntrySetters = {},
        _friendsEntrySetters = {},
    }
    local u88 = setmetatable(v1, u83)

    task.spawn(function() -- Line: 187; upvalues: RobloxReplicatedStorage (upval), u35 (upval), u88 (val)
        local PlatformLeaderboardPush = RobloxReplicatedStorage:WaitForChild("PlatformLeaderboardPush", u35)

        if not PlatformLeaderboardPush then
            return
        end

        u88._conn = PlatformLeaderboardPush.OnClientEvent:Connect(function(a1)
            -- Line: 195
            -- upvalues: u88 (upval)
            -- types: a1: table
            u88:_handleEvent(a1)
        end)
    end)

    return u88
end

function u83._updateEntries(a1, a2, a3, a4)
    -- Line: 203
    -- upvalues: u59 (val), Signals (val)
    -- types: a1: table, a3: table, a4: table
    local userId, v1, v2, v3, v4, v5
    local v6 = {}
    local v7, v8 = a2, a3

    for i, v in ipairs(a4) do
        userId = v.userId
        v6[userId] = true
        v1 = v8[userId]

        if not v1 then
            v2, v3 = Signals.createSignal(v.score)
            v4, v5 = Signals.createSignal(v.rank)
            v8[userId] = {setScore = v3, setRank = v5}

            v7.setData(
                userId,
                {
                    getScore = v2,
                    getRank = v4,
                    displayName = v.displayName,
                    isVerified = if not u59 then nil else v.isVerified,
                    hasRobloxSubscription = if not u59 then nil else v.hasRobloxSubscription,
                },
                false
            )
        else
            v1.setScore(v.score)
            v1.setRank(v.rank)

            v2 = v7.getData(userId, false)

            if v2 then
                if v2.displayName ~= v.displayName then
                    v7.setData(
                        userId,
                        {
                            getScore = v2.getScore,
                            getRank = v2.getRank,
                            displayName = v.displayName,
                            isVerified = if not u59 then nil else v.isVerified,
                            hasRobloxSubscription = if not u59 then nil else v.hasRobloxSubscription,
                        },
                        false
                    )
                elseif u59 then
                    if v2.isVerified ~= v.isVerified
                        or v2.hasRobloxSubscription ~= v.hasRobloxSubscription then
                        v7.setData(
                            userId,
                            {
                                getScore = v2.getScore,
                                getRank = v2.getRank,
                                displayName = v.displayName,
                                isVerified = if not u59 then nil else v.isVerified,
                                hasRobloxSubscription = if not u59 then nil else v.hasRobloxSubscription,
                            },
                            false
                        )
                    end
                end
            end
        end
    end

    for k, i2 in pairs((v7.getAllData(false))) do
        if not v6[k] then
            v7.removeData(k, false)

            v8[k] = nil
        end
    end
end

function u83:_handleEvent(a2)
    -- Line: 272
    -- upvalues: u41 (val), IXPService (val), u47 (val), u65 (val), Players (val), CoreGui (val), u53 (val), u59 (val)
    -- types: self: table, a2: table
    if u41 and a2.config ~= nil then
        IXPService:LogFlagLinkedUserLayerExposure(u47)
    end

    if u65 then
        local v1
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            local success, err = pcall(function() -- Line: 86; upvalues: CoreGui (upval)
                return require((CoreGui:WaitForChild("RobloxGui")).Modules.PlayerPermissionsModule)
            end)
            local u18 = if not success then nil else err

            if u18 then
                local success_2, err_2 = pcall(function() -- Line: 102; upvalues: u18 (val), LocalPlayer (val)
                    return u18.CanPlayerManagePlaceAsync(LocalPlayer)
                end)
                v1 = success_2 and err_2 == true
            else
                v1 = false
            end
        else
            v1 = false
        end

        if not v1 then
            return
        end
    end

    if a2.type == "CONFIG_UPDATE" then
        self._setHasActiveLeaderboard(a2.config ~= nil)
        self._setUnit(if not a2.config then nil else a2.config.unit)

        if u53 and a2.config then
            self:_fetchLocalizedUnit()
            return
        end

        return
    end

    if a2.type == "GLOBAL_LEADERBOARD_DATA" then
        if not a2.data then
            return
        end

        self:_updateEntries(self.globalEntries, self._globalEntrySetters, a2.data.entries)
        self._setGlobalLastRefreshedAt(a2.data.lastRefreshedAt)

        return
    end

    if a2.type == "FRIENDS_LEADERBOARD_DATA" then
        if a2.data then
            self:_updateEntries(self.friendsEntries, self._friendsEntrySetters, a2.data.entries)
            self._setFriendsLastRefreshedAt(a2.data.lastRefreshedAt)

            if u53 then
                self:_updateUserFriendRankAndScore(a2.data.entries)
                return
            end
        end

        return
    end

    if a2.type == "USER_SCORE" then
        if not a2.entry then
            self._setUserScore(nil)
            self._setUserRank(nil)

            if u59 then
                self._setUserIsVerified(nil)
                self._setUserHasRobloxSubscription(nil)
            end
        else
            self._setUserScore(a2.entry.score)
            self._setUserRank(a2.entry.rank)

            if u59 then
                self._setUserIsVerified(a2.entry.isVerified)
                self._setUserHasRobloxSubscription(a2.entry.hasRobloxSubscription)
            end
        end
    end
end

function u83:_updateUserFriendRankAndScore(a2) -- Line: 318; upvalues: Players (val); types: self: table, a2: table
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local UserId = LocalPlayer.UserId

    for i, v in ipairs(a2) do
        if v.userId == UserId then
            self._setUserFriendRank(v.rank)
            self._setUserFriendScore(v.score)

            return
        end
    end

    self._setUserFriendRank(nil)
    self._setUserFriendScore(nil)
end

function u83._fetchLocalizedUnit(a1) -- Line: 335; upvalues: Url (val), HttpRbxApiService (val), HttpService (val)
    task.spawn(function()
        -- Line: 336
        -- upvalues: Url (upval), HttpRbxApiService (upval), HttpService (upval), a1 (val)
        local GameId = game.GameId
        local u8 = ("%*platform-leaderboards-api/v1/universes/%*/leaderboard/localized"):format(Url.APIS_URL, GameId)
        local success, err = pcall(function() -- Line: 340; upvalues: HttpRbxApiService (upval), u8 (val)
            return HttpRbxApiService:GetAsyncFullUrl(u8)
        end)

        if not success then
            warn("[PlatformLeaderboard] Failed to fetch localized unit:", (tostring(err)))
            return
        end

        local success_2, err_2 = pcall(function() -- Line: 348; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if success_2 and typeof(err_2) == "table" then
            local localizedUnit = err_2.localizedUnit

            if typeof(localizedUnit) == "string" then
                a1._setUnit(localizedUnit)
            end

            return
        end

        warn("[PlatformLeaderboard] Failed to decode localized unit response")
    end)
end

function u83.fireTabOpened(a1, a2)
    -- Line: 363
    -- upvalues: RobloxReplicatedStorage (val)
    -- types: a1: table, a2: string
    local PlatformLeaderboardTabOpened = RobloxReplicatedStorage:FindFirstChild("PlatformLeaderboardTabOpened")

    if PlatformLeaderboardTabOpened then
        PlatformLeaderboardTabOpened:FireServer({tabType = a2})
    end
end

function u83.fireTabClosed(a1, a2)
    -- Line: 370
    -- upvalues: RobloxReplicatedStorage (val)
    -- types: a1: table, a2: string
    local PlatformLeaderboardTabClosed = RobloxReplicatedStorage:FindFirstChild("PlatformLeaderboardTabClosed")

    if PlatformLeaderboardTabClosed then
        PlatformLeaderboardTabClosed:FireServer({tabType = a2})
    end
end

function u83.destroy(a1) -- Line: 377
    if a1._conn then
        a1._conn:Disconnect()

        a1._conn = nil
    end
end

return u83