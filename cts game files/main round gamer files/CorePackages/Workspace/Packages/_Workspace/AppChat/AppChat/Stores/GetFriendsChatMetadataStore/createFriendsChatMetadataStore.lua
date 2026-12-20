-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetFriendsChatMetadataStore.createFriendsChatMetadataStore
-- Decompile time: 11.68 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local u33 = (require(AppChat.Logger)):new(script.Name)
local DataStatus = DataHydration.DataStatus

local function resolveLocalUserId(a1) -- Line: 29; upvalues: LocalUserIdStore (val)
    return LocalUserIdStore.getCurrentUserId(a1)
end

local function createSessionFriendsChatMetadataStore()
    -- Line: 33
    -- upvalues: Signals (val), DataStatus (val), SignalsExperimental (val), u33 (val), AppChatNetworking (val)
    local u3, u4 = Signals.createSignal(nil)
    local u9, u10 = Signals.createSignal(DataStatus.NotReady)
    local u14, u15 = Signals.createSignal(0)
    local u16 = {data = u3, status = u9}
    local u17 = 0
    local u18 = false

    local function setResult(a1, a2) -- Line: 44; upvalues: SignalsExperimental (upval), u4 (val), u10 (val)
        SignalsExperimental.batch(function() -- Line: 45; upvalues: u4 (upval), a1 (val), u10 (upval), a2 (val)
            u4(a1)
            u10(a2)
        end)
    end

    local function ignorePendingResponse() -- Line: 51; upvalues: u17 (ref), u18 (ref)
        u17 = u17 + 1
        u18 = false
    end

    local function startFetch()
        -- Line: 56
        -- upvalues: u17 (ref), u18 (ref), u9 (val), DataStatus (upval), u10 (val), u33 (upval)
        -- upvalues: AppChatNetworking (upval), SignalsExperimental (upval), u4 (val)
        u17 = u17 + 1
        u18 = false
        local u3 = u17
        u18 = true

        if (u9(false)) == DataStatus.Failed then
            u10(DataStatus.NotReady)
        end

        local success, err = pcall(AppChatNetworking.http.GetMetadata)

        if success then
            ((err:andThen(function(a1)
                -- Line: 79
                -- upvalues: u3 (val), u17 (upval), u18 (upval), u33 (upval), u10 (upval), DataStatus (upval)
                -- upvalues: SignalsExperimental (upval), u4 (upval)
                if u3 ~= u17 then
                    return
                end

                if a1 ~= nil and a1.responseBody ~= nil then
                    u18 = false
                    local responseBody = a1.responseBody
                    local Ready = DataStatus.Ready

                    SignalsExperimental.batch(function()
                        -- Line: 45
                        -- upvalues: u4 (upval), responseBody (val), u10 (upval), Ready (val)
                        u4(responseBody)
                        u10(Ready)
                    end)

                    return
                end

                if u3 ~= u17 then
                    return
                end

                u18 = false
                u33:warning((("Failed to fetch Friends Chat metadata: %*"):format((tostring("Missing Friends Chat metadata response body")))))
                u10(DataStatus.Failed)
            end)):catch(function(a1)
                -- Line: 64
                -- upvalues: u3 (val), u17 (upval), u18 (upval), u33 (upval), u10 (upval), DataStatus (upval)
                if u3 ~= u17 then
                    return
                end

                u18 = false
                u33:warning((("Failed to fetch Friends Chat metadata: %*"):format((tostring(a1)))))
                u10(DataStatus.Failed)
            end)):finally(function() -- Line: 91; upvalues: u3 (val), u17 (upval), u18 (upval)
                if u3 == u17 then
                    u18 = false
                end
            end)
            return
        end

        if u3 ~= u17 then
            return
        end

        u18 = false
        u33:warning((("Failed to fetch Friends Chat metadata: %*"):format((tostring(err)))))
        u10(DataStatus.Failed)
    end

    return {
        getFriendsChatMetadata = function(a1)
            -- Line: 98
            -- upvalues: u14 (val), u18 (ref), u3 (val), u9 (val), DataStatus (upval), startFetch (val), u16 (val)
            u14(a1)

            if not u18 and u3(false) == nil and (u9(false)) == DataStatus.NotReady then
                startFetch()
            end

            return u16
        end,
        getCachedFriendsChatMetadata = function(a1) -- Line: 106; upvalues: u16 (val)
            return u16
        end,
        fetchFriendsChatMetadata = function() -- Line: 110; upvalues: startFetch (val), u16 (val)
            startFetch()
            return u16
        end,
        updateFriendsChatMetadata = function(a1)
            -- Line: 115
            -- upvalues: u17 (ref), u18 (ref), DataStatus (upval), SignalsExperimental (upval), u4 (val), u10 (val)
            u17 = u17 + 1
            u18 = false
            local Ready = DataStatus.Ready

            SignalsExperimental.batch(function() -- Line: 45; upvalues: u4 (upval), a1 (val), u10 (upval), Ready (val)
                u4(a1)
                u10(Ready)
            end)
        end,
        clear = function()
            -- Line: 120
            -- upvalues: u17 (ref), u18 (ref), SignalsExperimental (upval), u4 (val), u10 (val), DataStatus (upval)
            -- upvalues: u15 (val)
            u17 = u17 + 1
            u18 = false

            SignalsExperimental.batch(function()
                -- Line: 122
                -- upvalues: u4 (upval), u10 (upval), DataStatus (upval), u15 (upval)
                u4(nil)
                u10(DataStatus.NotReady)

                u15(function(a1) -- Line: 125
                    return a1 + 1
                end)
            end)
        end,
        dispose = function()
            -- Line: 131
            -- upvalues: u17 (ref), u18 (ref), DataStatus (upval), SignalsExperimental (upval), u4 (val), u10 (val)
            u17 = u17 + 1
            u18 = false
            local NotReady = DataStatus.NotReady
            local batch = SignalsExperimental.batch
            local u7 = nil

            batch(function() -- Line: 45; upvalues: u4 (upval), u7 (val), u10 (upval), NotReady (val)
                u4(u7)
                u10(NotReady)
            end)
        end,
    }
