-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.redeemBonusToken
-- Decompile time: 7.34 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local Errors = require(script.Parent.Errors)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local FIntRedeemBonusTokenTimeoutMs = require(InExperienceShop.Flags.FIntRedeemBonusTokenTimeoutMs)
local u38 = Url.APIS_URL .. "payments-bonus-service/v1/redeem-bonus-token"

local function httpStatusCodeFromError(a1) -- Line: 18
    return (tonumber((string.match(tostring(a1), "HTTP (%d%d%d)"))))
end

return function(a1, a2)
    -- Line: 22
    -- upvalues: Promise (val), FIntRedeemBonusTokenTimeoutMs (val), ShopDebugLogger (val), Errors (val)
    -- upvalues: HttpRbxApiService (val), u38 (val), HttpService (val)
    -- types: a1: string, a2: number
    return Promise.new(function(a1_2, a2_2)
        -- Line: 23
        -- upvalues: FIntRedeemBonusTokenTimeoutMs (upval), ShopDebugLogger (upval), Errors (upval), a1 (val), a2 (val)
        -- upvalues: HttpRbxApiService (upval), u38 (upval), HttpService (upval)
        task.spawn(function()
            -- Line: 24
            -- upvalues: a1_2 (val), a2_2 (val), FIntRedeemBonusTokenTimeoutMs (upval), ShopDebugLogger (upval)
            -- upvalues: Errors (upval), a1 (upval), a2 (upval), HttpRbxApiService (upval), u38 (upval)
            -- upvalues: HttpService (upval)
            local u0 = false

            local function settleResolve(a1) -- Line: 26; upvalues: u0 (ref), a1_2 (upval); types: a1: string
                if u0 then
                    return
                end

                u0 = true
                a1_2(a1)
            end

            local function settleReject(a1) -- Line: 33; upvalues: u0 (ref), a2_2 (upval)
                if u0 then
                    return
                end

                u0 = true
                a2_2(a1)
            end

            if FIntRedeemBonusTokenTimeoutMs > 0 then
                task.delay(
                    FIntRedeemBonusTokenTimeoutMs / 1000,
                    function()
                        -- Line: 42
                        -- upvalues: u0 (ref), ShopDebugLogger (upval), FIntRedeemBonusTokenTimeoutMs (upval)
                        -- upvalues: Errors (upval), a2_2 (upval)
                        if u0 then
                            return
                        end

                        ShopDebugLogger.logLazy(function()
                            -- Line: 46
                            -- upvalues: FIntRedeemBonusTokenTimeoutMs (upval)
                            return "redeemBonusToken: timed out after " .. FIntRedeemBonusTokenTimeoutMs .. "ms"
                        end)

                        local v1 = Errors.networkError("redeemBonusToken: timed out", FIntRedeemBonusTokenTimeoutMs)

                        if u0 then
                            return
                        end

                        u0 = true
                        a2_2(v1)
                    end
                )
            end

            local u10 = {bonusJwt = a1, universeId = a2}
            ShopDebugLogger.logLazy(function() -- Line: 60; upvalues: a2 (upval)
                return "redeemBonusToken: POST universeId=" .. a2
            end)

            local v1 = ShopDebugLogger.startTimer()
            local success, err = pcall(function()
                -- Line: 65
                -- upvalues: HttpRbxApiService (upval), u38 (upval), HttpService (upval), u10 (val)
                return HttpRbxApiService:PostAsyncFullUrl(u38, (HttpService:JSONEncode(u10)))
            end)

            if not success then
                local v2
                ShopDebugLogger.logElapsed("redeemBonusToken: HTTP error", v1)

                ShopDebugLogger.logLazy(function() -- Line: 70; upvalues: err (val)
                    return "redeemBonusToken: HTTP error detail=" .. tostring(err)
                end)

                if tonumber((string.match(tostring(err), "HTTP (%d%d%d)"))) == 400 then
                    v2 = Errors.badRequestError("redeemBonusToken: HTTP 400", err)

                    if not u0 then
                        u0 = true
                        a2_2(v2)
                    end

                    return
                end

                v2 = Errors.networkError("redeemBonusToken: HTTP request failed", err)

                if not u0 then
                    u0 = true
                    a2_2(v2)
                end

                return
            end

            ShopDebugLogger.logElapsed("redeemBonusToken: HTTP response received", v1)

            local success_2, err_2 = pcall(function() -- Line: 83; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if not success_2 then
                ShopDebugLogger.logLazy(function() -- Line: 87; upvalues: err_2 (val)
                    return "redeemBonusToken: JSON parse error=" .. tostring(err_2)
                end)

                local v3 = Errors.parseError("redeemBonusToken: response body is not valid JSON", err_2)

                if not u0 then
                    u0 = true
                    a2_2(v3)
                end

                return
            end

            local paymentSessionId = if typeof(err_2) ~= "table" then nil else err_2.paymentSessionId

            if typeof(paymentSessionId) == "string" and paymentSessionId ~= "" then
                ShopDebugLogger.log("redeemBonusToken: success")

                if not u0 then
                    u0 = true
                    a1_2(paymentSessionId)
                end

                return
            end

            ShopDebugLogger.log("redeemBonusToken: schema error, missing paymentSessionId")

            local v4 = Errors.schemaError("redeemBonusToken: malformed response, expected { paymentSessionId = string }", err_2)

            if not u0 then
                u0 = true
                a2_2(v4)
            end
        end)
    end)
end