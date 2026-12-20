-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.fetchShopItemIds
-- Decompile time: 8.25 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Http = require(Parent.Http)
local Url = Http.Url
local requestInternalWrapper = Http.NetworkLayers.requestInternalWrapper

require(InExperienceShop.Types)

local Errors = require(script.Parent.Errors)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local FFlagUseShopRequestImpl = require(InExperienceShop.Flags.FFlagUseShopRequestImpl)
local FIntExperienceShopWidgetRequestPriority = require(InExperienceShop.Flags.FIntExperienceShopWidgetRequestPriority)
local RunService = game:GetService("RunService")
local u52 = Url.APIS_URL .. "marketplace-widgets/v1/widgets/shop-widgets"

local function buildShopWidgetsUrl(a1) -- Line: 27; upvalues: Url (val), u52 (val); types: a1: string
    return (("%*?%*"):format(
        u52,
        (Url:makeQueryString({requestId = a1, universeId = game.GameId}))
    ))
end

local function logSuccess(a1) -- Line: 35; upvalues: ShopDebugLogger (val)
    ShopDebugLogger.logLazy(function() -- Line: 36; upvalues: a1 (val)
        return "fetchShopItemIds: success categories="
            .. (not (typeof(a1.categories) ~= "table") and #a1.categories or 0)
    end)
end

local function validateAndResolve(a1, a2, a3)
    -- Line: 42
    -- upvalues: ShopDebugLogger (val), Errors (val)
    -- types: a2: function, a3: function
    if typeof(a1) == "table" and a1.categories ~= nil then
        ShopDebugLogger.logLazy(function() -- Line: 36; upvalues: a1 (val)
            return "fetchShopItemIds: success categories="
                .. (not (typeof(a1.categories) ~= "table") and #a1.categories or 0)
        end)

        a2(a1)

        return true
    end

    ShopDebugLogger.log("fetchShopItemIds: schema error, missing categories field")
    a3((Errors.schemaError("fetchShopItemIds: malformed response, expected { categories = ... }", a1)))

    return false
end

local function fetchShopItemIdsViaGetAsyncFullUrl(a1)
    -- Line: 69
    -- upvalues: Promise (val), Url (val), u52 (val), ShopDebugLogger (val), HttpRbxApiService (val), Errors (val)
    -- upvalues: HttpService (val), validateAndResolve (val)
    -- types: a1: string
    return Promise.new(function(a1_2, a2)
        -- Line: 70
        -- upvalues: a1 (val), Url (upval), u52 (upval), ShopDebugLogger (upval), HttpRbxApiService (upval)
        -- upvalues: Errors (upval), HttpService (upval), validateAndResolve (upval)
        task.spawn(function()
            -- Line: 71
            -- upvalues: a1 (upval), Url (upval), u52 (upval), ShopDebugLogger (upval), HttpRbxApiService (upval)
            -- upvalues: a2 (val), Errors (upval), HttpService (upval), validateAndResolve (upval), a1_2 (val)
            local v1 = Url:makeQueryString({requestId = a1, universeId = game.GameId})
            local u14 = ("%*?%*"):format(u52, v1)

            ShopDebugLogger.logLazy(function() -- Line: 74; upvalues: u14 (val)
                return "fetchShopItemIds: GET " .. u14
            end)

            local v2 = ShopDebugLogger.startTimer()
            local success, err = pcall(function() -- Line: 84; upvalues: HttpRbxApiService (upval), u14 (val)
                return HttpRbxApiService:GetAsyncFullUrl(u14)
            end)

            if not success then
                ShopDebugLogger.logElapsed("fetchShopItemIds: HTTP error", v2)

                ShopDebugLogger.logLazy(function() -- Line: 89; upvalues: err (val)
                    return "fetchShopItemIds: HTTP error detail=" .. tostring(err)
                end)

                a2((Errors.networkError("fetchShopItemIds: HTTP request failed", err)))

                return
            end

            ShopDebugLogger.logElapsed("fetchShopItemIds: HTTP response received", v2)

            local success_2, err_2 = pcall(function() -- Line: 98; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if success_2 then
                validateAndResolve(err_2, a1_2, a2)
                return
            end

            ShopDebugLogger.logLazy(function() -- Line: 102; upvalues: err_2 (val)
                return "fetchShopItemIds: JSON parse error=" .. tostring(err_2)
            end)

            a2((Errors.parseError("fetchShopItemIds: response body is not valid JSON", err_2)))
        end)
    end)
end

local function fetchShopItemIdsViaRequestImpl(a1)
    -- Line: 114
    -- upvalues: Url (val), u52 (val), ShopDebugLogger (val), requestInternalWrapper (val), HttpService (val)
    -- upvalues: FIntExperienceShopWidgetRequestPriority (val), Promise (val), validateAndResolve (val), Errors (val)
    -- types: a1: string
    local u14 = ("%*?%*"):format(
        u52,
        (Url:makeQueryString({requestId = a1, universeId = game.GameId}))
    )
    ShopDebugLogger.logLazy(function() -- Line: 117; upvalues: u14 (val)
        return "fetchShopItemIds: GET " .. u14
    end)

    local u21 = ShopDebugLogger.startTimer()

    return ((requestInternalWrapper(HttpService)(
        u14,
        "GET",
        if FIntExperienceShopWidgetRequestPriority == 0 then
            nil
        else
            {priority = FIntExperienceShopWidgetRequestPriority}
    )):andThen(function(a1)
        -- Line: 129
        -- upvalues: ShopDebugLogger (upval), u21 (val), Promise (upval), validateAndResolve (upval)
        ShopDebugLogger.logElapsed("fetchShopItemIds: HTTP response received", u21)
        return Promise.new(function(a1_2, a2) -- Line: 131; upvalues: validateAndResolve (upval), a1 (val)
            validateAndResolve(a1.responseBody, a1_2, a2)
        end)
    end)):catch(function(a1)
        -- Line: 135
        -- upvalues: Promise (upval), ShopDebugLogger (upval), Errors (upval), u21 (val)
        if typeof(a1) == "table" and a1.kind ~= nil then
            return Promise.reject(a1)
        end

        if typeof(a1) == "table" and a1.isJSONValid == false then
            ShopDebugLogger.logLazy(function() -- Line: 141; upvalues: a1 (val)
                return "fetchShopItemIds: JSON parse error=" .. tostring(a1)
            end)
            return Promise.reject((Errors.parseError("fetchShopItemIds: response body is not valid JSON", a1)))
        end

        ShopDebugLogger.logElapsed("fetchShopItemIds: HTTP error", u21)

        ShopDebugLogger.logLazy(function() -- Line: 150; upvalues: a1 (val)
            return "fetchShopItemIds: HTTP error detail=" .. tostring(a1)
        end)

        return Promise.reject((Errors.networkError("fetchShopItemIds: HTTP request failed", a1)))
    end)
end

return function(a1)
    -- Line: 157
    -- upvalues: RunService (val), ShopDebugLogger (val), Promise (val), FFlagUseShopRequestImpl (val)
    -- upvalues: FIntExperienceShopWidgetRequestPriority (val), fetchShopItemIdsViaRequestImpl (val)
    -- upvalues: fetchShopItemIdsViaGetAsyncFullUrl (val)
    -- types: a1: string
    if RunService:IsStudio() and game.GameId == 0 then
        ShopDebugLogger.logLazy(function() -- Line: 159; upvalues: a1 (val)
            return "fetchShopItemIds: skipped unpublished Studio experience requestId=" .. a1
        end)
        return Promise.resolve({categories = {}})
    end

    if FFlagUseShopRequestImpl then
        ShopDebugLogger.logLazy(function()
            -- Line: 166
            -- upvalues: FIntExperienceShopWidgetRequestPriority (upval), a1 (val)
            return (("fetchShopItemIds: transport=requestInternalWrapper requestId=%*%*"):format(a1, if FIntExperienceShopWidgetRequestPriority == 0 then "" else (" priority=%*"):format(FIntExperienceShopWidgetRequestPriority)))
        end)
        return fetchShopItemIdsViaRequestImpl(a1)
    end

    ShopDebugLogger.logLazy(function() -- Line: 175; upvalues: a1 (val)
        return (("fetchShopItemIds: transport=GetAsyncFullUrl requestId=%*"):format(a1))
    end)

    return fetchShopItemIdsViaGetAsyncFullUrl(a1)
end