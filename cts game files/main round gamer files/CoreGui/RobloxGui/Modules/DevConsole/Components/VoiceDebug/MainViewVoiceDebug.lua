-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.MainViewVoiceDebug
-- Decompile time: 42.02 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Actions = script.Parent.Parent.Parent.Actions
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local LineGraph = require(Components.LineGraph)
local Sparkline = require(Components.Sparkline)
local MainViewConnectivityPanel = require(script.Parent.MainViewConnectivityPanel)
local MainViewSubscriptionsPanel = require(script.Parent.MainViewSubscriptionsPanel)
local MainViewRemoteOperationsPanel = require(script.Parent.MainViewRemoteOperationsPanel)
local MainViewClientOperationQueuePanel = require(script.Parent.MainViewClientOperationQueuePanel)
local CollapsibleSection = require(script.Parent.CollapsibleSection)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local LineGraphHeight = Constants.GeneralFormatting.LineGraphHeight
local UtilAndTab = require(Components.UtilAndTab)
local u67 = {
    rttMs = true,
    incomingBitrateKbps = true,
    outgoingBitrateKbps = true,
    incomingJitterMs = true,
    outgoingJitterMs = true,
    jitterBufferDelayMs = true,
    incomingLossPercent = true,
    outgoingLossPercent = true,
}
local u68 = {"Connection", "Incoming", "Outgoing"}
local convertTimeStamp = require(script.Parent.Parent.Parent.Util.convertTimeStamp)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugFieldDisplayOrder = require(script.Parent.VoiceDebugFieldDisplayOrder)
local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.GetFFlagVoiceDebugConsoleV2)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local InfoBanner = require(Components.InfoBanner)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugRoleConnectivity = require(script.Parent.VoiceDebugRoleConnectivity)
local VoiceDebugRoleSubscriptions = require(script.Parent.VoiceDebugRoleSubscriptions)
local VoiceDebugRoleMessageLog = require(script.Parent.VoiceDebugRoleMessageLog)
local VoiceDebugRoleClientActivity = require(script.Parent.VoiceDebugRoleClientActivity)
local VoiceDebugRoleSwitcher = require(script.Parent.VoiceDebugRoleSwitcher)
local FreezeToggle = require(script.Parent.FreezeToggle)
local VoiceSourceToggle = require(script.Parent.VoiceSourceToggle)
local u173 = {
    totalConcealmentEvents = true,
    lastPublisherAudioLevelDbov = true,
    lastSubscriberAudioLevelDbov = true,
}
local u176 = table.clone(VoiceDebugFieldDisplayOrder)

for i, j in {
    "incomingBitrateKbps",
    "outgoingBitrateKbps",
    "outgoingCodec",
    "incomingLossPercent",
    "totalConcealmentEvents",
    "lastPublisherAudioLevelDbov",
    "lastSubscriberAudioLevelDbov",
} do
    table.insert(u176, j)
end

table.insert(u176, table.find(u176, "incomingLossPercent") + 1, "outgoingLossPercent")

local function getX(a1) -- Line: 127
    return a1.time
end

local function getY(a1) -- Line: 131
    return a1.value
end

local function makeStringFormatY(a1) -- Line: 135; upvalues: VoiceDebugFieldMeta (val); types: a1: string
    local unit = VoiceDebugFieldMeta[a1]

    if unit then
        unit = VoiceDebugFieldMeta[a1].unit
    end

    return function(a1) -- Line: 137; upvalues: unit (val)
        if unit then
            return string.format("%.1f %s", a1, unit)
        end

        return string.format("%.1f", a1)
    end
end

local function getFieldSeverity(a1, a2) -- Line: 145; upvalues: VoiceDebugFieldMeta (val); types: a1: string
    return VoiceDebugFieldMeta.getFieldSeverity(a1, a2)
end

local function severityColor(a1, a2) -- Line: 149; upvalues: Constants (val); types: a2: userdata
    if a1 == "error" then
        return Constants.Color.ErrorRed
    end

    if a1 == "warn" then
        return Constants.Color.WarningYellow
    end

    if a1 == "ok" then
        return Constants.Color.HoverGreen
    end

    return a2
end

local function formatNumber(a1, a2) -- Line: 160; upvalues: u67 (val); types: a1: string, a2: number
    if u67[a1] then
        return string.format("%.2f", a2)
    end

    return (tostring(a2))
end

local function formatValue(a1, a2) -- Line: 167; upvalues: VoiceDebugFieldMeta (val), u67 (val); types: a1: string
    if a2 == nil then
        return "—"
    end

    local v1 = VoiceDebugFieldMeta[a1]
    local unit = v1 and v1.unit
    local v2 = if not u67[a1] then tostring(a2) else string.format("%.2f", a2)

    if unit then
        return string.format("%s %s", v2, unit)
    end

    return v2
end

local function formatCardSubCaption(a1, a2) -- Line: 180; types: a2: string?
    local v1 = a1 and string.format("%.1f", a1.max) or "—"

    if a2 then
        return string.format("%s · peak %s%s", a2, v1, a2)
    end

    return string.format("peak %s", v1)
end

local function formatCardValue(a1, a2) -- Line: 188; types: a2: number?
    if type(a1) ~= "number" then
        return "—"
    end

    return string.format("%." .. (tostring(a2 or 0)) .. "f", a1)
