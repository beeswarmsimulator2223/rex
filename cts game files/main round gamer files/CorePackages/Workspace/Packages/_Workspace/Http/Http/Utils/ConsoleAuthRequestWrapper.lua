-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Utils.ConsoleAuthRequestWrapper
-- Decompile time: 2.93 ms

local MessageBusService = game:GetService("MessageBusService")
local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local Promise = require(Parent.Promise)
local Cryo = require(Parent.Cryo)
local Logging = require(Parent.AppCommonLib).Logging

require(Http.RequestTypes)

local FFlagEnableStrictConsoleAuthCredentialHeaders = require(Http.Flags.FFlagEnableStrictConsoleAuthCredentialHeaders)

return function(a1, a2, a3, a4, a5)
    -- Line: 17
    -- upvalues: Promise (val), MessageBusService (val), Logging (val)
    -- upvalues: FFlagEnableStrictConsoleAuthCredentialHeaders (val), Cryo (val)
    -- types: a2: string, a3: string, a5: boolean?
    return Promise.new(function(a1_2, a2_2)
        -- Line: 24
        -- upvalues: a2 (val), a3 (val), MessageBusService (upval), Logging (upval)
        -- upvalues: FFlagEnableStrictConsoleAuthCredentialHeaders (upval), a5 (val), a4 (val), Cryo (upval), a1 (val)
        MessageBusService:MakeRequest(
            "CredentialsProtocol",
            "getHeaders",
            {url = a2, method = a3},
            function(a1_3)
                -- Line: 29
                -- upvalues: Logging (upval), a2_2 (val), FFlagEnableStrictConsoleAuthCredentialHeaders (upval)
                -- upvalues: a5 (upval), a4 (upval), Cryo (upval), a1 (upval), a2 (upval), a3 (upval), a1_2 (val)
                -- types: a1_3: table
                if a1_3 and a1_3.success then
                    a4.headers = Cryo.Dictionary.join(
                        a4.headers or {},
                        a1_3.headers or {}
                    )
                    return ((a1(a2, a3, a4)):andThen(a1_2)):catch(a2_2)
                end

                Logging.warn("credential headers error")
                a2_2({})

                if FFlagEnableStrictConsoleAuthCredentialHeaders and a5 then
                    return
                end

                a4.headers = Cryo.Dictionary.join(
                    a4.headers or {},
                    a1_3.headers or {}
                )

                return ((a1(a2, a3, a4)):andThen(a1_2)):catch(a2_2)
            end,
            {}
        )
    end)
end