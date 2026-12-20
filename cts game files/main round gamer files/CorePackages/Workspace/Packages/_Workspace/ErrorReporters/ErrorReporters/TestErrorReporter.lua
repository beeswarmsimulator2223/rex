-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.TestErrorReporter
-- Decompile time: 17.38 ms

local u144
local u2 = require("@std/luau")
local u5 = require("@std/fs")
local u8 = require("@std/json")
local u11 = require("@std/net")
local v1 = require("@std/process")

local function parentDir(a1) -- Line: 32
    return a1:match("^(.*)/[^/]+$") or "."
end

local function isModuleDir(a1) -- Line: 37; upvalues: u5 (val)
    return u5.exists(a1 .. "/init.lua") or u5.exists(a1 .. "/init.luau")
end

local v2 = v1.args[1]:match("^(.*)/[^/]+$") or "."
local v3 = (v2:match("^(.*)/[^/]+$") or "."):match("^(.*)/[^/]+$") or "."
local v4 = v3 .. "/sentry-sdk/src"
local SENTRY_DSN = v1.args[2] or v1.env.SENTRY_DSN

if not SENTRY_DSN or SENTRY_DSN == "" then
    print("ERROR: no DSN provided.")
    print("  lute TestErrorReporter.lua \"<your-sentry-dsn>\"")
    print("  or set SENTRY_DSN in the environment")
    v1.exit(1)
end

for i, j in {v2 .. "/Sentry/SentryReporter.lua", v4 .. "/Client.lua"} do
    if not u5.exists(j) then
        print((("ERROR: cannot find %*"):format(j)))
        v1.exit(1)
    end
end

local u78 = {}

function u78.JSONEncode(a1, a2) -- Line: 68; upvalues: u8 (val)
    return u8.serialize(a2)
end

function u78.JSONDecode(a1, a2) -- Line: 71; upvalues: u8 (val)
    return u8.deserialize(a2)
end

function u78.RequestInternal(a1, a2) -- Line: 74; upvalues: u11 (val)
    return {
        Start = function(a1, a2_2) -- Line: 76; upvalues: u11 (upval), a2 (val)
            local success, err = pcall(function() -- Line: 77; upvalues: u11 (upval), a2 (upval)
                return u11.request(
                    a2.Url,
                    {method = a2.Method, headers = a2.Headers, body = a2.Body}
                )
            end)

            if success then
                a2_2(
                    true,
                    {
                        Success = err.ok,
                        StatusCode = err.status,
                        Body = err.body,
                        Headers = err.headers,
                    }
                )
                return
            end

            a2_2(false, (tostring(err)))
        end,
    }
end

local u89 = {HttpService = u78}
u89.RunService = {
    renderStepped = {
        Connect = function() -- Line: 103
            return {
                Disconnect = function() -- Line: 105
                end,
            }
        end,
    },
    IsStudio = function(a1) -- Line: 110
        return false
    end,
    GetRobloxVersion = function(a1) -- Line: 113
        return "version-9.999.0.9999999"
    end,
}
local v5 = setmetatable(
    {PlaceId = 0, JobId = "lute-test-job"},
    {}
)

function v5.GetService(a1, a2) -- Line: 119; upvalues: u89 (val)
    return u89[a2]
end

function v5.DefineFastFlag(a1, a2, a3) -- Line: 122
    if a2 == "SentryReportBreadcrumbs" then
        return true
    end

    return a3
end

function v5.DefineFastInt(a1, a2, a3) -- Line: 129
    return a3
end

local v6 = {
    Dictionary = {
        join = function(...) -- Line: 140
            local v1
            local v2 = {}

            for i = 1, (select("#", ...)) do
                v1 = select(i, ...)

                if type(v1) == "table" then
                    for k, v in pairs(v1) do
                        v2[k] = v
                    end
                end
            end

            return v2
        end,
    },
}
local v7 = {
    __index = function() -- Line: 159
        return function() -- Line: 160
            return function() -- Line: 161
                return true
            end
        end
    end,
}
local v8 = setmetatable(
    {},
    v7
)
local u105 = {}
u105.print = print
u105.warn = print
u105.error = error
u105.assert = assert
u105.pcall = pcall
u105.xpcall = xpcall
u105.type = type
u105.typeof = typeof
u105.tostring = tostring
u105.tonumber = tonumber
u105.next = next
u105.pairs = pairs
u105.ipairs = ipairs
u105.select = select
u105.unpack = unpack
u105.setmetatable = setmetatable
u105.getmetatable = getmetatable
u105.rawget = rawget
u105.rawset = rawset
u105.rawequal = rawequal
u105.rawlen = rawlen
u105.string = string
u105.table = table
u105.math = math
u105.os = os
u105.coroutine = coroutine
u105.bit32 = bit32
u105.utf8 = utf8
u105.buffer = buffer
u105.tick = os.clock
u105.game = v5
local u136 = {}
local u137 = {}
local u138 = nil

local function makeNode(a1, a2, a3) -- Line: 215; upvalues: u138 (ref)
    return (setmetatable(
        {__path = a1, __name = a2, __parent = a3},
        u138
    ))
end

