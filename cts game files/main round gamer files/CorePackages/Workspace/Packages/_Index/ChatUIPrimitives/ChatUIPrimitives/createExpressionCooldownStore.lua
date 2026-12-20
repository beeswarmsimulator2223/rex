-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.createExpressionCooldownStore
-- Decompile time: 1.77 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 24; upvalues: createSignal (val)
    local u2, u3 = createSignal({})

    local function setDeadline(a1, a2) -- Line: 33; upvalues: u2 (val), u3 (val); types: a1: string, a2: number?
        local v1 = table.clone(u2(false))

        if a2 ~= nil then
            v1[a1] = a2
        else
            v1[a1] = nil
        end

        u3(v1)
    end

    return {
        getCooldownEndsAtByKey = u2,
        getCooldownEndsAt = function(a1) -- Line: 28; upvalues: u2 (val); types: a1: string
            return u2(false)[a1]
        end,
        startCooldown = function(a1, a2) -- Line: 44; upvalues: u2 (val), u3 (val); types: a1: string, a2: number
            local v1 = table.clone(u2(false))

            if a2 ~= nil then
                v1[a1] = a2
            else
                v1[a1] = nil
            end

            u3(v1)

            task.delay(
                math.max(0, a2 - (os.clock())),
                function() -- Line: 46; upvalues: a1 (val), u2 (upval), a2 (val), u3 (upval)
                    if u2(false)[a1] == a2 then
                        local v1 = table.clone(u2(false))
                        v1[a1] = nil

                        u3(v1)
                    end
                end
            )
        end,
        clearCooldown = function(a1) -- Line: 53; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = table.clone(u2(false))
            v1[a1] = nil

            u3(v1)
        end,
        _resetForTesting = function() -- Line: 57; upvalues: u3 (val)
            u3({})
        end,
    }
end