-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.dependencyArray
-- Decompile time: 1.21 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local NilDependency = require(Parent.AppCommonLib).Symbol.named("NilDependency")

return function(...) -- Line: 22; upvalues: NilDependency (val)
    local v1
    local v2 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if v1 == nil then
            v1 = NilDependency
        end

        v2[i] = v1
    end

    return v2
end