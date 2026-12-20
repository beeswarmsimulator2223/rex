-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsShellStackStore.createMomentsShellStackStore
-- Decompile time: 2.20 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 19; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal({})
    local v1 = Signals.createComputed(function(a1) -- Line: 22; upvalues: u3 (val)
        local v1 = u3(a1)
        return v1[#v1]
    end)
    local u9 = 0

    return {
        getTopShellId = v1,
        pushShell = function() -- Line: 28; upvalues: u9 (ref), u4 (val)
            u9 = u9 + 1
            local u2 = u9

            u4(function(a1) -- Line: 31; upvalues: u2 (val)
                local v1 = table.clone(a1)
                table.insert(v1, u2)

                return v1
            end)

            return u2,
                function() -- Line: 37; upvalues: u4 (upval), u2 (val)
                    u4(function(a1) -- Line: 38; upvalues: u2 (upval)
                        local v1 = table.find(a1, u2)

                        if v1 == nil then
                            return a1
                        end

                        local v2 = table.clone(a1)
                        table.remove(v2, v1)

                        return v2
                    end)
                end
        end,
    }
end