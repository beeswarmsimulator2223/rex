-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.serverQueueStoreRegistry
-- Decompile time: 1.93 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.DataHydration.CreatorAgentChat)

local function createServerQueueStoreRegistry() -- Line: 28
    local u0 = {}

    local function keyOf(a1, a2) -- Line: 31; types: a1: number, a2: string
        return (("%*:%*"):format(a1, a2))
    end

    return {
        acquire = function(a1, a2, a3) -- Line: 36; upvalues: u0 (val); types: a1: number, a2: string, a3: function
            local v1 = ("%*:%*"):format(a1, a2)
            local v2 = u0[v1]

            if v2 ~= nil then
                v2.holders = v2.holders + 1
                return v2
            end

            local v3, v4 = a3()
            local v5 = {holders = 1, key = v1, store = v3, extra = v4}
            u0[v1] = v5

            return v5
        end,
        release = function(a1) -- Line: 48; upvalues: u0 (val); types: a1: table
            a1.holders = a1.holders - 1

            if a1.holders <= 0 and u0[a1.key] == a1 then
                u0[a1.key] = nil
                a1.store.destroy()
            end
        end,
        peek = function(a1, a2) -- Line: 55; upvalues: u0 (val); types: a1: number, a2: string
            return u0[("%*:%*"):format(a1, a2)]
        end,
        size = function() -- Line: 58; upvalues: u0 (val)
            local v1 = 0

            for i in u0 do
                v1 = v1 + 1
            end

            return v1
        end,
    }
end

return {
    createServerQueueStoreRegistry = createServerQueueStoreRegistry,
    default = createServerQueueStoreRegistry(),
}