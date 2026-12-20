-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.fetchRobuxWidgetsAfterPurchase
-- Decompile time: 10.67 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Http = require(Parent.Http)
local Url = Http.Url
local requestInternalWrapper = Http.NetworkLayers.requestInternalWrapper
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local Errors = require(script.Parent.Errors)
local multiGetProductInfo = require(script.Parent.multiGetProductInfo)
local buildShopDataFromWidgets = require(script.Parent.buildShopDataFromWidgets)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local FFlagUseShopRequestImpl = require(InExperienceShop.Flags.FFlagUseShopRequestImpl)
local FIntExperienceShopWidgetRequestPriority = require(InExperienceShop.Flags.FIntExperienceShopWidgetRequestPriority)
local ROBUX_CATEGORY_NAME = Constants.ROBUX_CATEGORY_NAME
local u66 = Url.APIS_URL .. "marketplace-widgets/v1/widgets/robux-widget"
local u67 = {categories = {}, sections = {}, failedItems = {}}

local function buildRobuxWidgetUrl(a1) -- Line: 38; upvalues: Url (val), u66 (val); types: a1: string
    return (("%*?%*"):format(
        u66,
        (Url:makeQueryString({requestId = a1, universeId = game.GameId}))
    ))
end

local function validateAndResolve(a1, a2, a3) -- Line: 46; upvalues: Errors (val); types: a2: function, a3: function
    if typeof(a1) ~= "table" then
        a3((Errors.schemaError("fetchRobuxWidgetsAfterPurchase: malformed response, expected { category = ... }", a1)))
        return false
    end

    if a1.category ~= nil and typeof(a1.category) ~= "table" then
        a3((Errors.schemaError("fetchRobuxWidgetsAfterPurchase: malformed response, category must be a table", a1)))
        return false
    end

    a2(a1)

    return true
end

local function buildFromWidgetResponse(a1, a2)
    -- Line: 76
    -- upvalues: Promise (val), u67 (val), ROBUX_CATEGORY_NAME (val), buildShopDataFromWidgets (val)
    local category = a1.category

    if category == nil then
        return Promise.resolve(u67)
    end

    local v1 = {}

    for i, v in ipairs(category.items) do
        if v.type == "Robux" then
            table.insert(v1, v)
        end
    end

    return buildShopDataFromWidgets(
        {
            categories = {
                {
                    id = category.id,
                    name = ROBUX_CATEGORY_NAME,
                    items = v1,
                    metadata = category.metadata,
                },
            },
        },
        a2
    )
end

