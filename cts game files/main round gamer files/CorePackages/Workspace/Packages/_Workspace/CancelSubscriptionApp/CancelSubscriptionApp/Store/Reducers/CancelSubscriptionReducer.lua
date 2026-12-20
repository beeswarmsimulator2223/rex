-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Store.Reducers.CancelSubscriptionReducer
-- Decompile time: 4.14 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local Rodux = require(Parent.Rodux)
local CancelUserSubscriptionAsyncPromptStateEnum = require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)
local CancelSubscriptionEnded = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionEnded)
local CancelSubscriptionSucceeded = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionSucceeded)
local CancelSubscriptionFailed = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionFailed)
local CancelSubscriptionStarted = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionStarted)
local CancelSubscriptionRequested = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionRequested)

require(CancelSubscriptionApp.Store.Types)

local function createInitialState() -- Line: 22; upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val)
    return {promptState = CancelUserSubscriptionAsyncPromptStateEnum.None}
end

local createReducer = Rodux.createReducer
local v1 = {promptState = CancelUserSubscriptionAsyncPromptStateEnum.None}
local v2 = {}

v2[CancelSubscriptionEnded.name] = function(a1, a2)
    -- Line: 29
    -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val)
    return {promptState = CancelUserSubscriptionAsyncPromptStateEnum.None}
end

v2[CancelSubscriptionSucceeded.name] = function(a1, a2)
    -- Line: 35
    -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.subscriptionId = a2.subscriptionId
    v1.promptState = CancelUserSubscriptionAsyncPromptStateEnum.Success

    return v1
end

v2[CancelSubscriptionFailed.name] = function(a1, a2)
    -- Line: 44
    -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.errorState = a2.errorState
    v1.subscriptionId = a2.subscriptionId
    v1.promptState = CancelUserSubscriptionAsyncPromptStateEnum.Error

    return v1
end

v2[CancelSubscriptionRequested.name] = function(a1, a2)
    -- Line: 54
    -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.subscriptionId = a2.subscriptionId
    v1.promptState = CancelUserSubscriptionAsyncPromptStateEnum.Pending

    return v1
end

v2[CancelSubscriptionStarted.name] = function(a1, a2)
    -- Line: 63
    -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.promptState = CancelUserSubscriptionAsyncPromptStateEnum.Request
    v1.subscriptionId = a2.subscriptionId
    v1.expirationDate = a2.expirationDate

    return v1
end

return (createReducer(v1, v2))