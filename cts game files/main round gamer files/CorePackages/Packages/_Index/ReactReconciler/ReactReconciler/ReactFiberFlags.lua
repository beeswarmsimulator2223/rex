-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactFiberFlags
-- Decompile time: 1.43 ms

local enableCommitTraversalTrims = (require(script.Parent.Parent.Shared)).ReactFeatureFlags.enableCommitTraversalTrims
local v1 = {
    NoFlags = 0,
    PerformedWork = 1,
    Placement = 2,
    Update = 4,
    PlacementAndUpdate = 6,
    Deletion = 8,
    ContentReset = 16,
    Callback = 32,
    DidCapture = 64,
    Ref = 128,
    Snapshot = 256,
    Passive = 512,
    PassiveUnmountPendingDev = 8192,
    Hydrating = 1024,
    HydratingAndUpdate = 1028,
    HostUpdate = 262144,
    LifecycleEffectMask = 932,
    HostEffectMask = 2047,
    Incomplete = 2048,
    ShouldCapture = 4096,
    ForceUpdateForLegacySuspense = 16384,
    PassiveStatic = 32768,
}

if not enableCommitTraversalTrims then
    v1.BeforeMutationMask = 778
    v1.MutationMask = 1182
else
    v1.BeforeMutationMask = 266
    v1.MutationMask = 263326
end

v1.LayoutMask = 164
v1.PassiveMask = 520
v1.StaticMask = 32768
v1.MountLayoutDev = 65536
v1.MountPassiveDev = 131072

return v1