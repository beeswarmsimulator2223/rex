-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useInExperienceTransferListenerEffect
-- Decompile time: 3.91 ms

local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local LoggingProtocol = require(Parent.LoggingProtocol)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local TransferDirection = require(CurrencyTransfers.Enums.TransferDirection)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)

require(CurrencyTransfers.Flows.InExperienceTransferFlow)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), MarketplaceService (val), Players (val), HttpService (val), LoggingProtocol (val)
    -- upvalues: CurrencyTransferTelemetry (val), TransferDirection (val), TransferOrigination (val)
    -- types: a1: function
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 20
            -- upvalues: MarketplaceService (upval), Players (upval), HttpService (upval), LoggingProtocol (upval)
            -- upvalues: CurrencyTransferTelemetry (upval), TransferDirection (upval), TransferOrigination (upval)
            -- upvalues: a1 (val)
            local u5 = MarketplaceService.PromptRobuxTransferRequested:Connect(function(a1_2, a2)
                -- Line: 22
                -- upvalues: Players (upval), HttpService (upval), LoggingProtocol (upval)
                -- upvalues: CurrencyTransferTelemetry (upval), TransferDirection (upval), TransferOrigination (upval)
                -- upvalues: a1 (upval)
                -- types: a1_2: userdata, a2: string
                if a1_2 == Players.LocalPlayer then
                    local success, err = pcall(function() -- Line: 24; upvalues: HttpService (upval), a2 (val)
                        return HttpService:JSONDecode(a2)
                    end)

                    if not success then
                        warn("[InExperienceTransfer] Failed to decode transfer response")
                    end

                    if success and err then
                        LoggingProtocol.default:logRobloxTelemetryCounter(
                            CurrencyTransferTelemetry.CurrencyTransferEngineSignalReceivedCounter,
                            1,
                            {
                                direction = tostring(TransferDirection.Send),
                                transferOrigination = tostring(TransferOrigination.InExperience),
                            }
                        )

                        a1(err)
                    end
                end
            end)
            return function() -- Line: 47; upvalues: u5 (ref)
                if u5 then
                    u5:Disconnect()

                    u5 = nil
                end
            end
        end,
        v1
    )
end