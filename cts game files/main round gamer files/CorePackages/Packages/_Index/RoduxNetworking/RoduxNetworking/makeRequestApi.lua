-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.makeRequestApi
-- Decompile time: 3.37 ms

local Parent = script.Parent
local makeActionCreator = require(Parent.makeActionCreator)
local RequestBuilder = require(Parent.RequestBuilder)
local NetworkStatus = require(Parent.NetworkStatus)
local Promise = require(Parent.Promise)

require(Parent.Types)

return function(a1, a2)
    -- Line: 12
    -- upvalues: NetworkStatus (val), makeActionCreator (val), Promise (val), RequestBuilder (val)
    local u6 = NetworkStatus({keyPath = a1.keyPath, killRequestWithFilteredIds = a1.killRequestWithFilteredIds})
    return function(a1_2, a2_2)
        -- Line: 21
        -- upvalues: makeActionCreator (upval), Promise (upval), RequestBuilder (upval), u6 (val), a1 (val), a2 (val)
        -- types: a2_2: function
        local u4 = makeActionCreator(a1_2)
        local u5 = nil

        local function u6_2(a1, a2) -- Line: 25; upvalues: u5 (ref), Promise (upval); types: a2: table
            if a2.mockNetworkImpl then
                error("Request already mocked - you may need to call `Mock.clear` between tests/uses")
            end

            if type(a1) ~= "function" and (type(a1)) ~= a2.defaultType then
                error(a2.argumentName .. " must be a " .. a2.defaultType .. " or function")
            end

            function u5(...) -- Line: 39; upvalues: a1 (val), Promise (upval), a2 (val)
                return Promise[a2.defaultResolveMethod](not (type(a1) ~= "function") and a1(...) or a1)
            end
        end

        return {
            Mock = {
                reply = function(a1) -- Line: 84; upvalues: u6_2 (val), u5 (ref)
                    return u6_2(
                        a1,
                        {
                            defaultResolveMethod = "resolve",
                            argumentName = "mockResponse",
                            defaultType = "table",
                            mockNetworkImpl = u5,
                        }
                    )
                end,
                replyWithError = function(a1) -- Line: 93; upvalues: u6_2 (val), u5 (ref)
                    return u6_2(
                        a1,
                        {
                            defaultResolveMethod = "reject",
                            argumentName = "mockError",
                            defaultType = "string",
                            mockNetworkImpl = u5,
                        }
                    )
                end,
                clear = function() -- Line: 102; upvalues: u5 (ref)
                    u5 = nil
                end,
            },
            getStatus = function(a1, a2) -- Line: 72; upvalues: a2_2 (val), RequestBuilder (upval), u6 (upval)
                return u6.getStatus(
                    a1,
                    (a2_2(
                        function(a1, a2) -- Line: 73; upvalues: RequestBuilder (upval); types: a1: string
                            return RequestBuilder.new(a1, a2)
                        end,
                        a2
                    ):makeKeyMapper()(a2))
                )
            end,
            API = function(a1_2, ...)
                -- Line: 46
                -- upvalues: a2_2 (val), RequestBuilder (upval), u6 (upval), u5 (ref), a1 (upval), a2 (upval), u4 (val)
                -- upvalues: Promise (upval)
                -- types: a1_2: userdata
                local u5_2 = a2_2(
                    function(a1, a2) -- Line: 47; upvalues: RequestBuilder (upval); types: a1: string
                        return RequestBuilder.new(a1, a2)
                    end,
                    a1_2,
                    ...
                )
                return function(a1_2)
                    -- Line: 51
                    -- upvalues: u6 (upval), u5_2 (val), u5 (upval), a1 (upval), a2 (upval), u4 (upval), Promise (upval)
                    -- types: a1_2: table
                    return u6.setStatus(
                        a1_2,
                        u5_2:getIds(),
                        u5_2:makeKeyMapper(),
                        function(a1_2, a2_2)
                            -- Line: 52
                            -- upvalues: u5 (upval), a1 (upval), u5_2 (upval), a2 (upval), u4 (upval), Promise (upval)
                            local networkImpl = u5 or a1.networkImpl
                            local u8 = u5_2:makeOptions()
                            local u12 = u5_2:getNamedIds()

                            return (networkImpl(u5_2:makeUrl(a2_2), a2, u8)):andThen(
                                function(a1)
                                    -- Line: 58
                                    -- upvalues: a1_2 (val), u4 (upval), a2_2 (val), u12 (val), u8 (val), u5_2 (upval)
                                    a1_2:dispatch((u4.Succeeded(a2_2, a1.responseBody, u12, u8, (u5_2:getAdditionalData()))))
                                    return a1
                                end,
                                function(a1)
                                    -- Line: 62
                                    -- upvalues: a1_2 (val), u4 (upval), a2_2 (val), u12 (val), u8 (val), u5_2 (upval)
                                    -- upvalues: Promise (upval)
                                    a1_2:dispatch((u4.Failed(a2_2, a1, u12, u8, (u5_2:getAdditionalData()))))
                                    return Promise.reject(a1)
                                end
                            )
                        end
                    )
                end
            end,
            Succeeded = u4.Succeeded,
            Failed = u4.Failed,
        }
    end
end