-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.LoadingScreenWrapper
-- Decompile time: 13.47 ms

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local ExperienceService = game:GetService("ExperienceService")
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Responsive = require(Parent.Responsive)
local LoggingProtocol = require(Parent.LoggingProtocol)
local game_2 = require(Parent.MockableProxyServices).game
local GetGameProductInfo = require(ExperienceLoadingScript.Thunks.GetGameProductInfo)
local GetIsSubjectToChinaPolicies = require(ExperienceLoadingScript.Thunks.GetIsSubjectToChinaPolicies)
local GetUniverseId = require(ExperienceLoadingScript.Thunks.GetUniverseId)
local GetFFlagReportFirstExperienceCancelled = require(ExperienceLoadingScript.Flags.GetFFlagReportFirstExperienceCancelled)
local FFlagLoadingScreenControlMilestones = require(Parent.SharedFlags).FFlagLoadingScreenControlMilestones
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local LoadingScreenMilestones = require(Parent.ProgressLoading.LoadingScreenMilestones)
local QueueExperimentation = require(Parent.SocialExperiments).QueueExperimentation
local ProgressLoading = require(Parent.ProgressLoading)
local LoadingScreenView = ProgressLoading.LoadingScreenView
local PlaceLauncherState = ProgressLoading.PlaceLauncherState
local createNetworking = ProgressLoading.createNetworking

return function(a1)
    -- Line: 37
    -- upvalues: useSelector (val), useDispatch (val), React (val), Responsive (val), GetUniverseId (val)
    -- upvalues: createNetworking (val), GetGameProductInfo (val), GetIsSubjectToChinaPolicies (val)
    -- upvalues: FFlagLoadingScreenRatingBadge (val), game_2 (val), QueueExperimentation (val), ExperienceService (val)
    -- upvalues: PlaceLauncherState (val), LoadingScreenView (val), FFlagLoadingScreenControlMilestones (val)
    -- upvalues: LoadingScreenMilestones (val), GetFFlagReportFirstExperienceCancelled (val), LoggingProtocol (val)
    local u3 = useSelector(function(a1_2) -- Line: 38; upvalues: a1 (val)
        return a1_2.gameIds and a1_2.gameIds.placeId or a1.placeId
    end)
    local v1 = useSelector(function(a1) -- Line: 41
        return a1.gameIds and a1.gameIds.universeId or 0
    end)
    local v2 = useSelector(function(a1) -- Line: 44
        return a1.productInfo
    end)
    local v3 = useSelector(function(a1) -- Line: 47
        return a1.isSubjectToChinaPolicies
    end)
    local u14 = useDispatch()
    local u18, u19 = React.useState(false)
    local v4 = React.useRef(nil)
    v4.current = Responsive.usePreferredInput()
    local v5 = {u3, u14}

    React.useEffect(
        function()
            -- Line: 57
            -- upvalues: u14 (val), GetUniverseId (upval), createNetworking (upval), u3 (val)
            -- upvalues: GetGameProductInfo (upval), GetIsSubjectToChinaPolicies (upval)
            u14(GetUniverseId(createNetworking, u3))
            u14(GetGameProductInfo(u3))
            u14(GetIsSubjectToChinaPolicies())
        end,
        v5
    )

    local ratingDisplay = if not FFlagLoadingScreenRatingBadge then nil else a1.ratingDisplay
    local v6 = {ratingDisplay}

    React.useEffect(
        function() -- Line: 65; upvalues: u19 (val), game_2 (upval), ratingDisplay (val)
            local function startFadeOut() -- Line: 66; upvalues: u19 (upval)
                u19(true)
            end

            local u6 = game_2.Loaded:Connect(function()
                -- Line: 69
                -- upvalues: ratingDisplay (upval), startFadeOut (val), u19 (upval)
                if ratingDisplay then
                    ratingDisplay.requestDismiss(startFadeOut)
                    return
                end

                u19(true)
            end)

            return function() -- Line: 76; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v6
    )

    v6 = {u3}
    React.useEffect(
        function()
            -- Line: 82
            -- upvalues: QueueExperimentation (upval), ExperienceService (upval), u3 (val), PlaceLauncherState (upval)
            if QueueExperimentation.isInExperiment()
                and 0 < (ExperienceService:GetFollowUserId())
                and u3 > 0 then
                if (ExperienceService:GetPlaceJoinState()) == PlaceLauncherState.Queued then
                    QueueExperimentation.logExposure()
                    return
                end

                local u24 = ExperienceService.PlaceJoinStateChanged:Connect(function(a1)
                    -- Line: 90
                    -- upvalues: PlaceLauncherState (upval), QueueExperimentation (upval)
                    if a1 == PlaceLauncherState.Queued then
                        QueueExperimentation.logExposure()
                    end
                end)

                return function() -- Line: 95; upvalues: u24 (val)
                    u24:Disconnect()
                end
            end
        end,
        v6
    )

    return React.createElement(
        LoadingScreenView,
        {
            manageRobloxGuiFocus = true,
            placeId = u3,
            universeId = v1,
            productInfo = v2,
            isSubjectToChinaPolicies = v3,
            preferredInputRef = v4,
            shouldStartFadeOut = u18,
            milestones = if not FFlagLoadingScreenControlMilestones then nil else a1.milestones,
            ratingDisplay = ratingDisplay,
            onCloseButtonActivated = function()
                -- Line: 110
                -- upvalues: FFlagLoadingScreenControlMilestones (upval), a1 (val), LoadingScreenMilestones (upval)
                -- upvalues: ratingDisplay (val), GetFFlagReportFirstExperienceCancelled (upval)
                -- upvalues: LoggingProtocol (upval), game_2 (upval)
                if FFlagLoadingScreenControlMilestones and a1.milestones then
                    a1.milestones.abort(LoadingScreenMilestones.AbortReason.Cancelled)
                end

                if ratingDisplay then
                    ratingDisplay.controller.abort()
                end

                if GetFFlagReportFirstExperienceCancelled then
                    LoggingProtocol.default:logEventOnce("first_experience_cancelled")
                end

                game_2:Shutdown()
            end,
            onGamepadCancel = function()
                -- Line: 122
                -- upvalues: game_2 (upval), ratingDisplay (val), u18 (val), FFlagLoadingScreenControlMilestones (upval)
                -- upvalues: a1 (val), LoadingScreenMilestones (upval)
                if not game_2:IsLoaded() or ratingDisplay and not u18 then
                    if FFlagLoadingScreenControlMilestones and a1.milestones then
                        a1.milestones.abort(LoadingScreenMilestones.AbortReason.Cancelled)
                    end

                    if ratingDisplay then
                        ratingDisplay.controller.abort()
                    end

                    game_2:Shutdown()
                end
            end,
        }
    )
end