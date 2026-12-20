-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Telemetry.mediaTelemetry
-- Decompile time: 1.91 ms

local function noop() -- Line: 52
end

return {
    noopSink = {
        recordDownload = noop,
        recordDecode = noop,
        recordTimeToFirstFrame = noop,
        recordCache = noop,
        recordSoftwareFallback = noop,
        recordDwell = noop,
    },
    createLoggingSink = function(a1) -- Line: 63; types: a1: function?
        local _print = a1

        if not _print then
            _print = print
        end

        return {
            recordDownload = function(a1) -- Line: 67; upvalues: _print (val)
                _print((("[media] download moment=%* kind=%* dt=%*s ok=%*"):format(a1.momentId, a1.assetKind, a1.durationSeconds, a1.success)))
            end,
            recordDecode = function(a1) -- Line: 72; upvalues: _print (val)
                _print((("[media] decode moment=%* dt=%*s ok=%*"):format(a1.momentId, a1.durationSeconds, a1.success)))
            end,
            recordTimeToFirstFrame = function(a1) -- Line: 75; upvalues: _print (val)
                _print((("[media] ttff moment=%* dt=%*s"):format(a1.momentId, a1.durationSeconds)))
            end,
            recordCache = function(a1) -- Line: 78; upvalues: _print (val)
                _print((("[media] cache moment=%* stage=%* kind=%* hit=%*"):format(a1.momentId, a1.stage, a1.assetKind, a1.hit)))
            end,
            recordSoftwareFallback = function(a1) -- Line: 81; upvalues: _print (val)
                _print((("[media] software-fallback moment=%*"):format(a1.momentId)))
            end,
            recordDwell = function(a1) -- Line: 84; upvalues: _print (val)
                _print((("[media] dwell moment=%* dt=%*s"):format(a1.momentId, a1.durationSeconds)))
            end,
        }
    end,
}