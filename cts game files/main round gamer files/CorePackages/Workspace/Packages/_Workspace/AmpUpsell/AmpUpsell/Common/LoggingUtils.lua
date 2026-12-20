-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.LoggingUtils
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("AmpUpsell")).Parent
local default = (require(Parent.LoggingProtocol)).default
local u15 = game:DefineFastFlag("EnableAmpUpsellLogging", false)

return {
    logEventOnceIfEnabled = function(a1) -- Line: 20; upvalues: u15 (val), default (val); types: a1: string
        if u15 then
            default:logEventOnce(a1)
        end
    end,
}