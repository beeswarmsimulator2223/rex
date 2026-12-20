-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.createParsedResponse
-- Decompile time: 1.19 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)

require(Parent.HttpSignals)
require(Parent_2.HttpStoreTypes)

return function(a1, a2) -- Line: 13; upvalues: Signals (val)
    return Signals.createComputed(function(a1_2) -- Line: 17; upvalues: a1 (val), a2 (val)
        local v1 = a1(a1_2)

        if v1.status == "success" then
            return {status = "Success", config = a2, response = v1.data}
        end

        if v1.status == "error" then
            return {status = "Failed", config = a2, response = v1.error}
        end

        return {status = "Fetching", config = a2}
    end)
end