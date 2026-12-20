-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ScreenTime.ScreenTime.HttpRequests
-- Decompile time: 19.93 ms

local Parent = script:FindFirstAncestor("ScreenTime").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Logging = require(Parent.AppCommonLib).Logging
local ArgCheck = require(Parent.ArgCheck)
local u22 = {
    GET_INSTRUCTIONS = {errorCode = "number", instructions = "table"},
    INSTRUCTION = {
        type = "number",
        instructionName = "string",
        serialId = "string",
        title = "string",
        message = "string",
        url = "string",
        modalType = "number",
        data = "string",
    },
    REPORT_EXECUTION = {errorCode = "number"},
}
local u30 = UrlBuilder.new({path = "timed-entertainment-allowance/v1/instructions", base = Url.APIS_URL})()
local u35 = UrlBuilder.new({path = "timed-entertainment-allowance/v1/reportExecute", base = Url.APIS_URL})()
local u40 = UrlBuilder.new({path = "v1/logout", base = Url.AUTH_URL})()

local function checkFormat(a1, a2) -- Line: 60
    local v1 = a2

    for k, v in pairs(a1) do
        assert(v1[k] ~= nil, "Missing key")
        assert(type(v1[k]) == v, "Wrong type")
    end
end

return {
    new = function(a1, a2) -- Line: 77; upvalues: ArgCheck (val)
        ArgCheck.isNotNil(a2, "httpService")

        local v1 = {httpService = a2}
        setmetatable(v1, a1)

        a1.__index = a1

        return v1
    end,
    getInstructions = function(a1, a2) -- Line: 99; upvalues: ArgCheck (val), u30 (val), checkFormat (val), u22 (val), Logging (val)
        ArgCheck.isNotNil(a1.httpService, "httpService")
        ArgCheck.isNotNil(a2, "callback")

        ;(a1.httpService:RequestInternal({Method = "GET", Url = u30})):Start(function(a1_2, a2_2)
            -- Line: 106
            -- upvalues: a1 (val), checkFormat (upval), u22 (upval), Logging (upval), u30 (upval), a2 (val)
            local v1, v2
            local v3 = false
            local u5 = {}

            if not a1_2 then
                v1 = false
                v2 = "Connection error"
            elseif a2_2.StatusCode == 401 then
                v1 = false
                v3 = true
                v2 = "Unauthorized"
            elseif a2_2.StatusCode < 200 then
                v1 = false
                v2 = "Status code: " .. a2_2.StatusCode
            elseif not (400 <= a2_2.StatusCode) then
                local success, err = pcall(function()
                    -- Line: 123
                    -- upvalues: a1 (upval), a2_2 (val), checkFormat (upval), u22 (upval), u5 (ref)
                    local v1 = a1.httpService:JSONDecode(a2_2.Body)
                    checkFormat(u22.GET_INSTRUCTIONS, v1)
                    assert(v1.errorCode == 0, "Error code is not 0")

                    for i, v in ipairs(v1.instructions) do
                        checkFormat(u22.INSTRUCTION, v)
                    end

                    u5 = v1.instructions
                end)
                v1 = success
                v2 = err
            else
                v1 = false
                v2 = "Status code: " .. a2_2.StatusCode
            end

            if not v1 then
                Logging.warn("HttpRequests" .. " getInstructions failed: " .. u30 .. ", " .. v2)
            end

            a2(v1, v3, u5)
        end)
    end,
    reportExecution = function(a1, a2, a3, a4)
        -- Line: 148
        -- upvalues: ArgCheck (val), u35 (val), checkFormat (val), u22 (val), Logging (val)
        ArgCheck.isNotNil(a1.httpService, "httpService")

        local v1 = a1.httpService:JSONEncode({instructionName = a2, serialId = a3, execTime = os.date("%Y-%m-%dT%H:%M:%SZ")})
        ;(a1.httpService:RequestInternal({Method = "POST", Url = u35, Headers = {["Content-Type"] = "application/json"}, Body = v1})):Start(function(a1_2, a2)
            -- Line: 165
            -- upvalues: a1 (val), checkFormat (upval), u22 (upval), Logging (upval), u35 (upval), a4 (val)
            local v1, v2

            if not a1_2 then
                v1 = false
                v2 = "Connection error"
            elseif not (a2.StatusCode < 200) or not (400 <= a2.StatusCode) then
                local success, err = pcall(function()
                    -- Line: 176
                    -- upvalues: a1 (upval), a2 (val), checkFormat (upval), u22 (upval)
                    local v1 = a1.httpService:JSONDecode(a2.Body)
                    checkFormat(u22.REPORT_EXECUTION, v1)
                    assert(v1.errorCode == 0, "Error code is not 0")
                end)
                v1 = success
                v2 = err
            else
                v1 = false
                v2 = "Status code: " .. a2.StatusCode
            end

            if not v1 then
                Logging.warn("HttpRequests" .. " reportExecution failed: " .. u35 .. ", " .. v2)
            end

            if a4 ~= nil then
                a4(v1)
            end
        end)
    end,
    logout = function(a1) -- Line: 191; upvalues: ArgCheck (val), u40 (val)
        ArgCheck.isNotNil(a1.httpService, "httpService")

        local u13 = a1.httpService:RequestInternal({Method = "POST", Body = "", Url = u40, Headers = {["Content-Type"] = "application/json"}})
        pcall(function() -- Line: 201; upvalues: u13 (val)
            u13:Start(function(a1, a2) -- Line: 202
            end)
        end)
    end,
}