-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.MainViewConnectivityPanel
-- Decompile time: 36.44 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local IceCandidateParser = require(script.Parent.IceCandidateParser)
local CollapsibleSection = require(script.Parent.CollapsibleSection)

require(script.Parent.VoiceDebugData)

local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.GetFFlagVoiceDebugConsoleV2)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local u52 = UDim.new(0.55, 0)
local u56 = UDim.new(0.25, 0)
local u60 = UDim.new(0.2, 0)
local u64 = UDim.new(0.4, 0)
local u68 = UDim.new(0.3, 0)
local HoverGreen = Constants.Color.HoverGreen
local WarningYellow = Constants.Color.WarningYellow
local ErrorRed = Constants.Color.ErrorRed
local UnselectedGray = Constants.Color.UnselectedGray
local u77 = {complete = true, completed = true, connected = true, stable = true}
local u78 = {checking = true, connecting = true, new = true}
local u79 = {failed = true, disconnected = true, closed = true}
local u80 = {}
u80.host = {background = Color3.fromRGB(13, 39, 64), text = Color3.fromRGB(95, 184, 255)}
u80.srflx = {background = Color3.fromRGB(42, 26, 48), text = Color3.fromRGB(176, 122, 240)}
u80.relay = {background = Color3.fromRGB(42, 32, 16), text = Color3.fromRGB(224, 176, 64)}
u80.prflx = {background = Color3.fromRGB(16, 42, 32), text = Color3.fromRGB(96, 200, 160)}
local u125 = {}
u125.background = Color3.fromRGB(28, 28, 28)
u125.text = Color3.fromRGB(107, 111, 117)
local u139 = UDim.new(0.17, 0)
local u143 = UDim.new(0.14, 0)
local u147 = UDim.new(0.25, 0)
local u151 = UDim.new(0.14, 0)
local u155 = UDim.new(0.17, 0)
local u159 = UDim.new(0.13, 0)

local function richTextEscape(a1) -- Line: 65; types: a1: string
    return (string.gsub(
        a1,
        "[<>&\"']",
        {
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["&"] = "&amp;",
            ["\""] = "&quot;",
            ["'"] = "&apos;",
        }
    ))
end

local function GroupHeader(a1) -- Line: 77; upvalues: Roact (val), CellLabel (val)
    local v1 = string.gsub(
        a1.title,
        "[<>&\"']",
        {
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["&"] = "&amp;",
            ["\""] = "&quot;",
            ["'"] = "&apos;",
        }
    )
    local subtitle = a1.subtitle
    local v2 = string.format("<b>%s</b>", v1)

    if subtitle then
        v2 = v2
            .. string.format(
                "  <font color=\"#%s\">%s</font>",
                "B8B8B8",
                (string.gsub(
                    subtitle,
                    "[<>&\"']",
                    {
                        ["<"] = "&lt;",
                        [">"] = "&gt;",
                        ["&"] = "&amp;",
                        ["\""] = "&quot;",
                        ["'"] = "&apos;",
                    }
                ))
            )
    end

    return Roact.createElement(
        CellLabel,
        {
            richText = true,
            text = v2,
            layoutOrder = a1.layoutOrder,
            size = UDim2.new(1, 0, 0, 20),
            pos = UDim2.new(),
        }
    )
end

local function HeaderCell(a1) -- Line: 95; upvalues: Roact (val), Constants (val)
    return Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = string.upper(a1.text),
            Size = a1.size,
            Position = a1.pos,
            Font = Constants.Font.MainWindowHeader,
            TextSize = Constants.DefaultFontSize.MainWindowHeader,
            TextColor3 = Constants.Color.BorderGray,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
end

local function formatLegState(a1) -- Line: 108; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return "—"
end

local function statusDotColor(a1)
    -- Line: 115
    -- upvalues: u77 (val), HoverGreen (val), u78 (val), WarningYellow (val), u79 (val), ErrorRed (val)
    -- upvalues: UnselectedGray (val)
    -- types: a1: string?
    if a1 ~= nil then
        if u77[a1] then
            return HoverGreen
        end

        if u78[a1] then
            return WarningYellow
        end

        if u79[a1] then
            return ErrorRed
        end
    end

    return UnselectedGray
