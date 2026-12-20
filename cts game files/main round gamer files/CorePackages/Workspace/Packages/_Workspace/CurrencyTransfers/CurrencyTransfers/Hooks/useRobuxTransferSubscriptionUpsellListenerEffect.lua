-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useRobuxTransferSubscriptionUpsellListenerEffect
-- Decompile time: 3.18 ms

local MarketplaceService = game:GetService("MarketplaceService")
local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local LoggingProtocol = require(Parent.LoggingProtocol)
local SharedFlags = require(Parent.SharedFlags)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)

return function(a1)
    -- Line: 14
    -- upvalues: React (val), SharedFlags (val), MarketplaceService (val), LoggingProtocol (val)
    -- upvalues: CurrencyTransferTelemetry (val), TransferOrigination (val)
    -- types: a1: function
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 15
            -- upvalues: SharedFlags (upval), MarketplaceService (upval), LoggingProtocol (upval)
            -- upvalues: CurrencyTransferTelemetry (upval), TransferOrigination (upval), a1 (val)
            if not SharedFlags.GetEngineFeatureEnablePromptRobuxTransferDedicatedUpsellEvent() then
                return function() -- Line: 19
                end
            end

            local u9 = MarketplaceService.PromptRobuxTransferSubscriptionUpsellRequested:Connect(function()
                -- Line: 22
                -- upvalues: LoggingProtocol (upval), CurrencyTransferTelemetry (upval), TransferOrigination (upval)
                -- upvalues: a1 (upval)
                LoggingProtocol.default:logRobloxTelemetryCounter(
                    CurrencyTransferTelemetry.CurrencyTransferEngineUpsellSignalReceivedCounter,
                    1,
                    {transferOrigination = tostring(TransferOrigination.InExperience)}
                )

                a1()
            end)

            return function() -- Line: 33; upvalues: u9 (ref)
                if u9 then
                    u9:Disconnect()

                    u9 = nil
                end
            end
        end,
        v1
    )
end