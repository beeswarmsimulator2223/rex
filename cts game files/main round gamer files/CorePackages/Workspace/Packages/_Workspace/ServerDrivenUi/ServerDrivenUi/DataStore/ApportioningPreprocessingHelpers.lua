-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.ApportioningPreprocessingHelpers
-- Decompile time: 3.61 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError

local function u10(a1, a2, a3, a4) -- Line: 11
    a1[a2] = {gridApportioningMetadata = {{sortIndex = a4, capacity = a3}}}
end

local function u11(a1, a2, a3) -- Line: 22; upvalues: flaggedMutedError (val)
    for i, j in a1.gridApportioningMetadata do
        if j.sortIndex == a3 then
            flaggedMutedError("ApportioningSameSortIndex", (("Multiple collections at sort index %*"):format(a3)))
        elseif a3 < j.sortIndex then
            table.insert(
                a1.gridApportioningMetadata,
                i,
                {sortIndex = a3, capacity = a2}
            )
            return
        end
    end

    table.insert(
        a1.gridApportioningMetadata,
        {sortIndex = a3, capacity = a2}
    )
end

return {
    addToApportioningData = function(a1, a2, a3, a4) -- Line: 43; upvalues: u11 (val), u10 (val)
        local v1 = a1[a2]

        if v1 then
            u11(v1, a3, a4)
            return
        end

        u10(a1, a2, a3, a4)
    end,
    populateStartingItemIndices = function(a1) -- Line: 53
        local v1
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            v1 = 1

            for k, n in j.gridApportioningMetadata do
                n.startingItemIndex = v1
                v1 = v1 + n.capacity
            end
        end
    end,
}