end

local function HealthCard(a1) -- Line: 195; upvalues: Constants (val), Roact (val)
    local severity = a1.severity
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.new(0, 110, 0, 56),
            BackgroundColor3 = Constants.Color.TextBoxGray,
        },
        {
            Stroke = Roact.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Transparency = 0.5,
                    Color = Constants.Color.BorderGray,
                    BorderStrokePosition = Enum.BorderStrokePosition.Inner,
                }
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                    PaddingTop = UDim.new(0, 6),
                    PaddingBottom = UDim.new(0, 6),
                }
            ),
            Layout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            Caption = Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 14),
                    Text = a1.caption,
                    Font = Constants.Font.MainWindowHeader,
                    TextSize = Constants.DefaultFontSize.MainWindowHeader,
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Value = Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 2,
                    TextSize = 18,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 20),
                    Text = a1.value,
                    Font = Constants.Font.MainWindowBold,
                    TextColor3 = if severity ~= "error" then
                        if severity ~= "warn" then
                            if severity ~= "ok" then
                                Constants.Color.Text
                            else
                                Constants.Color.HoverGreen
                        else
                            Constants.Color.WarningYellow
                    else
                        Constants.Color.ErrorRed,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            SubCaption = Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 3,
                    TextSize = 11,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 12),
                    Text = a1.subCaption or "",
                    Font = Constants.Font.MainWindow,
                    TextColor3 = Constants.Color.BorderGray,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
        }
    )
end

local v1 = Roact.PureComponent:extend("MainViewVoiceDebug")

function v1.init(a1) -- Line: 259; upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 260; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    function a1.onStatsUpdated(a1_2) -- Line: 266; upvalues: a1 (val)
        if a1.state.frozen then
            return
        end

        a1:setState({
            stats = a1_2,
            series = a1.props.VoiceDebugData:getSeries(),
            connectivity = a1.props.VoiceDebugData:getConnectivity(),
            subscriptions = a1.props.VoiceDebugData:getSubscriptions(),
            remoteOperations = a1.props.VoiceDebugData:getRemoteOperations(),
            source = a1.props.VoiceDebugData:getSource(),
        })
    end

    function a1.onSourceChanged(a1_2) -- Line: 280; upvalues: a1 (val)
        a1.props.VoiceDebugData:setSource(a1_2)

        local v1 = {source = a1_2, stats = a1.props.VoiceDebugData:getCurrentData()}
        local v2 = a1.state.frozen and a1.props.VoiceDebugData:getSeriesSnapshot()
            or a1.props.VoiceDebugData:getSeries()
        v1.series = v2
        v1.connectivity = a1.props.VoiceDebugData:getConnectivity()
        v1.subscriptions = a1.props.VoiceDebugData:getSubscriptions()
        v1.remoteOperations = a1.props.VoiceDebugData:getRemoteOperations()

        a1:setState(v1)
    end

    function a1.onFreezeToggled() -- Line: 292; upvalues: a1 (val)
        if a1.state.frozen then
            a1:setState({
                frozen = false,
                stats = a1.props.VoiceDebugData:getCurrentData(),
                series = a1.props.VoiceDebugData:getSeries(),
                connectivity = a1.props.VoiceDebugData:getConnectivity(),
                subscriptions = a1.props.VoiceDebugData:getSubscriptions(),
                remoteOperations = a1.props.VoiceDebugData:getRemoteOperations(),
            })
            return
        end

        a1:setState({frozen = true, series = a1.props.VoiceDebugData:getSeriesSnapshot()})
    end

    function a1.onViewerRoleSelected(a1_2)
        -- Line: 310
        -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (upval), a1 (val)
        if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
            return
        end

        a1:setState({viewerRoleOverride = a1_2})
    end

    a1._statsUpdatedConnection = (a1.props.VoiceDebugData:Signal()):Connect(a1.onStatsUpdated)
    a1.utilRef = Roact.createRef()
    a1.state = {
        utilTabHeight = 0,
        frozen = false,
        stats = {},
        series = {},
        connectivity = {},
        subscriptions = {},
        remoteOperations = {},
        source = a1.props.VoiceDebugData:getSource(),
        selectedGraphKeyByGroup = {},
    }
end

function v1.didMount(a1) -- Line: 337
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.didUpdate(a1) -- Line: 344
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.willUnmount(a1) -- Line: 353
    if a1._statsUpdatedConnection then
        a1._statsUpdatedConnection:Disconnect()

        a1._statsUpdatedConnection = nil
    end
end

function v1:onGraphRowClicked(a2) -- Line: 360; upvalues: VoiceDebugFieldMeta (val); types: self: table, a2: string
    local v1 = VoiceDebugFieldMeta[a2]
    local group = v1 and v1.group or a2
    local v2 = table.clone(self.state.selectedGraphKeyByGroup)

    if v2[group] ~= a2 then
        v2[group] = a2
    else
        v2[group] = nil
    end

    self:setState({selectedGraphKeyByGroup = v2})
end

