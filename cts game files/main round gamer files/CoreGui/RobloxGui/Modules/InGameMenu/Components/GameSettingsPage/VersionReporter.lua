-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.VersionReporter
-- Decompile time: 10.93 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterPlayer = game:GetService("StarterPlayer")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Skeleton = (require(CorePackages.Packages.Foundation)).Skeleton
local PlayerPermissionsModule = require(CoreGui.RobloxGui.Modules.PlayerPermissionsModule)
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local Divider = require(Parent.Components.Divider)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local withLocalization = require(Parent.Localization.withLocalization)
local EngineFeature = game:GetEngineFeature("CoreScriptVersionEnabled")
local GetFFlagNewEventIngestPlayerScriptsDimensions = require(RobloxGui.Modules.Flags.GetFFlagNewEventIngestPlayerScriptsDimensions)
local GetFFlagRemoveAssetVersionEndpoint = require(RobloxGui.Modules.Flags.GetFFlagRemoveAssetVersionEndpoint)
local v1 = Roact.PureComponent:extend("VersionReporter")
v1.validateProps = t.strictInterface({LayoutOrder = t.integer})

local function inferPlayerScriptStatus(a1)
    -- Line: 46
    -- upvalues: Constants (val), RbxAnalyticsService (val), GetFFlagNewEventIngestPlayerScriptsDimensions (val)
    local Default
    local PlayerScriptsLoader = a1:FindFirstChild("PlayerScriptsLoader")
    local PlayerModule = a1:FindFirstChild("PlayerModule")

    if PlayerScriptsLoader == nil or PlayerModule == nil then
        local CameraScript = a1:FindFirstChild("CameraScript")
        local ControlScript = a1:FindFirstChild("ControlScript")
        Default = if CameraScript ~= nil then
            Constants.PlayerScriptStatusStrings.CustomOld
        else
            if ControlScript == nil then
                Constants.PlayerScriptStatusStrings.Custom
            else
                Constants.PlayerScriptStatusStrings.CustomOld
    else
        Default = if PlayerModule.Archivable then
            Constants.PlayerScriptStatusStrings.PossiblyCustom
        else
            if PlayerScriptsLoader.Archivable then
                Constants.PlayerScriptStatusStrings.PossiblyCustom
            else
                Constants.PlayerScriptStatusStrings.Default
    end

    RbxAnalyticsService:SetRBXEventStream(
        Constants.AnalyticsTargetName,
        "player_scripts_status",
        "player_scripts_status_action",
        {
            defaultPlayerScripts = Default == Constants.PlayerScriptStatusStrings.Default,
            placeID = tostring(game.PlaceId),
            rawValue = if not GetFFlagNewEventIngestPlayerScriptsDimensions() then nil else Default,
            context = if not GetFFlagNewEventIngestPlayerScriptsDimensions() then nil else "IGMv2",
        }
    )

    return Default
end

function v1.init(a1)
    -- Line: 82
    -- upvalues: StarterPlayer (val), inferPlayerScriptStatus (val), ContentProvider (val), RunService (val)
    -- upvalues: EngineFeature (val)
    local v1 = "PlayerScript Status: Unknown"
    local StarterPlayerScripts = StarterPlayer:FindFirstChild("StarterPlayerScripts")

    if not StarterPlayerScripts then
        a1.playerScriptsAddedConnection = StarterPlayer.ChildAdded:Connect(function(a1_2)
            -- Line: 88
            -- upvalues: a1 (val), inferPlayerScriptStatus (upval)
            if a1_2.Name == "StarterPlayerScripts" then
                a1.playerScriptsAddedConnection:Disconnect()

                a1.playerScriptsAddedConnection = nil
                a1:setState({playerScriptStatus = inferPlayerScriptStatus(a1_2)})
            end
        end)
    else
        v1 = inferPlayerScriptStatus(StarterPlayerScripts)
    end

    local v2 = {
        isAdmin = false,
        baseUrl = ContentProvider.BaseUrl,
        clientVersion = RunService:GetRobloxVersion(),
        placeVersion = game.PlaceVersion,
        playerScriptStatus = v1,
    }
    v2.coreScriptVersion = EngineFeature and RunService:GetCoreScriptVersion() or nil

    a1:setState(v2)
end

