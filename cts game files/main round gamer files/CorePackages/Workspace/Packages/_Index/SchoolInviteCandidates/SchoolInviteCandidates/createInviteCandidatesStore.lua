-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SchoolInviteCandidates.SchoolInviteCandidates.createInviteCandidatesStore
-- Decompile time: 0.98 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local DataHydration = require(Parent.DataHydration)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver
local getSchoolInviteCandidates = require(Parent_2.getSchoolInviteCandidates)

require(Parent_2.Types)

return function()
    -- Line: 29
    -- upvalues: createDataCache (val), createDataResolver (val), getSchoolInviteCandidates (val)
    local u5 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        queueProcessDelaySec = 0,
        cache = createDataCache(),
        fetchFn = function(a1, a2) -- Line: 35; upvalues: getSchoolInviteCandidates (upval); types: a1: string
            return getSchoolInviteCandidates()
        end,
    })
    return {
        getInviteCandidates = function(a1) -- Line: 42; upvalues: u5 (val); types: a1: string
            return u5.getAndFetchItem(a1)
        end,
        clear = u5.clear,
        dispose = u5.dispose,
    }
end