end

local function isAlertColor(a1) -- Line: 128; upvalues: WarningYellow (val), ErrorRed (val); types: a1: userdata?
    local v1 = true

    if a1 ~= WarningYellow then
        v1 = a1 == ErrorRed
    end

    return v1
end

local function LegCell(a1) -- Line: 132; upvalues: Roact (val), CellLabel (val); types: a1: table
    local v1
    local color = a1.color
    local text = a1.text
    local size = a1.size
    local pos = a1.pos
    local createElement = Roact.createElement
    local v2 = {}
    local v3 = color
        and Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                Size = UDim2.new(0, 7, 0, 7),
                BackgroundColor3 = color,
            },
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                ),
            }
        )
        or nil
    v2.Dot = v3
    v2.Value = Roact.createElement(
        CellLabel,
        {
            text = text,
            size = UDim2.new(1, -(if not color then 0 else 12), 1, 0),
            pos = UDim2.new(0, v1, 0, 0),
        }
    )

    return createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, Position = pos},
        v2
    )
end

local function formatSelectedCandidatePair(a1, a2, a3) -- Line: 165; types: a1: string?, a2: string?, a3: string?
    if a1 ~= nil and a1 ~= "" and a2 ~= nil and a2 ~= "" then
        if a3 and a3 ~= "" then
            return string.format("%s ↔ %s (%s)", a1, a2, a3)
        end

        return string.format("%s ↔ %s", a1, a2)
    end

    return nil
end

