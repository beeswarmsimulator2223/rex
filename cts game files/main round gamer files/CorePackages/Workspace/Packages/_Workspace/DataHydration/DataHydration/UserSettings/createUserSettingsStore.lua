-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UserSettings.createUserSettingsStore
-- Decompile time: 6.28 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.Signals)

local Promise = require(Parent.Promise)
require(Parent.HttpClient)

local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local userSettingsRequests = require(script.Parent.userSettingsRequests)
require(script.Parent.UserSettingsStoreTypes)

local function resolveLocalUserId(a1) -- Line: 29; upvalues: LocalUserIdStore (val)
    return LocalUserIdStore.getCurrentUserId(a1)
end

return function(a1)
    -- Line: 33
    -- upvalues: createDataCache (val), createDataResolver (val), userSettingsRequests (val), resolveLocalUserId (val)
    -- upvalues: LocalUserIdStore (val), Promise (val)
    -- types: a1: table?
    local u3 = {}
    u3.network = (a1 or {}).network
    local u7 = createDataCache()
    local u11 = createDataResolver({
        supportsMultiGet = false,
        cache = u7,
        fetchFn = function(a1, a2) -- Line: 41; upvalues: userSettingsRequests (upval), u3 (val); types: a1: string
            return userSettingsRequests.fetchSettingsAndOptions(u3)
        end,
    })

    local function writeAccountThemeToCache(a1, a2) -- Line: 74; upvalues: u7 (val); types: a1: string, a2: string
        u7.updateItem(
            a1,
            {accountTheme = {currentValue = a2}}
        )
    end

    return {
        getAndFetchUserSettings = function(a1) -- Line: 46; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.getAndFetchItem(resolveLocalUserId(a1))
        end,
        getUserSettings = function(a1) -- Line: 50; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.getCachedItem(resolveLocalUserId(a1))
        end,
        fetchUserSettings = function() -- Line: 54; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.fetchItem(resolveLocalUserId(false))
        end,
        getAccountTheme = function(a1) -- Line: 58; upvalues: u11 (val), resolveLocalUserId (upval)
            local v1 = u11.getCachedItem(resolveLocalUserId(a1)).data(a1)
            local accountTheme = v1 and v1.accountTheme

            return accountTheme and accountTheme.currentValue
        end,
        getAndFetchAccountTheme = function(a1) -- Line: 64; upvalues: u11 (val), resolveLocalUserId (upval)
            local v1 = u11.getAndFetchItem(resolveLocalUserId(a1)).data(a1)
            local accountTheme = v1 and v1.accountTheme

            return accountTheme and accountTheme.currentValue
        end,
        getAccountThemeStatus = function(a1) -- Line: 70; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.getCachedItem(resolveLocalUserId(a1)).status(a1)
        end,
        updateAccountTheme = function(a1)
            -- Line: 82
            -- upvalues: LocalUserIdStore (upval), u11 (val), resolveLocalUserId (upval), u7 (val)
            -- upvalues: userSettingsRequests (upval), u3 (val), Promise (upval)
            -- types: a1: string
            local u4 = LocalUserIdStore.getCurrentUserId(false)
            local v1 = u11.getCachedItem(resolveLocalUserId(false)).data(false)
            local accountTheme = v1 and v1.accountTheme
            local currentValue = accountTheme

            if currentValue then
                currentValue = accountTheme.currentValue
            end

            u7.updateItem(
                u4,
                {accountTheme = {currentValue = a1}}
            )

            return (userSettingsRequests.postUserSettings(
                {accountTheme = a1},
                u3
            )):catch(function(a1)
                -- Line: 92
                -- upvalues: LocalUserIdStore (upval), u4 (val), Promise (upval), currentValue (val), u7 (upval)
                -- upvalues: u11 (upval), resolveLocalUserId (upval)
                if (LocalUserIdStore.getCurrentUserId(false)) ~= u4 then
                    return Promise.reject(a1)
                end

                if currentValue == nil then
                    u11.fetchItem(resolveLocalUserId(false))
                else
                    u7.updateItem(
                        u4,
                        {accountTheme = {currentValue = currentValue}}
                    )
                end

                return Promise.reject(a1)
            end)
        end,
        clear = u11.clear,
        dispose = u11.dispose,
    }
end