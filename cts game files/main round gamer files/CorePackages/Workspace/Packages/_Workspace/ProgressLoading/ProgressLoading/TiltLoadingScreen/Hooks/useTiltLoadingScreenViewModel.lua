-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Hooks.useTiltLoadingScreenViewModel
-- Decompile time: 6.21 ms

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local FFlagLoadingScreenSharedUniverseId = require(Parent_2.SharedFlags).FFlagLoadingScreenSharedUniverseId
local SignalsReact = require(Parent_2.SignalsReact)
local Constants = require(TiltLoadingScreen.Constants)
local FFlagTiltLoadingScreenCompactLandscapeKeyart = require(Parent.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local createTiltLoadingScreenModel = require(TiltLoadingScreen.Models.createTiltLoadingScreenModel)
local LoadingScreenTelemetry = require(Parent.LoadingScreenTelemetry)

require(TiltLoadingScreen.Types)

return function(a1, a2, a3, a4)
    -- Line: 21
    -- upvalues: React (val), createTiltLoadingScreenModel (val), FFlagLoadingScreenSharedUniverseId (val)
    -- upvalues: SignalsReact (val), LoadingScreenTelemetry (val), Constants (val)
    -- upvalues: FFlagTiltLoadingScreenCompactLandscapeKeyart (val)
    -- types: a1: number, a2: userdata, a3: number?
    local v1 = {a1, a3, a4}
    local u11 = React.useMemo(
        function()
            -- Line: 27
            -- upvalues: createTiltLoadingScreenModel (upval), a1 (val), FFlagLoadingScreenSharedUniverseId (upval)
            -- upvalues: a4 (val), a3 (val)
            return createTiltLoadingScreenModel(
                a1,
                if not FFlagLoadingScreenSharedUniverseId or not a4 then
                    nil
                else
                    {getJoiningUniverseId = a4},
                a3
            )
        end,
        v1
    )
    local u15 = SignalsReact.useSignalState(u11.getAssetInfo)
    v1 = SignalsReact.useSignalState(u11.getUniverseId)
    local v2 = SignalsReact.useSignalState(u11.getFollowUserId)
    local v3 = SignalsReact.useSignalState(u11.getIsAutoTranslated)
    local v4 = SignalsReact.useSignalState(u11.getIsSubjectToChinaPolicies)
    local v5 = SignalsReact.useSignalState(u11.getJoinState)
    local v6 = SignalsReact.useSignalState(u11.getQueuePosition)
    local v7 = SignalsReact.useSignalState(u11.getQueueTreatment)
    local v8 = SignalsReact.useSignalState(u11.getServerStatusText)
    local u51 = React.useRef(v3)
    local u55 = React.useRef(false)
    local v9 = {u11}

    React.useEffect(
        function() -- Line: 48; upvalues: u11 (val)
            u11.start()
            return u11.destroy
        end,
        v9
    )

    u51.current = v3
    u55.current = not (v1 <= 0)

    React.useEffect(
        function() -- Line: 54; upvalues: u55 (val), u51 (val), LoadingScreenTelemetry (upval)
            return function() -- Line: 55; upvalues: u55 (upval), u51 (upval), LoadingScreenTelemetry (upval)
                if u55.current and u51.current == nil then
                    LoadingScreenTelemetry.countPlayerLocalizationChoiceNotReady()
                end
            end
        end,
        {}
    )

    v9 = {u11}
    local v10 = React.useCallback(
        function(a1) -- Line: 62; upvalues: u11 (val); types: a1: number?
            u11.logQueuedStateButtonClick("JoinNewServer", a1)
            u11.launchExperience()
        end,
        v9
    )
    local v11 = {u11}
    local v12 = React.useCallback(
        function() -- Line: 66; upvalues: u11 (val)
            u11.launchExperience()
        end,
        v11
    )
    local v13 = {u11}
    v9 = React.useCallback(
        function(a1) -- Line: 69; upvalues: u11 (val); types: a1: number?
            u11.logQueuedStateButtonClick("JoinTheLine", a1)
        end,
        v13
    )
    local v14 = {u11}
    v11 = React.useCallback(
        function() -- Line: 72; upvalues: u11 (val)
            u11.showConnectionHealth()
        end,
        v14
    )
    local v15 = {u15}
    v13 = React.useMemo(
        function() -- Line: 75; upvalues: u15 (val)
            if u15 then
                return {
                    name = u15.name or "",
                    creator = u15.creatorName or "",
                    verified = u15.creatorHasVerifiedBadge == true,
                }
            end

            return nil
        end,
        v15
    )

    return {
        isMobile = (math.min(a2.X, a2.Y)) <= Constants.MOBILE_BREAKPOINT,
        isCompactKeyart = FFlagTiltLoadingScreenCompactLandscapeKeyart and v14 and a2.Y < a2.X,
        gameData = v13,
        thumbnailUrl = if not (v1 > 0) then "" else string.format("rbxthumb://type=GameIcon&id=%d&w=256&h=256", v1),
        isAutoTranslated = v3,
        statusPanel = {
            status = v5,
            statusText = v8,
            queuePosition = v6,
            queueTreatment = v7,
            followUserId = v2,
            isSubjectToChinaPolicies = v4,
            onAutoJoinNewServer = v12,
            onJoinNewServer = v10,
            onJoinTheLine = v9,
            onShowConnectionHealth = v11,
        },
    }
end