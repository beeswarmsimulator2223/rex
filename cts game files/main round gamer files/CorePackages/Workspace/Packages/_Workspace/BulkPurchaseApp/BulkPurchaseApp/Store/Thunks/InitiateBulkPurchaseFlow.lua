-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Thunks.InitiateBulkPurchaseFlow
-- Decompile time: 3.22 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local Promise = require(Parent.Promise)
local BulkPurchaseRequested = require(BulkPurchaseApp.Store.Actions.BulkPurchaseRequested)
local BulkPurchaseFailed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseFailed)
local BulkPurchaseStarted = require(BulkPurchaseApp.Store.Actions.BulkPurchaseStarted)
local BulkPurchaseCountersEnum = require(BulkPurchaseApp.Enums.BulkPurchaseCountersEnum)
local ErrorCodeEnum = require(BulkPurchaseApp.Enums.ErrorCodeEnum)
local getAccount = require(BulkPurchaseApp.NetworkRequests.getAccount)
local reportBulkPurchaseRequestCounters = require(BulkPurchaseApp.Utils.reportBulkPurchaseRequestCounters)

require(BulkPurchaseApp.Store.Types)

local FFlagBulkPurchaseRemoveStartedAction = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseRemoveStartedAction)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 23
    -- upvalues: FFlagAXAddOffersToBulkPurchase (val), BulkPurchaseRequested (val)
    -- upvalues: reportBulkPurchaseRequestCounters (val), BulkPurchaseCountersEnum (val)
    -- upvalues: FFlagBulkPurchaseRemoveStartedAction (val), getAccount (val), Promise (val), BulkPurchaseStarted (val)
    -- upvalues: BulkPurchaseFailed (val), ErrorCodeEnum (val)
    -- types: a2: table, a4: number, a5: number
    return function(a1_2)
        -- Line: 33
        -- upvalues: FFlagAXAddOffersToBulkPurchase (upval), BulkPurchaseRequested (upval), a2 (val), a3 (val), a4 (val)
        -- upvalues: a5 (val), a6 (val), a7 (val), a8 (val), reportBulkPurchaseRequestCounters (upval)
        -- upvalues: BulkPurchaseCountersEnum (upval), FFlagBulkPurchaseRemoveStartedAction (upval), getAccount (upval)
        -- upvalues: a1 (val), Promise (upval), BulkPurchaseStarted (upval), BulkPurchaseFailed (upval)
        -- upvalues: ErrorCodeEnum (upval)
        if not FFlagAXAddOffersToBulkPurchase then
            a1_2:dispatch((BulkPurchaseRequested(a2, a3, a4, a5, a6, a7)))
        else
            a1_2:dispatch((BulkPurchaseRequested(a2, a3, a4, a5, a6, a7, a8)))
        end

        reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchaseRequestedCounter)

        if FFlagBulkPurchaseRemoveStartedAction then
            return
        end

        local v1 = {(getAccount(a1))}

        return ((Promise.all(v1)):andThen(function(a1)
            -- Line: 64
            -- upvalues: a1_2 (val), BulkPurchaseStarted (upval), a4 (upval)
            a1_2:dispatch((BulkPurchaseStarted(a4)))
        end)):catch(function(a1) -- Line: 72; upvalues: a1_2 (val), BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
            a1_2:dispatch((BulkPurchaseFailed(ErrorCodeEnum.Generic)))
        end)
    end
end