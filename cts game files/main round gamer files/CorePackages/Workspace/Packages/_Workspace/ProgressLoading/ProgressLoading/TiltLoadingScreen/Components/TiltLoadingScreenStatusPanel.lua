-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Components.TiltLoadingScreenStatusPanel
-- Decompile time: 26.45 ms

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local Localization = require(Parent_2.Localization)
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local RunService = game:GetService("RunService")
local Constants = require(TiltLoadingScreen.Constants)

require(TiltLoadingScreen.Types)

local Footer = require(Parent.Components.Footer)
local RatingBadgeSlot = require(Parent.RatingDisplay.RatingBadgeSlot)
local Button = Foundation.Button
local Progress = Foundation.Progress
local Text = Foundation.Text
local View = Foundation.View
local Enums = Foundation.Enums
local useLocalization = Localization.Hooks.useLocalization
local SharedFlags = require(Parent_2.SharedFlags)
local FIntAutoJoinNewServerTimeMs = SharedFlags.FIntAutoJoinNewServerTimeMs
local FFlagLoadingScreenRatingBadge = SharedFlags.FFlagLoadingScreenRatingBadge
local isPioneerLaunch = (require(Parent_2.PioneerUtils)).isPioneerLaunch

local function localizeUiMessage(a1)
    -- Line: 30
    -- upvalues: CoreGui (val), LocalizationService (val)
    -- types: a1: string
    local CoreScriptLocalization = CoreGui:FindFirstChild("CoreScriptLocalization")

    if not CoreScriptLocalization then
        return a1
    end

    local success, err = pcall(function()
        -- Line: 35
        -- upvalues: CoreScriptLocalization (val), LocalizationService (upval), CoreGui (upval), a1 (val)
        return (CoreScriptLocalization:GetTranslator(LocalizationService.RobloxLocaleId)):Translate(CoreGui, a1)
    end)

    if success then
        return err
    end

    return a1
