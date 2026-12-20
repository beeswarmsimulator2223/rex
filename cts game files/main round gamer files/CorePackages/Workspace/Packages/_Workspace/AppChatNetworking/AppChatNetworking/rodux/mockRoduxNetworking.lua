-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.mockRoduxNetworking
-- Decompile time: 0.95 ms

local RoduxNetworking = require(script.Parent.RoduxNetworking)
return function(a1) -- Line: 3; upvalues: RoduxNetworking (val)
    local u3 = RoduxNetworking.getNetworkImpl()
    RoduxNetworking.setNetworkImpl(a1)

    return function() -- Line: 7; upvalues: RoduxNetworking (upval), u3 (val)
        RoduxNetworking.setNetworkImpl(u3)
    end
end