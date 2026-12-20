-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.Events.userInteractions
-- Decompile time: 0.43 ms

return function(a1, a2) -- Line: 4
    assert(type(a2) == "string", "Expected eventContext to be a string")
    a1:setRBXEventStream(a2, "userInteractions", nil)
end