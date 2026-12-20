-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberHostContext.new"]
-- Decompile time: 2.63 ms

require(script.Parent.ReactInternalTypes)

local v1 = require(script.Parent["ReactFiberStack.new"])
local ReactFiberHostConfig = require(script.Parent.ReactFiberHostConfig)
local getChildHostContext = ReactFiberHostConfig.getChildHostContext
local getRootHostContext = ReactFiberHostConfig.getRootHostContext
local createCursor = v1.createCursor
local push = v1.push
local pop = v1.pop
local u20 = {}
local u23 = createCursor(u20)
local u26 = createCursor(u20)
local u29 = createCursor(u20)

function requiredContext(a1) -- Line: 42
    return a1
end

function getRootHostContainer() -- Line: 52; upvalues: u29 (val)
    return u29.current
end

function pushHostContainer(a1, a2)
    -- Line: 59
    -- upvalues: push (val), u29 (val), u26 (val), u23 (val), u20 (val), getRootHostContext (val), pop (val)
    push(u29, a2, a1)
    push(u26, a1, a1)
    push(u23, u20, a1)

    local v1 = getRootHostContext(a2)
    pop(u23, a1)
    push(u23, v1, a1)
end

function popHostContainer(a1) -- Line: 79; upvalues: pop (val), u23 (val), u26 (val), u29 (val)
    pop(u23, a1)
    pop(u26, a1)
    pop(u29, a1)
end

function getHostContext() -- Line: 85; upvalues: u23 (val)
    return u23.current
end

function pushHostContext(a1)
    -- Line: 92
    -- upvalues: u29 (val), u23 (val), getChildHostContext (val), push (val), u26 (val)
    local v1 = requiredContext(u29.current)
    local v2 = requiredContext(u23.current)
    local v3 = getChildHostContext(v2, a1.type, v1)

    if v2 == v3 then
        return
    end

    push(u26, a1, a1)
    push(u23, v3, a1)
end

function popHostContext(a1) -- Line: 108; upvalues: u26 (val), pop (val), u23 (val)
    if u26.current ~= a1 then
        return
    end

    pop(u23, a1)
    pop(u26, a1)
end

return {
    getHostContext = getHostContext,
    getRootHostContainer = getRootHostContainer,
    popHostContainer = popHostContainer,
    popHostContext = popHostContext,
    pushHostContainer = pushHostContainer,
    pushHostContext = pushHostContext,
}