-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LinkingProtocol.LinkingProtocol.readCachedAdConsentRegion
-- Decompile time: 0.72 ms

local Parent = script.Parent.Parent
local MockableProxyServices = require(Parent.MockableProxyServices)

return function() -- Line: 12; upvalues: MockableProxyServices (val)
    return MockableProxyServices.AppStorageService:GetItem("CountryCode")
end