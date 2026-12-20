-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UrlMatching.UrlMatching.UrlProcessor
-- Decompile time: 2.06 ms

local Parent = script.Parent.Parent
local UrlMatcher = require(script.Parent.UrlMatcher)
local UrlValidation = require(script.Parent.UrlValidation)

require(script.Parent.Types)

local Cryo = require(Parent.Cryo)
local u21 = {}
u21.__index = u21

function u21.new(a1, a2) -- Line: 32; upvalues: Cryo (val), UrlMatcher (val), u21 (val)
    local union = Cryo.Dictionary.union
    local v1 = {
        _urlMatcher = UrlMatcher.new(
            (union(
                a1 or {},
                {pathPatterns = Cryo.Dictionary.keys(a2)}
            ))
        ),
        _urlMap = a2,
    }

    setmetatable(v1, u21)

    return v1
end

function u21.process(a1, a2) -- Line: 48; upvalues: Cryo (val), UrlValidation (val); types: a1: table, a2: string
    return Cryo.List.filterMap(
        a1._urlMatcher:match(a2),
        function(a1_2) -- Line: 50; upvalues: UrlValidation (upval), a1 (val)
            local v1, v2 = UrlValidation.validateUrlMatch(a1_2, a1._urlMap)

            if v1 then
                return {startIndex = a1_2.startIndex, endIndex = a1_2.endIndex, result = v2}
            end

            return nil
        end
    )
end

return u21