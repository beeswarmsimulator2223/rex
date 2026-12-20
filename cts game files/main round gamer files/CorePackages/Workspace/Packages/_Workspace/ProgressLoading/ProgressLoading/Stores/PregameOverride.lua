-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.PregameOverride
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
require(Parent.React)

local v1, u15 = require(Parent.Signals).createSignal(nil)

return {
    getPregameOverride = v1,
    setPregameOverride = function(a1, a2) -- Line: 30; upvalues: u15 (val); types: a1: table?, a2: number?
        if a1 == nil then
            u15(nil)
            return
        end

        local v1 = table.clone(a1)
        v1.setAt = a2 or os.clock()

        u15(v1)
    end,
    claims = function(a1, a2, a3) -- Line: 40; types: a1: table, a2: number, a3: number
        local v1 = false

        if a1.placeId == a2 then
            v1 = a3 - (a1.setAt or 0) <= 15
        end

        return v1
    end,
}