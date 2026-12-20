-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberSuspenseContext.new"]
-- Decompile time: 1.34 ms

require(script.Parent.ReactInternalTypes)

local v1 = require(script.Parent["ReactFiberStack.new"])
local createCursor = v1.createCursor
local push = v1.push
local pop = v1.pop
local v2 = {InvisibleParentSuspenseContext = 1, ForceSuspenseFallback = 2}
local u18 = createCursor(0)
v2.suspenseStackCursor = u18

function v2.hasSuspenseContext(a1, a2) -- Line: 59; types: a1: number, a2: number
    return bit32.band(a1, a2) ~= 0
end

function v2.setDefaultShallowSuspenseContext(a1) -- Line: 66; types: a1: number
    return (bit32.band(a1, 1))
end

function v2.setShallowSuspenseContext(a1, a2) -- Line: 72; types: a1: number, a2: number
    return (bit32.bor(bit32.band(a1, 1), a2))
end

function v2.addSubtreeSuspenseContext(a1, a2) -- Line: 82; types: a1: number, a2: number
    return (bit32.bor(a1, a2))
end

function v2.pushSuspenseContext(a1, a2) -- Line: 89; upvalues: push (val), u18 (val); types: a2: number
    push(u18, a2, a1)
end

function v2.popSuspenseContext(a1) -- Line: 93; upvalues: pop (val), u18 (val)
    pop(u18, a1)
end

return v2