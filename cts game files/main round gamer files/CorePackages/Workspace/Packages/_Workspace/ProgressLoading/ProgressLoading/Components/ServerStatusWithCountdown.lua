-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Components.ServerStatusWithCountdown
-- Decompile time: 31.72 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local CoreGui = game:GetService("CoreGui")
local ExperienceService = game:GetService("ExperienceService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)
local PlaceLauncherState = require(ProgressLoading.Enums.PlaceLauncherState)
local getLoadingScreenStore = require(ProgressLoading.Stores.getLoadingScreenStore)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local EngineFeature = game:GetEngineFeature("QueuePositionEnabled")
local SharedFlags = require(Parent.SharedFlags)
local FIntAutoJoinNewServerTimeMs = SharedFlags.FIntAutoJoinNewServerTimeMs
local FFlagEnableLuaAppsFollowUserId = SharedFlags.FFlagEnableLuaAppsFollowUserId
local u69 = game:GetEngineFeature("ExperienceServiceFollowUserIdEnabled") and FFlagEnableLuaAppsFollowUserId
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local function getStoreJoinState(a1) -- Line: 35; upvalues: getLoadingScreenStore (val)
    local v1 = getLoadingScreenStore(a1)

    if a1 and v1 and v1.getJoinState then
        return v1.getJoinState(a1)
    end

    return ""
end

local function getStoreServerStatusText(a1) -- Line: 43; upvalues: getLoadingScreenStore (val)
    local v1 = getLoadingScreenStore(a1)

    if a1 and v1 and v1.getServerStatusText then
        return v1.getServerStatusText(a1)
    end

    return ""
end

return React.memo(function(a1)
    -- Line: 60
    -- upvalues: useTokens (val), useLocalization (val), React (val), GuiService (val), SignalsReact (val)
    -- upvalues: getStoreJoinState (val), getStoreServerStatusText (val), FIntAutoJoinNewServerTimeMs (val)
    -- upvalues: RunService (val), ExperienceService (val), PlaceLauncherState (val), u69 (val)
    -- upvalues: LoadingScreenTelemetry (val), EngineFeature (val), Foundation (val), normalizeFontFace (val)
    -- upvalues: CoreGui (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useLocalization({
        friendsServerIsFullJoiningNewServer = "InGame.ConnectionError.Description.FriendsServerIsFullJoiningNewServer",
        friendsServerIsFullWaitingToJoin = "InGame.ConnectionError.Description.FriendsServerIsFullWaitingToJoin",
        joinTheLine = "InGame.ConnectionError.Action.JoinTheLine",
        wantToJoinYourFriend = "InGame.ConnectionError.Description.WantToJoinYourFriend",
    })
    local u9 = React.useRef(0)
    local u13 = React.useRef((1 / 0))
    local u18 = React.useCallback(
        function() -- Line: 71; upvalues: u9 (val), u13 (val), GuiService (upval)
            if u9.current == 0 then
                u9.current = 1
                u13.current = tick()

                return
            end

            if tick() - u13.current <= 0.5 then
                GuiService:ShowStatsBasedOnInputString("ConnectionHealth")
            end

            u9.current = 0
            u13.current = (1 / 0)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.isSubjectToChinaPolicies, u18}
    local v5 = useCallback_2(
        function() -- Line: 86; upvalues: a1 (val), u18 (val)
            if not a1.isSubjectToChinaPolicies then
                u18()
            end
        end,
        v4
    )
    local u29 = SignalsReact.useSignalState(getStoreJoinState)
    v4 = SignalsReact.useSignalBinding(getStoreServerStatusText)
    local v6, u38 = React.useBinding(0)
    local u42 = React.useRef(nil)
    local v7, u47 = React.useState(false)
    local u51 = React.useRef(nil)
    local u56 = React.useCallback(
        function() -- Line: 101; upvalues: u47 (val), u51 (val)
            u47(false)

            if u51.current then
                u51.current:Disconnect()

                u51.current = nil
            end
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v8 = {a1.placeId}
    local u62 = useCallback_4(
        function()
            -- Line: 109
            -- upvalues: u51 (val), u47 (val), FIntAutoJoinNewServerTimeMs (upval), RunService (upval), u38 (val)
            -- upvalues: ExperienceService (upval), a1 (val)
            if u51.current then
                return
            end

            u47(true)

            local u6 = os.clock()
            local u8 = FIntAutoJoinNewServerTimeMs / 1000
            u51.current = RunService.Heartbeat:Connect(function()
                -- Line: 119
                -- upvalues: u6 (val), u8 (val), u38 (upval), ExperienceService (upval), a1 (upval), u51 (upval)
                local v1 = math.clamp((os.clock() - u6) / u8 * 100, 0, 100)
                u38(v1)

                if v1 >= 100 then
                    ExperienceService:LaunchExperience({placeId = a1.placeId})

                    if u51.current then
                        u51.current:Disconnect()

                        u51.current = nil
                    end
                end
            end)
        end,
        v8
    )
    local v9 = {u29}

    React.useEffect(
        function() -- Line: 133; upvalues: u29 (val), PlaceLauncherState (upval), u42 (val)
            if u29 == PlaceLauncherState.Queued then
                u42.current = os.clock()
            end
        end,
        v9
    )

    v9 = {u29, u62, u56}
    React.useEffect(
        function()
            -- Line: 139
            -- upvalues: u29 (val), PlaceLauncherState (upval), u69 (upval), ExperienceService (upval), u62 (val)
            -- upvalues: u56 (val)
            if u29 ~= PlaceLauncherState.Queued
                or not u69
                or not (0 < (ExperienceService:GetFollowUserId())) then
                u56()
            else
                u62()
            end

            return function() -- Line: 150; upvalues: u56 (upval)
                u56()
            end
        end,
        v9
    )

    local useCallback_5 = React.useCallback
    v9 = {a1.placeId, a1.universeId, u56}
    local v10 = useCallback_5(
        function()
            -- Line: 155
            -- upvalues: u56 (val), u42 (val), LoadingScreenTelemetry (upval), u69 (upval), ExperienceService (upval)
            -- upvalues: a1 (val), EngineFeature (upval)
            u56()

            local v1 = if not u42.current then
                nil
            else
                math.floor(((os.clock()) - u42.current) * 1000)
            LoadingScreenTelemetry.logQueuedStateButtonClick({
                buttonName = "JoinTheLine",
                joinTargetUserId = if not u69 then nil else ExperienceService:GetFollowUserId(),
                placeId = a1.placeId,
                positionInQueue = if not EngineFeature then nil else ExperienceService:GetQueuePosition(),
                timeElapsedMs = v1,
                universeId = a1.universeId,
            })
        end,
        v9
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v11 = {
        AutoLocalize = true,
        tag = "col align-x-center align-y-bottom gap-xxlarge",
        AnchorPoint = a1.anchorPoint,
        Position = a1.position,
        Size = a1.size,
    }
    local v12 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v13 = {
        AutoLocalize = true,
        LayoutOrder = 1,
        tag = "col align-x-center align-y-bottom gap-xsmall auto-xy",
        onActivated = v5,
    }
    v13.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    local v14 = {}

    if u29 ~= PlaceLauncherState.Queued
        or not u69
        or not (0 < (ExperienceService:GetFollowUserId())) then
        v1 = nil
    else
        local createElement_3 = React.createElement
        local Text = Foundation.Text
        local v15 = {LayoutOrder = 1, tag = "auto-xy text-title-medium content-system-contrast"}
        local friendsServerIsFullJoiningNewServer = if not v7 then
            v3.friendsServerIsFullWaitingToJoin
        else
            v3.friendsServerIsFullJoiningNewServer
        v15.Text = friendsServerIsFullJoiningNewServer
        v1 = createElement_3(Text, v15)
    end

    v14.QueuedDescriptionText = v1
    v14.ServerStatusText = React.createElement(
        "TextLabel",
        {
            AutoLocalize = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            TextWrapped = true,
            TextScaled = false,
            TextStrokeTransparency = 1,
            ZIndex = 2,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
            FontFace = normalizeFontFace(v2.Typography.TitleMedium.Font),
            TextSize = v2.Typography.TitleMedium.FontSize,
            TextColor3 = v2.Color.System.Contrast.Color3,
            Text = v4,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            RootLocalizationTable = CoreGui:FindFirstChild("CoreScriptLocalization"),
        }
    )
    v12.ServerStatusContainer = createElement_2(View_2, v13, v14)
    v12.ProgressBarContainer = if not v7 then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                LayoutOrder = 2,
                tag = "col align-x-center align-y-bottom gap-xsmall size-full-0 auto-y",
                sizeConstraint = {MaxSize = Vector2.new(277, (1 / 0))},
            },
            {
                ProgressBar = React.createElement(
                    Foundation.Progress,
                    {shape = Foundation.Enums.ProgressShape.Bar, value = v6}
                ),
            }
        )
    v12.ActionContainer = if u29 ~= PlaceLauncherState.Queued
        or not v7 or not u69 or not (0 < (ExperienceService:GetFollowUserId())) then
        nil
    else
        React.createElement(
            Foundation.View,
            {LayoutOrder = 3, tag = "col align-x-center align-y-bottom gap-xsmall auto-xy"},
            {
                ActionButtonDescriptionText = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-body-medium content-system-contrast",
                        Text = v3.wantToJoinYourFriend,
                    }
                ),
                ActionButton = React.createElement(
                    Foundation.Button,
                    {LayoutOrder = 2, onActivated = v10, text = v3.joinTheLine}
                ),
            }
        )

    return createElement(View, v11, v12)
end)