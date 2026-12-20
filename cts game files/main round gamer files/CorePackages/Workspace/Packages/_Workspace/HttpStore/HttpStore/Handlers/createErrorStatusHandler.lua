-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.Handlers.createErrorStatusHandler
-- Decompile time: 1.54 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)

require(Parent.InternalHttpStore)
require(Parent_2.Types)

return function(a1) -- Line: 11; upvalues: Signals (val)
    return function(a1_2) -- Line: 12; upvalues: Signals (upval), a1 (val)
        return Signals.createComputed(function(a1_3) -- Line: 13; upvalues: a1_2 (val), a1 (upval)
            local v1 = a1_2(a1_3)

            if v1.status == "Success" then
                local StatusCode = v1.response.StatusCode

                if a1[StatusCode] ~= nil then
                    a1[StatusCode](v1)
                end
            end

            return v1
        end)
    end
end