function v1:renderHealthStrip()
    -- Line: 373
    -- upvalues: Roact (val), MainRowPadding (val), HealthCard (val), VoiceDebugFieldMeta (val)
    local stats = self.state.stats
    local series = self.state.series
    local createElement = Roact.createElement
    local v1 = {LayoutOrder = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 56)}
    local v2 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, MainRowPadding),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {layoutOrder = 1, caption = "Round-trip"}
    local rttMs = stats.rttMs
    v3.value = if type(rttMs) == "number" then
        string.format("%." .. (tostring(2)) .. "f", rttMs)
    else
        "—"
    v3.severity = VoiceDebugFieldMeta.getFieldSeverity("rttMs", stats.rttMs)
    local rttMs_3 = series.rttMs
    v3.subCaption = string.format("%s · peak %s%s", "ms", rttMs_3 and string.format("%.1f", rttMs_3.max) or "—", "ms")
    v2.RoundTrip = createElement_3(HealthCard, v3)
    local createElement_4 = Roact.createElement
    v3 = {layoutOrder = 2, caption = "Loss in"}
    local incomingLossPercent = stats.incomingLossPercent
    v3.value = if type(incomingLossPercent) == "number" then
        string.format("%." .. (tostring(1)) .. "f", incomingLossPercent)
    else
        "—"
    v3.severity = VoiceDebugFieldMeta.getFieldSeverity("incomingLossPercent", stats.incomingLossPercent)
    local incomingLossPercent_3 = series.incomingLossPercent
    v3.subCaption = string.format("%s · peak %s%s", "%", incomingLossPercent_3 and string.format("%.1f", incomingLossPercent_3.max) or "—", "%")
    v2.LossIn = createElement_4(HealthCard, v3)
    local createElement_5 = Roact.createElement
    v3 = {layoutOrder = 3, caption = "Jitter in"}
    local incomingJitterMs = stats.incomingJitterMs
    v3.value = if type(incomingJitterMs) == "number" then
        string.format("%." .. (tostring(2)) .. "f", incomingJitterMs)
    else
        "—"
    v3.severity = VoiceDebugFieldMeta.getFieldSeverity("incomingJitterMs", stats.incomingJitterMs)
    local incomingJitterMs_3 = series.incomingJitterMs
    v3.subCaption = string.format("%s · peak %s%s", "ms", incomingJitterMs_3 and string.format("%.1f", incomingJitterMs_3.max) or "—", "ms")
    v2.JitterIn = createElement_5(HealthCard, v3)
    v2.Streams = Roact.createElement(
        HealthCard,
        {
            layoutOrder = 4,
            caption = "Streams",
            subCaption = "in / out",
            value = string.format("%s / %s", tostring(stats.incomingStreams or "—"), (tostring(stats.outgoingStreams or "—"))),
        }
    )

    return createElement("Frame", v1, v2)
end

function v1:getViewerRole()
    -- Line: 426
    -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), VoiceDebugViewerRole (val)
    if GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
        return VoiceDebugViewerRole.resolveViewerRole(self.props.viewerRole, self.state.viewerRoleOverride)
    end

    return self.props.viewerRole
end

function v1:isRoleSwitcherVisible()
    -- Line: 434
    -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), VoiceDebugViewerRole (val)
    -- upvalues: VoiceDebugRoleConstants (val)
    return GetFFlagDevConsoleVoiceDebugRoleSwitcher()
        and VoiceDebugRoleConstants.MIN_SWITCHABLE_ROLES
            <= #VoiceDebugViewerRole.permittedRoles(self.props.viewerRole)
end

function v1:renderRoleSwitcher(a2)
    -- Line: 439
    -- upvalues: Roact (val), VoiceDebugRoleSwitcher (val), VoiceDebugViewerRole (val)
    -- types: self: table, a2: number
    if not self:isRoleSwitcherVisible() then
        return nil
    end

    return Roact.createElement(
        VoiceDebugRoleSwitcher,
        {
            tabRole = self.props.viewerRole,
            selectedRole = VoiceDebugViewerRole.resolveTabRole(self:getViewerRole()),
            onRoleSelected = self.onViewerRoleSelected,
            layoutOrder = a2,
        }
    )
end

function v1:isRoleView() -- Line: 451; upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugViewerRole (val)
    return ShouldShowVoiceDebugRoleViews() and VoiceDebugViewerRole.isRoleView(self:getViewerRole())
end

