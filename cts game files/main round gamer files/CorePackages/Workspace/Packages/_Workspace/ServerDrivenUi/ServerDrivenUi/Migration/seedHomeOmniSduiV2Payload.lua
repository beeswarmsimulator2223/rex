-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.seedHomeOmniSduiV2Payload
-- Decompile time: 1.40 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiV2OmniFeedConstants = require(ServerDrivenUi.Migration.SduiV2OmniFeedConstants)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: SduiLoadTimer (val), Parent (val), getSduiApiStore (val), SduiV2OmniFeedConstants (val)
    -- types: a1: table, a2: string
    local v1 = a3 or SduiLoadTimer.createLoadTimer(a2)
    local HomePageResponse = require(Parent.ServiceContractsProto).apppageplatform.home.home_page.HomePageResponse
    local v2 = HomePageResponse.jsonDecode(a1)

    ;(getSduiApiStore()).seedFromDecodedResponse({
        surfaceKey = a2,
        configKey = SduiV2OmniFeedConstants.HomeConfigKey,
        decodedResponse = v2,
        loadTimer = v1,
        apiProto = HomePageResponse,
    })
end