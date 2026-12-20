-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAgreements.UserAgreements.FetchSignupUserAgreements
-- Decompile time: 2.45 ms

local Parent = script:FindFirstAncestor("UserAgreements").Parent
local Url = require(Parent.Http).Url
local Logger = require(Parent.Loggers).Logger
local u17 = Logger.new(Logger, "UserAgreements")
local UserAgreementsCounterNames = require(script.Parent.UserAgreementsCounterNames)

game:DefineFastInt("LuaFetchUpdatedUserAgreementsErrorsThrottling", 10000)

return function(a1, a2) -- Line: 15; upvalues: Url (val), u17 (val), UserAgreementsCounterNames (val)
    local u5 = Url.APIS_URL .. "user-agreements/v1/agreements-resolution-signup/Web"
    return (a1(u5, "GET")):andThen(
        function(a1) -- Line: 17
            if a1.responseCode ~= 200 then
                return
            end

            return a1.responseBody
        end,
        function(a1) -- Line: 23; upvalues: u17 (upval), u5 (val), a2 (val), UserAgreementsCounterNames (upval)
            u17:warning((string.format("Url: %s, Status: %s, isJSONValid: %s", u5, tostring(a1.HttpError), (tostring(a1.isJSONValid)))))

            if a2 then
                a2.Diag:reportCounter(UserAgreementsCounterNames.FetchAgreementsHttpRequestFailure, 1)

                a2.InfluxDb:reportSeries(
                    script.Name,
                    {url = u5, statusCode = a1.StatusCode, errorMessage = a1.Body},
                    (game:GetFastInt("LuaFetchUpdatedUserAgreementsErrorsThrottling"))
                )
            end
        end
    )
end