function v1:renderRoleHealthStrip()
    -- Line: 455
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugViewerRole (val), VoiceDebugRoleDerived (val)
    -- upvalues: VoiceDebugRoleConstants (val), Roact (val), MainRowPadding (val), HealthCard (val)
    -- upvalues: VoiceDebugFieldMeta (val)
    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    local stats = self.state.stats
    local series = self.state.series
    local v1 = (self:getViewerRole()) == VoiceDebugViewerRole.Player
    local v2 = VoiceDebugRoleDerived.rateConnectionQuality(stats)
    local Text = VoiceDebugRoleConstants.Text
    local v3 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, MainRowPadding),
            }
        ),
    }
    local createElement_2 = Roact.createElement
    local v4 = {
        layoutOrder = 1,
        caption = Text.ConnectionCaption,
        value = v2 or Text.Unknown,
        severity = v2 and VoiceDebugRoleConstants.QUALITY_SEVERITY[v2],
    }
    local ConnectionSubCaptionPlayer = if not v1 then
        Text.ConnectionSubCaptionCreator
    else
        Text.ConnectionSubCaptionPlayer
    v4.subCaption = ConnectionSubCaptionPlayer
    v3.Quality = createElement_2(HealthCard, v4)

    if not v1 then
        local createElement_4 = Roact.createElement
        v4 = {layoutOrder = 2, caption = Text.RoundTripCaption}
        local rttMs = stats.rttMs
        local RTT_DECIMALS = VoiceDebugRoleConstants.RTT_DECIMALS
        v4.value = if type(rttMs) == "number" then
            string.format("%." .. (tostring(RTT_DECIMALS or 0)) .. "f", rttMs)
        else
            "—"
        v4.severity = VoiceDebugFieldMeta.getFieldSeverity("rttMs", stats.rttMs)
        local rttMs_3 = series.rttMs
        local MillisecondsUnit = Text.MillisecondsUnit
        local v5 = rttMs_3 and string.format("%.1f", rttMs_3.max) or "—"
        v4.subCaption = if not MillisecondsUnit then
            string.format("peak %s", v5)
        else
            string.format("%s · peak %s%s", MillisecondsUnit, v5, MillisecondsUnit)
        v3.RoundTrip = createElement_4(HealthCard, v4)
        local createElement_5 = Roact.createElement
        v4 = {layoutOrder = 3, caption = Text.LossInCaption}
        local incomingLossPercent = stats.incomingLossPercent
        local LOSS_DECIMALS = VoiceDebugRoleConstants.LOSS_DECIMALS
        v4.value = if type(incomingLossPercent) == "number" then
            string.format("%." .. (tostring(LOSS_DECIMALS or 0)) .. "f", incomingLossPercent)
        else
            "—"
        v4.severity = VoiceDebugFieldMeta.getFieldSeverity("incomingLossPercent", stats.incomingLossPercent)
        local incomingLossPercent_3 = series.incomingLossPercent
        local PercentUnit = Text.PercentUnit
        v5 = incomingLossPercent_3 and string.format("%.1f", incomingLossPercent_3.max) or "—"
        v4.subCaption = if not PercentUnit then
            string.format("peak %s", v5)
        else
            string.format("%s · peak %s%s", PercentUnit, v5, PercentUnit)
        v3.LossIn = createElement_5(HealthCard, v4)
        local createElement_6 = Roact.createElement
        v4 = {layoutOrder = 4, caption = Text.JitterInCaption}
        local incomingJitterMs = stats.incomingJitterMs
        local JITTER_DECIMALS = VoiceDebugRoleConstants.JITTER_DECIMALS
        v4.value = if type(incomingJitterMs) == "number" then
            string.format("%." .. (tostring(JITTER_DECIMALS or 0)) .. "f", incomingJitterMs)
        else
            "—"
        v4.severity = VoiceDebugFieldMeta.getFieldSeverity("incomingJitterMs", stats.incomingJitterMs)
        local incomingJitterMs_3 = series.incomingJitterMs
        local MillisecondsUnit_2 = Text.MillisecondsUnit
        v5 = incomingJitterMs_3 and string.format("%.1f", incomingJitterMs_3.max) or "—"
        v4.subCaption = if not MillisecondsUnit_2 then
            string.format("peak %s", v5)
        else
            string.format("%s · peak %s%s", MillisecondsUnit_2, v5, MillisecondsUnit_2)
        v3.JitterIn = createElement_6(HealthCard, v4)
        v3.Streams = Roact.createElement(
            HealthCard,
            {
                layoutOrder = 5,
                caption = Text.StreamsCaption,
                value = string.format(Text.StreamsValueFormat, tostring(stats.incomingStreams or Text.Unknown), (tostring(stats.outgoingStreams or Text.Unknown))),
                subCaption = Text.StreamsSubCaption,
            }
        )
    else
        local incomingStreams = stats.incomingStreams
        local outgoingStreams = stats.outgoingStreams
        v4 = false

        if type(outgoingStreams) == "number" then
            v4 = VoiceDebugRoleConstants.MIN_ACTIVE_STREAMS <= outgoingStreams
        end

        local createElement_3 = Roact.createElement
        local v6 = {layoutOrder = 2, caption = Text.HearingCaption}
        local Unknown_2 = if type(incomingStreams) ~= "number" then
            Text.Unknown
        else
            string.format(if incomingStreams ~= VoiceDebugRoleConstants.SINGULAR_COUNT then Text.HearingValueFormat else Text.HearingValueSingularFormat, incomingStreams)
        v6.value = Unknown_2
        local Unknown_3 = if type(outgoingStreams) == "number" then
            if not v4 then Text.NoMicConnected else Text.MicConnected
        else
            Text.Unknown
        v6.subCaption = Unknown_3
        v3.Hearing = createElement_3(HealthCard, v6)
    end

    return Roact.createElement(
        "Frame",
        {LayoutOrder = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 56)},
        v3
    )
end

function v1:renderRoleTipBanner()
    -- Line: 543
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugViewerRole (val), VoiceDebugRoleDerived (val)
    -- upvalues: VoiceDebugRoleConstants (val), Roact (val), InfoBanner (val)
    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    if (self:getViewerRole()) ~= VoiceDebugViewerRole.Player then
        return nil
    end

    local v1 = VoiceDebugRoleDerived.rateConnectionQuality(self.state.stats)

    if v1 ~= nil and v1 ~= VoiceDebugRoleConstants.QualityRating.Good then
        return Roact.createElement(
            InfoBanner,
            {
                layoutOrder = 1,
                autoHeight = true,
                text = VoiceDebugRoleConstants.Text.PlayerTip,
            }
        )
    end

    return nil
