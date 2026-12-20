-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LegallySensitiveContent.LegallySensitiveContent.Services.userSettingsService
-- Decompile time: 4.08 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local dependencies = require(Parent.dependencies)
local Promise = dependencies.Promise
local UrlBuilder = dependencies.UrlBuilder
local UrlBase = dependencies.UrlBase
local Fetch = dependencies.Fetch
local fetch = Fetch.fetch
local Response = Fetch.Response
local UserSetting = require(Parent.Enums.UserSetting)
local FFlagLuaAppSduiUpdateUserSettingsAction = (require(Parent_2.SharedFlags)).FFlagLuaAppSduiUpdateUserSettingsAction
local u29 = UrlBuilder.new({path = "user-settings-api/v1/user-settings", base = UrlBase.APIS})
local u33 = UrlBuilder.new({path = "user-settings-api/v2/user-settings", base = UrlBase.APIS})

return {
    updateUserSetting = function(a1, a2, a3)
        -- Line: 38
        -- upvalues: u29 (val), Promise (val), fetch (val), HttpService (val), Response (val)
        -- types: a1: string, a3: string
        local u4 = u29()
        return Promise.new(function(a1_2, a2_2)
            -- Line: 40
            -- upvalues: fetch (upval), u4 (val), HttpService (upval), a1 (val), a2 (val), a3 (val), Response (upval)
            local success, err = pcall(function()
                -- Line: 41
                -- upvalues: fetch (upval), u4 (upval), HttpService (upval), a1 (upval), a2 (upval), a3 (upval)
                -- upvalues: Response (upval)
                return (fetch(
                    u4,
                    {
                        method = "POST",
                        body = HttpService:JSONEncode({[a1] = a2}),
                        headers = {
                            ["Content-Type"] = "application/json",
                            Accept = "application/json",
                            ["rbx-audit-data"] = a3,
                        },
                    }
                )):catch(function(a1) -- Line: 53; upvalues: Response (upval)
                    return Response.error()
                end):expect()
            end)

            if not success then
                a2_2("Failed to make request: " .. tostring(err))
                return
            end

            if not err.ok then
                a2_2((string.format("Got update user setting HTTP Response: %d - %s", err.status, err.statusText)))
                return
            end

            a1_2()
        end)
    end,
    updateUserSettings = if not FFlagLuaAppSduiUpdateUserSettingsAction then
        nil
    else
        function(a1, a2)
            -- Line: 82
            -- upvalues: UserSetting (val), Promise (val), u29 (val), fetch (val), HttpService (val), Response (val)
            -- types: a1: table, a2: string?
            for i, j in a1 do
                if not UserSetting[i] then
                    return Promise.reject((("Invalid setting name: %*"):format(i)))
                end
            end

            local u13 = u29()

            return Promise.new(function(a1_2, a2_2)
                -- Line: 90
                -- upvalues: fetch (upval), u13 (val), HttpService (upval), a1 (val), a2 (val), Response (upval)
                local success, err = pcall(function()
                    -- Line: 91
                    -- upvalues: fetch (upval), u13 (upval), HttpService (upval), a1 (upval), a2 (upval)
                    -- upvalues: Response (upval)
                    return (fetch(
                        u13,
                        {
                            method = "POST",
                            body = HttpService:JSONEncode(a1),
                            headers = {
                                ["Content-Type"] = "application/json",
                                Accept = "application/json",
                                ["rbx-audit-data"] = a2,
                            },
                        }
                    )):catch(function(a1) -- Line: 101; upvalues: Response (upval)
                        return Response.error()
                    end):expect()
                end)

                if success and err then
                    if not err.ok then
                        a2_2((("Got update user setting HTTP Response: %* - %*"):format(err.status, err.statusText)))
                        return
                    end

                    a1_2(err)

                    return
                end

                a2_2((("Failed to make request: %*"):format(err)))
            end)
        end,
    updateUserSettingV2 = function(a1, a2, a3)
        -- Line: 120
        -- upvalues: UserSetting (val), Promise (val), u33 (val), fetch (val), HttpService (val), Response (val)
        -- types: a1: string, a3: string
        if not UserSetting[a1] then
            return Promise.reject({message = ("Invalid setting name: %*"):format(a1)})
        end

        local u16 = u33()

        return Promise.new(function(a1_2, a2_2)
            -- Line: 127
            -- upvalues: fetch (upval), u16 (val), HttpService (upval), a1 (val), a2 (val), a3 (val), Response (upval)
            local success, err = pcall(function()
                -- Line: 128
                -- upvalues: fetch (upval), u16 (upval), HttpService (upval), a1 (upval), a2 (upval), a3 (upval)
                -- upvalues: Response (upval)
                return (fetch(
                    u16,
                    {
                        method = "POST",
                        body = HttpService:JSONEncode({[a1] = a2}),
                        headers = {
                            ["Content-Type"] = "application/json",
                            Accept = "application/json",
                            ["rbx-audit-data"] = a3,
                        },
                    }
                )):catch(function() -- Line: 140; upvalues: Response (upval)
                    return Response.error()
                end):expect()
            end)

            if success and err then
                if not err.ok then
                    a2_2({
                        statusCode = err.status,
                        message = ("Got update user setting HTTP Response: %* - %*"):format(err.status, err.statusText),
                    })
                    return
                end

                a1_2()

                return
            end

            a2_2({message = ("Failed to make request: %*"):format(err)})
        end)
    end,
}