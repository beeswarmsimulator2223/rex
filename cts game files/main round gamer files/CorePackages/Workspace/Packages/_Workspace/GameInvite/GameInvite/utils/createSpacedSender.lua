-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.createSpacedSender
-- Decompile time: 3.42 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local Promise = require(Parent.Promise)

return function(a1) -- Line: 18; upvalues: Promise (val); types: a1: table
    local u1 = 0
    return {
        send = function(a1_2) -- Line: 21; upvalues: Promise (upval), a1 (val), u1 (ref); types: a1_2: function
            return Promise.new(function(a1_3, a2)
                -- Line: 22
                -- upvalues: a1 (upval), u1 (upval), Promise (upval), a1_2 (val)
                local v1 = a1.now()
                local v2 = math.max(v1, u1)
                u1 = v2 + a1.minIntervalSeconds
                local v3 = v2 - v1

                if v3 <= 0 then
                    Promise.try(a1_2):andThen(a1_3, a2)
                    return
                end

                a1.delay(
                    v3,
                    function() -- Line: 27; upvalues: Promise (upval), a1_2 (upval), a1_3 (val), a2 (val)
                        Promise.try(a1_2):andThen(a1_3, a2)
                    end
                )
            end)
        end,
        options = a1,
    }
end