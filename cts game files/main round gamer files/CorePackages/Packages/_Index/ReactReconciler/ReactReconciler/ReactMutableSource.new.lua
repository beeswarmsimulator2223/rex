-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactMutableSource.new"]
-- Decompile time: 2.43 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console
local v1 = {}

require(Parent.Shared)
require(script.Parent.ReactInternalTypes)

local isPrimaryRenderer = require(script.Parent.ReactFiberHostConfig).isPrimaryRenderer
local u25 = {}
local u28 = nil

if ReactGlobals.__DEV__ then
    u28 = {}
end

function v1.markSourceAsDirty(a1) -- Line: 39; upvalues: u25 (val)
    table.insert(u25, a1)
end

function v1.resetWorkInProgressVersions() -- Line: 43; upvalues: u25 (val), isPrimaryRenderer (val)
    for i, j in u25 do
        if not isPrimaryRenderer then
            j._workInProgressVersionSecondary = nil
        else
            j._workInProgressVersionPrimary = nil
        end
    end

    table.clear(u25)
end

function v1.getWorkInProgressVersion(a1) -- Line: 54; upvalues: isPrimaryRenderer (val)
    if isPrimaryRenderer then
        return a1._workInProgressVersionPrimary
    end

    return a1._workInProgressVersionSecondary
end

function v1.setWorkInProgressVersion(a1, a2) -- Line: 64; upvalues: isPrimaryRenderer (val), u25 (val)
    if not isPrimaryRenderer then
        a1._workInProgressVersionSecondary = a2
    else
        a1._workInProgressVersionPrimary = a2
    end

    table.insert(u25, a1)
end

function v1.warnAboutMultipleRenderersDEV(a1)
    -- Line: 76
    -- upvalues: ReactGlobals (val), isPrimaryRenderer (val), u28 (ref), console (val)
    if ReactGlobals.__DEV__ then
        if not isPrimaryRenderer then
            if a1._currentSecondaryRenderer == nil then
                a1._currentSecondaryRenderer = u28
                return
            end

            if a1._currentSecondaryRenderer ~= u28 then
                console.error("Detected multiple renderers concurrently rendering the same mutable source. This is currently unsupported.")
            end
        else
            if a1._currentPrimaryRenderer == nil then
                a1._currentPrimaryRenderer = u28
                return
            end

            if a1._currentPrimaryRenderer ~= u28 then
                console.error("Detected multiple renderers concurrently rendering the same mutable source. This is currently unsupported.")
            end
        end
    end
end

function v1.registerMutableSourceForHydration(a1, a2) -- Line: 104
    local v1 = a2._getVersion(a2._source)

    if a1.mutableSourceEagerHydrationData ~= nil then
        return
    end

    a1.mutableSourceEagerHydrationData = {a2, v1}
end

return v1