local function fetchViaGetAsyncFullUrl(a1)
    -- Line: 104
    -- upvalues: Promise (val), Url (val), u66 (val), ShopDebugLogger (val), HttpRbxApiService (val), Errors (val)
    -- upvalues: HttpService (val), validateAndResolve (val)
    -- types: a1: string
    return Promise.new(function(a1_2, a2)
        -- Line: 105
        -- upvalues: a1 (val), Url (upval), u66 (upval), ShopDebugLogger (upval), HttpRbxApiService (upval)
        -- upvalues: Errors (upval), HttpService (upval), validateAndResolve (upval)
        task.spawn(function()
            -- Line: 106
            -- upvalues: a1 (upval), Url (upval), u66 (upval), ShopDebugLogger (upval), HttpRbxApiService (upval)
            -- upvalues: a2 (val), Errors (upval), HttpService (upval), validateAndResolve (upval), a1_2 (val)
            local v1 = Url:makeQueryString({requestId = a1, universeId = game.GameId})
            local u14 = ("%*?%*"):format(u66, v1)

            ShopDebugLogger.logLazy(function() -- Line: 108; upvalues: u14 (val)
                return "fetchRobuxWidgetsAfterPurchase: GET " .. u14
            end)

            local v2 = ShopDebugLogger.startTimer()
            local success, err = pcall(function() -- Line: 112; upvalues: HttpRbxApiService (upval), u14 (val)
                return HttpRbxApiService:GetAsyncFullUrl(u14)
            end)

            if not success then
                ShopDebugLogger.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP error", v2)
                a2((Errors.networkError("fetchRobuxWidgetsAfterPurchase: HTTP request failed", err)))

                return
            end

            ShopDebugLogger.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP response received", v2)

            local success_2, err_2 = pcall(function() -- Line: 124; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if not success_2 then
                a2((Errors.parseError("fetchRobuxWidgetsAfterPurchase: response body is not valid JSON", err_2)))
                return
            end

            validateAndResolve(err_2, a1_2, a2)
        end)
    end)
end

local function fetchViaRequestImpl(a1)
    -- Line: 138
    -- upvalues: Url (val), u66 (val), ShopDebugLogger (val), requestInternalWrapper (val), HttpService (val)
    -- upvalues: FIntExperienceShopWidgetRequestPriority (val), Promise (val), validateAndResolve (val), Errors (val)
    -- types: a1: string
    local u14 = ("%*?%*"):format(
        u66,
        (Url:makeQueryString({requestId = a1, universeId = game.GameId}))
    )
    ShopDebugLogger.logLazy(function() -- Line: 140; upvalues: u14 (val)
        return "fetchRobuxWidgetsAfterPurchase: GET " .. u14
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
        -- Line: 149
        -- upvalues: ShopDebugLogger (upval), u21 (val), Promise (upval), validateAndResolve (upval)
        ShopDebugLogger.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP response received", u21)
        return Promise.new(function(a1_2, a2) -- Line: 151; upvalues: validateAndResolve (upval), a1 (val)
            validateAndResolve(a1.responseBody, a1_2, a2)
        end)
    end)):catch(function(a1)
        -- Line: 155
        -- upvalues: Promise (upval), Errors (upval), ShopDebugLogger (upval), u21 (val)
        if typeof(a1) == "table" and a1.kind ~= nil then
            return Promise.reject(a1)
        end

        if typeof(a1) == "table" and a1.isJSONValid == false then
            return Promise.reject((Errors.parseError("fetchRobuxWidgetsAfterPurchase: response body is not valid JSON", a1)))
        end

        ShopDebugLogger.logElapsed("fetchRobuxWidgetsAfterPurchase: HTTP error", u21)

        return Promise.reject((Errors.networkError("fetchRobuxWidgetsAfterPurchase: HTTP request failed", a1)))
    end)
end

local function fetchRobuxWidget(a1)
    -- Line: 171
    -- upvalues: RunService (val), ShopDebugLogger (val), Promise (val), FFlagUseShopRequestImpl (val)
    -- upvalues: fetchViaRequestImpl (val), fetchViaGetAsyncFullUrl (val)
    -- types: a1: string
    if RunService:IsStudio() and game.GameId == 0 then
        ShopDebugLogger.logLazy(function() -- Line: 173; upvalues: a1 (val)
            return "fetchRobuxWidgetsAfterPurchase: skipped unpublished Studio requestId=" .. a1
        end)
        return Promise.resolve({})
    end

    if FFlagUseShopRequestImpl then
        return fetchViaRequestImpl(a1)
    end

    return fetchViaGetAsyncFullUrl(a1)
end

return {
    fetchRobuxWidgetsAfterPurchase = function()
        -- Line: 185
        -- upvalues: HttpService (val), ShopDebugLogger (val), fetchRobuxWidget (val), buildFromWidgetResponse (val)
        -- upvalues: multiGetProductInfo (val)
        local u4 = HttpService:GenerateGUID(false)
        ShopDebugLogger.logLazy(function() -- Line: 187; upvalues: u4 (val)
            return "fetchRobuxWidgetsAfterPurchase: start requestId=" .. u4
        end)

        return (fetchRobuxWidget(u4)):andThen(function(a1)
            -- Line: 190
            -- upvalues: buildFromWidgetResponse (upval), multiGetProductInfo (upval)
            return buildFromWidgetResponse(a1, multiGetProductInfo)
        end)
    end,
    buildFromWidgetResponse = buildFromWidgetResponse,
    EMPTY_SHOP_DATA = u67,
}