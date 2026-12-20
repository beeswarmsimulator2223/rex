-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SiteMessageStore.SiteMessageStore.GetSiteMessageStore
-- Decompile time: 1.53 ms

local Parent = script:FindFirstAncestor("SiteMessageStore").Parent
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local SignalsUtils = require(Parent.SignalsUtils)

return Signals.createComputed(function() -- Line: 14; upvalues: SignalsUtils (val), SignalsExperimental (val)
    local v1, u4 = SignalsUtils.createSessionScopedSignal(nil)
    local v2, u9 = SignalsUtils.createSessionScopedSignal(nil)
    local v3, u14 = SignalsUtils.createSessionScopedSignal(nil)
    local v4, u19 = SignalsUtils.createSessionScopedSignal(false)

    return {
        getText = v1,
        getLink = v2,
        getTimestamp = v3,
        getUpdateRequested = v4,
        processSiteAlertInfoPayload = function(a1)
            -- Line: 20
            -- upvalues: SignalsExperimental (upval), u4 (val), u9 (val), u14 (val), u19 (val)
            -- types: a1: table
            SignalsExperimental.batch(function()
                -- Line: 21
                -- upvalues: u4 (upval), a1 (val), u9 (upval), u14 (upval), u19 (upval)
                u4(a1.visible and a1.text or nil)
                u9(a1.visible and a1.link or nil)
                u14(a1.timestamp or nil)
                u19(false)
            end)
        end,
        refreshSiteAlertInfo = function(a1) -- Line: 29; upvalues: u19 (val); types: a1: boolean?
            u19(if a1 ~= nil then a1 else true)
        end,
        reset = function() -- Line: 34; upvalues: SignalsExperimental (upval), u4 (val), u9 (val), u14 (val), u19 (val)
            SignalsExperimental.batch(function()
                -- Line: 35
                -- upvalues: u4 (upval), u9 (upval), u14 (upval), u19 (upval)
                u4(nil)
                u9(nil)
                u14(nil)
                u19(false)
            end)
        end,
    }
end)