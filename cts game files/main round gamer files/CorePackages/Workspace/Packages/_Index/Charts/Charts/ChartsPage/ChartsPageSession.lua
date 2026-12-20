-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.ChartsPageSession
-- Decompile time: 1.09 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent.Parent.Parent
local u14, u15 = require(Parent_3.Signals).createSignal("")

return {
    Get = function(a1) -- Line: 15; upvalues: u14 (val), HttpService (val), u15 (val)
        local v1 = u14(false)

        if v1 == "" then
            u15((HttpService:GenerateGUID(false)))
        end

        return v1
    end,
    Refresh = function(a1) -- Line: 24; upvalues: HttpService (val), u15 (val)
        local v1 = HttpService:GenerateGUID(false)
        u15(v1)

        return v1
    end,
    GetSignal = function(a1) -- Line: 30; upvalues: u14 (val)
        return u14
    end,
}