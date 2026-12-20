-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.response
-- Decompile time: 4.39 ms

local Parent = script.Parent.Parent
local lib = Parent.lib
local src = Parent.src
local nocasetable = require(lib.nocasetable)
local html = require(lib.html)
local json = require(src.json)
local cookies = require(src.cookies)
local u17 = {"text/html", "application/xhtml+xml"}
local u20 = {}
u20.__index = u20

function u20.new(a1, a2, a3) -- Line: 20; upvalues: u20 (val), nocasetable (val), cookies (val)
    local v1 = setmetatable(
        {},
        u20
    )
    v1.request = a1
    v1.response_time = a3
    v1.timestamp = v1.request.timestamp
    v1.url = a1.url
    v1.method = a1.method
    v1.code = a2.StatusCode
    v1.status_code = a2.StatusCode
    v1.success = a2.Success
    local v2 = false

    if 200 <= v1.status_code then
        v2 = v1.status_code < 300
    end

    v1.ok = v2
    v1.message = a2.StatusMessage
    v1.headers = nocasetable(a2.Headers)
    v1.content = a2.Body
    v1.text = a2.Body
    v1.headers["content-type"] = v1.headers["content-type"] or "text/plain"
    v1.from_cache = false
    v2 = v1.headers["content-type"]:split(";")
    v1.content_type = v2[1]:lower()
    v1.encoding = v2[2] and v2[2]:split("=")[2] or ""
    v1.content_length = #v1.text
    v1.cookies = cookies.new()

    if v1.headers["set-cookie"] then
        v1.cookies:SetCookie(v1.headers["set-cookie"])
    end

    return v1
end

function u20.expand(a1) -- Line: 68
end

function u20.__tostring(a1) -- Line: 70
    return a1.text
end

function u20.json(a1) -- Line: 74; upvalues: json (val)
    local success, err = pcall(function() -- Line: 77; upvalues: json (upval), a1 (val)
        return json.dec(a1.text)
    end)

    if not success then
        error(("[http] Failed to convert response content to JSON:\n%s"):format(a1.text))
    end

    return err
end

function u20.html(a1, a2) -- Line: 88; upvalues: u17 (val), html (val)
    if not a2 and not table.find(u17, a1.content_type) then
        error("[http] Response is not specified as HTML.")
        return
    end

    return html.parse(a1.text, 100000, (tostring(a1.url)))
end

function u20.xml(a1, a2) -- Line: 96; upvalues: html (val)
    if not a2 and not a1.content_type:find("+xml") and not a1.content_type:find("/xml") then
        error("[http] Response is not specified as XML.")
        return
    end

    return html.parse(a1.text, 100000)
end

return u20