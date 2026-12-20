-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Preload.selectPreloadPolicy
-- Decompile time: 0.70 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local preloadConstants = require(MomentsCommon.Media.Preload.preloadConstants)
local preloadFastInts = require(MomentsCommon.Media.Preload.preloadFastInts)

return function(a1) -- Line: 33; upvalues: preloadFastInts (val), preloadConstants (val); types: a1: table?
    return {
        downloadWindow = preloadFastInts.getDownloadWindow(),
        decodeWindow = preloadFastInts.getDecodeWindow(),
        usePoster = preloadConstants.usePoster,
        decodeRetryDelayMs = preloadFastInts.getDecodeRetryDelayMs(),
        maxDecodeRetries = preloadFastInts.getMaxDecodeRetries(),
    }
end