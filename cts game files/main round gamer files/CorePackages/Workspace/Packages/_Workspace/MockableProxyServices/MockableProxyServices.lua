-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.MockableProxyServices.MockableProxyServices
-- Decompile time: 0.86 ms

local v1 = {
    ["jest.config"] = script["jest.config"],
    game = game,
    waitProxy = function(a1) -- Line: 4
        wait(a1)
    end,
    settingsProxy = function() -- Line: 7
        return settings()
    end,
}
local v2 = {
    __index = function(a1, a2) -- Line: 13
        return game:GetService(a2)
    end,
}

setmetatable(v1, v2)

return v1