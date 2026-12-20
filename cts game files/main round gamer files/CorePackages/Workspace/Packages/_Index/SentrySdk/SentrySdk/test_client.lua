-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SentrySdk.SentrySdk.test_client
-- Decompile time: 8.58 ms

local u129
local u2 = require("@std/luau")
local u5 = require("@std/fs")
local u8 = require("@std/json")
local u11 = require("@std/net")
local v1 = require("@std/process")
local v2 = v1.args[1]:match("^(.*)/[^/]+$") or "."
local SENTRY_DSN = v1.args[2] or v1.env.SENTRY_DSN

if not SENTRY_DSN or SENTRY_DSN == "" then
    print("ERROR: no DSN provided.")
    print("  lute test_client.lua \"<your-sentry-dsn>\"")
    print("  or set SENTRY_DSN in the environment")
    v1.exit(1)
end

if not u5.exists(v2 .. "/Client.lua") then
    print((("ERROR: cannot find %*/Client.lua"):format(v2)))
    v1.exit(1)
end

local v3 = {
    JSONEncode = function(a1, a2) -- Line: 47; upvalues: u8 (val)
        return u8.serialize(a2)
    end,
    JSONDecode = function(a1, a2) -- Line: 50; upvalues: u8 (val)
        return u8.deserialize(a2)
    end,
    RequestInternal = function(a1, a2) -- Line: 53; upvalues: u11 (val)
        return {
            Start = function(a1, a2_2) -- Line: 55; upvalues: u11 (upval), a2 (val)
                local success, err = pcall(function() -- Line: 56; upvalues: u11 (upval), a2 (upval)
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
    end,
}
local u78 = {HttpService = v3}
u78.RunService = {
    IsStudio = function(a1) -- Line: 79
        return false
    end,
    GetRobloxVersion = function(a1) -- Line: 82
        return "version-9.999.0.9999999"
    end,
}
local v4 = setmetatable(
    {PlaceId = 0, JobId = "lute-test-job"},
    {}
)

function v4.GetService(a1, a2) -- Line: 88; upvalues: u78 (val)
    return u78[a2]
end

function v4.DefineFastFlag(a1) -- Line: 91
    return false
end

local u85 = {}
u85.print = print
u85.warn = print
u85.error = error
u85.assert = assert
u85.pcall = pcall
u85.xpcall = xpcall
u85.type = type
u85.typeof = typeof
u85.tostring = tostring
u85.tonumber = tonumber
u85.next = next
u85.pairs = pairs
u85.ipairs = ipairs
u85.select = select
u85.unpack = unpack
u85.setmetatable = setmetatable
u85.getmetatable = getmetatable
u85.rawget = rawget
u85.rawset = rawset
u85.rawequal = rawequal
u85.rawlen = rawlen
u85.string = string
u85.table = table
u85.math = math
u85.os = os
u85.coroutine = coroutine
u85.bit32 = bit32
u85.utf8 = utf8
u85.buffer = buffer
u85.game = v4
local u115 = {}
local u116 = {}
local u117 = nil
local u118 = nil

local function parentDir(a1) -- Line: 138
    return a1:match("^(.*)/[^/]+$") or "."
end

local function folderNode(a1) -- Line: 142; upvalues: u118 (ref)
    return (setmetatable(
        {__isFolder = true, __dir = a1},
        u118
    ))
end

local function fileNode(a1, a2) -- Line: 148; upvalues: u117 (ref)
    return (setmetatable(
        {__isFile = true, __base = a1, __parent = a2},
        u117
    ))
end

u118 = {
    __index = function(a1, a2) -- Line: 153; upvalues: u118 (ref), u117 (ref)
        if a2 == "Parent" then
            return (setmetatable(
                {__isFolder = true, __dir = a1.__dir:match("^(.*)/[^/]+$") or "."},
                u118
            ))
        end

        return (setmetatable(
            {__isFile = true, __base = a1.__dir .. "/" .. a2, __parent = a1},
            u117
        ))
    end,
}
u117 = {
    __index = function(a1, a2) -- Line: 162
        if a2 == "Parent" then
            return a1.__parent
        end

        error((("unsupported instance access: .%* on module file"):format((tostring(a2)))))
    end,
}

function u129(a1) -- Line: 170; upvalues: u116 (val), u5 (val), u2 (val), u129 (ref), u115 (val), u85 (val)
    local __isFile = false

    if type(a1) == "table" then
        __isFile = a1.__isFile
    end

    assert(__isFile, "custom require expects a module node")

    local __base = a1.__base

    if u116[__base] ~= nil then
        return u116[__base]
    end

    local v1 = __base .. ".lua"

    if not u5.exists(v1) then
        v1 = __base .. ".luau"
    end

    local v2 = {script = a1, require = u129, _G = u115}
    local v3 = {__index = u85}
    v3 = u2.load(u2.compile((u5.readFileToString(v1))), v1, (setmetatable(v2, v3)))()
    u116[__base] = v3

    return v3
end

local v5 = {__isFolder = true, __dir = v2}
local v6 = u118
local v7 = setmetatable(v5, v6)
v6 = v2 .. "/Client"
local v8 = setmetatable(
    {__isFile = true, __base = v6, __parent = v7},
    u117
)
v8 = (u129(v8)):new(
    {environment = "sentry-sdk-test", release = "sentry-sdk-test", dsn = SENTRY_DSN},
    v3
)

v8:set_tag("test_run", "breadcrumb-lute")
v8:add_breadcrumb({type = "ui", category = "ui.click", message = "client-level crumb"})

local v9 = {
    frames = {
        {
            filename = "CartService.lua",
            abs_path = "CartService.lua",
            ["function"] = "submitOrder",
            lineno = 142,
            colno = 9,
            in_app = true,
        },
        {
            filename = "PurchaseFlow.lua",
            abs_path = "PurchaseFlow.lua",
            ["function"] = "startCheckout",
            lineno = 88,
            in_app = true,
        },
    },
}
print("Sending exception to Sentry with context, threads, stacktrace, and breadcrumbs...")

local v10 = {
    {
        type = "navigation",
        category = "navigation",
        message = "Opened Avatar editor",
        timestamp = os.time() - 10,
        data = {from = "/home", to = "/avatar"},
    },
    {
        type = "ui",
        category = "ui.click",
        message = "Tapped Buy",
        level = "info",
        timestamp = os.time(),
    },
}
v8:capture_exception(
    {type = "LuaError", message = "Breadcrumb test from lute", stacktrace = v9},
    "error",
    {
        app = {app_version = "1.2.3", app_build = "4567"},
        device = {name = "iPhone 15", model = "iPhone16,1", manufacturer = "Apple", memory_size = 8000000000},
        checkout = {cart_id = "cart_abc123", item_count = 3},
    },
    {
        values = {
            {
                id = 1,
                name = "main",
                main = true,
                crashed = true,
                stacktrace = v9,
            },
            {
                id = 2,
                name = "PrefetchWorker",
                main = false,
                crashed = false,
                stacktrace = {
                    frames = {
                        {
                            filename = "PrefetchWorker.lua",
                            ["function"] = "run",
                            lineno = 27,
                            in_app = true,
                        },
                    },
                },
            },
        },
    },
    function(a1, a2, a3) -- Line: 287
        print("---- Sentry response ----")
        print("callback success:", a1)
        print("eventId:", (tostring(a3)))

        if type(a2) ~= "table" then
            if type(a2) == "table" then
                print("error:", (tostring(a2.error)))
            end
        elseif type(a2.body) == "table" then
            print("HTTP status:", (tostring(a2.body.StatusCode)))
            print("HTTP body:", (tostring(a2.body.Body)))
        elseif type(a2) == "table" then
            print("error:", (tostring(a2.error)))
        end

        print("-------------------------")
    end,
    v10
)