end

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: useLocalization (val), React (val), FIntAutoJoinNewServerTimeMs (val), RunService (val)
    -- upvalues: Constants (val), FFlagLoadingScreenRatingBadge (val), Text (val), CoreGui (val)
    -- upvalues: LocalizationService (val), View (val), RatingBadgeSlot (val), isPioneerLaunch (val), Enums (val)
    -- upvalues: Progress (val), Button (val), Footer (val)
    local CoreScriptLocalization, err, statusQueued, statusText, success
    local v1 = useLocalization({
        antiAddictionText = "Authentication.Login.WeChat.AntiAddictionText",
        dontWantToWait = "InGame.ConnectionError.Description.DontWantToWait",
        friendsServerIsFullJoiningNewServer = "InGame.ConnectionError.Description.FriendsServerIsFullJoiningNewServer",
        friendsServerIsFullWaitingToJoin = "InGame.ConnectionError.Description.FriendsServerIsFullWaitingToJoin",
        joinNewServer = "InGame.ConnectionError.Action.JoinNewServer",
        joinTheLine = "InGame.ConnectionError.Action.JoinTheLine",
        statusGameEnded = "InGame.ConnectionError.PlacelaunchGameEnded",
        statusHttpError = "InGame.ConnectionError.PlacelaunchHttpError",
        statusJoining = "InGame.ConnectionError.Joining",
        wantToJoinYourFriend = "InGame.ConnectionError.Description.WantToJoinYourFriend",
        statusQueued = {"InGame.ConnectionError.Queue", POSITION = tostring(a1.queuePosition or "")},
    })
    local u13 = React.useRef((-1 / 0))
    local v2, u18 = React.useBinding(0)
    local v3, u23 = React.useState(false)
    local u27 = React.useRef(nil)
    local u31 = React.useRef(nil)
    local u36 = React.useCallback(
        function() -- Line: 66; upvalues: u23 (val), u27 (val)
            u23(false)

            if u27.current then
                u27.current:Disconnect()

                u27.current = nil
            end
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.onAutoJoinNewServer, u36}
    local u43 = useCallback_2(
        function()
            -- Line: 74
            -- upvalues: u27 (val), u23 (val), FIntAutoJoinNewServerTimeMs (upval), RunService (upval), u18 (val)
            -- upvalues: u36 (val), a1 (val)
            if u27.current then
                return
            end

            u23(true)

            local u6 = os.clock()
            local u8 = FIntAutoJoinNewServerTimeMs / 1000
            u27.current = RunService.Heartbeat:Connect(function()
                -- Line: 83
                -- upvalues: u6 (val), u8 (val), u18 (upval), u36 (upval), a1 (upval)
                local v1 = math.clamp((os.clock() - u6) / u8 * 100, 0, 100)
                u18(v1)

                if v1 >= 100 then
                    u36()
                    a1.onAutoJoinNewServer()
                end
            end)
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {a1.status}

    useEffect(
        function() -- Line: 94; upvalues: a1 (val), Constants (upval), u31 (val)
            if a1.status == Constants.QUEUED_STATE then
                u31.current = os.clock()
            end
        end,
        v5
    )

    local useEffect_2 = React.useEffect
    v5 = {a1.status, a1.queueTreatment, a1.followUserId, u43, u36}

    useEffect_2(
        function() -- Line: 100; upvalues: a1 (val), Constants (upval), u43 (val), u36 (val)
            if a1.status ~= Constants.QUEUED_STATE
                or a1.queueTreatment ~= Constants.AUTO_JOIN_TREATMENT
                or not (0 < a1.followUserId) then
                u36()
            else
                u43()
            end

            return u36
        end,
        v5
    )

    local useCallback_3 = React.useCallback
    v5 = {a1.isSubjectToChinaPolicies, a1.onShowConnectionHealth}
    local v6 = useCallback_3(
        function() -- Line: 114; upvalues: a1 (val), u13 (val), Constants (upval)
            if a1.isSubjectToChinaPolicies then
                return
            end

            local v1 = os.clock()

            if not (v1 - u13.current <= Constants.DOUBLE_TAP_WINDOW_SECONDS) then
                u13.current = v1
                return
            end

            a1.onShowConnectionHealth()

            u13.current = (-1 / 0)
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v7 = {a1.onJoinTheLine, u36}
    v4 = useCallback_4(
        function() -- Line: 127; upvalues: u36 (val), a1 (val), u31 (val)
            u36()
            a1.onJoinTheLine(if not u31.current then nil else math.floor(((os.clock()) - u31.current) * 1000))
        end,
        v7
    )
    local useCallback_5 = React.useCallback
    local v8 = {a1.onJoinNewServer}
    v5 = useCallback_5(
        function() -- Line: 134; upvalues: a1 (val), u31 (val)
            a1.onJoinNewServer(if not u31.current then nil else math.floor(((os.clock()) - u31.current) * 1000))
        end,
        v8
    )
    v7 = false

    if a1.status == Constants.QUEUED_STATE then
        v7 = a1.queueTreatment == Constants.JOIN_NEW_SERVER_TREATMENT
    end

    v8 = false

    if a1.status == Constants.QUEUED_STATE then
        v8 = false

        if a1.queueTreatment == Constants.AUTO_JOIN_TREATMENT then
            v8 = false

            if 0 < a1.followUserId then
                v8 = v3
            end
        end
    end

    local ratingDisplay = if not FFlagLoadingScreenRatingBadge then nil else a1.ratingDisplay
    local friendsServerIsFullJoiningNewServer = if a1.status ~= Constants.QUEUED_STATE then
        nil
    else
        if not (0 < a1.followUserId) then
            nil
        else
            if a1.queueTreatment == nil then
                nil
            else
                if not v3 then
                    v1.friendsServerIsFullWaitingToJoin
                else
                    v1.friendsServerIsFullJoiningNewServer
    local v9 = if not friendsServerIsFullJoiningNewServer then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-title-medium content-system-contrast",
                testId = "tilt-loading-screen-queue-description",
                LayoutOrder = if not ratingDisplay then 2 else 0,
                Text = friendsServerIsFullJoiningNewServer,
            }
        )
    local v10 = {
        Joining = v1.statusJoining,
        GameEnded = v1.statusGameEnded,
        HttpError = v1.statusHttpError,
    }
    local v11 = v10[a1.status]
    local v12 = if not a1.isSubjectToChinaPolicies then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-center content-system-contrast",
                LayoutOrder = if not ratingDisplay then 1 else -1,
                Text = v1.antiAddictionText,
            }
        )

    if a1.status ~= Constants.QUEUED_STATE then
        if not v11 then
            statusText = a1.statusText
            CoreScriptLocalization = CoreGui:FindFirstChild("CoreScriptLocalization")

            if CoreScriptLocalization then
                success, err = pcall(function()
                    -- Line: 35
                    -- upvalues: CoreScriptLocalization (val), LocalizationService (upval), CoreGui (upval)
                    -- upvalues: statusText (val)
                    return (CoreScriptLocalization:GetTranslator(LocalizationService.RobloxLocaleId)):Translate(CoreGui, statusText)
                end)
                statusQueued = if not success then statusText else err
            else
                statusQueued = statusText
            end
        else
            statusQueued = v11
        end
    elseif a1.queuePosition ~= nil then
        statusQueued = v1.statusQueued
    elseif not v11 then
        statusText = a1.statusText
        CoreScriptLocalization = CoreGui:FindFirstChild("CoreScriptLocalization")

        if CoreScriptLocalization then
            success, err = pcall(function()
                -- Line: 35
                -- upvalues: CoreScriptLocalization (val), LocalizationService (upval), CoreGui (upval)
                -- upvalues: statusText (val)
                return (CoreScriptLocalization:GetTranslator(LocalizationService.RobloxLocaleId)):Translate(CoreGui, statusText)
            end)
            statusQueued = if not success then statusText else err
        else
            statusQueued = statusText
        end
    else
        statusQueued = v11
    end

    local createElement_3 = React.createElement
    local v13 = {
        tag = "col align-x-center align-y-bottom gap-large size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge",
        testId = "tilt-loading-screen-status-panel",
        LayoutOrder = a1.LayoutOrder,
    }
    local v14 = {Policy = if not ratingDisplay then nil else v12}
    v14.QueueDescription = if not ratingDisplay then nil else v9
    v14.RatingBadge = if not ratingDisplay then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 5, tag = "col align-x-center size-full-0 auto-y"},
            {
                Slot = React.createElement(
                    RatingBadgeSlot,
                    {variant = "Bare", ratingDisplay = ratingDisplay}
                ),
            }
        )
    v14.Status = React.createElement(
        View,
        {
            testId = "tilt-loading-screen-status",
            LayoutOrder = if not ratingDisplay then 1 else 6,
            tag = {
                ["col align-x-center gap-small size-full-0 auto-y"] = true,
                ["padding-bottom-small"] = isPioneerLaunch(),
            },
            onActivated = v6,
            stateLayer = {affordance = Enums.StateLayerAffordance.None},
        },
        {
            Policy = if not ratingDisplay then v12 else nil,
            QueueDescription = if not ratingDisplay then v9 else nil,
            StatusText = if statusQueued == "" then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 3,
                        tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-center content-system-contrast",
                        Text = statusQueued,
                    }
                ),
        }
    )
    v14.Countdown = if not v3 then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "col align-x-center size-full-0 auto-y"},
            {
                ProgressBar = React.createElement(
                    Progress,
                    {
                        testId = "tilt-loading-screen-auto-join-progress",
                        shape = Enums.ProgressShape.Bar,
                        value = v2,
                    }
                ),
            }
        )
    v14.JoinNewServerAction = if not v7 then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = "col align-x-center gap-xsmall auto-xy"},
            {
                Description = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-body-medium content-system-contrast",
                        Text = v1.dontWantToWait,
                    }
                ),
                Button = React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        testId = "tilt-loading-screen-join-new-server",
                        onActivated = v5,
                        text = v1.joinNewServer,
                    }
                ),
            }
        )
    v14.JoinTheLineAction = if not v8 then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 4, tag = "col align-x-center gap-xsmall auto-xy"},
            {
                Description = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-body-medium content-system-contrast",
                        Text = v1.wantToJoinYourFriend,
                    }
                ),
                Button = React.createElement(
                    Button,
                    {
                        LayoutOrder = 2,
                        testId = "tilt-loading-screen-join-the-line",
                        onActivated = v4,
                        text = v1.joinTheLine,
                    }
                ),
            }
        )
    v14.RobloxWordmark = if not isPioneerLaunch() then
        nil
    else
        React.createElement(
            Footer,
            {
                textTestId = "tilt-loading-screen-pre-logo-text",
                wordmarkTestId = "tilt-loading-screen-roblox-wordmark",
                LayoutOrder = if not ratingDisplay then 5 else 7,
            }
        )

    return createElement_3(View, v13, v14)
end)