-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.findCaptureIndex
-- Decompile time: 1.19 ms

local Parent = script.Parent.Parent
require(Parent.Types)

local getCaptureObject = require(Parent.Utils.getCaptureObject)

return function(a1, a2, a3) -- Line: 9; upvalues: getCaptureObject (val); types: a1: table, a3: string?
    local v1
    local LocalId = a2.LocalId
    local v2 = nil
    local v3 = nil
    local v4 = a3

    for i, j in a1, v2, v3 do
        if v4 and typeof(j) == "table" and j.filePath == v4 then
            return i
        end

        v1 = getCaptureObject(j)

        if LocalId and v1 and v1.LocalId == LocalId then
            return i
        end
    end

    return nil
end