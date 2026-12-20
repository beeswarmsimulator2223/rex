-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCtaService.ProfileCtaService.ProfileCTAService
-- Decompile time: 2.24 ms

local Parent = (script:FindFirstAncestor("ProfileCtaService")).Parent
local ProfileCTAStore = require(Parent.DataHydration).Profile.ProfileCTAStore
local createProfileCTAEventListener = require(script.Parent.createProfileCTAEventListener)

return ((function() -- Line: 20; upvalues: ProfileCTAStore (val), createProfileCTAEventListener (val)
    local u0 = 0
    local u1 = {}
    local u4 = ProfileCTAStore.get()

    local function refetchCTA(a1) -- Line: 25; upvalues: u4 (val); types: a1: string
        u4.getCTA(a1, true)
    end

    createProfileCTAEventListener(function(a1)
        -- Line: 29
        -- upvalues: u0 (ref), u4 (val), u1 (val)
        -- types: a1: string
        if u0 > 0 then
            u4.getCTA(a1, true)
            return
        end

        u1[a1] = true
    end)

    local function enableRealTimeUpdates() -- Line: 39; upvalues: u0 (ref)
        u0 = u0 + 1
    end

    local function disableRealTimeUpdates() -- Line: 43; upvalues: u0 (ref)
        u0 = u0 - 1

        if u0 < 0 then
            error("ProfileCTAService: disableRealTimeUpdates called more times than enableRealTimeUpdates. consumerConnectionCount: " .. tostring(u0))
        end
    end

    return {
        connectRealTimeUpdates = function() -- Line: 54; upvalues: u0 (ref)
            u0 = u0 + 1
            local u2 = false

            return {
                Disconnect = function() -- Line: 60; upvalues: u2 (ref), u0 (upval)
                    if u2 then
                        return
                    end

                    u2 = true
                    u0 = u0 - 1

                    if u0 < 0 then
                        error("ProfileCTAService: disableRealTimeUpdates called more times than enableRealTimeUpdates. consumerConnectionCount: " .. tostring(u0))
                    end
                end,
            }
        end,
        getProfileCTA = function(a1) -- Line: 70; upvalues: u1 (val), u4 (val); types: a1: string
            local v1 = false

            if u1[a1] then
                v1 = true
                u1[a1] = nil
            end

            return u4.getCTA(a1, v1)
        end,
        getProfileCTAs = function(a1) -- Line: 79; upvalues: u1 (val), u4 (val); types: a1: table
            local v1 = {}

            for i, v in ipairs(a1) do
                if not u1[v] then
                    v1[v] = false
                else
                    v1[v] = true
                    u1[v] = nil
                end
            end

            return u4.getBatchCTAs(a1, v1)
        end,
    }
end)())