local function TransportStateTable(a1)
    -- Line: 175
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), u77 (val), HoverGreen (val), u78 (val), WarningYellow (val)
    -- upvalues: u79 (val), ErrorRed (val), UnselectedGray (val), Roact (val), Constants (val), CellLabel (val)
    -- upvalues: u64 (val), LegCell (val), u68 (val), formatSelectedCandidatePair (val), GroupHeader (val)
    -- upvalues: HeaderCell (val)
    -- types: a1: table
    local createElement_25, createElement_26, createElement_28, createElement_29, publish, publish_2, subscribe,
        subscribe_2, v1, v2, v3, v4, v5, v6, v7, v8
    local connectivity = a1.connectivity or {}
    local layoutOrder = a1.layoutOrder
    local v9 = GetFFlagVoiceDebugConsoleV2()
    local v10 = {
        {
            label = "ICE gathering",
            publish = connectivity.iceGatheringStatePublish,
            subscribe = connectivity.iceGatheringStateSubscribe,
        },
        {
            label = "ICE connection",
            publish = connectivity.iceConnectionStatePublish,
            subscribe = connectivity.iceConnectionStateSubscribe,
        },
        {
            label = "Signaling",
            publish = connectivity.signalingStatePublish,
            subscribe = connectivity.signalingStateSubscribe,
        },
    }
    local v11 = {}
    local v12 = nil
    local v13 = nil

    for i, j in v10, v12, v13 do
        if not v9 then
            v1 = nil
        else
            publish = j.publish
            v1 = (if publish == nil then
                UnselectedGray
            else
                if not u77[publish] then
                    if not u78[publish] then
                        if not u79[publish] then UnselectedGray else ErrorRed
                    else
                        WarningYellow
                else
                    HoverGreen)
                or nil
        end

        if not v9 then
            v2 = nil
        else
            subscribe = j.subscribe
            v2 = (if subscribe == nil then
                UnselectedGray
            else
                if not u77[subscribe] then
                    if not u78[subscribe] then
                        if not u79[subscribe] then UnselectedGray else ErrorRed
                    else
                        WarningYellow
                else
                    HoverGreen)
                or nil
        end

        v3 = v9

        if v3 then
            v3 = true

            if v1 ~= WarningYellow then
                v3 = v1 == ErrorRed
            end

            if not v3 then
                v3 = true

                if v2 ~= WarningYellow then
                    v3 = v2 == ErrorRed
                end
            end
        end

        v4 = "row" .. i
        createElement_25 = Roact.createElement
        v5 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = i}
        v6 = {}

        if not v9 then
            v7 = nil
        else
            createElement_26 = Roact.createElement
            v7 = createElement_26(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(0, 2, 1, 0),
                    BackgroundColor3 = Constants.Color.WarningYellow,
                    BackgroundTransparency = if not v3 then 1 else 0,
                }
            )
                or nil
        end

        v6.Accent = v7
        v6.Label = Roact.createElement(
            CellLabel,
            {
                text = j.label,
                size = UDim2.new(u64, UDim.new(1, 0)),
                pos = UDim2.new(0, 0, 0, 0),
                textTruncate = Enum.TextTruncate.AtEnd,
            }
        )
        createElement_28 = Roact.createElement
        v8 = {}
        publish_2 = j.publish
        v8.text = if publish_2 == nil then "—" else if publish_2 ~= "" then publish_2 else "—"
        v8.color = v1
        v8.size = UDim2.new(u68, UDim.new(1, 0))
        v8.pos = UDim2.new(u64, UDim.new(0, 0))
        v6.Publish = createElement_28(LegCell, v8)
        createElement_29 = Roact.createElement
        v8 = {}
        subscribe_2 = j.subscribe
        v8.text = if subscribe_2 == nil then "—" else if subscribe_2 ~= "" then subscribe_2 else "—"
        v8.color = v2
        v8.size = UDim2.new(u68, UDim.new(1, 0))
        v8.pos = UDim2.new(u64 + u68, UDim.new(0, 0))
        v6.Subscribe = createElement_29(LegCell, v8)
        v11[v4] = (createElement_25("Frame", v5, v6))
    end

    local v14 = connectivity.rebootCount and tostring(connectivity.rebootCount) or nil
    local createElement = Roact.createElement
    local v15 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = #v10 + 1}
    local v16 = {
        Label = Roact.createElement(
            CellLabel,
            {
                text = "ICE restarts (this session)",
                size = UDim2.new(u64, UDim.new(1, 0)),
                pos = UDim2.new(0, 0, 0, 0),
                textTruncate = Enum.TextTruncate.AtEnd,
            }
        ),
    }
    v16.Publish = Roact.createElement(
        LegCell,
        {
            text = if v14 == nil then "—" else if v14 ~= "" then v14 else "—",
            size = UDim2.new(u68, UDim.new(1, 0)),
            pos = UDim2.new(u64, UDim.new(0, 0)),
        }
    )
    local createElement_4 = Roact.createElement
    v3 = {
        text = if v14 == nil then "—" else if v14 ~= "" then v14 else "—",
        size = UDim2.new(u68, UDim.new(1, 0)),
    }
    v3.pos = UDim2.new(u64 + u68, UDim.new(0, 0))
    v16.Subscribe = createElement_4(LegCell, v3)
    v11.restartRow = createElement("Frame", v15, v16)
    v12 = nil

    if connectivity.timeToConnectedMs and 0 < connectivity.timeToConnectedMs then
        v12 = string.format("%.0f ms", connectivity.timeToConnectedMs)
    end

    local createElement_5 = Roact.createElement
    v16 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = #v10 + 2}
    v1 = {}
    v1.Label = Roact.createElement(
        CellLabel,
        {
            text = "Time to connected",
            size = UDim2.new(u64, UDim.new(1, 0)),
            pos = UDim2.new(0, 0, 0, 0),
            textTruncate = Enum.TextTruncate.AtEnd,
        }
    )
    v1.Publish = Roact.createElement(
        LegCell,
        {
            text = if v12 == nil then "—" else if v12 ~= "" then v12 else "—",
            size = UDim2.new(u68, UDim.new(1, 0)),
            pos = UDim2.new(u64, UDim.new(0, 0)),
        }
    )
    local createElement_8 = Roact.createElement
    v4 = {
        text = if v12 == nil then "—" else if v12 ~= "" then v12 else "—",
        size = UDim2.new(u68, UDim.new(1, 0)),
    }
    v4.pos = UDim2.new(u64 + u68, UDim.new(0, 0))
    v1.Subscribe = createElement_8(LegCell, v4)
    v11.timeToConnectedRow = createElement_5("Frame", v16, v1)
    v13 = formatSelectedCandidatePair(connectivity.selectedCandidatePairLocalTypePublish, connectivity.selectedCandidatePairRemoteTypePublish, connectivity.selectedCandidatePairLocalProtocolPublish)
    v15 = formatSelectedCandidatePair(connectivity.selectedCandidatePairLocalTypeSubscribe, connectivity.selectedCandidatePairRemoteTypeSubscribe, connectivity.selectedCandidatePairLocalProtocolSubscribe)
    local createElement_9 = Roact.createElement
    v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = #v10 + 3}
    v3 = {
        Label = Roact.createElement(
            CellLabel,
            {
                text = "Selected candidate pair",
                size = UDim2.new(u64, UDim.new(1, 0)),
                pos = UDim2.new(0, 0, 0, 0),
                textTruncate = Enum.TextTruncate.AtEnd,
            }
        ),
    }
    v3.Publish = Roact.createElement(
        LegCell,
        {
            text = if v13 == nil then "—" else if v13 ~= "" then v13 else "—",
            size = UDim2.new(u68, UDim.new(1, 0)),
            pos = UDim2.new(u64, UDim.new(0, 0)),
        }
    )
    local createElement_12 = Roact.createElement
    local v17 = {
        text = if v15 == nil then "—" else if v15 ~= "" then v15 else "—",
        size = UDim2.new(u68, UDim.new(1, 0)),
    }
    v17.pos = UDim2.new(u64 + u68, UDim.new(0, 0))
    v3.Subscribe = createElement_12(LegCell, v17)
    v11.selectedCandidatePairRow = createElement_9("Frame", v2, v3)
    local createElement_13 = Roact.createElement
    v2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = layoutOrder,
    }
    v3 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    v4 = v9
        and Roact.createElement(
            GroupHeader,
            {title = "Transport state", subtitle = "publish / subscribe compared", layoutOrder = 1}
        )
        or Roact.createElement(
            CellLabel,
            {
                text = "Transport state",
                bold = true,
                layoutOrder = 1,
                size = UDim2.new(1, 0, 0, 20),
                pos = UDim2.new(),
            }
        )
    v3.Title = v4
    local createElement_16 = Roact.createElement
    v17 = {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20)}

    if not v9 then
        v5 = {
            Label = Roact.createElement(
                CellLabel,
                {
                    text = "",
                    size = UDim2.new(u64, UDim.new(1, 0)),
                    pos = UDim2.new(0, 0, 0, 0),
                }
            ),
        }
        v5.Publish = Roact.createElement(
            CellLabel,
            {
                text = "PUBLISH",
                bold = true,
                size = UDim2.new(u68, UDim.new(1, 0)),
                pos = UDim2.new(u64, UDim.new(0, 0)),
            }
        )
        v5.Subscribe = Roact.createElement(
            CellLabel,
            {
                text = "SUBSCRIBE",
                bold = true,
                size = UDim2.new(u68, UDim.new(1, 0)),
                pos = UDim2.new(u64 + u68, UDim.new(0, 0)),
            }
        )
    else
        v5 = {
            Label = Roact.createElement(
                CellLabel,
                {
                    text = "",
                    size = UDim2.new(u64, UDim.new(1, 0)),
                    pos = UDim2.new(0, 0, 0, 0),
                }
            ),
        }
        v5.Publish = Roact.createElement(
            HeaderCell,
            {
                text = "Publish",
                size = UDim2.new(u68, UDim.new(1, 0)),
                pos = UDim2.new(u64, UDim.new(0, 0)),
            }
        )
        v5.Subscribe = Roact.createElement(
            HeaderCell,
            {
                text = "Subscribe",
                size = UDim2.new(u68, UDim.new(1, 0)),
                pos = UDim2.new(u64 + u68, UDim.new(0, 0)),
            }
        )
    end

    v3.Header = createElement_16("Frame", v17, v5)
    v3.Rows = Roact.createElement(
        "Frame",
        {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            Rows = Roact.createFragment(v11),
        }
    )

    return createElement_13("Frame", v2, v3)
