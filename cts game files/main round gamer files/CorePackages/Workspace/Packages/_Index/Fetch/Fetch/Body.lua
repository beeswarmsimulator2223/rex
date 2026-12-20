-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch.Body
-- Decompile time: 2.78 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local u14 = {}
u14.__index = u14

function u14.new(a1) -- Line: 37; upvalues: u14 (val); types: a1: string?
    local v1 = {}

    if type(a1) == "string" then
        v1.body = a1
    elseif a1 ~= nil then
        error(string.format("Expected string or nil as the first argument to Body.new(), but got: %s", (type(a1))))
    else
        v1.body = nil
    end

    v1.bodyUsed = false
    setmetatable(v1, u14)

    return v1
end

function u14.arrayBuffer(a1) -- Line: 53; upvalues: Promise (val)
    return Promise.new(function(a1, a2) -- Line: 54
        a2("arrayBuffer not implemented")
    end)
end

function u14.blob(a1) -- Line: 60; upvalues: Promise (val)
    return Promise.new(function(a1, a2) -- Line: 61
        a2("blob not implemented")
    end)
end

function u14.formData(a1) -- Line: 67; upvalues: Promise (val)
    return Promise.new(function(a1, a2) -- Line: 68
        a2("formData not implemented")
    end)
end

function u14.json(a1) -- Line: 74; upvalues: Promise (val), HttpService (val)
    return Promise.new(function(a1_2, a2) -- Line: 75; upvalues: a1 (val), HttpService (upval)
        if a1._json then
            a1_2(a1._json)
            return
        end

        local success, err = pcall(function() -- Line: 81; upvalues: HttpService (upval), a1 (upval)
            return HttpService:JSONDecode(a1.body)
        end)

        if not success then
            a2("Failed to decode response body as JSON. JSON decoding is only supported for Content-Type = application/json")
            return
        end

        a1._json = err
        a1_2(err)
    end)
end

function u14.text(a1) -- Line: 97; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2) -- Line: 98; upvalues: a1 (val)
        a1_2(a1.body or "")
    end)
end

return {Body = u14}