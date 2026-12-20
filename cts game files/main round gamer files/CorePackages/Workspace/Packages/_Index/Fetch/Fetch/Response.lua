-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch.Response
-- Decompile time: 1.70 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.LuauPolyfill)

local Headers = (require(script.Parent.Headers)).Headers
local Body = require(script.Parent.Body).Body
local v1 = {__index = Body}
local u21 = setmetatable(
    {},
    v1
)
u21.__index = u21

function u21.new(a1, a2) -- Line: 44; upvalues: Body (val), u21 (val), Headers (val); types: a2: table?
    local v1 = a2 or {}
    local v2 = Body.new(a1)
    local v3 = setmetatable(v2, u21)
    v3.status = v1.status or 200
    v3.statusText = v1.statusText or ""
    v3.headers = Headers.new(
        v1.headers or {}
    )
    v3.headers.guard = "response"
    v3.type = "text"
    v3.url = ""
    v3.redirected = false
    v2 = false

    if 200 <= v3.status then
        v2 = v3.status < 300
    end

    v3.ok = v2

    return v3
end

function u21.error() -- Line: 59; upvalues: u21 (val)
    local v1 = u21.new(
        nil,
        {status = 0}
    )
    v1.type = "error"

    return v1
end

function u21.redirect(a1, a2) -- Line: 67; types: a1: string, a2: number?
    error("Response.redirect not implemented")
end

function u21.STATIC_json(a1, a2) -- Line: 75; types: a2: table
    error("Response.json static method not implemented")
end

function u21.clone(a1) -- Line: 79; upvalues: u21 (val)
    return u21.new(
        a1.body,
        {
            status = a1.status,
            statusText = a1.statusText,
            headers = a1.headers.headerList,
        }
    )
end

return {Response = u21}