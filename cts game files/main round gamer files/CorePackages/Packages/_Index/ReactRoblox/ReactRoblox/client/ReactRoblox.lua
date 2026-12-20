-- Script path: game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox.client.ReactRoblox
-- Decompile time: 6.74 ms

local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)

require(Parent.Shared)
require(script.Parent["ReactRobloxHostTypes.roblox"])

local v1 = require(script.Parent.ReactRobloxRoot)
local createRoot = v1.createRoot
local createBlockingRoot = v1.createBlockingRoot
local createLegacyRoot = v1.createLegacyRoot
local isValidContainer = v1.isValidContainer
local v2 = require(script.Parent.Parent["ReactReconciler.roblox"])
local batchedUpdates = v2.batchedUpdates
local flushSync = v2.flushSync
local injectIntoDevTools = v2.injectIntoDevTools
local flushPassiveEffects = v2.flushPassiveEffects
local IsThisRendererActing = v2.IsThisRendererActing
local createPortal = v2.createPortal
local ReactVersion = require(Parent.Shared).ReactVersion
local invariant = require(Parent.Shared).invariant
local enableNewReconciler = (require(Parent.Shared)).ReactFeatureFlags.enableNewReconciler
local ReactRobloxComponentTree = require(script.Parent.ReactRobloxComponentTree)
local getInstanceFromNode = ReactRobloxComponentTree.getInstanceFromNode
local getNodeFromInstance = ReactRobloxComponentTree.getNodeFromInstance
local getFiberCurrentPropsFromNode = ReactRobloxComponentTree.getFiberCurrentPropsFromNode
local getClosestInstanceFromNode = ReactRobloxComponentTree.getClosestInstanceFromNode
local Event = (require(Parent.Shared)).Event
local Change = (require(Parent.Shared)).Change
local Tag = (require(Parent.Shared)).Tag
local v3 = {
    createPortal = function(a1, a2, a3)
        -- Line: 135
        -- upvalues: invariant (val), isValidContainer (val), createPortal (val)
        -- types: a3: string?
        invariant(isValidContainer(a2), "Target container is not a Roblox Instance.")
        return createPortal(a1, a2, nil, a3)
    end,
    unstable_batchedUpdates = batchedUpdates,
    flushSync = flushSync,
    __SECRET_INTERNALS_DO_NOT_USE_OR_YOU_WILL_BE_FIRED = {
        Events = {
            getInstanceFromNode = getInstanceFromNode,
            getNodeFromInstance = getNodeFromInstance,
            getFiberCurrentPropsFromNode = getFiberCurrentPropsFromNode,
            flushPassiveEffects = flushPassiveEffects,
            IsThisRendererActing = IsThisRendererActing,
        },
    },
    version = ReactVersion,
    createRoot = createRoot,
    createBlockingRoot = createBlockingRoot,
    createLegacyRoot = createLegacyRoot,
    Event = Event,
    Change = Change,
    Tag = Tag,
    unstable_isNewReconciler = enableNewReconciler,
    act = function(a1) -- Line: 276; types: a1: function
        error("ReactRoblox.act is only available in testing environments, not production. Enable the `__ROACT_17_MOCK_SCHEDULER__` global in your test configuration in order to use `act`.")
    end,
}

if ReactGlobals.__ROACT_17_MOCK_SCHEDULER__ then
    v3.act = v2.act
end

injectIntoDevTools({
    rendererPackageName = "ReactRoblox",
    findFiberByHostInstance = getClosestInstanceFromNode,
    bundleType = if not ReactGlobals.__DEV__ then 0 else 1,
    version = ReactVersion,
})

v3.robloxReactProfiling = v2.robloxReactProfiling
v3.schedulingProfiler = v2.schedulingProfiler

return v3