-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SignalsMiddleware.SignalsMiddleware.ActionHandlers
-- Decompile time: 0.93 ms

local Parent_2 = script.Parent.Parent
local SignalsExperimental = require(Parent_2.SignalsExperimental)

return {
    create = function() -- Line: 13
        return {}
    end,
    register = function(a1, a2, a3) -- Line: 18; types: a1: table, a2: string, a3: function
        if not a1[a2] then
            a1[a2] = {}
        end

        table.insert(a1[a2], a3)
    end,
    handleAction = function(a1, a2) -- Line: 28; upvalues: SignalsExperimental (val); types: a1: table
        local u3 = a1[a2.type]

        if u3 and #u3 > 0 then
            SignalsExperimental.batch(function() -- Line: 35; upvalues: u3 (val), a2 (val)
                for i, j in u3 do
                    j(a2)
                end
            end)
        end
    end,
}