end

local function buildStatRow(a1, a2, a3, a4)
    -- Line: 561
    -- upvalues: VoiceDebugFieldMeta (val), GetFFlagVoiceDebugConsoleV2 (val), Constants (val), Roact (val), u67 (val)
    -- upvalues: Sparkline (val), getY (val), formatValue (val)
    -- types: a2: string, a4: number
    local v1 = VoiceDebugFieldMeta[a2]
    local label = v1 and v1.label or a2

    if not GetFFlagVoiceDebugConsoleV2() then
        return Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = a4,
                Size = UDim2.new(1, 0, 0, 20),
                Text = string.format("%s: %s", label, formatValue(a2, a3)),
                TextColor3 = Constants.Color.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
    end

    local unit = v1 and v1.unit or ""
    local v2 = a1.state.series[a2]
    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.plottable == true then
            v3 = v2 ~= nil
        end
    end

    local v4 = VoiceDebugFieldMeta.getFieldSeverity(a2, a3)
    local Text = Constants.Color.Text
    local ErrorRed = if v4 ~= "error" then
        if v4 ~= "warn" then
            if v4 ~= "ok" then Text else Constants.Color.HoverGreen
        else
            Constants.Color.WarningYellow
    else
        Constants.Color.ErrorRed
    local v5 = true

    if v4 ~= "warn" then
        v5 = v4 == "error"
    end

    local v6 = {}
    local createElement = Roact.createElement
    local v7 = {
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 3, 1, 0),
    }
    local WarningYellow = Constants.Color.WarningYellow
    v7.BackgroundColor3 = if v4 ~= "error" then
        if v4 ~= "warn" then
            if v4 ~= "ok" then WarningYellow else Constants.Color.HoverGreen
        else
            Constants.Color.WarningYellow
    else
        Constants.Color.ErrorRed
    v7.BackgroundTransparency = if not v5 then 1 else 0
    v6.Accent = createElement("Frame", v7)
    v6.Label = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 11, 0, 0),
            Size = UDim2.new(1, -251, 1, 0),
            Text = label,
            Font = Constants.Font.MainWindow,
            TextSize = Constants.DefaultFontSize.MainWindow,
            TextColor3 = Constants.Color.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
    )
    local createElement_3 = Roact.createElement
    v7 = {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -180, 0, 0),
        Size = UDim2.new(0, 56, 1, 0),
    }
    v7.Text = not (a3 == nil)
        and (if not u67[a2] then tostring(a3) else string.format("%.2f", a3))
        or "—"
    v7.Font = Constants.Font.MainWindowBold
    v7.TextSize = Constants.DefaultFontSize.MainWindow
    v7.TextColor3 = ErrorRed
    v7.TextXAlignment = Enum.TextXAlignment.Right
    v6.Value = createElement_3("TextLabel", v7)
    v6.Unit = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -116, 0, 0),
            Size = UDim2.new(0, 36, 1, 0),
            Text = unit,
            Font = Constants.Font.MainWindow,
            TextSize = Constants.DefaultFontSize.MainWindow,
            TextColor3 = Constants.Color.BorderGray,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
    local createElement_5 = Roact.createElement
    v7 = {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -72, 0, 0),
        Size = UDim2.new(0, 72, 1, 0),
    }
    local v8 = v3 and string.format("peak %.1f", v2.max) or "—"
    v7.Text = v8
    v7.Font = Constants.Font.MainWindow
    v7.TextSize = Constants.DefaultFontSize.MainWindow
    v7.TextColor3 = Constants.Color.BorderGray
    v7.TextXAlignment = Enum.TextXAlignment.Right
    v6.Delta = createElement_5("TextLabel", v7)

    if v3 then
        local createElement_6 = Roact.createElement
        v7 = {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(1, -240, 0.5, 0),
            Size = UDim2.new(0, 52, 0, 13),
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
        }

        v7[Roact.Event.Activated] = function() -- Line: 644; upvalues: a1 (val), a2 (val)
            a1:onGraphRowClicked(a2)
        end

        v8 = {}
        local createElement_7 = Roact.createElement
        local v9 = {dataSet = v2.dataSet, getY = getY, minY = v2.min, maxY = v2.max}
        local WarningYellow_2 = v5 and Constants.Color.WarningYellow
            or Constants.Color.HighlightBlue
        v9.color = WarningYellow_2
        v9.size = UDim2.new(1, 0, 1, 0)
        v8.Sparkline = createElement_7(Sparkline, v9)
        v6.SparklineButton = createElement_6("TextButton", v7, v8)
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = a4, Size = UDim2.new(1, 0, 0, 20)},
        v6
    )
end

