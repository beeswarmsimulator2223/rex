-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.session
-- Decompile time: 5.85 ms

local v1
local Parent = script.Parent.Parent
local lib = Parent.lib
local src = Parent.src
local request = require(src.request)
local cookies = require(src.cookies)
local ratelimit = require(src.ratelimit)
local util = require(src.util)

local function randomString(a1) -- Line: 15
    local v1 = ""

    for i = 1, a1 do
        v1 = v1 .. string.char((math.random(97, 122)))
    end

    return v1
end

local u18 = {}
u18.__index = u18

function u18.new(a1) -- Line: 28; upvalues: u18 (val), cookies (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.headers = {}
    v1.cookies = cookies.new()
    v1.base_url = a1 or ""
    v1._ratelimit = nil
    v1.ignore_ratelimit = false
    v1.before_request = nil
    v1.after_request = nil
    v1.no_stats = false
    v1.log = true

    return v1
end

function u18.set_ratelimit(a1, a2, a3) -- Line: 52; upvalues: ratelimit (val), randomString (val)
    if not a2 then
        a1:disable_ratelimit()
    end

    if a1._ratelimit then
        ratelimit.ratelimit[a1._ratelimit.id] = nil
    end

    a1._ratelimit = ratelimit.get("http.session-" .. randomString(12), a2, a3 or 60)
end

function u18:disable_ratelimit() -- Line: 70; upvalues: ratelimit (val)
    if self._ratelimit then
        ratelimit.ratelimit[self._ratelimit.id] = nil
        self._ratelimit = nil
    end
end

function u18:set_headers(a2) -- Line: 79
    for k, v in pairs(a2) do
        self.headers[k] = v
    end

    return self
end

function u18:Request(a2, a3, a4) -- Line: 89; upvalues: request (val)
    local v1 = a4 or {}
    local v2 = if a3:sub(1, 7) == "http://" then
        a3
    else
        if a3:sub(1, 8) == "https://" then a3 else self.base_url .. a3
    local log = self.log

    if v1.log ~= nil then
        log = v1.log
    end

    local new = request.new
    local v3 = {headers = self.headers, query = v1.query, data = v1.data, log = log}
    local cookies = v1.cookies or self.cookies
    v3.cookies = cookies
    local ignore_ratelimit = v1.ignore_ratelimit or self.ignore_ratelimit
    v3.ignore_ratelimit = ignore_ratelimit
    v3.no_stats = self.no_stats or false
    local v4 = new(a2, v2, v3)

    if self._ratelimit then
        table.insert(v4._ratelimits, self._ratelimit)
    end

    v4:set_headers(
        v1.headers or {}
    )

    function v4._callback(a1) -- Line: 122; upvalues: self (val)
        for i, v in ipairs(a1.cookies.cookies) do
            table.insert(self.cookies.cookies, v)
        end
    end

    return v4
end

function u18.request(a1, a2, a3, a4) -- Line: 131
    return a1:Request(
        a2,
        a3,
        a4 or {}
    ):send()
end

u18.send = util.deprecate(u18.request, "0.5", "Session:send")

function u18.promise_request(a1, a2, a3, a4) -- Line: 149
    return (a1:Request(
        a2,
        a3,
        a4 or {}
    )):send(true)
end

u18.promise_send = util.deprecate(u18.promise_request, "0.5", "Session:promise_send")

for k, v in pairs({"GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "PATCH"}) do
    v1 = v:lower()

    u18[v1] = function(a1, a2, a3) -- Line: 161; upvalues: v (val)
        return a1:send(v, a2, a3)
    end

    v1 = "promise_" .. v:lower()

    u18[v1] = function(a1, a2, a3) -- Line: 165; upvalues: v (val)
        return a1:promise_send(v, a2, a3)
    end
end

return u18