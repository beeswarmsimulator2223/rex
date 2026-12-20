-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Store.getUnifiedDeferredEventStore
-- Decompile time: 7.11 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal

return Signals.createComputed(function() -- Line: 18; upvalues: createSignal (val)
    local v1, u3 = createSignal(false)
    local u4 = {}

    return {
        isEntered = v1,
        enqueue = function(a1, a2) -- Line: 24; upvalues: u4 (ref); types: a2: function
            local v1 = u4[a1]

            if not v1 then
                u4[a1] = {}
            end

            table.insert(v1, a2)
        end,
        takePending = function(a1) -- Line: 32; upvalues: u4 (ref)
            local v1

            if a1 ~= nil then
                v1 = u4[a1] or {}
                u4[a1] = nil

                return v1
            end

            v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in u4, v2, v3 do
                for k, n in j do
                    table.insert(v1, n)
                end
            end

            u4 = {}

            return v1
        end,
        markEntered = function() -- Line: 48; upvalues: u3 (val)
            u3(true)
        end,
        reset = function() -- Line: 51; upvalues: u3 (val), u4 (ref)
            u3(false)

            u4 = {}
        end,
    }
end)