end

local function formatMLineIndex(a1) -- Line: 401
    local sdpMLineIndex = a1.sdpMLineIndex

    if sdpMLineIndex == nil then
        return "—"
    end

    return (tostring(sdpMLineIndex))
end

local function formatOrDash(a1) -- Line: 409; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return "—"
end

local function TypePill(a1) -- Line: 416; upvalues: u80 (val), u125 (val), Roact (val), Constants (val)
    local candidateType = a1.candidateType
    local v1 = candidateType and u80[candidateType] or u125
    local createElement = Roact.createElement
    local v2 = {BackgroundTransparency = 1, Size = a1.size, Position = a1.pos}
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0, 0, 0, 16),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = v1.background,
    }
    local v5 = {
        Corner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    v5.Padding = Roact.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7)}
    )
    v5.Label = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = if candidateType == nil then "—" else if candidateType ~= "" then candidateType else "—",
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = Constants.Font.MainWindow,
            TextSize = Constants.DefaultFontSize.MainWindow - 2,
            TextColor3 = v1.text,
            TextXAlignment = Enum.TextXAlignment.Center,
        }
    )
    v3.Pill = createElement_2("Frame", v4, v5)

    return createElement("Frame", v2, v3)
end

local u172 = {}

local function parseIceCandidateCached(a1)
    -- Line: 459
    -- upvalues: IceCandidateParser (val), u172 (val)
    -- types: a1: string?
    if not a1 then
        return IceCandidateParser(a1)
    end

    local v1 = u172[a1]

    if v1 == nil then
        u172[a1] = (IceCandidateParser(a1))
    end

    return v1
