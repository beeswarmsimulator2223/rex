-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleConnectivity
-- Decompile time: 6.19 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local Constants = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleHeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local ConnectionState = VoiceDebugRoleConstants.ConnectionState
local Text = VoiceDebugRoleConstants.Text
local u60 = UDim.new(VoiceDebugRoleConstants.LABEL_COL_SCALE, 0)
local u64 = UDim.new(VoiceDebugRoleConstants.LEG_COL_SCALE, 0)
local u65 = {}
u65[ConnectionState.Connected] = Constants.Color.HoverGreen
u65[ConnectionState.Connecting] = Constants.Color.WarningYellow
u65[ConnectionState.Reconnecting] = Constants.Color.WarningYellow
u65[ConnectionState.Disconnected] = Constants.Color.ErrorRed

local function orUnknown(a1) -- Line: 30; upvalues: Text (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return Text.Unknown
end

local function StatusCell(a1)
    -- Line: 48
    -- upvalues: VoiceDebugRoleConstants (val), Roact (val), Constants (val), CellLabel (val)
    -- types: a1: table
    local v1 = VoiceDebugRoleConstants.STATUS_DOT_SIZE + VoiceDebugRoleConstants.STATUS_DOT_GAP
    local createElement = Roact.createElement
    local v2 = {BackgroundTransparency = 1, Size = a1.size, Position = a1.pos}
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, VoiceDebugRoleConstants.CENTER_Y_SCALE),
        Position = UDim2.new(0, 0, VoiceDebugRoleConstants.CENTER_Y_SCALE, 0),
        Size = UDim2.new(0, VoiceDebugRoleConstants.STATUS_DOT_SIZE, 0, VoiceDebugRoleConstants.STATUS_DOT_SIZE),
    }
    local color = a1.color or Constants.Color.UnselectedGray
    v4.BackgroundColor3 = color
    v3.Dot = createElement_2(
        "Frame",
        v4,
        {
            Corner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
    v3.Value = Roact.createElement(
        CellLabel,
        {
            text = a1.text,
            size = UDim2.new(1, -v1, 1, 0),
            pos = UDim2.new(0, v1, 0, 0),
        }
    )

    return createElement("Frame", v2, v3)
end

local function LegRow(a1)
    -- Line: 75
    -- upvalues: Roact (val), VoiceDebugRoleConstants (val), CellLabel (val), u60 (val), Text (val), u64 (val)
    -- types: a1: table
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
        LayoutOrder = a1.layoutOrder,
    }
    local v2 = {
        Label = Roact.createElement(
            CellLabel,
            {
                text = a1.label,
                size = UDim2.new(u60, UDim.new(1, 0)),
                pos = UDim2.new(0, 0, 0, 0),
                textTruncate = Enum.TextTruncate.AtEnd,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {}
    local publish = a1.publish
    v3.text = if publish == nil then
        Text.Unknown
    else
        if publish ~= "" then publish else Text.Unknown
    v3.size = UDim2.new(u64, UDim.new(1, 0))
    v3.pos = UDim2.new(u60, UDim.new(0, 0))
    v2.Publish = createElement_3(CellLabel, v3)
    local createElement_4 = Roact.createElement
    v3 = {}
    local subscribe = a1.subscribe
    v3.text = if subscribe == nil then
        Text.Unknown
    else
        if subscribe ~= "" then subscribe else Text.Unknown
    v3.size = UDim2.new(u64, UDim.new(1, 0))
    v3.pos = UDim2.new(u60 + u64, UDim.new(0, 0))
    v2.Subscribe = createElement_4(CellLabel, v3)

    return createElement("Frame", v1, v2)
end

local function TransportTable(a1)
    -- Line: 100
    -- upvalues: Text (val), Roact (val), CellLabel (val), VoiceDebugRoleConstants (val), VoiceDebugRoleHeaderCell (val)
    -- upvalues: u64 (val), u60 (val), LegRow (val), VoiceDebugRoleDerived (val)
    -- types: a1: table
    local connectivity = a1.connectivity
    local v1 = if connectivity.rebootCount == nil then nil else tostring(connectivity.rebootCount)
    local v2 = nil

    if connectivity.timeToConnectedMs and 0 < connectivity.timeToConnectedMs then
        v2 = string.format(Text.TimeToConnectedFormat, connectivity.timeToConnectedMs)
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            Title = Roact.createElement(
                CellLabel,
                {
                    bold = true,
                    layoutOrder = 1,
                    text = Text.TransportTitle,
                    size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
                    pos = UDim2.new(),
                }
            ),
            Header = Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
                },
                {
                    Publish = Roact.createElement(
                        VoiceDebugRoleHeaderCell,
                        {
                            text = Text.PublishHeader,
                            size = UDim2.new(u64, UDim.new(1, 0)),
                            pos = UDim2.new(u60, UDim.new(0, 0)),
                        }
                    ),
                    Subscribe = Roact.createElement(
                        VoiceDebugRoleHeaderCell,
                        {
                            text = Text.SubscribeHeader,
                            size = UDim2.new(u64, UDim.new(1, 0)),
                            pos = UDim2.new(u60 + u64, UDim.new(0, 0)),
                        }
                    ),
                }
            ),
            Restarts = Roact.createElement(
                LegRow,
                {
                    layoutOrder = 3,
                    label = Text.IceRestartsLabel,
                    publish = v1,
                    subscribe = v1,
                }
            ),
            TimeToConnected = Roact.createElement(
                LegRow,
                {
                    layoutOrder = 4,
                    label = Text.TimeToConnectedLabel,
                    publish = v2,
                    subscribe = v2,
                }
            ),
            ConnectionPath = Roact.createElement(
                LegRow,
                {
                    layoutOrder = 5,
                    label = Text.ConnectionPathLabel,
                    publish = VoiceDebugRoleDerived.candidatePathFromPair(connectivity.selectedCandidatePairLocalTypePublish, connectivity.selectedCandidatePairRemoteTypePublish),
                    subscribe = VoiceDebugRoleDerived.candidatePathFromPair(connectivity.selectedCandidatePairLocalTypeSubscribe, connectivity.selectedCandidatePairRemoteTypeSubscribe),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 168
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugRoleDerived (val), Roact (val), CollapsibleSection (val)
    -- upvalues: Text (val), VoiceDebugRoleConstants (val), CellLabel (val), u60 (val), StatusCell (val), u65 (val)
    -- upvalues: VoiceDebugViewerRole (val), TransportTable (val)
    -- types: a1: table
    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    local connectivity = a1.connectivity or {}
    local viewerRole = a1.viewerRole
    local v1 = VoiceDebugRoleDerived.connectionStateFromIce(connectivity.iceConnectionStatePublish, connectivity.iceConnectionStateSubscribe)
    local createElement = Roact.createElement
    local v2 = {title = Text.ConnectivityTitle, layoutOrder = a1.layoutOrder}
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
    }
    local v5 = {
        Label = Roact.createElement(
            CellLabel,
            {
                text = Text.VoiceConnectionLabel,
                size = UDim2.new(u60, UDim.new(1, 0)),
                pos = UDim2.new(0, 0, 0, 0),
            }
        ),
    }
    local createElement_4 = Roact.createElement
    local v6 = {
        text = if v1 == nil then Text.Unknown else if v1 ~= "" then v1 else Text.Unknown,
    }
    v6.color = v1 and u65[v1]
    v6.size = UDim2.new((UDim.new(1, 0)) - u60, UDim.new(1, 0))
    v6.pos = UDim2.new(u60, UDim.new(0, 0))
    v5.State = createElement_4(StatusCell, v6)
    v3.VoiceConnection = createElement_2("Frame", v4, v5)
    v3.Transport = if viewerRole ~= VoiceDebugViewerRole.Creator then
        nil
    else
        Roact.createElement(
            TransportTable,
            {layoutOrder = 2, connectivity = connectivity}
        )

    return createElement(CollapsibleSection, v2, v3)
end