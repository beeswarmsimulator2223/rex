-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.ChallengeNetworkWrapper
-- Decompile time: 7.90 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local Promise = require(Parent.Promise)

require(Parent.HttpClient)

local IsChallengeHttpResponse = require(script.Parent.IsChallengeHttpResponse)
local InterceptChallenge = require(script.Parent.InterceptChallenge)
local ChallengeError = require(script.Parent.ChallengeError)
local ErrorKind = require(GenericChallenges.Types.ErrorKind)
local FFlagExternalIdentityAccessChallengeSupport = require(script.Parent.Flags.FFlagExternalIdentityAccessChallengeSupport)

local function markChallengeNotCompleted(a1, a2)
    -- Line: 22
    -- upvalues: FFlagExternalIdentityAccessChallengeSupport (val), ChallengeError (val), ErrorKind (val)
    if not FFlagExternalIdentityAccessChallengeSupport then
        return a1
    end

    local kind = if not ChallengeError.match(a2) then ErrorKind.Unknown else a2.kind
    local v1 = table.clone(a1)
    v1.challengeErrorKind = ErrorKind.toRawValue(kind)

    return v1
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: InterceptChallenge (val), Promise (val), IsChallengeHttpResponse (val)
    -- upvalues: FFlagExternalIdentityAccessChallengeSupport (val), ChallengeError (val), ErrorKind (val)
    local u3 = a2

    if not u3 then
        u3 = InterceptChallenge
    end

    return {
        request = function(a1_2, a2)
            -- Line: 41
            -- upvalues: Promise (upval), a1 (val), IsChallengeHttpResponse (upval), u3 (val)
            -- upvalues: FFlagExternalIdentityAccessChallengeSupport (upval), ChallengeError (upval), ErrorKind (upval)
            -- types: a2: function
            local u2 = false
            local u3_2 = false
            local u4 = nil

            local function settle(a1, a2_2)
                -- Line: 50
                -- upvalues: u2 (ref), u3_2 (ref), a2 (val)
                -- types: a1: boolean
                if not u2 and not u3_2 then
                    u3_2 = true
                    a2(a1, a2_2)
                end
            end

            local function retryWithChallengeHeaders(a1_3)
                -- Line: 58
                -- upvalues: u2 (ref), Promise (upval), a1_2 (val), u4 (ref), a1 (upval)
                -- types: a1_3: table
                if u2 then
                    return Promise.reject()
                end

                return Promise.new(function(a1_4)
                    -- Line: 62
                    -- upvalues: a1_2 (upval), a1_3 (val), u4 (upval), a1 (upval)
                    local v1 = if not a1_2.headers then {} else table.clone(a1_2.headers)

                    for i, j in a1_3 do
                        v1[i] = j
                    end

                    local v2 = table.clone(a1_2)
                    v2.headers = v1
                    u4 = a1.request(
                        v2,
                        function(a1, a2) -- Line: 70; upvalues: a1_4 (val)
                            a1_4({success = a1, response = a2})
                        end
                    )
                end)
            end

            u4 = a1.request(
                a1_2,
                function(a1, a2_2)
                    -- Line: 76
                    -- upvalues: u4 (ref), u2 (ref), u3_2 (ref), a2 (val), IsChallengeHttpResponse (upval), u3 (upval)
                    -- upvalues: retryWithChallengeHeaders (val), FFlagExternalIdentityAccessChallengeSupport (upval)
                    -- upvalues: ChallengeError (upval), ErrorKind (upval)
                    u4 = nil

                    if u2 then
                        return
                    end

                    if not a1 then
                        if not u2 then
                            if u3_2 then
                                return
                            end

                            u3_2 = true
                            a2(a1, a2_2)
                        end

                        return
                    end

                    local headers = a2_2.headers

                    if headers and IsChallengeHttpResponse(a2_2.statusCode, headers) then
                        local v1 = {
                            rawResponseHeaders = headers,
                            retryRequestCallback = retryWithChallengeHeaders,
                        }
                        local success, err = pcall(u3, v1)

                        if success then
                            (err:andThen(function(a1)
                                -- Line: 103
                                -- upvalues: u2 (upval), u3_2 (upval), a2 (upval)
                                -- types: a1: table
                                local success = a1.success
                                local response = a1.response

                                if not u2 then
                                    if u3_2 then
                                        return
                                    end

                                    u3_2 = true
                                    a2(success, response)
                                end
                            end)):catch(function(a1_2)
                                -- Line: 106
                                -- upvalues: a1 (val), a2_2 (val), FFlagExternalIdentityAccessChallengeSupport (upval)
                                -- upvalues: ChallengeError (upval), ErrorKind (upval), u2 (upval), u3_2 (upval)
                                -- upvalues: a2 (upval)
                                local v1
                                local v2 = a2_2

                                if FFlagExternalIdentityAccessChallengeSupport then
                                    local kind = if not ChallengeError.match(a1_2) then
                                        ErrorKind.Unknown
                                    else
                                        a1_2.kind
                                    local v3 = table.clone(v2)
                                    v3.challengeErrorKind = ErrorKind.toRawValue(kind)
                                    v1 = v3
                                else
                                    v1 = v2
                                end

                                if not u2 then
                                    if u3_2 then
                                        return
                                    end

                                    u3_2 = true
                                    a2(a1, v1)
                                end
                            end)
                            return
                        end

                        if FFlagExternalIdentityAccessChallengeSupport then
                            local kind = if not ChallengeError.match(nil) then
                                ErrorKind.Unknown
                            else
                                (nil).kind
                            local v2 = table.clone(a2_2)
                            v2.challengeErrorKind = ErrorKind.toRawValue(kind)
                            v1 = v2
                        else
                            v1 = a2_2
                        end

                        if not u2 then
                            if u3_2 then
                                return
                            end

                            u3_2 = true
                            a2(a1, v1)
                        end

                        return
                    end

                    if not u2 then
                        if u3_2 then
                            return
                        end

                        u3_2 = true
                        a2(a1, a2_2)
                    end
                end
            )

            return function() -- Line: 112; upvalues: u2 (ref), u4 (ref)
                u2 = true

                if u4 ~= nil then
                    u4()

                    u4 = nil
                end
            end
        end,
    }
end