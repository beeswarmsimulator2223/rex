-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.request
-- Decompile time: 8.84 ms

local Parent_2 = script.Parent.Parent
local lib = Parent_2.lib
local src = Parent_2.src
local Parent = Parent_2.Parent
local HttpService = game:GetService("HttpService")
local url = require(lib.url)
local Promise = require(Parent.Promise)
local json = require(src.json)
local response = require(src.response)
local cookies = require(src.cookies)
local ratelimit = require(src.ratelimit)
local util = require(src.util)
local cache = require(src.cache)
local u35 = {}
u35.__index = u35

function u35.new(a1, a2, a3) -- Line: 26; upvalues: u35 (val), url (val), ratelimit (val), cookies (val)
    local v1 = setmetatable(
        {},
        u35
    )
    local v2 = a3 or {}
    local v3 = url.parse(a2)
    local headers = v2.headers or {}
    v1.method = a1:upper()
    v1.url = v3
    v1.input_url = a2
    v1.headers = headers
    v1.query = {}
    v1.data = nil
    v1._ratelimits = {ratelimit.get("http", 250, 30)}
    v1.ignore_ratelimit = v2.ignore_ratelimit or false

    if v2.data then
        v1:set_data(v2.data)
    end

    v1:set_query(
        v2.query or {}
    )

    local cookies_2 = v2.cookies or {}

    if not cookies_2.__cookiejar then
        local v4 = cookies.new()

        if cookies_2 then
            for k, v in pairs(cookies_2) do
                v4:insert(k, v)
            end
        end

        cookies_2 = v4
    end

    v1.cookies = cookies_2
    v1.headers.Cookie = cookies_2:string(a2)
    v1._callback = nil
    v1._log = if v2.log ~= nil then v2.log else true

    return v1
end

function u35.set_headers(a1, a2) -- Line: 87
    for k, v in pairs(a2) do
        a1.headers[k] = v
    end

    return a1
end

u35.update_headers = util.deprecate(u35.set_headers, "0.5", "update_headers")

function u35:set_query(a2) -- Line: 98
    for k, v in pairs(a2) do
        self.query[k] = v
    end

    self.url:setQuery(self.query)

    return self
end

u35.update_query = util.deprecate(u35.set_headers, "0.5", "update_query")

function u35:set_data(a2) -- Line: 111; upvalues: json (val)
    if type(a2) == "table" then
        if not a2.__FormData then
            a2 = json.enc(a2)
            self.headers["Content-Type"] = "application/json"
        else
            self.headers["Content-Type"] = a2.content_type
            a2 = a2:build()
        end
    end

    self.data = a2

    return self
end

function u35:_ratelimit() -- Line: 129
    for i, v in ipairs(self._ratelimits) do
        if not v:request() then
            return false
        end
    end

    return true
end

function u35:_send() -- Line: 141; upvalues: cache (val), response (val), HttpService (val)
    local v1, v2, v3, v4
    local v5 = {Url = self.url:build(), Method = self.method, Headers = self.headers}

    if self.data ~= nil then
        v5.Body = self.data
    end

    local v6 = ("Request_%s_%s_%s"):format(self.method, not (v5.Url:sub(-1, -1) ~= "/") and v5.Url:sub(1, -2) or v5.Url, v5.Body or "")

    if self.method:upper() == "GET" and cache.is_cached(v5.Url, v6) then
        v1 = tick()
        v2, v3 = cache.get_cached(v5.Url, v6)
        local v7 = v1 - v2.timestamp

        if v7 <= cache.get_expire(v5.Url) then
            v7 = response.new(self, v2, tick() - v1)
            v7.from_cache = true

            print("[http]", v3:upper(), "CACHE |", v7.method, v7.url)

            return v7
        end
    end

    v1 = 0
    v2 = false
    v3 = nil

    while v1 < 5 do
        if not self.ignore_ratelimit and not self:_ratelimit() then
            warn("[http] Rate limit exceeded. Retrying in 5 seconds")

            v1 = v1 + 1
            wait(5)
            continue
        end

        v4 = tick()
        v3 = response.new(self, HttpService:RequestAsync(v5), tick() - v4)
        self.timestamp = v4
        v2 = true
        break
    end

    if not v2 then
        error("[http] Rate limit still exceeded after 5 attempts")
    end

    if self._log then
        v4 = (tostring((math.floor((self._ratelimits[#self._ratelimits]:consumption()) * 1000)) * 0.1))
            .. "%"
        print("[http]", v3.code, v3.message, "|", v3.method, v3.url, "(", v4, "ratelimit )")
    end

    if self._callback then
        self._callback(v3)
    end

    if self.method:upper() == "GET" and v3.ok and cache.should_cache(v5.Url) then
        cache.update_cache(v5.Url, v6, nil)
    end

    return v3
end

function u35:send(a2) -- Line: 212; upvalues: Promise (val)
    if a2 then
        return Promise.new(function(a1, a2) -- Line: 218; upvalues: self (val)
            local success, err = pcall(self._send, self)

            if success and err.ok then
                a1(err)
                return
            end

            if success then
                a2({request_sent = true, response = err})
                return
            end

            a2({request_sent = false, error = err})
        end)
    end

    return self:_send()
end

function u35.promise(a1) -- Line: 238
    return a1:send(true)
end

return u35