function v1.render(a1)
    -- Line: 111
    -- upvalues: withLocalization (val), EngineFeature (val), RunService (val), Roact (val), ThemedTextLabel (val)
    -- upvalues: Skeleton (val), Divider (val), ExternalEventConnection (val)
    local u4 = a1.state.serverVersion ~= nil
    local v1 = a1.state.latestPlaceVersion ~= nil
    local u17 = not a1.state.baseUrl:find("www.roblox.com")
    local isAdmin = u17

    if not isAdmin then
        isAdmin = a1.state.isAdmin
    end

    local v2 = {
        clientVersion = {
            "CoreScripts.InGameMenu.GameSettings.ClientVersion",
            CLIENT_VERSION = a1.state.clientVersion,
        },
    }
    v2.serverVersion = {
        "CoreScripts.InGameMenu.GameSettings.ServerVersion",
        SERVER_VERSION = a1.state.serverVersion,
    }
    v2.placeVersion = {
        if not v1 then
            "CoreScripts.InGameMenu.GameSettings.PlaceVersion"
        else
            "CoreScripts.InGameMenu.GameSettings.PlaceVersionWithLatest",
        PLACE_VERSION = a1.state.placeVersion,
        LATEST_PLACE_VERSION = a1.state.latestPlaceVersion,
    }
    v2.coreScriptVersion = EngineFeature
        and {
            "CoreScripts.InGameMenu.GameSettings.ClientCoreScriptVersion",
            CLIENT_CORESCRIPT_VERSION = a1.state.coreScriptVersion,
        }
        or nil

    return withLocalization(v2)(function(a1_2)
        -- Line: 136
        -- upvalues: RunService (upval), Roact (upval), a1 (val), ThemedTextLabel (upval), u4 (val), Skeleton (upval)
        -- upvalues: u17 (val), isAdmin (val), Divider (upval), EngineFeature (upval), ExternalEventConnection (upval)
        local clientVersion = a1_2.clientVersion
        local success, err = pcall(function() -- Line: 139; upvalues: RunService (upval)
            return RunService.ClientGitHash
        end)

        if success then
            clientVersion = string.format("%s (%.6s)", clientVersion, err)
        end

        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 80),
            LayoutOrder = a1.props.LayoutOrder,
        }
        local v2 = {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 14),
                    PaddingLeft = UDim.new(0, 24),
                    PaddingBottom = UDim.new(0, 14),
                }
            ),
        }
        v2.Layout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10)}
        )
        v2.ClientVersion = Roact.createElement(
            ThemedTextLabel,
            {
                themeKey = "TextDefault",
                fontKey = "Footer",
                LayoutOrder = 1,
                Text = clientVersion,
                Size = UDim2.new(1, -24, 0, 14),
            }
        )
        local createElement_5 = Roact.createElement
        local v3 = {
            themeKey = "TextDefault",
            fontKey = "Footer",
            LayoutOrder = 2,
            Text = u4 and a1_2.serverVersion or "",
            Size = UDim2.new(1, -24, 0, 14),
        }
        local v4 = {
            not u4 and Roact.createElement(
                Skeleton,
                {Size = UDim2.new(1, 0, 1, 0)}
            ),
        }
        v2.ServerVersion = createElement_5(ThemedTextLabel, v3, v4)
        v2.PlaceVersion = Roact.createElement(
            ThemedTextLabel,
            {
                themeKey = "TextDefault",
                fontKey = "Footer",
                LayoutOrder = 3,
                Text = a1_2.placeVersion,
                Size = UDim2.new(1, -24, 0, 14),
            }
        )
        v2.Divider = if u17 then
            Roact.createElement(
                Divider,
                {LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 1)}
            )
        else
            isAdmin
                and Roact.createElement(
                    Divider,
                    {LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 1)}
                )
        v2.PlayerScriptStatus = isAdmin
            and Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextDefault",
                    fontKey = "Footer",
                    LayoutOrder = 5,
                    Text = a1.state.playerScriptStatus,
                    Size = UDim2.new(1, -24, 0, 14),
                }
            )
        v2.Environment = u17
            and Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextDefault",
                    fontKey = "Footer",
                    LayoutOrder = 6,
                    Text = ("Base URL: %s"):format(a1.state.baseUrl),
                    Size = UDim2.new(1, -24, 0, 14),
                }
            )
        v2.Divider2 = EngineFeature
            and Roact.createElement(
                Divider,
                {LayoutOrder = 7, Size = UDim2.new(1, 0, 0, 1)}
            )
        v2.CoreScriptVersion = EngineFeature
            and Roact.createElement(
                ThemedTextLabel,
                {
                    themeKey = "TextDefault",
                    fontKey = "Footer",
                    LayoutOrder = 8,
                    Text = a1_2.coreScriptVersion,
                    Size = UDim2.new(1, -24, 0, 14),
                }
            )
        v2.VersionWatcher = Roact.createElement(
            ExternalEventConnection,
            {
                event = game:GetPropertyChangedSignal("PlaceVersion"),
                callback = function() -- Line: 217; upvalues: a1 (upval)
                    a1:setState({placeVersion = game.PlaceVersion})
                end,
            }
        )

        return createElement("Frame", v1, v2)
    end)
end

function v1.didMount(a1)
    -- Line: 227
    -- upvalues: RobloxReplicatedStorage (val), GetFFlagRemoveAssetVersionEndpoint (val), HttpRbxApiService (val)
    -- upvalues: HttpService (val), PlayerPermissionsModule (val), Players (val)
    a1.mounted = true
    coroutine.wrap(function() -- Line: 230; upvalues: RobloxReplicatedStorage (upval), a1 (val)
        local v1 = RobloxReplicatedStorage:WaitForChild("GetServerVersion", (1 / 0)):InvokeServer()

        if a1.mounted then
            a1:setState({serverVersion = v1})
        end
    end)()

    if not GetFFlagRemoveAssetVersionEndpoint() then
        coroutine.wrap(function() -- Line: 244; upvalues: HttpRbxApiService (upval), HttpService (upval), a1 (val)
            pcall(function() -- Line: 245; upvalues: HttpRbxApiService (upval), HttpService (upval), a1 (upval)
                local Async = HttpRbxApiService:GetAsync((string.format("assets/%d/versions", game.PlaceId)))
                local VersionNumber = (HttpService:JSONDecode(Async))[1].VersionNumber

                if a1.mounted then
                    a1:setState({latestPlaceVersion = VersionNumber})
                end
            end)
        end)()
    end

    coroutine.wrap(function() -- Line: 259; upvalues: PlayerPermissionsModule (upval), Players (upval), a1 (val)
        local v1 = PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)

        if a1.mounted then
            a1:setState({isAdmin = v1})
        end
    end)()
end

function v1.willUnmount(a1) -- Line: 270
    a1.mounted = false

    if a1.playerScriptsAddedConnection then
        a1.playerScriptsAddedConnection:Disconnect()
    end
end

return v1