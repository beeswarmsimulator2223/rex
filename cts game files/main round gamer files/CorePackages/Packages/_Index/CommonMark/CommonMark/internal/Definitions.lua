-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.Definitions
-- Decompile time: 1.52 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.DefinitionMap)

local u9 = {}
u9.__index = u9

function u9.new() -- Line: 23; upvalues: u9 (val)
    return (setmetatable(
        {_definitionsByType = {}},
        u9
    ))
end

function u9.addDefinitions(a1, a2) -- Line: 27
    local v1 = a1:getMap((a2:getType()))

    if v1 == nil then
        a1._definitionsByType[a2:getType()] = a2
        return
    end

    v1:addAll(a2)
end

function u9.getDefinition(a1, a2, a3) -- Line: 36; types: a2: string, a3: string
    local v1 = a1:getMap(a2)

    if v1 == nil then
        return nil
    end

    return v1:get(a3)
end

function u9:getMap(a2) -- Line: 44; types: a2: string
    return self._definitionsByType[a2]
end

return u9