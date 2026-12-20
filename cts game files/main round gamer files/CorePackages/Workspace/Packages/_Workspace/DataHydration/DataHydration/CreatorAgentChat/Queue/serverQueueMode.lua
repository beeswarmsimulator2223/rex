-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Queue.serverQueueMode
-- Decompile time: 3.51 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
require(Parent.Signals)

local SignalsUtils = require(Parent.SignalsUtils)
local FFlagBuildExperiencePromptQueue = require(script.Parent.Parent.FFlagBuildExperiencePromptQueue)

require(script.Parent.Parent.types)

local u24 = nil
local u25 = nil

local function ensureSignal() -- Line: 25; upvalues: u24 (ref), u25 (ref), SignalsUtils (val)
    if u24 == nil or u25 == nil then
        local v1, v2 = SignalsUtils.createSessionScopedSignal(function() -- Line: 28
            return nil
        end)
        u24 = v1
        u25 = v2
    end

    return u24, u25
end

local u27 = {SUPPORTED_VERSION = 1, SUPPORTED_DISPATCH = "server"}

function u27.getUnavailableReason(a1) -- Line: 43; upvalues: u24 (ref), u25 (ref), SignalsUtils (val)
    if u24 == nil or u25 == nil then
        local v1, v2 = SignalsUtils.createSessionScopedSignal(function() -- Line: 28
            return nil
        end)
        u24 = v1
        u25 = v2
    end

    return u24(a1)
end

function u27.markUnavailable(a1)
    -- Line: 48
    -- upvalues: u27 (val), u24 (ref), u25 (ref), SignalsUtils (val)
    -- types: a1: string
    if u27.getUnavailableReason(false) == nil then
        if u24 == nil or u25 == nil then
            local v1, v2 = SignalsUtils.createSessionScopedSignal(function() -- Line: 28
                return nil
            end)
            u24 = v1
            u25 = v2
        end

        u25(a1)
    end
end

function u27.reset() -- Line: 56; upvalues: u24 (ref), u25 (ref), SignalsUtils (val)
    if u24 == nil or u25 == nil then
        local v1, v2 = SignalsUtils.createSessionScopedSignal(function() -- Line: 28
            return nil
        end)
        u24 = v1
        u25 = v2
    end

    u25(nil)
end

function u27.isActive(a1, a2) -- Line: 62; upvalues: FFlagBuildExperiencePromptQueue (val), u27 (val)
    local v1 = FFlagBuildExperiencePromptQueue

    if v1 then
        v1 = false

        if a1 ~= nil then
            v1 = false

            if a1.v == 1 then
                v1 = false

                if a1.dispatch == "server" then
                    v1 = u27.getUnavailableReason(a2) == nil
                end
            end
        end
    end

    return v1
end

return u27