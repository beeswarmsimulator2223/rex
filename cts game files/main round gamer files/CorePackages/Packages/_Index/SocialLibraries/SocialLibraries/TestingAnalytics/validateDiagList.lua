-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.TestingAnalytics.validateDiagList
-- Decompile time: 1.39 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local llama = dependencies.llama
local isEnum = require(script.Parent.Parent.Utils.isEnum)
local t = dependencies.t
local formatKeyValidationError = require(script.Parent.formatKeyValidationError)
local u35 = require(script.Parent.formatErrorForIncorrectKey)(
    t.strictInterface({name = t.any, counter = t.optional(t.any)})
)

return function(a1) -- Line: 14; upvalues: llama (val), isEnum (val), formatKeyValidationError (val), u35 (val)
    llama.Dictionary.map(
        a1,
        function(a1, a2) -- Line: 15; upvalues: isEnum (upval), formatKeyValidationError (upval), u35 (upval)
            local v1
            local v2 = formatKeyValidationError("name", "a string", if not isEnum(a2) then a2 else a2.rawValue())

            assert(type(a1.name) == "string", v2)

            local v3 = true

            if type(a1.counter) ~= "number" then
                v3 = a1.counter == nil
            end

            assert(v3, (formatKeyValidationError("counter", "nil or a number", v1)))
            assert((u35(a1, v1)))
        end
    )
    return true
end