u138 = {
    __index = function(a1, a2) -- Line: 224; upvalues: u138 (ref)
        if type(a2) == "string" and a2:sub(1, 2) == "__" then
            return (rawget(a1, a2))
        end

        if a2 == "Parent" then
            return a1.__parent
        end

        if a2 == "Name" then
            return a1.__name
        end

        if a2 == "FindFirstAncestor" then
            return function(a1_2, a2) -- Line: 237; upvalues: a1 (val)
                local __parent = a1.__parent

                while __parent ~= nil do
                    if __parent.__name == a2 then
                        return __parent
                    end

                    __parent = __parent.__parent
                end

                return nil
            end
        end

        local __overrides = a1.__overrides and a1.__overrides[a2]

        if __overrides ~= nil then
            return __overrides
        end

        return (setmetatable(
            {__path = a1.__path .. "/" .. a2, __name = a2, __parent = a1},
            u138
        ))
    end,
}

function u144(a1) -- Line: 259; upvalues: u5 (val), u137 (val), u2 (val), u144 (ref), u136 (val), u105 (val)
    local __path = false

    if type(a1) == "table" then
        __path = a1.__path
    end

    assert(__path, "custom require expects a module node")

    if a1.__value ~= nil then
        return a1.__value
    end

    local __path_2 = a1.__path

    if u5.exists(__path_2 .. "/init.lua") or u5.exists(__path_2 .. "/init.luau") then
        __path_2 = __path_2 .. "/init"
    end

    if u137[__path_2] ~= nil then
        return u137[__path_2]
    end

    local v1 = __path_2 .. ".lua"

    if not u5.exists(v1) then
        v1 = __path_2 .. ".luau"
    end

    local v2 = {script = a1, require = u144, _G = u136}
    local v3 = {__index = u105}
    v3 = u2.load(u2.compile((u5.readFileToString(v1))), v1, (setmetatable(v2, v3)))()
    u137[__path_2] = v3

    return v3
end

local v9 = {__name = "Packages", __path = v3}
local v10 = u138
local v11 = setmetatable(v9, v10)
v10 = {__name = "ErrorReporters", __path = v2, __parent = v11}
local v12 = u138
v9 = setmetatable(v10, v12)
v12 = {__name = "SentrySdk", __path = v4, __parent = v11}
local v13 = u138
v12 = {ErrorReporters = v9, SentrySdk = setmetatable(v12, v13)}
local v14 = {__name = "Cryo", __path = v3 .. "/Cryo", __parent = v11}
local v15 = u138
v12.Cryo = setmetatable(v14, v15)
v14 = {__name = "t", __path = v3 .. "/t", __parent = v11}
v15 = u138
v12.t = setmetatable(v14, v15)
v11.__overrides = v12
v11.__overrides.Cryo.__value = v6
v11.__overrides.t.__value = v8
v12 = u144(v9.Sentry.SentryReporter)
v13 = u144(v9.Sentry.ErrorReport)
local u196 = SENTRY_DSN:match("@([^/]+)") or "?"
local u197 = nil

local function summarizeBreadcrumbs() -- Line: 337; upvalues: u197 (ref)
    local format, v1, v2, v3
    local v4 = {}

    for i, j in u197.breadcrumbs do
        format = string.format
        v1 = tostring(j.type)
        v2 = tostring(j.category)
        v3 = tostring(j.message)

        table.insert(v4, (format("      #%d [%s/%s] %s", i, v1, v2, v3)))
    end

    return table.concat(v4, "\n")
end

v15 = v12.new({
    environment = "development",
    release = "error-reporter-test",
    httpService = u78,
    dsn = SENTRY_DSN,
    sentryClientSuccessCallback = function() -- Line: 359; upvalues: u196 (val), u197 (ref), u78 (val), summarizeBreadcrumbs (val)
        print("---- Sentry report accepted ----")
        print("  environment:", "development")
        print("  release:", "error-reporter-test")
        print("  dsn host:", u196)
        print("  level:", (tostring(u197.level)))
        print("  message:", (tostring(u197.message)))
        print("  attributes:", u78:JSONEncode(u197.attributes))
        print("  customMetadata:", u78:JSONEncode(u197.customMetadata))
        print("  breadcrumbs:", #u197.breadcrumbs)

        if #u197.breadcrumbs > 0 then
            print(summarizeBreadcrumbs())
        end

        print("--------------------------------")
    end,
    sentryClientFailureCallback = function(a1) -- Line: 374
        print("[callback] sentryClientFailureCallback fired:", (tostring(a1)))
    end,
})
u197 = v13.fromMessageAndStack("Testing TestErrorReporter", "Script 'CartService', Line 142 - submitOrder\nScript 'PurchaseFlow', Line 88 - startCheckout", "error")

u197:addAttributes({
    appVersion = "1.2.3",
    baseOs = "iOS",
    systemVersion = "17.5",
    deviceName = "iPhone 15",
    networkType = "wifi",
})

u197:addCustomMetadata({checkout = {cart_id = "cart_abc123", item_count = 3}})

local v16 = {
    type = "navigation",
    category = "navigation",
    message = "Opened Avatar editor",
    data = {from = "/home", to = "/avatar"},
    timestamp = os.time() - 10,
}
u197:addBreadcrumb(v16)
u197:addBreadcrumb({type = "ui", category = "ui.click", message = "Tapped Buy", level = "info"})
print("Report breadcrumbs:", #u197.breadcrumbs)
print("Sending error report to Sentry (context + threads + breadcrumbs)...")
v15:sendErrorReport(u197)
v15:stop()
print("Done. Check the Sentry issue for the breadcrumb trail.")