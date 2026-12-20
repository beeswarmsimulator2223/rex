-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests
-- Decompile time: 3.02 ms

local v1
local lib = script.lib
local src = script.src
local html = require(lib.html)
local request = require(src.request)
local session = require(src.session)
local form = require(src.form)
local ratelimit = require(src.ratelimit)
local util = require(src.util)
local fetch = require(src.fetch)
local u25 = {
    VERSION = "0.5.4",
    Request = request.new,
    Session = session.new,
    FormData = form.FormData.new,
    File = form.File.new,
}
u25.cache = require(src.cache)

function u25.request(a1, a2, a3) -- Line: 32; upvalues: request (val)
    return request.new(
        a1,
        a2,
        a3 or {}
    ):send()
end

u25.send = util.deprecate(u25.request, "0.5", "http.send")

function u25.promise_request(a1, a2, a3) -- Line: 50; upvalues: request (val)
    return (request.new(
        a1,
        a2,
        a3 or {}
    )):send(true)
end

u25.promise_send = util.deprecate(u25.promise_request, "0.5", "http.promise_send")
u25.fetch = fetch(u25.promise_request)

for k, v in pairs({"GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "PATCH"}) do
    v1 = v:lower()

    u25[v1] = function(a1, a2) -- Line: 65; upvalues: u25 (val), v (val)
        return u25.request(v, a1, a2)
    end

    v1 = "promise_" .. v:lower()

    u25[v1] = function(a1, a2) -- Line: 69; upvalues: u25 (val), v (val)
        return u25.promise_request(v, a1, a2)
    end
end

function u25.set_ratelimit(a1, a2) -- Line: 74; upvalues: ratelimit (val)
    local v1 = ratelimit.get("http", a1, a2)
    print("[http] RateLimiter settings changed: ", v1.rate, "reqs /", v1.window_size, "secs")
end

function u25.parse_html(a1, a2) -- Line: 81; upvalues: html (val)
    return html.parse(a1, 100000, a2)
end

u25.parse_xml = u25.parse_html

return u25