-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.teleportToVIPServer
-- Decompile time: 4.56 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local default = require(Parent.LoggingProtocol).default
local VIPServerPostPurchaseTelemetry = require(PurchasePrompt.Events.VIPServerPostPurchaseTelemetry)

return function(a1, a2)
    -- Line: 16
    -- upvalues: default (val), VIPServerPostPurchaseTelemetry (val), RobloxReplicatedStorage (val)
    -- upvalues: TeleportService (val), Players (val)
    -- types: a1: string, a2: function
    local function fail(a1)
        -- Line: 17
        -- upvalues: default (upval), VIPServerPostPurchaseTelemetry (upval), a2 (val)
        -- types: a1: string
        default:logRobloxTelemetryCounter(
            VIPServerPostPurchaseTelemetry.VIPServerTeleportFailedCounter,
            1,
            {reason = a1}
        )

        a2()
    end

    local TeleportToPurchasedVIPServer = RobloxReplicatedStorage:FindFirstChild("TeleportToPurchasedVIPServer")

    if TeleportToPurchasedVIPServer ~= nil and TeleportToPurchasedVIPServer:IsA("RemoteEvent") then
        local u12 = nil
        local u13 = nil
        u12 = TeleportToPurchasedVIPServer.OnClientEvent:Connect(function()
            -- Line: 37
            -- upvalues: u12 (ref), u13 (ref), default (upval), VIPServerPostPurchaseTelemetry (upval), a2 (val)
            u12:Disconnect()
            u13:Disconnect()

            default:logRobloxTelemetryCounter(
                VIPServerPostPurchaseTelemetry.VIPServerTeleportFailedCounter,
                1,
                {reason = "server"}
            )

            a2()
        end)
        u13 = (TeleportService.TeleportInitFailed:Connect(function(a1)
            -- Line: 41
            -- upvalues: Players (upval), u12 (ref), u13 (ref), default (upval), VIPServerPostPurchaseTelemetry (upval)
            -- upvalues: a2 (val)
            if a1 == Players.LocalPlayer then
                u12:Disconnect()
                u13:Disconnect()

                default:logRobloxTelemetryCounter(
                    VIPServerPostPurchaseTelemetry.VIPServerTeleportFailedCounter,
                    1,
                    {reason = "teleport_init"}
                )

                a2()
            end
        end))

        TeleportToPurchasedVIPServer:FireServer(a1)

        return function() -- Line: 32; upvalues: u12 (ref), u13 (ref)
            u12:Disconnect()
            u13:Disconnect()
        end
    end

    default:logRobloxTelemetryCounter(
        VIPServerPostPurchaseTelemetry.VIPServerTeleportFailedCounter,
        1,
        {reason = "no_remote"}
    )

    a2()

    return function() -- Line: 27
    end
end