end

local function CandidateTable(a1)
    -- Line: 471
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), IceCandidateParser (val), u172 (val), Roact (val), TypePill (val)
    -- upvalues: u139 (val), CellLabel (val), u143 (val), u147 (val), u151 (val), u155 (val), u159 (val), u52 (val)
    -- upvalues: u56 (val), u60 (val), HeaderCell (val), GroupHeader (val)
    -- types: a1: table
    local candidate, component, createElement_19, createElement_21, createElement_22, createElement_23,
        createElement_24, createElement_25, createElement_26, createElement_29, priority, protocol, sdpMLineIndex,
        sdpMLineIndex_2, sdpMid, v1, v2, v3, v4, v5, v6, v7, v8
    local title = a1.title
    local candidates = a1.candidates or {}
    local layoutOrder = a1.layoutOrder
    local v9 = GetFFlagVoiceDebugConsoleV2()
    local v10 = {}
    local v11 = nil
    local v12 = nil

    for i, j in candidates, v11, v12 do
        if not v9 then
            v1 = "candidate" .. i
            createElement_26 = Roact.createElement
            v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = i}
            v5 = {
                Candidate = Roact.createElement(
                    CellLabel,
                    {
                        text = j.candidate,
                        size = UDim2.new(u52, UDim.new(1, 0)),
                        pos = UDim2.new(0, 0, 0, 0),
                        textTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
                SdpMid = Roact.createElement(
                    CellLabel,
                    {
                        text = j.sdpMid,
                        size = UDim2.new(u56, UDim.new(1, 0)),
                        pos = UDim2.new(u52, UDim.new(0, 0)),
                        textTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
            }
            createElement_29 = Roact.createElement
            v7 = {}
            sdpMLineIndex_2 = j.sdpMLineIndex
            v7.text = if sdpMLineIndex_2 ~= nil then tostring(sdpMLineIndex_2) else "—"
            v7.size = UDim2.new(u60, UDim.new(1, 0))
            v7.pos = UDim2.new(u52 + u56, UDim.new(0, 0))
            v5.SdpMLineIndex = createElement_29(CellLabel, v7)
            v10[v1] = (createElement_26("Frame", v4, v5))
        else
            candidate = j.candidate

            if candidate then
                v3 = u172[candidate]

                if v3 == nil then
                    u172[candidate] = (IceCandidateParser(candidate))
                end

                v1 = v3
            else
                v1 = IceCandidateParser(candidate)
            end

            v2 = "candidate" .. i
            createElement_19 = Roact.createElement
            v5 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = i}
            v6 = {
                Type = Roact.createElement(
                    TypePill,
                    {
                        candidateType = v1.candidateType,
                        size = UDim2.new(u139, UDim.new(1, 0)),
                        pos = UDim2.new(0, 0, 0, 0),
                    }
                ),
            }
            createElement_21 = Roact.createElement
            v8 = {}
            protocol = v1.protocol
            v8.text = if protocol == nil then "—" else if protocol ~= "" then protocol else "—"
            v8.size = UDim2.new(u143, UDim.new(1, 0))
            v8.pos = UDim2.new(u139, UDim.new(0, 0))
            v6.Proto = createElement_21(CellLabel, v8)
            createElement_22 = Roact.createElement
            v8 = {}
            priority = v1.priority
            v8.text = if priority == nil then "—" else if priority ~= "" then priority else "—"
            v8.size = UDim2.new(u147, UDim.new(1, 0))
            v8.pos = UDim2.new(u139 + u143, UDim.new(0, 0))
            v6.Priority = createElement_22(CellLabel, v8)
            createElement_23 = Roact.createElement
            v8 = {}
            component = v1.component
            v8.text = if component == nil then "—" else if component ~= "" then component else "—"
            v8.size = UDim2.new(u151, UDim.new(1, 0))
            v8.pos = UDim2.new(u139 + u143 + u147, UDim.new(0, 0))
            v6.Comp = createElement_23(CellLabel, v8)
            createElement_24 = Roact.createElement
            v8 = {}
            sdpMid = j.sdpMid
            v8.text = if sdpMid == nil then "—" else if sdpMid ~= "" then sdpMid else "—"
            v8.size = UDim2.new(u155, UDim.new(1, 0))
            v8.pos = UDim2.new(u139 + u143 + u147 + u151, UDim.new(0, 0))
            v8.textTruncate = Enum.TextTruncate.AtEnd
            v6.Mid = createElement_24(CellLabel, v8)
            createElement_25 = Roact.createElement
            v8 = {}
            sdpMLineIndex = j.sdpMLineIndex
            v8.text = if sdpMLineIndex ~= nil then tostring(sdpMLineIndex) else "—"
            v8.size = UDim2.new(u159, UDim.new(1, 0))
            v8.pos = UDim2.new(u139 + u143 + u147 + u151 + u155, UDim.new(0, 0))
            v6.Idx = createElement_25(CellLabel, v8)
            v10[v2] = (createElement_19("Frame", v5, v6))
        end
    end

    if next(v10) == nil then
        v10.placeholder = Roact.createElement(
            CellLabel,
            {
                text = "—",
                layoutOrder = 1,
                size = UDim2.new(1, 0, 0, 20),
                pos = UDim2.new(),
            }
        )
    end

    local v13 = if not v9 then
        Roact.createElement(
            "Frame",
            {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20)},
            {
                Candidate = Roact.createElement(
                    CellLabel,
                    {
                        text = "CANDIDATE",
                        bold = true,
                        size = UDim2.new(u52, UDim.new(1, 0)),
                        pos = UDim2.new(0, 0, 0, 0),
                    }
                ),
                SdpMid = Roact.createElement(
                    CellLabel,
                    {
                        text = "SDP MID",
                        bold = true,
                        size = UDim2.new(u56, UDim.new(1, 0)),
                        pos = UDim2.new(u52, UDim.new(0, 0)),
                    }
                ),
                SdpMLineIndex = Roact.createElement(
                    CellLabel,
                    {
                        text = "SDP MLINE INDEX",
                        bold = true,
                        size = UDim2.new(u60, UDim.new(1, 0)),
                        pos = UDim2.new(u52 + u56, UDim.new(0, 0)),
                    }
                ),
            }
        )
    else
        Roact.createElement(
            "Frame",
            {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20)},
            {
                Type = Roact.createElement(
                    HeaderCell,
                    {
                        text = "Type",
                        size = UDim2.new(u139, UDim.new(1, 0)),
                        pos = UDim2.new(0, 0, 0, 0),
                    }
                ),
                Proto = Roact.createElement(
                    HeaderCell,
                    {
                        text = "Proto",
                        size = UDim2.new(u143, UDim.new(1, 0)),
                        pos = UDim2.new(u139, UDim.new(0, 0)),
                    }
                ),
                Priority = Roact.createElement(
                    HeaderCell,
                    {
                        text = "Priority",
                        size = UDim2.new(u147, UDim.new(1, 0)),
                        pos = UDim2.new(u139 + u143, UDim.new(0, 0)),
                    }
                ),
                Comp = Roact.createElement(
                    HeaderCell,
                    {
                        text = "Comp",
                        size = UDim2.new(u151, UDim.new(1, 0)),
                        pos = UDim2.new(u139 + u143 + u147, UDim.new(0, 0)),
                    }
                ),
                Mid = Roact.createElement(
                    HeaderCell,
                    {
                        text = "Mid",
                        size = UDim2.new(u155, UDim.new(1, 0)),
                        pos = UDim2.new(u139 + u143 + u147 + u151, UDim.new(0, 0)),
                    }
                ),
                Idx = Roact.createElement(
                    HeaderCell,
                    {
                        text = "Idx",
                        size = UDim2.new(u159, UDim.new(1, 0)),
                        pos = UDim2.new(u139 + u143 + u147 + u151 + u155, UDim.new(0, 0)),
                    }
                ),
            }
        )
    local createElement_13 = Roact.createElement
    local v14 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = layoutOrder,
    }
    local v15 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    v1 = v9
        and Roact.createElement(
            GroupHeader,
            {
                layoutOrder = 1,
                title = title,
                subtitle = string.format("%d local", #candidates),
            }
        )
        or Roact.createElement(
            CellLabel,
            {
                bold = true,
                layoutOrder = 1,
                text = title,
                size = UDim2.new(1, 0, 0, 20),
                pos = UDim2.new(),
            }
        )
    v15.Title = v1
    v15.Header = v13
    v15.Rows = Roact.createElement(
        "Frame",
        {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            Rows = Roact.createFragment(v10),
        }
    )

    return createElement_13("Frame", v14, v15)
end

local function toRichTextSdp(a1) -- Line: 674; types: a1: string?
    if a1 == nil then
        return nil
    end

    return (string.gsub(
        string.gsub(
            a1,
            "[<>&\"']",
            {
                ["<"] = "&lt;",
                [">"] = "&gt;",
                ["&"] = "&amp;",
                ["\""] = "&quot;",
                ["'"] = "&apos;",
            }
        ),
        "redacted",
        string.format("<font color=\"#%s\">redacted</font>", "6B6F75")
    ))
end

local u180 = Roact.PureComponent:extend("SdpSection")

function u180.init(a1) -- Line: 689
    a1.state = {expanded = false}

    function a1.onButtonPress() -- Line: 694; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 695
            return {expanded = not a1.expanded}
        end)
    end
