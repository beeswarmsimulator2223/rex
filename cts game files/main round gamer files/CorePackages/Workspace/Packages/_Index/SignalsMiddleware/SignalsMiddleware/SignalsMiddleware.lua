-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SignalsMiddleware.SignalsMiddleware.SignalsMiddleware
-- Decompile time: 1.62 ms

local Parent = script.Parent.Parent
local SignalsExperimental = require(Parent.SignalsExperimental)
local SharedFlags = require(Parent.SharedFlags)
local ActionHandlers = require(script.Parent.ActionHandlers)
local FFlagSignalsRegistryOwnedFanout = SharedFlags.FFlagSignalsRegistryOwnedFanout

return function(a1)
    -- Line: 8
    -- upvalues: FFlagSignalsRegistryOwnedFanout (val), SignalsExperimental (val), ActionHandlers (val)
    return function(a1_2, a2)
        -- Line: 9
        -- upvalues: FFlagSignalsRegistryOwnedFanout (upval), SignalsExperimental (upval), ActionHandlers (upval)
        -- upvalues: a1 (val)
        return function(a1_3)
            -- Line: 10
            -- upvalues: FFlagSignalsRegistryOwnedFanout (upval), SignalsExperimental (upval), ActionHandlers (upval)
            -- upvalues: a1 (upval), a1_2 (val)
            if FFlagSignalsRegistryOwnedFanout then
                local u2 = nil
                SignalsExperimental.batch(function()
                    -- Line: 13
                    -- upvalues: ActionHandlers (upval), a1 (upval), a1_3 (val), u2 (ref), a1_2 (upval)
                    ActionHandlers.handleAction(a1, a1_3)

                    u2 = a1_2(a1_3)
                end)

                return u2
            end

            local u9 = a1[a1_3.type]

            if u9 and #u9 > 0 then
                SignalsExperimental.batch(function() -- Line: 25; upvalues: u9 (val), a1_3 (val), a1_2 (upval)
                    local v1 = true

                    for i, j in u9 do
                        v1 = j(a1_3) and v1
                    end

                    if not v1 then
                        return a1_2(a1_3)
                    end

                    return nil
                end)
                return nil
            end

            return a1_2(a1_3)
        end
    end
end