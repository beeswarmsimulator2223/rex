-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactCurrentFiber
-- Decompile time: 2.48 ms

local Parent = script.Parent.Parent
local __DEV__ = require(Parent.ReactGlobals).__DEV__

require(script.Parent.ReactInternalTypes)

local ReactSharedInternals = (require(Parent.Shared)).ReactSharedInternals
local getStackByFiberInDevAndProd = (require(script.Parent.ReactFiberComponentStack)).getStackByFiberInDevAndProd
local getComponentName = (require(Parent.Shared)).getComponentName
local ReactDebugCurrentFrame = ReactSharedInternals.ReactDebugCurrentFrame
local u27 = {isRendering = false}

function u27.getCurrentFiberOwnerNameInDevOrNull()
    -- Line: 39
    -- upvalues: __DEV__ (val), u27 (val), getComponentName (val)
    if __DEV__ then
        if u27.current == nil then
            return nil
        end

        local _debugOwner = u27.current._debugOwner

        if _debugOwner then
            return getComponentName(_debugOwner.type)
        end
    end

    return nil
end

local function getCurrentFiberStackInDev()
    -- Line: 53
    -- upvalues: __DEV__ (val), u27 (val), getStackByFiberInDevAndProd (val)
    if not __DEV__ or u27.current == nil then
        return ""
    end

    return getStackByFiberInDevAndProd(u27.current)
end

function u27.resetCurrentFiber() -- Line: 66; upvalues: __DEV__ (val), ReactDebugCurrentFrame (val), u27 (val)
    if __DEV__ then
        ReactDebugCurrentFrame.getCurrentStack = nil
        u27.current = nil
        u27.isRendering = false
    end
end

function u27.setCurrentFiber(a1)
    -- Line: 75
    -- upvalues: __DEV__ (val), ReactDebugCurrentFrame (val), getCurrentFiberStackInDev (val), u27 (val)
    if __DEV__ then
        ReactDebugCurrentFrame.getCurrentStack = getCurrentFiberStackInDev
        u27.current = a1
        u27.isRendering = false
    end
end

function u27.setIsRendering(a1) -- Line: 84; upvalues: __DEV__ (val), u27 (val); types: a1: boolean
    if __DEV__ then
        u27.isRendering = a1
    end
end

function u27.getIsRendering() -- Line: 90; upvalues: __DEV__ (val), u27 (val)
    if __DEV__ then
        return u27.isRendering
    end

    return false
end

return u27