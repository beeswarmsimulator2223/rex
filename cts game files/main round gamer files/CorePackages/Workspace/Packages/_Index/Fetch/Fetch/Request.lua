-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch.Request
-- Decompile time: 4.91 ms

local Parent_2 = script.Parent.Parent
local instanceof = (require(Parent_2.LuauPolyfill)).instanceof
local Headers = (require(script.Parent.Headers)).Headers
local Body = require(script.Parent.Body).Body
local AbortSignal = (require(script.Parent.AbortSignal)).AbortSignal
local v1 = {__index = Body}
local u28 = setmetatable(
    {},
    v1
)
u28.__index = u28

function u28.new(a1, a2)
    -- Line: 92
    -- upvalues: instanceof (val), u28 (val), Body (val), Headers (val), AbortSignal (val)
    -- types: a2: table?
    local v1 = a2 or {}
    local url = nil
    local v2 = nil

    if type(a1) == "string" then
        url = a1
        v2 = {}
    elseif not instanceof(a1, u28) then
        error("The first argument of Request.new() must be a string or Request object")
    else
        url = a1.url
        v2 = a1
    end

    local body = if v1.body then nil else if not instanceof(a1, u28) then nil else a1.body
    local v3 = Body.new(v1.body or body)
    local v4 = setmetatable(v3, u28)
    local method = v1.method or v2.method or "GET"
    v4.method = method

    if v1.body or body then
        if v4.method == "GET" or v4.method == "HEAD" then
            error(string.format("'body' should not be provided as an option for request method %s", v4.method))
        end
    end

    v4.url = url
    local headers = v2.headers or Headers.new()
    v4.headers = if not v1.headers then headers else Headers.new(v1.headers)
    local cache = v1.cache or v2.cache or Enum.HttpCachePolicy.None
    v4.cache = cache
    local signal = v1.signal or v2.signal or AbortSignal.abort("Request Cancelled")
    v4.signal = signal
    v4.destination = "document"
    v4.referrer = "client"
    v4.referrerPolicy = "no-referrer"
    v4.mode = v1.mode or "cors"
    local credentials = v1.credentials or v2.credentials or "omit"
    v4.credentials = credentials
    local redirect = v1.redirect or v2.redirect or "error"
    v4.redirect = redirect
    local integrity = v1.integrity or v2.integrity or ""
    v4.integrity = integrity
    local keepalive = v1.keepalive or v2.keepalive or false
    v4.keepalive = keepalive
    v4.isReloadNavigation = false
    v4.isHistoryNavigation = false
    local duplex = v1.duplex or v2.duplex or "half"
    v4.duplex = duplex

    return v4
end

function u28.clone(a1) -- Line: 137; upvalues: u28 (val)
    return u28.new(a1)
end

return {Request = u28}