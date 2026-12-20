-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Components.ServerStatus
-- Decompile time: 32.10 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local CoreGui = game:GetService("CoreGui")
local ExperienceService = game:GetService("ExperienceService")
local GuiService = game:GetService("GuiService")
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)
local PlaceLauncherState = require(ProgressLoading.Enums.PlaceLauncherState)
local getLoadingScreenStore = require(ProgressLoading.Stores.getLoadingScreenStore)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local EngineFeature = game:GetEngineFeature("QueuePositionEnabled")
local FFlagEnableLuaAppsFollowUserId = (require(Parent.SharedFlags)).FFlagEnableLuaAppsFollowUserId
local u67 = game:GetEngineFeature("ExperienceServiceFollowUserIdEnabled") and FFlagEnableLuaAppsFollowUserId

local function getStoreJoinState(a1) -- Line: 30; upvalues: getLoadingScreenStore (val)
    local v1 = getLoadingScreenStore(a1)

    if a1 and v1 and v1.getJoinState then
        return v1.getJoinState(a1)
    end

    return ""
end

local function getStoreServerStatusText(a1) -- Line: 38; upvalues: getLoadingScreenStore (val)
    local v1 = getLoadingScreenStore(a1)

    if a1 and v1 and v1.getServerStatusText then
        return v1.getServerStatusText(a1)
    end

    return ""
end

return React.memo(function(a1)
    -- Line: 55
    -- upvalues: useTokens (val), useLocalization (val), React (val), GuiService (val), SignalsReact (val)
    -- upvalues: getStoreJoinState (val), getStoreServerStatusText (val), PlaceLauncherState (val)
    -- upvalues: LoadingScreenTelemetry (val), u67 (val), ExperienceService (val), EngineFeature (val), Foundation (val)
    -- upvalues: normalizeFontFace (val), CoreGui (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        queuedDescription = "InGame.ConnectionError.Description.FriendsServerIsFullWaitingToJoin",
        dontWantToWait = "InGame.ConnectionError.Description.DontWantToWait",
        joinNewServer = "InGame.ConnectionError.Action.JoinNewServer",
    })
    local u9 = React.useRef(0)
    local u13 = React.useRef((1 / 0))
    local u18 = React.useCallback(
        function() -- Line: 65; upvalues: u9 (val), u13 (val), GuiService (upval)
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
    local v3 = {a1.isSubjectToChinaPolicies, u18}
    local v4 = useCallback_2(
        function() -- Line: 80; upvalues: a1 (val), u18 (val)
            if not a1.isSubjectToChinaPolicies then
                u18()
            end
        end,
        v3
    )
    local u29 = SignalsReact.useSignalState(getStoreJoinState)
    v3 = SignalsReact.useSignalBinding(getStoreServerStatusText)
    local u37 = React.useRef(nil)
    local v5 = {u29}

    React.useEffect(
        function() -- Line: 90; upvalues: u29 (val), PlaceLauncherState (upval), u37 (val)
            if u29 == PlaceLauncherState.Queued then
                u37.current = os.clock()
            end
        end,
        v5
    )

    local useCallback_3 = React.useCallback
    v5 = {a1.placeId, a1.universeId}
    local v6 = useCallback_3(
        function()
            -- Line: 96
            -- upvalues: u37 (val), LoadingScreenTelemetry (upval), u67 (upval), ExperienceService (upval), a1 (val)
            -- upvalues: EngineFeature (upval)
            local v1 = if not u37.current then
                nil
            else
                math.floor(((os.clock()) - u37.current) * 1000)
            LoadingScreenTelemetry.logQueuedStateButtonClick({
                buttonName = "JoinNewServer",
                joinTargetUserId = if not u67 then nil else ExperienceService:GetFollowUserId(),
                placeId = a1.placeId,
                positionInQueue = if not EngineFeature then nil else ExperienceService:GetQueuePosition(),
                timeElapsedMs = v1,
                universeId = a1.universeId,
            })

            ExperienceService:LaunchExperience({placeId = a1.placeId})
        end,
        v5
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v7 = {
        AutoLocalize = true,
        tag = "col align-x-center align-y-bottom gap-xxlarge",
        AnchorPoint = a1.anchorPoint,
        Position = a1.position,
        Size = a1.size,
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v9 = {
        AutoLocalize = true,
        LayoutOrder = 1,
        tag = "col align-x-center align-y-bottom gap-xsmall auto-xy",
        onActivated = v4,
    }
    v9.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v8.ServerStatusContainer = createElement_2(
        View_2,
        v9,
        {
            QueuedDescriptionText = if u29 ~= PlaceLauncherState.Queued
                or not u67 or not (0 < (ExperienceService:GetFollowUserId())) then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-title-medium content-system-contrast",
                        Text = v2.queuedDescription,
                    }
                ),
            ServerStatusText = React.createElement(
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
                    FontFace = normalizeFontFace(v1.Typography.TitleMedium.Font),
                    TextSize = v1.Typography.TitleMedium.FontSize,
                    TextColor3 = v1.Color.System.Contrast.Color3,
                    Text = v3,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    RootLocalizationTable = CoreGui:FindFirstChild("CoreScriptLocalization"),
                }
            ),
        }
    )
    v8.ActionContainer = if u29 ~= PlaceLauncherState.Queued then
        nil
    else
        React.createElement(
            Foundation.View,
            {LayoutOrder = 2, tag = "col align-x-center align-y-bottom gap-xsmall auto-xy"},
            {
                ActionButtonDescriptionText = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-body-medium content-system-contrast",
                        Text = v2.dontWantToWait,
                    }
                ),
                ActionButton = React.createElement(
                    Foundation.Button,
                    {LayoutOrder = 2, onActivated = v6, text = v2.joinNewServer}
                ),
            }
        )

    return createElement(View, v7, v8)
end)