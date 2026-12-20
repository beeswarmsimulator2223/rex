-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LinkingProtocol.LinkingProtocol
-- Decompile time: 0.88 ms

require(script.Enums.DeepLinkSource)
require(script.Enums.SettingsRoute)
require(script.LinkingProtocolTypes)

return {
    LinkingProtocol = require(script.LinkingProtocol),
    AdConsentAttributionAdapter = require(script.AdConsentAttributionAdapter),
    readCachedAdConsentRegion = require(script.readCachedAdConsentRegion),
    Enums = require(script.Enums),
    ["jest.config"] = script["jest.config"],
}