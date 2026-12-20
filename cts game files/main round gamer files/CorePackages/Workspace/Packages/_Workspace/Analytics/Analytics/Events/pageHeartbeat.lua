-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.Events.pageHeartbeat
-- Decompile time: 0.90 ms

return function(a1, a2, a3) -- Line: 5
    assert(type(a2) == "number", "Expected beatInterval to be a number")

    a1:setRBXEventStream(
        string.format("%s%d", "heartbeat", a2),
        "pageHeartbeat",
        {url = a3}
    )
end