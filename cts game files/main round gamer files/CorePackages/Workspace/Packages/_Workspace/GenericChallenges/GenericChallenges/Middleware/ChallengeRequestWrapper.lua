-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.ChallengeRequestWrapper
-- Decompile time: 2.16 ms

local Parent = script:FindFirstAncestor("GenericChallenges").Parent
local Promise = require(Parent.Promise)
local Cryo = require(Parent.Cryo)
local IsChallengeHttpResponse = require(script.Parent.IsChallengeHttpResponse)
local InterceptChallenge = require(script.Parent.InterceptChallenge)

require(Parent.Http)

return function(a1, a2)
    -- Line: 13
    -- upvalues: InterceptChallenge (val), Promise (val), IsChallengeHttpResponse (val), Cryo (val)
    local u3 = InterceptChallenge

    if a2 ~= nil then
        u3 = a2
    end

    return function(a1_2, a2, a3)
        -- Line: 18
        -- upvalues: a1 (val), Promise (upval), IsChallengeHttpResponse (upval), Cryo (upval), u3 (ref)
        -- types: a1_2: string, a2: string
        local v1, v2 = a1(a1_2, a2, a3)
        return ((v1:andThen(function(a1) -- Line: 21; upvalues: Promise (upval)
            return Promise.resolve(a1)
        end)):catch(function(a1_3)
            -- Line: 25
            -- upvalues: IsChallengeHttpResponse (upval), a1 (upval), a1_2 (val), a2 (val), Cryo (upval), a3 (val)
            -- upvalues: u3 (upval), Promise (upval)
            if a1_3.StatusCode ~= nil
                and a1_3.Headers ~= nil
                and IsChallengeHttpResponse(a1_3.StatusCode, a1_3.Headers) then
                return u3({
                    retryRequestCallback = function(a1_3)
                        -- Line: 33
                        -- upvalues: a1 (upval), a1_2 (upval), a2 (upval), Cryo (upval), a3 (upval)
                        return a1(
                            a1_2,
                            a2,
                            Cryo.Dictionary.join(
                                a3,
                                {headers = a1_3}
                            )
                        )
                    end,
                    rawResponseHeaders = a1_3.Headers,
                })
            end

            return Promise.reject(a1_3)
        end)), v2
    end
end