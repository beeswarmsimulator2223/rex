-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.mediaNodeRegistry
-- Decompile time: 1.79 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
require(MomentsCommon.Media.MediaTypes)

return function() -- Line: 45
    local u0 = {}
    return {
        register = function(a1) -- Line: 48; upvalues: u0 (val); types: a1: table
            assert(not u0[a1.kind], (("mediaNodeRegistry: kind \"%*\" already registered"):format(a1.kind)))

            u0[a1.kind] = a1
        end,
        getFactory = function(a1) -- Line: 55; upvalues: u0 (val); types: a1: string
            return u0[a1]
        end,
        create = function(a1, a2, a3) -- Line: 59; upvalues: u0 (val); types: a1: string, a2: table
            local v1 = u0[a1]
            assert(v1, (("mediaNodeRegistry: no factory registered for kind \"%*\""):format(a1)))

            return v1.create(a2, a3)
        end,
        getKinds = function() -- Line: 65; upvalues: u0 (val)
            local v1 = {}

            for i in u0 do
                table.insert(v1, i)
            end

            table.sort(v1)

            return v1
        end,
    }
end