end

return function()
    -- Line: 146
    -- upvalues: FFlagAppChatUseSignalsForChatSettings (val), createSessionFriendsChatMetadataStore (val)
    -- upvalues: DataHydration (val), AppChatNetworking (val), u33 (val), resolveLocalUserId (val)
    -- upvalues: LocalUserIdStore (val)
    if FFlagAppChatUseSignalsForChatSettings then
        return (createSessionFriendsChatMetadataStore())
    end

    local u5 = DataHydration.createDataCache()
    local u11 = DataHydration.createDataResolver({
        supportsMultiGet = false,
        cache = u5,
        fetchFn = function(a1) -- Line: 155; upvalues: AppChatNetworking (upval); types: a1: string
            return AppChatNetworking.http.GetMetadata():andThen(function(a1) -- Line: 156
                return a1.responseBody
            end)
        end,
        logError = function(a1) -- Line: 160; upvalues: u33 (upval)
            u33:warning((("Failed to fetch Friends Chat metadata: %*"):format((tostring(a1)))))
        end,
    })

    return {
        getFriendsChatMetadata = function(a1) -- Line: 165; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.getAndFetchItem(resolveLocalUserId(a1))
        end,
        getCachedFriendsChatMetadata = function(a1) -- Line: 169; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.getCachedItem(resolveLocalUserId(a1))
        end,
        fetchFriendsChatMetadata = function() -- Line: 173; upvalues: u11 (val), resolveLocalUserId (upval)
            return u11.fetchItem(resolveLocalUserId(false))
        end,
        updateFriendsChatMetadata = function(a1) -- Line: 177; upvalues: u5 (val), LocalUserIdStore (upval)
            u5.replaceItem(LocalUserIdStore.getCurrentUserId(false), a1)
        end,
        clear = u11.clear,
        dispose = u11.dispose,
    }
end