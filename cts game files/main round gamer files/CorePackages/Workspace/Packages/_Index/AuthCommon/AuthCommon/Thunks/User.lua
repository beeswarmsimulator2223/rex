-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.User
-- Decompile time: 10.85 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local Parent = AuthCommon.Parent
local AuthLocalStorageKeys = require(AuthCommon.Enums.AuthLocalStorageKeys)
local Logger = require(Parent.Loggers).Logger
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local EngineFeature = game:GetEngineFeature("HasRobloxSubscriptionStorageKey")
local u38 = {}
u38.__index = u38

function u38.new(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 65
    -- upvalues: u38 (val)
    -- types: a1: number, a2: string, a3: number, a4: boolean, a5: string?, a6: string?, a7: boolean?
    local v1 = {
        userId = a1,
        username = a2,
        displayName = a6 or nil,
        membershipType = a3,
        isUnder13 = a4,
        countryCode = a5,
        hasRobloxSubscription = a7,
    }
    setmetatable(v1, u38)

    return v1
end

function u38.fromRequest(a1) -- Line: 88; upvalues: FFlagEnableBlackbirdCheck (val), u38 (val)
    return u38.new(a1.responseBody.UserId, a1.responseBody.Username, tonumber(a1.responseBody.MembershipType), a1.responseBody.AgeBracket == 1, a1.responseBody.CountryCode, a1.responseBody.DisplayName or nil, if not FFlagEnableBlackbirdCheck then nil else a1.responseBody.HasRobloxSubscription == true)
end

function u38.fromUserInfoRequest(a1) -- Line: 104; upvalues: FFlagEnableBlackbirdCheck (val), u38 (val)
    return u38.new(a1.responseBody.id, a1.responseBody.name, if not a1.responseBody.isPremium then 0 else 4, a1.responseBody.ageBracket == 1, a1.responseBody.countryCode, a1.responseBody.displayName or nil, if not FFlagEnableBlackbirdCheck then nil else a1.responseBody.hasRobloxSubscription == true)
end

function u38.fromLocalStorage()
    -- Line: 122
    -- upvalues: FFlagEnableBlackbirdCheck (val), EngineFeature (val), AppStorageService (val)
    -- upvalues: AuthLocalStorageKeys (val), Logger (val), u38 (val)
    local v1 = nil

    if FFlagEnableBlackbirdCheck and EngineFeature then
        local success, err = pcall(function()
            -- Line: 126
            -- upvalues: AppStorageService (upval), AuthLocalStorageKeys (upval)
            return AppStorageService:GetItem(AuthLocalStorageKeys.HasRobloxSubscription)
        end)

        if not success then
            Logger:warning("Failed to read HasRobloxSubscription from local storage: {}", (tostring(err)))
        else
            local v2 = true

            if err ~= "true" then
                v2 = false
            end

            v1 = v2
        end
    end

    return u38.new(tonumber((AppStorageService:GetItem(AuthLocalStorageKeys.UserId))) or -1, AppStorageService:GetItem(AuthLocalStorageKeys.Username), tonumber((AppStorageService:GetItem(AuthLocalStorageKeys.Membership))) or 0, not (AppStorageService:GetItem(AuthLocalStorageKeys.IsUnder13) ~= "true"), AppStorageService:GetItem(AuthLocalStorageKeys.CountryCode) or nil, AppStorageService:GetItem(AuthLocalStorageKeys.DisplayName) or nil, v1)
end

function u38.clearLocalStorage()
    -- Line: 146
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: EngineFeature (val), Logger (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.UserId, "-1")
    AppStorageService:SetItem(AuthLocalStorageKeys.Username, "")
    AppStorageService:SetItem(AuthLocalStorageKeys.Membership, "")
    AppStorageService:SetItem(AuthLocalStorageKeys.IsUnder13, "")
    AppStorageService:SetItem(AuthLocalStorageKeys.DisplayName, "")
    AppStorageService:SetItem(AuthLocalStorageKeys.CountryCode, "")

    if FFlagEnableBlackbirdCheck and EngineFeature then
        local success, err = pcall(function()
            -- Line: 154
            -- upvalues: AppStorageService (upval), AuthLocalStorageKeys (upval)
            AppStorageService:SetItem(AuthLocalStorageKeys.HasRobloxSubscription, "")
        end)

        if not success then
            Logger:warning("Failed to clear HasRobloxSubscription from local storage: {}", (tostring(err)))
        end
    end

    AppStorageService:Flush()
end

function u38.setToLocalPlayer(a1) -- Line: 164; upvalues: FFlagEnableBlackbirdCheck (val), Players (val)
    if FFlagEnableBlackbirdCheck and a1.hasRobloxSubscription ~= nil then
        Players:SetLocalPlayerInfo(a1.userId, a1.username, a1.displayName or "", a1.membershipType, a1.isUnder13, a1.hasRobloxSubscription)
        return
    end

    Players:SetLocalPlayerInfo(a1.userId, a1.username, a1.displayName or "", a1.membershipType, a1.isUnder13)
end

function u38.setToLocalStorage(a1)
    -- Line: 185
    -- upvalues: AppStorageService (val), AuthLocalStorageKeys (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: EngineFeature (val), Logger (val)
    AppStorageService:SetItem(AuthLocalStorageKeys.UserId, (tostring(a1.userId)))
    AppStorageService:SetItem(AuthLocalStorageKeys.Username, a1.username)
    AppStorageService:SetItem(AuthLocalStorageKeys.Membership, (tostring(a1.membershipType)))
    AppStorageService:SetItem(AuthLocalStorageKeys.IsUnder13, (tostring(a1.isUnder13)))
    AppStorageService:SetItem(AuthLocalStorageKeys.DisplayName, (tostring(a1.displayName)))
    AppStorageService:SetItem(AuthLocalStorageKeys.CountryCode, (tostring(a1.countryCode)))

    if FFlagEnableBlackbirdCheck and EngineFeature then
        local success, err = pcall(function()
            -- Line: 193
            -- upvalues: AppStorageService (upval), AuthLocalStorageKeys (upval), a1 (val)
            AppStorageService:SetItem(AuthLocalStorageKeys.HasRobloxSubscription, (tostring(a1.hasRobloxSubscription == true)))
        end)

        if not success then
            Logger:warning("Failed to save HasRobloxSubscription to local storage: {}", (tostring(err)))
        end
    end

    AppStorageService:Flush()
end

function u38.isSame(a1, a2) -- Line: 206
    return a1.userId == a2.userId
end

function u38.isEqual(a1, a2) -- Line: 210; upvalues: FFlagEnableBlackbirdCheck (val)
    local v1 = false

    if a1.userId == a2.userId then
        v1 = false

        if a1.username == a2.username then
            v1 = false

            if a1.membershipType == a2.membershipType then
                v1 = false

                if a1.isUnder13 == a2.isUnder13 then
                    v1 = false

                    if a1.displayName == a2.displayName then
                        v1 = false

                        if a1.countryCode == a2.countryCode then
                            if FFlagEnableBlackbirdCheck then
                                return a1.hasRobloxSubscription == a2.hasRobloxSubscription
                            end

                            v1 = true
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u38.toString(a1) -- Line: 220; upvalues: FFlagEnableBlackbirdCheck (val)
    local v1 = string.format("userId:%s, username:%s, membershipType:%s, isUnder13:%s, countryCode:%s", tostring(a1.userId), a1.username, tostring(a1.membershipType), tostring(a1.isUnder13), (tostring(a1.countryCode)))

    if FFlagEnableBlackbirdCheck then
        v1 = v1
            .. string.format(", hasRobloxSubscription:%s", (tostring(a1.hasRobloxSubscription)))
    end

    return v1
end

function u38.toJsonData(a1) -- Line: 235; upvalues: FFlagEnableBlackbirdCheck (val), HttpService (val)
    local v1 = {
        userId = a1.userId,
        username = a1.username,
        displayName = a1.displayName or nil,
        membershipType = a1.membershipType,
        isUnder13 = a1.isUnder13,
        countryCode = a1.countryCode,
    }

    if FFlagEnableBlackbirdCheck then
        v1.hasRobloxSubscription = a1.hasRobloxSubscription
    end

    return HttpService:JSONEncode(v1)
end

return u38