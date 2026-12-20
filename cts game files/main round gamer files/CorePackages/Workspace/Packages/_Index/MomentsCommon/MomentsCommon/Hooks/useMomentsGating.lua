-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useMomentsGating
-- Decompile time: 2.67 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local SharedFlags = require(Parent.SharedFlags)
local u23 = require(Parent.Loggers).Logger:new("Moments.Gating")
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local u31 = game:DefineFastFlag("DebugMomentsGating", false)
local GetMomentsCapabilities = require(MomentsCommon.Stores.GetMomentsCapabilities)
local getIsSupportedOnPlatform = require(MomentsCommon.Utils.getIsSupportedOnPlatform)

return function()
    -- Line: 45
    -- upvalues: FFlagEnableArgus (val), GetMomentsCapabilities (val), useSignalState (val)
    -- upvalues: getIsSupportedOnPlatform (val), React (val), FFlagArgoEnableMoments (val), u31 (val), u23 (val)
    local u0 = FFlagEnableArgus
    local v1 = GetMomentsCapabilities(false)
    local u6 = useSignalState(v1.getHasMomentsAccess)
    local u9 = useSignalState(v1.getIsInfluencerContentEnabled)
    local u12 = useSignalState(v1.getCanCreateMoments)
    local u14 = getIsSupportedOnPlatform()
    local u15 = u0 and u6
    local v2 = {u0, u6, u15, u14, u6, u9, u12}
    local u27 = React.useMemo(
        function()
            -- Line: 59
            -- upvalues: FFlagArgoEnableMoments (upval), u15 (val), u0 (val), u6 (val), u14 (val), u12 (val), u9 (val)
            return {
                isMasterEnabled = u0,
                isAmpPolicyEnabled = u6,
                isMomentsEnabled = u15,
                isSupportedOnPlatform = u14,
                isFlyoutEntryEnabled = u15,
                isTabEnabled = FFlagArgoEnableMoments and u15,
                isCreationEnabled = u15 and u12,
                platformIntegrationEnabled = u15,
                influencerUploadsEnabled = u15 and u9,
            }
        end,
        v2
    )
    local v3 = {u31, u27}

    React.useEffect(
        function() -- Line: 87; upvalues: u31 (upval), u23 (upval), u27 (val), FFlagArgoEnableMoments (upval)
            if not u31 then
                return
            end

            u23:debug("Moments.Gating master={} ampPolicy={} moments={} supportedOnPlatform={} platformIntegration={} influencerUploads={} creation={} flyout={} tab={} forceAll={}", tostring(u27.isMasterEnabled), tostring(u27.isAmpPolicyEnabled), tostring(u27.isMomentsEnabled), tostring(u27.isSupportedOnPlatform), tostring(u27.platformIntegrationEnabled), tostring(u27.influencerUploadsEnabled), tostring(u27.isCreationEnabled), tostring(u27.isFlyoutEntryEnabled), tostring(u27.isTabEnabled), (tostring(FFlagArgoEnableMoments)))
        end,
        v3
    )

    return u27
end