-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationMobile.PlayerListApp
-- Decompile time: 17.89 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Otter = require(CorePackages.Packages.Otter)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local useLayoutValues = PlayerList.Common.useLayoutValues
local Constants = PlayerList.Common.Constants
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Constants_2 = require(Modules.TopBar.Constants)
local u82 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local useTokens = require(CorePackages.Packages.Foundation).Hooks.useTokens
local Parent = script.Parent
local Parent_2 = Parent.Parent.Parent
local SetPlayerListVisibility = require(Parent_2.Actions.SetPlayerListVisibility)
local SetIsUsingGamepad = require(Parent_2.Actions.SetIsUsingGamepad)
local PlayerListDisplayContainer = require(Parent_2.Components.Container.PlayerListDisplayContainer)
local PlayerDropDown = require(Parent.PlayerDropDown)
local Connection = Parent_2.Components.Connection
local EventConnections = require(Connection.EventConnections)
local ContextActionsBinder = require(Connection.ContextActionsBinder)
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local FFlagPlayerListFixMobileScrolling = require(Parent_2.Flags.FFlagPlayerListFixMobileScrolling)
local u125 = {dampingRatio = 1, frequency = 4}

local function map(a1, a2, a3, a4, a5) -- Line: 58
    return (a1 - a2) * (a5 - a4) / (a3 - a2) + a4
end

local u131 = Roact.PureComponent:extend("PlayerListApp")

local function playerListSizeFromViewportSize(a1, a2, a3, a4)
    -- Line: 64
    -- upvalues: u82 (val), Constants_2 (val)
    -- types: a3: number?, a4: number?
    local v1 = math.min(a2.x, a2.y)
    local v2 = math.max(a2.x, a2.y)
    local v3 = (v1 - 320) * 60 / 55 + 270
    local v4 = (v2 - 480) * 46 / 190 + 434
    v3 = if not (v3 > 500) then math.clamp(v3, math.min(270, v1 - 24), 500) else a3
    v4 = if not (v4 > 600) then math.clamp(v4, math.min(434, v2 - 24), 600) else a4
    local v5 = a2.y < a2.x and v4 or v3
    local v6 = a2.x < a2.y and v4 or v3

    if u82 and a2.y < a2.x then
        v6 = v6 - (Constants_2.TopBarHeight * a1.state.UiScale - 24)
    end

    return UDim2.fromOffset(v5, v6)
end

local function shouldShowNeutralTeam(a1) -- Line: 109
    for i, v in ipairs(a1) do
        if v.Team == nil then
            return true
        end
    end

    return false
end

local function getTeamCount(a1, a2) -- Line: 118
    local v1 = {}
    local v2 = 0

    for k, v in pairs(a1) do
        if not v1[v.TeamColor.Number] then
            v1[v.TeamColor.Number] = true
            v2 = v2 + 1
        end
    end

    if v2 > 0 then
        for i, i2 in ipairs(a2) do
            if i2.Team == nil then
                if true then
                    v2 = v2 + 1
                end

                return v2
            end
        end

        if false then
            v2 = v2 + 1
        end
    end

    return v2
end

function u131.init(a1) -- Line: 133; upvalues: Signals (val), Display (val), Roact (val), Otter (val)
    a1.state = {visible = false}
    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 138; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)
    local v1, v2 = Roact.createBinding(0.5)
    a1.bodyTransparency = v1
    a1.updateBodyTransparency = v2
    a1.bodyTransparencyMotor = Otter.createSingleMotor(1)

    a1.bodyTransparencyMotor:onStep(function(a1_2) -- Line: 147; upvalues: a1 (val)
        a1.updateBodyTransparency(a1_2)

        local setLayerCollectorEnabled = a1.props.setLayerCollectorEnabled
        local isVisible = true

        if not (a1_2 < 0.99) then
            isVisible = a1.props.displayOptions.isVisible
        end

        setLayerCollectorEnabled(isVisible)
    end)

    a1.bodyTransparencyMotor:onComplete(function() -- Line: 151; upvalues: a1 (val)
        if not a1.props.displayOptions.isVisible then
            a1:setState({visible = false})
        end
    end)

    v1, v2 = Roact.createBinding(0)
    a1.bgTransparency = v1
    a1.updateBgTransparency = v2
    a1.bgTransparencyMotor = Otter.createSingleMotor(1)

    a1.bgTransparencyMotor:onStep(a1.updateBgTransparency)

    v1, v2 = Roact.createBinding(1)
    a1.frameScale = v1
    a1.updateFrameScale = v2
    a1.frameScaleMotor = Otter.createSingleMotor(0)

    a1.frameScaleMotor:onStep(function(a1_2) -- Line: 165; upvalues: a1 (val)
        a1.updateFrameScale(a1_2)
    end)

    a1.titleRef = Roact.createRef()
    a1.closeRef = Roact.createRef()
