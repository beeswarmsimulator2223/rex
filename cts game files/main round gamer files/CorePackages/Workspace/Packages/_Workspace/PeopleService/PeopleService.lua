-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService
-- Decompile time: 0.75 ms

local ServiceLocator = require(script.ServiceLocator)
return {
    ServiceLocator = ServiceLocator,
    getService = function(a1) -- Line: 11; upvalues: ServiceLocator (val)
        return ServiceLocator.get(a1)
    end,
    setupMockServices = function(a1) -- Line: 16; upvalues: ServiceLocator (val)
        ServiceLocator.clear()

        for k, v in pairs(a1) do
            ServiceLocator.register(k, v)
        end
    end,
    ["jest.config"] = script["jest.config"],
}