-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useUiStatus
-- Decompile time: 1.48 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local DataHydration = require(Parent.DataHydration)
local SignalsReact = require(Parent.SignalsReact)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)
local UiStatus = (require(SduiSharedUtilities.SduiIntegrationTypes)).UiStatus
local DataHydrationTypes = DataHydration.DataHydrationTypes

return function(a1)
    -- Line: 14
    -- upvalues: SignalsReact (val), getSduiApiStore (val), DataHydrationTypes (val), UiStatus (val)
    -- types: a1: string
    local v1 = SignalsReact.useSignalState(getSduiApiStore().getData(a1).status)

    if v1 == DataHydrationTypes.DataStatus.NotReady then
        return UiStatus.Loading
    end

    if v1 == DataHydrationTypes.DataStatus.Failed then
        return UiStatus.Error
    end

    return UiStatus.Resolved
end