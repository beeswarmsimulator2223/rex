-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.getOperationASTFromRequest
-- Decompile time: 2.12 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local v1 = {}
local getOperationAST = (require(Parent.GraphQL)).getOperationAST

require(script.Parent.Interfaces)

local memoize1 = (require(script.Parent.memoize)).memoize1

local function getOperationASTFromDocument(a1, a2)
    -- Line: 26
    -- upvalues: getOperationAST (val), Boolean (val), Error (val)
    -- types: a2: string?
    local v1 = getOperationAST(a1, a2)

    if not Boolean.toJSBoolean(v1) then
        error(Error.new(("Cannot infer operation %s"):format((tostring(Boolean.toJSBoolean(a2) and a2 or "")))))
    end

    return v1
end

v1.getOperationASTFromDocument = getOperationASTFromDocument
v1.getOperationASTFromRequest = memoize1(function(a1) -- Line: 43; upvalues: getOperationASTFromDocument (val)
    return (getOperationASTFromDocument(a1.document, a1.operationName))
end)

return v1