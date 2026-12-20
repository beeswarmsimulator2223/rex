-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.reportBulkPurchaseRequestIssues
-- Decompile time: 1.28 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local default = require(Parent.LoggingProtocol).default
local BulkPurchaseMissingPurchaseOptionsCounter = (require(Parent.AvatarExperienceAnalytics)).Events.BulkPurchaseMissingPurchaseOptionsCounter

local function reportMissingPurchaseOptions(a1)
    -- Line: 8
    -- upvalues: default (val), BulkPurchaseMissingPurchaseOptionsCounter (val)
    -- types: a1: table
    local purchaseOptions

    for i, j in a1 do
        purchaseOptions = j.purchaseOptions

        if purchaseOptions ~= nil and #purchaseOptions ~= 0 then
            continue
        end

        default:logRobloxTelemetryCounter(
            BulkPurchaseMissingPurchaseOptionsCounter,
            1,
            {}
        )

        return
    end
end

return function(a1) -- Line: 20; upvalues: reportMissingPurchaseOptions (val); types: a1: table
    if a1 == nil then
        return
    end

    reportMissingPurchaseOptions(a1)
end