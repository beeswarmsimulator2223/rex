-- Script path: game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox.client.ReactRobloxRoot
-- Decompile time: 4.51 ms

local Parent = script.Parent.Parent.Parent
require(script.Parent["ReactRobloxHostTypes.roblox"])

local ReactGlobals = require(Parent.ReactGlobals)
require(Parent.ReactReconciler)
require(Parent.Shared)
require(Parent.ReactReconciler)

local ReactRobloxComponentTree = require(script.Parent.ReactRobloxComponentTree)
local markContainerAsRoot = ReactRobloxComponentTree.markContainerAsRoot
local unmarkContainerAsRoot = ReactRobloxComponentTree.unmarkContainerAsRoot
local v1 = require(script.Parent.Parent["ReactReconciler.roblox"])
local createContainer = v1.createContainer
local updateContainer = v1.updateContainer
local invariant = require(Parent.Shared).invariant
local enableEagerRootListeners = (require(Parent.Shared)).ReactFeatureFlags.enableEagerRootListeners
local flushSync = v1.flushSync
local flushPassiveEffects = v1.flushPassiveEffects
local BlockingRoot = v1.ReactRootTags.BlockingRoot
local ConcurrentRoot = v1.ReactRootTags.ConcurrentRoot
local LegacyRoot = v1.ReactRootTags.LegacyRoot
local u53 = nil
local u54 = {}
u54.__index = u54

function u54.new(a1, a2) -- Line: 66; upvalues: u54 (val), u53 (ref), ConcurrentRoot (val)
    local v1 = setmetatable(
        {},
        u54
    )
    v1._internalRoot = u53(a1, ConcurrentRoot, a2)

    return v1
end

local function createBlockingRoot(a1, a2, a3) -- Line: 73; upvalues: u54 (val), u53 (ref)
    local v1 = setmetatable(
        {},
        u54
    )
    v1._internalRoot = u53(a1, a2, a3)

    return v1
end

function u54.render(a1, a2) -- Line: 85; upvalues: updateContainer (val)
    updateContainer(a2, a1._internalRoot, nil)
end

function u54.unmount(a1)
    -- Line: 113
    -- upvalues: flushSync (val), updateContainer (val), unmarkContainerAsRoot (val), flushPassiveEffects (val)
    local _internalRoot = a1._internalRoot
    local containerInfo = _internalRoot.containerInfo

    flushSync(function()
        -- Line: 126
        -- upvalues: updateContainer (upval), _internalRoot (val), unmarkContainerAsRoot (upval), containerInfo (val)
        updateContainer(
            nil,
            _internalRoot,
            nil,
            function() -- Line: 127; upvalues: unmarkContainerAsRoot (upval), containerInfo (upval)
                unmarkContainerAsRoot(containerInfo)
            end
        )
    end)

    flushPassiveEffects()
end

function u53(a1, a2, a3)
    -- Line: 141
    -- upvalues: createContainer (val), markContainerAsRoot (val), enableEagerRootListeners (val)
    local v1 = false

    if a3 ~= nil then
        v1 = a3.hydrate == true
    end

    local hydrationOptions = if a3 == nil then nil else a3.hydrationOptions
    local mutableSources = not (a3 == nil)
        and not (a3.hydrationOptions == nil) and a3.hydrationOptions.mutableSources
        or nil
    local v2 = createContainer(a1, a2, v1, hydrationOptions)

    markContainerAsRoot(v2.current, a1)

    return v2
end

local v2 = {
    isValidContainer = function(a1) -- Line: 189
        return typeof(a1) == "Instance"
    end,
    createRoot = function(a1, a2) -- Line: 212; upvalues: invariant (val), u54 (val)
        invariant(typeof(a1) == "Instance", "createRoot(...): Target container is not a Roblox Instance.")
        warnIfReactDOMContainerInDEV(a1)

        return u54.new(a1, a2)
    end,
    createBlockingRoot = function(a1, a2) -- Line: 222; upvalues: invariant (val), BlockingRoot (val), u54 (val), u53 (ref)
        invariant(typeof(a1) == "Instance", "createRoot(...): Target container is not a Roblox Instance.")
        warnIfReactDOMContainerInDEV(a1)

        local v1 = setmetatable(
            {},
            u54
        )
        v1._internalRoot = u53(a1, BlockingRoot, a2)

        return v1
    end,
    createLegacyRoot = function(a1, a2) -- Line: 235; upvalues: LegacyRoot (val), u54 (val), u53 (ref)
        local v1 = setmetatable(
            {},
            u54
        )
        v1._internalRoot = u53(a1, LegacyRoot, a2)

        return v1
    end,
}

function warnIfReactDOMContainerInDEV(a1) -- Line: 239; upvalues: ReactGlobals (val)
end

return v2