end

function u180.render(a1)
    -- Line: 703
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), Roact (val), BannerButton (val), CellLabel (val), Constants (val)
    local v1
    local label = a1.props.label
    local sdp = a1.props.sdp
    local layoutOrder = a1.props.layoutOrder
    local v2 = GetFFlagVoiceDebugConsoleV2()
    local v3 = false

    if sdp ~= nil then
        v3 = sdp ~= ""
    end

    local v4 = not (not v2 or not v3)
        and (if sdp ~= nil then
            string.gsub(
                string.gsub(
                    sdp,
                    "[<>&\"']",
                    {
                        ["<"] = "&lt;",
                        [">"] = "&gt;",
                        ["&"] = "&amp;",
                        ["\""] = "&quot;",
                        ["'"] = "&apos;",
                    }
                ),
                "redacted",
                string.format("<font color=\"#%s\">redacted</font>", "6B6F75")
            )
        else
            nil)
        or sdp
    local createElement = Roact.createElement
    local v5 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = layoutOrder,
    }
    local v6 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    local createElement_3 = Roact.createElement
    local v7 = {
        hideLines = true,
        layoutOrder = 1,
        size = UDim2.new(1, 0, 0, 20),
        isExpanded = a1.state.expanded,
        isExpandable = v3,
    }
    v7.onButtonPress = v3 and a1.onButtonPress or nil
    v6.Button = createElement_3(
        BannerButton,
        v7,
        {
            Label = Roact.createElement(
                CellLabel,
                {
                    text = v3 and label or string.format("%s: —", label),
                    size = UDim2.new(1, -20, 1, 0),
                    pos = UDim2.new(0, 20, 0, 0),
                }
            ),
        }
    )

    if not v3 or not a1.state.expanded then
        v1 = nil
    else
        local createElement_5 = Roact.createElement
        v7 = {
            TextWrapped = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Text = v4,
            RichText = v2,
        }
        local MainWindow = v2 and Constants.DefaultFontSize.MainWindow - 3
            or Constants.DefaultFontSize.MainWindow
        v7.TextSize = MainWindow
        v7.TextColor3 = Constants.Color.Text
        v7.TextXAlignment = Enum.TextXAlignment.Left
        v7.TextYAlignment = Enum.TextYAlignment.Top
        v7.Font = Constants.Font.MainWindow
        v7.Size = UDim2.new(1, -20, 0, 0)
        v7.Position = UDim2.new(0, 20, 0, 0)
        v7.AutomaticSize = Enum.AutomaticSize.Y
        v1 = createElement_5("TextLabel", v7) or nil
    end

    v6.Content = v1

    return createElement("Frame", v5, v6)
