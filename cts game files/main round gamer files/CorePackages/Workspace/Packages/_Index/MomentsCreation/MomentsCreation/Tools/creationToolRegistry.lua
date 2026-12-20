-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.creationToolRegistry
-- Decompile time: 3.09 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
require(MomentsCreation.Types.CreationFlowTypes)

return function(a1) -- Line: 15; types: a1: table?
    local u1 = {}
    local u2 = {}

    local function rebuildOrdered() -- Line: 19; upvalues: u2 (ref), u1 (val)
        u2 = {}

        for i, j in u1 do
            table.insert(u2, j)
        end

        table.sort(
            u2,
            function(a1, a2) -- Line: 24
                return (a1.cta.order or 0) < (a2.cta.order or 0)
            end
        )
    end

    local function register(a1) -- Line: 29; upvalues: u1 (val), rebuildOrdered (val); types: a1: table
        for i, j in a1 do
            u1[j.kind] = j
        end

        rebuildOrdered()
    end

    local function get(a1) -- Line: 36; upvalues: u1 (val); types: a1: string
        return u1[a1]
    end

    local function getAll() -- Line: 40; upvalues: u2 (ref)
        return u2
    end

    if a1 ~= nil then
        for i, j in a1 do
            u1[j.kind] = j
        end

        rebuildOrdered()
    end

    return {register = register, get = get, getAll = getAll}
end