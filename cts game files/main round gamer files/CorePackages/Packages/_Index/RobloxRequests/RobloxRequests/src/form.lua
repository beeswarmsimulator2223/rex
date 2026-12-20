-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.form
-- Decompile time: 5.21 ms

local Parent = script.Parent.Parent
local lib = Parent.lib
local src = Parent.src
local HttpService = game:GetService("HttpService")
local mimetypes = require(lib.mimetypes)
local b64 = require(lib.b64)

local function randomString(a1) -- Line: 16
    local v1 = ""

    for i = 1, a1 do
        v1 = v1 .. string.char((math.random(97, 122)))
    end

    return v1
end

local u17 = {}
u17.__index = u17

function u17.new(...) -- Line: 30; upvalues: u17 (val), mimetypes (val)
    local v1 = setmetatable(
        {},
        u17
    )
    v1.__IsFile = true
    v1.name = "unknown"
    v1.content = ""
    v1.content_type = nil
    local v2 = {...}

    if #v2 == 1 then
        v1.content = v2[1]
    elseif #v2 >= 2 then
        v1.name = v2[1]
        v1.content = v2[2]
        v1.content_type = v2[3]
    end

    if not v1.content_type then
        local v3 = v1.name:split(".")
        v1.content_type = mimetypes[v3[#v3]:lower()] or "text/plain"
    end

    if type(v1.content) ~= "string" then
        error(("[http] Invalid file content for file %s"):format(v1.name))
    end

    return v1
end

function u17.__tostring(a1) -- Line: 71
    return ("File('%s', '%s')"):format(a1.name, a1.content_type)
end

local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 79; upvalues: u20 (val), randomString (val)
    local v1 = setmetatable(
        {},
        u20
    )
    v1.__FormData = true
    v1.boundary = "--FormBoundary-" .. randomString(28)
    v1.content_type = "application/x-www-form-urlencoded"
    v1.fields = {}

    for k, v in pairs(
        a1 or {}
    ) do
        v1:AddField(k, v)
    end

    return v1
end

function u20:AddField(a2, a3) -- Line: 96
    if a3.__IsFile then
        self.content_type = "multipart/form-data; boundary=\"" .. self.boundary .. "\""
    end

    table.insert(
        self.fields,
        {Name = a2, Value = a3}
    )
end

function u20.build(a1) -- Line: 108; upvalues: HttpService (val), b64 (val)
    local v1 = ""

    if a1.content_type ~= "application/x-www-form-urlencoded" then
        local Value_3
        local v2 = a1

        for k, v in pairs(a1.fields) do
            v1 = v1 .. "--" .. v2.boundary .. "\r\n"
            Value_3 = v.Value
            v1 = v1 .. ("Content-Disposition: form-data; name=\"%s\""):format(v.Name)

            if v.Value.__IsFile then
                Value_3 = v.Value.content
                v1 = (v1 .. ("; filename=\"%s\""):format(v.Value.name))
                    .. "\r\nContent-Type: " .. v.Value.content_type

                if v.Value.content_type:sub(1, 5) ~= "text/" then
                    Value_3 = b64.encode(Value_3)
                    v1 = v1 .. "\r\nContent-Transfer-Encoding: base64"
                end
            end

            v1 = v1 .. "\r\n\r\n" .. Value_3 .. "\r\n"
        end

        return v1 .. "--" .. v2.boundary .. "--"
    end

    for i, i2 in ipairs(a1.fields) do
        if i2.Value.__IsFile then
            error("[http] URL encoded forms cannot contain any files")
        end

        if i2.Name:find("=") or i2.Name:find("&") then
            error("[http] Form field names must not contain '=' or '&'")
        end

        if type(i2.Value) ~= "table" then
            if #v1 > 0 then
                v1 = v1 .. "&"
            end

            v1 = v1 .. i2.Name .. "=" .. HttpService:UrlEncode(i2.Value)
        else
            for i3, j in ipairs(i2.Value) do
                if #v1 > 0 then
                    v1 = v1 .. "&"
                end

                v1 = v1 .. i2.Name .. "=" .. HttpService:UrlEncode(j)
            end
        end
    end

    return v1
end

return {FormData = u20, File = u17}