local function buildGraphElement(a1, a2, a3, a4)
    -- Line: 677
    -- upvalues: Roact (val), LineGraph (val), MainRowPadding (val), LineGraphHeight (val), getX (val), getY (val)
    -- upvalues: convertTimeStamp (val), VoiceDebugFieldMeta (val)
    -- types: a3: string, a4: number
    local createElement = Roact.createElement
    local v1 = {
        axisLabelX = "Time",
        pos = UDim2.new(0, 0, 0, MainRowPadding),
        size = UDim2.new(1, -32, 0, LineGraphHeight),
        layoutOrder = a4,
        graphData = a1.dataSet,
        minY = a1.min,
        maxY = a1.max,
        getX = getX,
        getY = getY,
        axisLabelY = a2.label,
        stringFormatX = convertTimeStamp,
    }
    local unit = VoiceDebugFieldMeta[a3]

    if unit then
        unit = VoiceDebugFieldMeta[a3].unit
    end

    function v1.stringFormatY(a1) -- Line: 137; upvalues: unit (val)
        if unit then
            return string.format("%.1f %s", a1, unit)
        end

        return string.format("%.1f", a1)
    end

    return createElement(LineGraph, v1)
end

function v1:renderStatLabels(a2)
    -- Line: 698
    -- upvalues: buildStatRow (val), LineGraphHeight (val), MainRowPadding (val), buildGraphElement (val)
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), u68 (val), VoiceDebugFieldMeta (val), Roact (val), Constants (val)
    -- upvalues: VoiceDebugRoleAccess (val), u173 (val)
    -- types: self: table, a2: table
    local v1, v2, v3, v4, v5, v6
    local u326 = {}
    local u312 = 0
    local u314 = 0

    local function addRow(a1)
        -- Line: 703
        -- upvalues: u312 (ref), u314 (ref), u326 (val), buildStatRow (upval), self (val)
        -- types: a1: string
        u312 = u312 + 1
        u314 = u314 + 20
        u326[a1] = (buildStatRow(self, a1, self.state.stats[a1], u312))
    end

    local function insertGraph(a1, a2)
        -- Line: 709
        -- upvalues: self (val), u312 (ref), u314 (ref), LineGraphHeight (upval), MainRowPadding (upval), u326 (val)
        -- upvalues: buildGraphElement (upval)
        -- types: a1: string
        local v1 = self.state.series[a1]

        if not v1 then
            return
        end

        u312 = u312 + 1
        u314 = u314 + (LineGraphHeight + MainRowPadding)
        local v2 = "__graph_" .. a1
        u326[v2] = (buildGraphElement(v1, a2, a1, u312))
    end

    if not GetFFlagVoiceDebugConsoleV2() then
        for i, j in a2 do
            u312 = u312 + 1
            u314 = u314 + 20
            v2 = buildStatRow
            v3 = self.state.stats[j]
            u326[j] = (v2(self, j, v3, u312))
        end
    else
        local createElement, group, v7, v8, v9, v10, v11
        v5 = {}

        for k, n in u68 do
            v5[n] = {}
        end

        v6 = {}
        v1 = nil
        local v12 = nil

        for m, i5 in a2, v1, v12 do
            v7 = VoiceDebugFieldMeta[i5]
            group = v7 and v7.group

            if not group or not v5[group] then
                table.insert(v6, i5)
            else
                table.insert(v5[group], i5)
            end
        end

        v1 = nil
        v12 = nil

        for i6, i7 in u68, v1, v12 do
            v7 = v5[i7]

            if #v7 > 0 then
                u312 = u312 + 1
                u314 = u314 + 18
                v3 = "__group_header_" .. i7
                createElement = Roact.createElement
                v9 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = u312,
                    Size = UDim2.new(1, 0, 0, 18),
                    Text = i7,
                    Font = Constants.Font.MainWindowHeader,
                    TextSize = Constants.DefaultFontSize.MainWindowHeader,
                    TextColor3 = Constants.Color.BorderGray,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
                u326[v3] = (createElement("TextLabel", v9))
                v8 = nil

                for i8, i9 in v7, nil, v8 do
                    u312 = u312 + 1
                    u314 = u314 + 20
                    v10 = buildStatRow
                    v11 = self.state.stats[i9]
                    u326[i9] = (v10(self, i9, v11, u312))
                end

                v3 = self.state.selectedGraphKeyByGroup[i7]
                v4 = v3 and VoiceDebugFieldMeta[v3]

                if v4 and v4.plottable then
                    v8 = self.state.series[v3]

                    if v8 then
                        u312 = u312 + 1
                        u314 = u314 + (LineGraphHeight + MainRowPadding)
                        v9 = "__graph_" .. v3
                        u326[v9] = (buildGraphElement(v8, v4, v3, u312))
                    end
                end
            end
        end

        for i10, i11 in v6 do
            u312 = u312 + 1
            u314 = u314 + 20
            v7 = buildStatRow
            v8 = self.state.stats[i11]
            u326[i11] = (v7(self, i11, v8, u312))
            v7 = VoiceDebugFieldMeta[i11]

            if v7 and v7.plottable and self.state.selectedGraphKeyByGroup[i11] == i11 then
                v3 = self.state.series[i11]

                if v3 then
                    u312 = u312 + 1
                    u314 = u314 + (LineGraphHeight + MainRowPadding)
                    v4 = "__graph_" .. i11
                    u326[v4] = (buildGraphElement(v3, v7, i11, u312))
                end
            end
        end
    end

    if not self:isRoleView() then
        local v13
        v5 = GetFFlagVoiceDebugConsoleV2()
        local v14 = nil
        v1 = nil

        for i12 in self.state.stats, v14, v1 do
            if not u326[i12] then
                if v5 or not u173[i12] then
                    u312 = u312 + 1
                    u314 = u314 + 20
                    v13 = buildStatRow
                    v4 = self.state.stats[i12]
                    u326[i12] = (v13(self, i12, v4, u312))
                end
            end
        end
    else
        for i13 in self.state.stats do
            if not u326[i13] and VoiceDebugRoleAccess.canSeeStat(self:getViewerRole(), i13) then
                u312 = u312 + 1
                u314 = u314 + 20
                v2 = buildStatRow
                v3 = self.state.stats[i13]
                u326[i13] = (v2(self, i13, v3, u312))
            end
        end
    end

    v6 = u314

    return u326, v6