end

function u131:renderBodyChildren(a2, a3) -- Line: 173; upvalues: Roact (val), AppFonts (val), RobloxTranslator (val)
    local visible = self.state.visible
    local isDropDownVisible = self.props.isDropDownVisible
    local Size_1100 = self.props.tokens.Size.Size_1100
    local Size_500 = self.props.tokens.Size.Size_500
    local v1 = {
        UIScale = Roact.createElement(
            "UIScale",
            {Scale = self.frameScale}
        ),
        UICorner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 6)}
        ),
    }
    local createElement_3 = Roact.createElement
    local v2 = {
        Size = UDim2.new(1, 0, 0, Size_1100),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Font = AppFonts.default:getBold(),
        Visible = visible and not isDropDownVisible,
        TextSize = self.props.tokens.FontSize.FontSize_500,
        TextColor3 = Color3.fromRGB(240, 240, 240),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Text = RobloxTranslator:FormatByKey("InGame.PlayerList.Leaderboard"),
    }
    v2[Roact.Ref] = self.titleRef
    v1.TitleText = createElement_3("TextLabel", v2)
    local createElement_4 = Roact.createElement
    v2 = {
        Image = "rbxasset://textures/ui/InspectMenu/x.png",
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.fromOffset(Size_500, Size_500),
        Position = UDim2.fromOffset(Size_500 / 2, Size_500),
        BackgroundTransparency = 1,
        Visible = visible and not isDropDownVisible,
        ZIndex = 0,
    }
    v2[Roact.Ref] = self.closeRef

    v2[Roact.Event.Activated] = function() -- Line: 214; upvalues: self (val)
        self.props.setPlayerListVisible(false)
    end

    v1.CloseButton = createElement_4("ImageButton", v2)
    v1.ContentFrame = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutoLocalize = false,
            Position = UDim2.new(0.5, 0, 1, 0),
            AnchorPoint = Vector2.new(0.5, 1),
            Size = UDim2.new(1, 0, 1, -Size_1100),
            Visible = visible and not isDropDownVisible,
        },
        a3
    )

    return v1
end

function u131.render(a1)
    -- Line: 230
    -- upvalues: Roact (val), ContextActionsBinder (val), WithLayoutValues (val), Players (val), getTeamCount (val)
    -- upvalues: Constants_2 (val), PlayerListDisplayContainer (val), EventConnections (val)
    -- upvalues: FFlagPlayerListFixMobileScrolling (val), PlayerDropDown (val), u82 (val)
    -- upvalues: playerListSizeFromViewportSize (val)
    if not a1.state.visible then
        return Roact.createElement(ContextActionsBinder)
    end

    return WithLayoutValues(function()
        -- Line: 234
        -- upvalues: a1 (val), Players (upval), getTeamCount (upval), Constants_2 (upval), Roact (upval)
        -- upvalues: PlayerListDisplayContainer (upval), EventConnections (upval), ContextActionsBinder (upval)
        -- upvalues: FFlagPlayerListFixMobileScrolling (upval), PlayerDropDown (upval), u82 (upval)
        -- upvalues: playerListSizeFromViewportSize (upval)
        local EntrySizeX, v1, v2
        local layoutValues = a1.props.layoutValues

        if not layoutValues.IsTenFoot then
            EntrySizeX = layoutValues.EntryBaseSizeX + 4 * layoutValues.EntrySizeIncreasePerStat
            v1 = layoutValues.PlayerDropDownSizeXMobile + layoutValues.PlayerDropDownOffset
            v2 = layoutValues.ContainerPadding * 2 + v1

            if a1.props.screenSizeX - v2 < EntrySizeX then
                EntrySizeX = a1.props.screenSizeX - v2
            end
        else
            EntrySizeX = layoutValues.EntrySizeX
        end

        v1 = (1 / 0)
        v2 = false

        if 6 <= Players.MaxPlayers then
            v2 = Players.MaxPlayers <= 12
        end

        if v2 then
            v1 = Players.MaxPlayers * 26
                + getTeamCount(a1.props.teams, a1.props.players) * 20
        end

        local v3 = Constants_2.TopBarHeight * a1.state.UiScale
        local v4 = {}

        if a1.state.visible then
            v4.PlayerScrollList = Roact.createElement(
                PlayerListDisplayContainer,
                {
                    screenSizeY = a1.props.screenSizeY,
                    entrySize = EntrySizeX,
                    isVisible = a1.props.displayOptions.isVisible,
                }
            )
        end

        v4.EventConnections = Roact.createElement(EventConnections)
        v4.ContextActionsBindings = Roact.createElement(ContextActionsBinder)
        local createElement_2 = Roact.createElement
        local v5 = {
            Active = a1.props.displayOptions.isVisible,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = Color3.fromRGB(17, 18, 20),
            BackgroundTransparency = a1.bgTransparency,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            AutoLocalize = false,
            AutoButtonColor = false,
            Selectable = not FFlagPlayerListFixMobileScrolling,
            Image = "",
        }

        v5[Roact.Event.Activated] = function() -- Line: 285; upvalues: a1 (upval)
            a1.props.setPlayerListVisible(false)
        end

        local v6 = {
            PlayerDropDown = Roact.createElement(
                PlayerDropDown,
                {contentsVisible = true, selectedPlayer = a1.props.dropDownPlayer}
            ),
        }
        v6.BodyPadding = if not u82
            or not (a1.props.screenSizeY < a1.props.screenSizeX) then
            nil
        else
            Roact.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, v3)}
            )
        v6.BodyBackground = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = playerListSizeFromViewportSize(a1, Vector2.new(a1.props.screenSizeX, a1.props.screenSizeY), layoutValues.PlayerListSizeMin, layoutValues.PlayerListSizeMax),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundColor3 = Color3.fromRGB(17, 18, 20),
                BackgroundTransparency = a1.bodyTransparency,
                BorderColor3 = Color3.fromRGB(0, 0, 0),
            },
            a1:renderBodyChildren(v1, v4)
        )

        return createElement_2("ImageButton", v5, v6)
    end)
