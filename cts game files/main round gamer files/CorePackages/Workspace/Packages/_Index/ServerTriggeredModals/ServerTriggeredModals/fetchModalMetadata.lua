-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.fetchModalMetadata
-- Decompile time: 5.65 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local DeepLink = require(Parent.DeepLink)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local t = require(Parent.t)
local validateSduiComponentConfig = require(Parent.ServerDrivenUi).validateSduiComponentConfig

require(ServerTriggeredModals.EntryPoint)

local logResponseStatus = require(ServerTriggeredModals.logResponseStatus)
local logResponseLatency = require(ServerTriggeredModals.logResponseLatency)

require(ServerTriggeredModals.SignalStores.createModalSignalStore)

local getModalSignalStore = require(ServerTriggeredModals.SignalStores.getModalSignalStore)
local FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals = SharedFlags.FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals
local FFlagEnableDeepLinkHistoryWithModalAPI = SharedFlags.FFlagEnableDeepLinkHistoryWithModalAPI
local interface = t.interface
local v1 = {modalId = t.string, modalType = t.string}
local table = if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
    t.table
else
    t.optional(t.table)
v1.sdui = table
v1.isCustomHandler = if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
    nil
else
    t.optional(t.boolean)
local u69 = interface(v1)
local u70 = {}

local function getModalMetadataUrl(a1)
    -- Line: 37
    -- upvalues: FFlagEnableDeepLinkHistoryWithModalAPI (val), DeepLink (val), UrlBuilder (val), UrlBase (val)
    local v1 = nil

    if FFlagEnableDeepLinkHistoryWithModalAPI then
        local v2 = DeepLink.DeepLinkLuaReceiverStatusStore(false).getLastDetectedPostAuthUrl(false)
        local v3 = false

        if v2 ~= nil then
            v3 = v2 ~= ""
        end

        v1 = v3
    end

    return UrlBuilder.new({
        path = "modals-api/v1/modal",
        base = UrlBase.APIS,
        query = {
            entryPoint = a1,
            hasDetectedDeepLink = if not FFlagEnableDeepLinkHistoryWithModalAPI then nil else tostring(v1),
        },
    })()
end

local function parseResponseToMetadata(a1)
    -- Line: 56
    -- upvalues: u69 (val), FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals (val)
    -- upvalues: validateSduiComponentConfig (val)
    local v1, v2 = u69(a1)

    if not v1 then
        return {errorMessage = v2}
    end

    local isCustomHandler = if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
        false
    else
        a1 and a1.isCustomHandler

    if FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals and isCustomHandler then
        return {
            metadata = {
                modalId = a1.modalId,
                modalType = a1.modalType,
                sduiConfig = a1.sdui,
                isCustomHandler = if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then
                    nil
                else
                    a1.isCustomHandler,
            },
        }
    end

    local v3, v4 = validateSduiComponentConfig(a1.sdui)

    if not v3 then
        return {
            errorMessage = if not v4 then
                "Invalid sdui config"
            else
                if not v4.message then "Invalid sdui config" else v4.message,
        }
    end

    return {
        metadata = {
            modalId = a1.modalId,
            modalType = a1.modalType,
            sduiConfig = a1.sdui,
            isCustomHandler = if not FFlagLuaAppSupportNonSduiTypeForServerTriggeredModals then nil else a1.isCustomHandler,
        },
    }
end

return function(a1, a2)
    -- Line: 90
    -- upvalues: getModalSignalStore (val), Promise (val), u70 (val), getModalMetadataUrl (val)
    -- upvalues: logResponseLatency (val), parseResponseToMetadata (val), logResponseStatus (val)
    local u4 = getModalSignalStore(false)
    local v1 = u4.getMetadataGetter(a2)(false)

    if v1 ~= nil then
        return Promise.resolve(v1)
    end

    local v2 = u70[a2]

    if v2 then
        return v2
    end

    local u19 = getModalMetadataUrl(a2)
    local u25 = Promise.new(function(a1_2, a2_2, a3)
        -- Line: 105
        -- upvalues: a1 (val), u19 (val), logResponseLatency (upval), parseResponseToMetadata (upval), u4 (val)
        -- upvalues: a2 (val), logResponseStatus (upval)
        local u6 = a1(u19, "GET")
        ;(u6:andThen(function(a1)
            -- Line: 108
            -- upvalues: logResponseLatency (upval), a2_2 (val), parseResponseToMetadata (upval), u4 (upval), a2 (upval)
            -- upvalues: a1_2 (val)
            local responseCode = a1 and a1.responseCode or nil
            logResponseLatency("modals-api/v1/modal", a1.responseTimeMs, responseCode)

            if responseCode ~= 200 then
                a2_2((("Unexpected responseCode when fetching metadata: %*"):format(responseCode)))
                return
            end

            local v1 = parseResponseToMetadata(a1.responseBody)

            if not v1.metadata then
                a2_2((("Failed to parse modal metadata response: %*"):format(v1.errorMessage)))
                return
            end

            u4.setMetadata(a2, v1.metadata)
            a1_2(v1)
        end)):catch(function(a1) -- Line: 125; upvalues: logResponseStatus (upval), a2_2 (val)
            logResponseStatus("modals-api/v1/modal", a1.StatusCode)
            a2_2((("Failed to fetch modal metadata: %*"):format(a1)))
        end)

        a3(function() -- Line: 130; upvalues: u6 (val)
            u6:cancel()
        end)
    end)
    u70[a2] = u25

    u25:finally(function() -- Line: 136; upvalues: u70 (upval), a2 (val), u25 (ref)
        assert(u70[a2] == u25, "In-flight request promise mismatch")

        u70[a2] = nil
    end)

    return u25
end