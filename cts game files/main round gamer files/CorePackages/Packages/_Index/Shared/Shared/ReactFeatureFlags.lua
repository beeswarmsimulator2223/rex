-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.ReactFeatureFlags
-- Decompile time: 2.30 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local SafeFlags = require(Parent.SafeFlags)
local ReactEnableSchedulingProfiler = SafeFlags.createGetFFlag("ReactEnableSchedulingProfiler")
local ReactCatchYieldingInDEV = SafeFlags.createGetFFlag("ReactCatchYieldingInDEV")
local ReactFilterInternalStackFrames = SafeFlags.createGetFFlag("ReactFilterInternalStackFrames")
local v1 = {enableDebugTracing = false}
local __PROFILE__ = ReactEnableSchedulingProfiler()
    or ReactGlobals.__PROFILE__ and ReactGlobals.__EXPERIMENTAL__
v1.enableSchedulingProfiler = __PROFILE__
local __DEV__ = ReactGlobals.__DEV__ and ReactCatchYieldingInDEV()
v1.catchYieldingInDEV = __DEV__
v1.debugRenderPhaseSideEffectsForStrictMode = ReactGlobals.__DEV__
v1.replayFailedUnitOfWorkWithInvokeGuardedCallback = ReactGlobals.__DEV__
v1.warnAboutDeprecatedLifecycles = true
v1.enableProfilerTimer = ReactGlobals.__PROFILE__
v1.enableProfilerCommitHooks = ReactGlobals.__PROFILE__
v1.enableSchedulerTracing = ReactGlobals.__PROFILE__
v1.enableSuspenseServerRenderer = ReactGlobals.__EXPERIMENTAL__
v1.enableBlocksAPI = ReactGlobals.__EXPERIMENTAL__
v1.enableLazyElements = ReactGlobals.__EXPERIMENTAL__
v1.enableSchedulerDebugging = false
v1.enableFundamentalAPI = false
v1.enableScopeAPI = false
v1.enableCreateEventHandleAPI = false
v1.warnAboutUnmockedScheduler = false
v1.enableSuspenseCallback = false
v1.warnAboutDefaultPropsOnFunctionComponents = false
v1.warnAboutSpreadingKeyToJSX = true
v1.enableComponentStackLocations = true
v1.enableNewReconciler = true
v1.skipUnmountedBoundaries = true
v1.deletedTreeCleanUpLevel = SafeFlags.createGetFInt("ReactDeletedTreeCleanUpLevel", 1)()
v1.enableNewTreeCleanupPath = SafeFlags.createGetFFlag("ReactEnableNewTreeCleanupPath", false)()
v1.enableHookDoubleBuffering = SafeFlags.createGetFFlag("ReactEnableHookDoubleBuffering", false)()
local __DEV___2 = ReactGlobals.__DEV__ and ReactFilterInternalStackFrames()
v1.filterInternalStackFrames = __DEV___2
v1.warnAboutStringRefs = false
v1.disableLegacyContext = false
v1.disableModulePatternComponents = false
v1.warnUnstableRenderSubtreeIntoContainer = false
v1.deferRenderPhaseUpdateToNextBatch = false
v1.decoupleUpdatePriorityFromScheduler = true
v1.enableEagerRootListeners = false
v1.enableDoubleInvokingEffects = false
v1.enableAllocationTrims = SafeFlags.createGetFFlag("ReactEnableAllocationTrims", false)()
v1.enableWorkLoopTrims = SafeFlags.createGetFFlag("ReactWorkLoopTrims", false)()
v1.enableCommitTraversalTrims = SafeFlags.createGetFFlag("ReactCommitTraversalTrims", false)()
v1.enableSkipHostSiblingLookup = SafeFlags.createGetFFlag("ReactSkipHostSiblingLookup", false)()
v1.enableReentrantSafeSignals = SafeFlags.createGetFFlag("ReactReentrantSafeSignals", false)()
v1.keepSyncQueueOnError = SafeFlags.createGetFFlag("ReactKeepSyncQueueOnError", false)()
v1.fixGetInstanceFromNode = SafeFlags.createGetFFlag("ReactFixGetInstanceFromNode", false)()
v1.fixEagerReducerError = SafeFlags.createGetFFlag("ReactFixEagerReducerError", false)()
v1.fixStableKeyMutation = SafeFlags.createGetFFlag("ReactFixStableKeyMutation", false)()

return v1