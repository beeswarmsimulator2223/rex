-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.openSecuritySettings
-- Decompile time: 9.94 ms

local Parent = script.Parent.Parent
game:GetService("Players")
require(Parent.Actions.ErrorOccurred)
require(Parent.Actions.SetPromptState)

local UpsellFlow = require(Parent.Enums.UpsellFlow)
require(Parent.Enums.PromptState)
require(Parent.Enums.PurchaseError)

local hideWindow = require(Parent.Thunks.hideWindow)
local getUpsellFlow = require(Parent.NativeUpsell.getUpsellFlow)
local Analytics = require(Parent.Services.Analytics)
local ExternalSettings = require(Parent.Services.ExternalSettings)
local Network = require(Parent.Services.Network)
local PlatformInterface = require(Parent.Services.PlatformInterface)
local Thunk = require(Parent.Thunk)

require(Parent.Promise)

local u58 = {Analytics, ExternalSettings, Network, PlatformInterface}

return function(a1)
    -- Line: 26
    -- upvalues: Thunk (val), u58 (val), Analytics (val), ExternalSettings (val), PlatformInterface (val)
    -- upvalues: getUpsellFlow (val), UpsellFlow (val), hideWindow (val)
    -- types: a1: string?
    return Thunk.new(
        script.Name,
        u58,
        function(a1_2, a2)
            -- Line: 27
            -- upvalues: Analytics (upval), ExternalSettings (upval), PlatformInterface (upval), getUpsellFlow (upval)
            -- upvalues: UpsellFlow (upval), a1 (val), hideWindow (upval)
            local v1 = a2[Analytics]
            local v2 = a2[ExternalSettings]
            local v3 = a2[PlatformInterface]
            local v4 = a1_2:getState()

            if (getUpsellFlow(v2.getPlatform())) == UpsellFlow.Web then
                v1.signalTwoSVSettingsErrorConfirmed(v4.productInfo.productId, v4.requestType)

                if not a1 then
                    v3.openSecuritySettings()
                else
                    v3.openSecuritySettings(a1)
                end
            end

            a1_2:dispatch((hideWindow()))
        end
    )
end