end

return function(a1)
    -- Line: 757
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), Roact (val), TransportStateTable (val), CandidateTable (val)
    -- upvalues: GroupHeader (val), u180 (val), CollapsibleSection (val), MainRowPadding (val), CellLabel (val)
    -- types: a1: table
    local connectivity = a1.connectivity or {}
    local layoutOrder = a1.layoutOrder
    local v1 = GetFFlagVoiceDebugConsoleV2()
    local v2 = {}
    local v3 = v1
        and Roact.createElement(
            TransportStateTable,
            {layoutOrder = 1, connectivity = connectivity}
        )
        or nil
    v2.TransportState = v3
    v2.PublishCandidates = Roact.createElement(
        CandidateTable,
        {
            title = "Publish ICE candidates",
            layoutOrder = 2,
            candidates = connectivity.icePublishCandidates,
        }
    )
    v2.SubscribeCandidates = Roact.createElement(
        CandidateTable,
        {
            title = "Subscribe ICE candidates",
            layoutOrder = 3,
            candidates = connectivity.iceSubscribeCandidates,
        }
    )
    v3 = v1
        and Roact.createElement(
            GroupHeader,
            {title = "Session descriptions", subtitle = "addresses redacted", layoutOrder = 4}
        )
        or nil
    v2.SessionDescriptionsHeader = v3
    v2.PublishOffer = Roact.createElement(
        u180,
        {label = "Publish offer", layoutOrder = 5, sdp = connectivity.sdpPublishOffer}
    )
    v2.PublishRemoteAnswer = Roact.createElement(
        u180,
        {
            label = "Publish remote answer",
            layoutOrder = 6,
            sdp = connectivity.sdpPublishRemoteAnswer,
        }
    )
    v2.SubscribeRemoteOffer = Roact.createElement(
        u180,
        {
            label = "Subscribe remote offer",
            layoutOrder = 7,
            sdp = connectivity.sdpSubscribeRemoteOffer,
        }
    )
    v2.SubscribeAnswer = Roact.createElement(
        u180,
        {label = "Subscribe answer", layoutOrder = 8, sdp = connectivity.sdpSubscribeAnswer}
    )

    if v1 then
        return Roact.createElement(
            CollapsibleSection,
            {title = "Connectivity", layoutOrder = layoutOrder},
            v2
        )
    end

    v2.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, MainRowPadding),
        }
    )
    v2.SectionHeader = Roact.createElement(
        CellLabel,
        {
            text = "CONNECTIVITY",
            bold = true,
            layoutOrder = 0,
            size = UDim2.new(1, 0, 0, 20),
            pos = UDim2.new(),
        }
    )

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = layoutOrder,
        },
        v2
    )
end