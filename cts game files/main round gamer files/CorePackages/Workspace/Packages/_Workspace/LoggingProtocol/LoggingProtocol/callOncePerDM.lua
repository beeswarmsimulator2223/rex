-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LoggingProtocol.LoggingProtocol.callOncePerDM
-- Decompile time: 0.49 ms

local u0 = {}
return function(a1, a2) -- Line: 3; upvalues: u0 (val); types: a1: string, a2: function
    if u0[a1] then
        return
    end

    u0[a1] = true
    a2()
end