end

function v1:renderGraphs(a2)
    -- Line: 793
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), VoiceDebugFieldMeta (val), Roact (val), LineGraph (val)
    -- upvalues: LineGraphHeight (val), getX (val), getY (val), convertTimeStamp (val)
    -- types: self: table, a2: table
    local createElement, v1, v2, v3
    local v4 = {}
    local v5 = 0

    if GetFFlagVoiceDebugConsoleV2() then
        return v4, v5
    end

    local v6 = nil
    local v7 = nil

    for i, j in a2, v6, v7 do
        v3 = VoiceDebugFieldMeta[j]
        v1 = self.state.series[j]

        if v3 and v3.plottable and v1 then
            v5 = v5 + 1
            createElement = Roact.createElement
            v2 = {
                axisLabelX = "Time",
                pos = UDim2.new(),
                size = UDim2.new(1, -32, 0, LineGraphHeight),
                layoutOrder = v5,
                graphData = v1.dataSet,
                minY = v1.min,
                maxY = v1.max,
                getX = getX,
                getY = getY,
                axisLabelY = v3.label,
                stringFormatX = convertTimeStamp,
            }
            local unit = VoiceDebugFieldMeta[j]

            if unit then
                unit = VoiceDebugFieldMeta[j].unit
            end

            function v2.stringFormatY(a1) -- Line: 137; upvalues: unit (val)
                if unit then
                    return string.format("%.1f %s", a1, unit)
                end

                return string.format("%.1f", a1)
            end

            v4[j] = (createElement(LineGraph, v2))
        end
    end

    return v4, v5
end