end

function u131.didMount(a1) -- Line: 318
    a1.props.setLayerCollectorEnabled(false)
    a1:setState({visible = a1.props.displayOptions.isVisible})
end

function u131.willUnmount(a1) -- Line: 325
    a1.props.setLayerCollectorEnabled(true)

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

function u131.didUpdate(a1, a2, a3)
    -- Line: 332
    -- upvalues: GuiService (val), Constants (val), UserInputService (val), Otter (val), u125 (val)
    local isVisible = a1.props.displayOptions.isVisible
    local isDropDownVisible = a1.props.isDropDownVisible

    if isVisible ~= a2.displayOptions.isVisible then
        GuiService:SetMenuIsOpen(isVisible, Constants.PLAYER_LIST_MENU)
    end

    if isVisible then
        a1:setState({visible = true})
    end

    if isVisible ~= a2.displayOptions.isVisible and isVisible then
        a1.props.setIsUsingGamepad(UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil)
    end

    a1.bgTransparencyMotor:setGoal((Otter.spring(if isDropDownVisible then 0.7 else if not isVisible then 1 else 0.7, u125)))

    local v1 = isDropDownVisible and isVisible
    local v2 = 1.25

    if v1 then
        v2 = 0.95
    elseif isVisible then
        v2 = 1
    end

    a1.frameScaleMotor:setGoal((Otter.spring(v2, u125)))

    local v3 = 1

    if v1 then
        v3 = 0.8 * a1.props.preferredTransparency
    elseif isVisible then
        v3 = 0.2 * a1.props.preferredTransparency
    end

    a1.bodyTransparencyMotor:setGoal((Otter.spring(v3, u125)))
end

return RoactRodux.connect(
    function(a1) -- Line: 376
        return {
            isDropDownVisible = a1.playerDropDown.isVisible,
            screenSizeX = a1.screenSize.X,
            screenSizeY = a1.screenSize.Y,
            preferredTransparency = a1.settings.preferredTransparency,
            displayOptions = a1.displayOptions,
            players = a1.players,
            playerStats = a1.playerStats,
            playerIconInfo = a1.playerIconInfo,
            playerRelationship = a1.playerRelationship,
            gameStats = a1.gameStats,
            teams = a1.teams,
        }
    end,
    function(a1) -- Line: 396; upvalues: SetPlayerListVisibility (val), SetIsUsingGamepad (val)
        return {
            setPlayerListVisible = function(a1_2) -- Line: 398; upvalues: a1 (val), SetPlayerListVisibility (upval)
                return a1(SetPlayerListVisibility(a1_2))
            end,
            setIsUsingGamepad = function(a1_2) -- Line: 401; upvalues: a1 (val), SetIsUsingGamepad (upval)
                return a1(SetIsUsingGamepad(a1_2))
            end,
        }
    end
)(function(a1) -- Line: 407; upvalues: useLayoutValues (val), useTokens (val), Roact (val), u131 (val), Cryo (val)
    return Roact.createElement(
        u131,
        Cryo.Dictionary.join(
            a1,
            {layoutValues = useLayoutValues(), tokens = useTokens()}
        )
    )
end)