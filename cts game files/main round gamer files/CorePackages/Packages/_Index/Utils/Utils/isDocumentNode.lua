-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.isDocumentNode
-- Decompile time: 1.20 ms

local Parent = script.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local v1 = {}
local Kind = (require(Parent.GraphQL)).Kind

function v1.isDocumentNode(a1) -- Line: 18; upvalues: Boolean (val), Kind (val)
    local v1 = Boolean.toJSBoolean(a1)

    if v1 then
        v1 = false

        if typeof(a1) == "table" then
            v1 = Boolean.toJSBoolean(a1.kind) and a1.kind == Kind.DOCUMENT
        end
    end

    return v1
end

return v1