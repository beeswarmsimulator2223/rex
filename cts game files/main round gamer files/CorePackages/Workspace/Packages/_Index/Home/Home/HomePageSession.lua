-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomePageSession
-- Decompile time: 1.14 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("Home")).Parent
local Signals = require(Parent.Signals)

local function newSessionId() -- Line: 10; upvalues: HttpService (val)
    return HttpService:GenerateGUID(false):lower()
end

local u15 = ""
local u18, u19 = Signals.createSignal(nil)

return {
    Get = function(a1) -- Line: 37; upvalues: u15 (ref), HttpService (val)
        if u15 == "" then
            u15 = HttpService:GenerateGUID(false):lower()
        end

        return u15
    end,
    Refresh = function(a1) -- Line: 44; upvalues: u15 (ref), HttpService (val)
        u15 = HttpService:GenerateGUID(false):lower()
        return u15
    end,
    Adopt = function(a1, a2) -- Line: 51; upvalues: u15 (ref); types: a1: table, a2: string
        if a2 == "" then
            return false
        end

        u15 = a2:lower()

        return true
    end,
    Commit = function(a1, a2) -- Line: 59; upvalues: u18 (val), u19 (val); types: a1: table, a2: string?
        local v1 = a1:Get()
        local v2 = u18(false)

        if v2 ~= nil and v2.sessionId == v1 then
            return false
        end

        u19({sessionId = v1, requestId = a2})

        return true
    end,
    GetCommitted = function(a1) -- Line: 70; upvalues: u18 (val)
        return u18(false)
    end,
    GetCommittedSignal = function(a1) -- Line: 74; upvalues: u18 (val)
        return u18
    end,
}