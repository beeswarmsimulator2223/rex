-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.ReactFiberHostConfig.WithNoPersistence
-- Decompile time: 0.39 ms

local invariant = require(script.Parent.Parent.invariant)

local function shim(...) -- Line: 16; upvalues: invariant (val)
    invariant(false, "The current renderer does not support persistence. This error is likely caused by a bug in React. Please file an issue.")
end

return {
    supportsPersistence = false,
    cloneInstance = shim,
    cloneFundamentalInstance = shim,
    createContainerChildSet = shim,
    appendChildToContainerChildSet = shim,
    finalizeContainerChildren = shim,
    replaceContainerChildren = shim,
    cloneHiddenInstance = shim,
    cloneHiddenTextInstance = shim,
}