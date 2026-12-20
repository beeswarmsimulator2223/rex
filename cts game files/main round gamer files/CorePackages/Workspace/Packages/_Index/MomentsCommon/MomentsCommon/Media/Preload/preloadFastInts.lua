-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Preload.preloadFastInts
-- Decompile time: 1.68 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local preloadConstants = require(MomentsCommon.Media.Preload.preloadConstants)

game:DefineFastInt("MomentsPreloadDownloadWindowForward", preloadConstants.downloadWindow.forward)
game:DefineFastInt("MomentsPreloadDownloadWindowBack", preloadConstants.downloadWindow.back)
game:DefineFastInt("MomentsPreloadDecodeWindowForward", preloadConstants.decodeWindow.forward)
game:DefineFastInt("MomentsPreloadDecodeWindowBack", preloadConstants.decodeWindow.back)
game:DefineFastInt("MomentsPreloadDecodeRetryDelayMs", 2000)
game:DefineFastInt("MomentsPreloadMaxDecodeRetries", 2)
game:DefineFastInt("MomentsScreenshotDurationSeconds", preloadConstants.screenshotDurationSeconds)

return {
    getDownloadWindow = function() -- Line: 25
        return {
            forward = game:GetFastInt("MomentsPreloadDownloadWindowForward"),
            back = game:GetFastInt("MomentsPreloadDownloadWindowBack"),
        }
    end,
    getDecodeWindow = function() -- Line: 32
        return {
            forward = game:GetFastInt("MomentsPreloadDecodeWindowForward"),
            back = game:GetFastInt("MomentsPreloadDecodeWindowBack"),
        }
    end,
    getDecodeRetryDelayMs = function() -- Line: 39
        return game:GetFastInt("MomentsPreloadDecodeRetryDelayMs")
    end,
    getMaxDecodeRetries = function() -- Line: 43
        return game:GetFastInt("MomentsPreloadMaxDecodeRetries")
    end,
    getScreenshotDurationSeconds = function() -- Line: 47
        return game:GetFastInt("MomentsScreenshotDurationSeconds")
    end,
}