-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.NetworkProfiler
-- Decompile time: 1.43 ms

local u7 = tonumber((settings():GetFVariable("PercentReportingNetworkProfileAfterStartup")))
local v1 = {}
v1.__index = v1
v1.aggregate = {
    queued = 0,
    nameLookup = 0,
    connect = 0,
    sslHandshake = 0,
    makeRequest = 0,
    receiveResponse = 0,
}

function v1.track(a1, a2) -- Line: 24
    a1.aggregate.queued = a1.aggregate.queued + a2.queued

    if 0 <= a2.nameLookup then
        a1.aggregate.nameLookup = a1.aggregate.nameLookup + a2.nameLookup
    end

    if 0 <= a2.connect then
        a1.aggregate.connect = a1.aggregate.connect + a2.connect
    end

    if 0 <= a2.sslHandshake then
        a1.aggregate.sslHandshake = a1.aggregate.sslHandshake + a2.sslHandshake
    end

    if 0 <= a2.makeRequest then
        a1.aggregate.makeRequest = a1.aggregate.makeRequest + a2.makeRequest
    end

    if 0 <= a2.receiveResponse then
        a1.aggregate.receiveResponse = a1.aggregate.receiveResponse + a2.receiveResponse
    end
end

function v1.report(a1, a2) -- Line: 43; upvalues: u7 (val)
    a2("NetworkProfileDuringStartup", "Queued", a1.aggregate.queued, u7)
    a2("NetworkProfileDuringStartup", "NameLookup", a1.aggregate.nameLookup, u7)
    a2("NetworkProfileDuringStartup", "Connect", a1.aggregate.connect, u7)
    a2("NetworkProfileDuringStartup", "SSLHandshake", a1.aggregate.sslHandshake, u7)
    a2("NetworkProfileDuringStartup", "MakeRequest", a1.aggregate.makeRequest, u7)
    a2("NetworkProfileDuringStartup", "ReceiveResponse", a1.aggregate.receiveResponse, u7)
end

return v1