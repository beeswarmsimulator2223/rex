-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.userOwnsGamePassHttp
-- Decompile time: 5.32 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local Errors = require(script.Parent.Errors)
local ShopDebugLogger = require(InExperienceShop.Internal.ShopDebugLogger)
local u39 = Url.APIS_URL .. "game-passes/v1/game-passes:batchGetOwnership"

return function(a1)
    -- Line: 24
    -- upvalues: Promise (val), Players (val), Errors (val), ShopDebugLogger (val), HttpRbxApiService (val), u39 (val)
    -- upvalues: HttpService (val)
    -- types: a1: number
    return Promise.new(function(a1_2, a2)
        -- Line: 25
        -- upvalues: Players (upval), Errors (upval), a1 (val), ShopDebugLogger (upval), HttpRbxApiService (upval)
        -- upvalues: u39 (upval), HttpService (upval)
        task.spawn(function()
            -- Line: 26
            -- upvalues: Players (upval), a2 (val), Errors (upval), a1 (upval), ShopDebugLogger (upval)
            -- upvalues: HttpRbxApiService (upval), u39 (upval), HttpService (upval), a1_2 (val)
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer == nil then
                a2((Errors.engineError("userOwnsGamePassHttp: no LocalPlayer")))
                return
            end

            local UserId = LocalPlayer.UserId
            local u9 = {ownershipIdentifiers = {{userId = UserId, gamePassId = a1}}}

            ShopDebugLogger.logLazy(function() -- Line: 43; upvalues: a1 (upval), UserId (val)
                return "userOwnsGamePassHttp: POST gamePassId=" .. a1 .. " userId=" .. UserId
            end)

            local v1 = ShopDebugLogger.startTimer()
            local success, err = pcall(function()
                -- Line: 48
                -- upvalues: HttpRbxApiService (upval), u39 (upval), HttpService (upval), u9 (val)
                return HttpRbxApiService:PostAsyncFullUrl(u39, (HttpService:JSONEncode(u9)))
            end)

            if not success then
                ShopDebugLogger.logElapsed("userOwnsGamePassHttp: HTTP error", v1)

                ShopDebugLogger.logLazy(function() -- Line: 53; upvalues: err (val)
                    return "userOwnsGamePassHttp: HTTP error detail=" .. tostring(err)
                end)

                a2((Errors.networkError("userOwnsGamePassHttp: HTTP request failed", err)))

                return
            end

            ShopDebugLogger.logElapsed("userOwnsGamePassHttp: HTTP response received", v1)

            local success_2, err_2 = pcall(function() -- Line: 62; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if not success_2 then
                ShopDebugLogger.logLazy(function() -- Line: 66; upvalues: err_2 (val)
                    return "userOwnsGamePassHttp: JSON parse error=" .. tostring(err_2)
                end)

                a2((Errors.parseError("userOwnsGamePassHttp: response body is not valid JSON", err_2)))

                return
            end

            if typeof(err_2) == "table" and typeof(err_2.ownershipIdentifiers) == "table" then
                for i, j in err_2.ownershipIdentifiers do
                    if typeof(j) == "table" and j.userId == UserId and j.gamePassId == a1 then
                        ShopDebugLogger.logLazy(function() -- Line: 92; upvalues: a1 (upval)
                            return "userOwnsGamePassHttp: owns=true gamePassId=" .. a1
                        end)

                        a1_2(true)

                        return
                    end
                end

                ShopDebugLogger.logLazy(function() -- Line: 100; upvalues: a1 (upval)
                    return "userOwnsGamePassHttp: owns=false gamePassId=" .. a1
                end)

                a1_2(false)

                return
            end

            ShopDebugLogger.log("userOwnsGamePassHttp: schema error, missing ownershipIdentifiers")
            a2((Errors.schemaError("userOwnsGamePassHttp: malformed response, expected { ownershipIdentifiers = ... }", err_2)))
        end)
    end)
end