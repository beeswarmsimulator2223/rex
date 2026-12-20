-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Utility.isSelectedDataDSAIllegalContent
-- Decompile time: 0.94 ms

local DsaIllegalContentReporting = script:FindFirstAncestor("DsaIllegalContentReporting")
local Constants = require(DsaIllegalContentReporting.Utility.Constants)

return function(a1) -- Line: 6; upvalues: Constants (val); types: a1: table
    if a1 == nil then
        return false
    end

    local v1 = a1[#a1]
    local v2 = false

    if v1 ~= nil then
        v2 = v1.tagValues[1] == Constants.DSA_TAG_VALUE
    end

    return v2
end