function v1.render(a1)
    -- Line: 830
    -- upvalues: VoiceDebugRoleConstants (val), VoiceDebugRoleAccess (val), u176 (val)
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), VoiceDebugFieldDisplayOrder (val), LineGraphHeight (val)
    -- upvalues: MainRowPadding (val), Roact (val), UtilAndTab (val), Constants (val), VoiceSourceToggle (val)
    -- upvalues: FreezeToggle (val), CollapsibleSection (val), VoiceDebugViewerRole (val)
    -- upvalues: VoiceDebugRoleConnectivity (val), MainViewConnectivityPanel (val), VoiceDebugRoleSubscriptions (val)
    -- upvalues: MainViewSubscriptionsPanel (val), VoiceDebugRoleMessageLog (val), MainViewRemoteOperationsPanel (val)
    -- upvalues: VoiceDebugRoleClientActivity (val), MainViewClientOperationQueuePanel (val)
    local v1, v2, v3, v4
    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local v5 = a1:isRoleView()
    local v6 = if not v5 then nil else a1:getViewerRole()
    local v7 = VoiceDebugRoleConstants.ROLE_SWITCHER_INLINE_MIN_WINDOW_WIDTH <= size.X.Offset
    local v8, v9 = a1:renderStatLabels(if not v5 then GetFFlagVoiceDebugConsoleV2() and u176 or VoiceDebugFieldDisplayOrder else VoiceDebugRoleAccess.filterStatKeys(v6, u176))
    local v10, v11 = a1:renderGraphs(v4)
    local v12 = v11 * LineGraphHeight + (math.max(0, v11 - 1)) * MainRowPadding
    local utilTabHeight = a1.state.utilTabHeight
    local createElement = Roact.createElement
    local v13 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, MainRowPadding),
            }
        ),
    }
    v13.FramePadding = Roact.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 16)}
    )
    local createElement_4 = Roact.createElement
    local v14 = {
        layoutOrder = 1,
        hideSearch = true,
        windowWidth = size.X.Offset,
        formFactor = formFactor,
        tabList = tabList,
        refForParent = a1.utilRef,
        onHeightChanged = a1.onUtilTabHeightChanged,
    }

    if not GetFFlagVoiceDebugConsoleV2() then
        v1 = nil
    else
        local createElement_5 = Roact.createElement
        local v15 = {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(1, 0.5),
        }
        v15.Position = UDim2.new(1, if formFactor ~= Constants.FormFactor.Small then -20 else -24, 0.5, 0)
        v2 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                }
            ),
        }
        v2.RoleSwitcher = if not v7 then
            nil
        else
            a1:renderRoleSwitcher(VoiceDebugRoleConstants.ROLE_SWITCHER_LAYOUT_ORDER)
        v3 = GetFFlagVoiceDebugConsoleV2()
            and Roact.createElement(
                VoiceSourceToggle,
                {
                    layoutOrder = 1,
                    source = a1.state.source,
                    onSourceChanged = a1.onSourceChanged,
                }
            )
            or nil
        v2.VoiceSourceToggle = v3
        v2.FreezeToggle = Roact.createElement(
            FreezeToggle,
            {
                layoutOrder = 2,
                frozen = a1.state.frozen,
                onToggle = a1.onFreezeToggled,
            }
        )
        v1 = createElement_5("Frame", v15, v2) or nil
    end

    v14.extraContent = v1
    v13.UtilAndTab = createElement_4(UtilAndTab, v14)
    local createElement_9 = Roact.createElement
    v14 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 5,
        Size = UDim2.new(1, 0, 1, -utilTabHeight),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }

    if not GetFFlagVoiceDebugConsoleV2() then
        v1 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, MainRowPadding),
                }
            ),
        }
        v1.ContentPadding = Roact.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 24)}
        )
        v1.StatsContainer = Roact.createElement(
            "Frame",
            {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, v9)},
            {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {SortOrder = Enum.SortOrder.LayoutOrder}
                ),
                Labels = Roact.createFragment(v8),
            }
        )
        v1.GraphsContainer = Roact.createElement(
            "Frame",
            {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, v12)},
            {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, MainRowPadding),
                    }
                ),
                Graphs = Roact.createFragment(v10),
            }
        )
        v1.ConnectivityContainer = Roact.createElement(
            MainViewConnectivityPanel,
            {layoutOrder = 3, connectivity = a1.state.connectivity}
        )
    else
        v1 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, MainRowPadding),
                }
            ),
        }
        v1.ContentPadding = Roact.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 24)}
        )
        v1.RoleSwitcherRow = if not v7 then a1:renderRoleSwitcher(0) else nil
        local createElement_12 = Roact.createElement
        v2 = {
            title = "Metrics",
            layoutOrder = 1,
            headerNote = string.format("Data may lag up to %ds", a1.props.VoiceDebugData.PARTY_STATS_POLL_INTERVAL_SECONDS),
        }
        v3 = {}
        local v16 = if not v5 then a1:renderHealthStrip() else a1:renderRoleHealthStrip()
        v3.HealthStrip = v16
        v3.TipBanner = if not v5 then nil else a1:renderRoleTipBanner()
        v3.StatsContainer = if not v5 or v6 ~= VoiceDebugViewerRole.Player then
            Roact.createElement(
                "Frame",
                {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, v9)},
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {SortOrder = Enum.SortOrder.LayoutOrder}
                    ),
                    Labels = Roact.createFragment(v8),
                }
            )
        else
            nil
        v1.MetricsSection = createElement_12(CollapsibleSection, v2, v3)
        local v17 = if not v5 then
            Roact.createElement(
                MainViewConnectivityPanel,
                {layoutOrder = 2, connectivity = a1.state.connectivity}
            )
        else
            Roact.createElement(
                VoiceDebugRoleConnectivity,
                {layoutOrder = 2, connectivity = a1.state.connectivity, viewerRole = v6}
            )
        v1.ConnectivityContainer = v17
        v17 = if not v5 then
            Roact.createElement(
                MainViewSubscriptionsPanel,
                {layoutOrder = 3, subscriptions = a1.state.subscriptions}
            )
        else
            Roact.createElement(
                VoiceDebugRoleSubscriptions,
                {layoutOrder = 3, subscriptions = a1.state.subscriptions, viewerRole = v6}
            )
        v1.SubscriptionsContainer = v17
        v17 = if not v5 then
            Roact.createElement(
                MainViewRemoteOperationsPanel,
                {layoutOrder = 4, remoteOperations = a1.state.remoteOperations}
            )
        else
            Roact.createElement(
                VoiceDebugRoleMessageLog,
                {
                    layoutOrder = 4,
                    remoteOperations = a1.state.remoteOperations,
                    viewerRole = v6,
                }
            )
        v1.RemoteOperationsContainer = v17
        v17 = if not v5 then
            Roact.createElement(
                MainViewClientOperationQueuePanel,
                {layoutOrder = 5, remoteOperations = a1.state.remoteOperations}
            )
        else
            Roact.createElement(
                VoiceDebugRoleClientActivity,
                {
                    layoutOrder = 5,
                    remoteOperations = a1.state.remoteOperations,
                    viewerRole = v6,
                }
            )
        v1.ClientOperationQueueContainer = v17
        v1.BottomSpacer = Roact.createElement(
            "Frame",
            {LayoutOrder = 6, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16)}
        )

        if not v1 then
            v1 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, MainRowPadding),
                    }
                ),
            }
            v1.ContentPadding = Roact.createElement(
                "UIPadding",
                {PaddingRight = UDim.new(0, 24)}
            )
            v1.StatsContainer = Roact.createElement(
                "Frame",
                {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, v9)},
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {SortOrder = Enum.SortOrder.LayoutOrder}
                    ),
                    Labels = Roact.createFragment(v8),
                }
            )
            v1.GraphsContainer = Roact.createElement(
                "Frame",
                {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, v12)},
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, MainRowPadding),
                        }
                    ),
                    Graphs = Roact.createFragment(v10),
                }
            )
            v1.ConnectivityContainer = Roact.createElement(
                MainViewConnectivityPanel,
                {layoutOrder = 3, connectivity = a1.state.connectivity}
            )
        end
    end

    v13.Content = createElement_9("ScrollingFrame", v14, v1)

    return createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3, Size = size},
        v13
    )
end

return DataConsumer(v1, "VoiceDebugData")