-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.MainViewSubscriptionsPanel
-- Decompile time: 8.67 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local Constants = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSection = require(script.Parent.CollapsibleSection)

require(script.Parent.VoiceDebugData)

local u37 = UDim.new(0.13, 0)
local u41 = UDim.new(0.11, 0)
local u45 = UDim.new(0.11, 0)
local u49 = UDim.new(0.12, 0)
local u53 = UDim.new(0.11, 0)
local u57 = UDim.new(0.14, 0)
local u61 = UDim.new(0.1, 0)
local u65 = UDim.new(0.09, 0)
local u69 = UDim.new(0.09, 0)
local u70 = u37 + u41
local u71 = u70 + u45
local u72 = u71 + u49
local u73 = u72 + u53
local u74 = u73 + u57
local u75 = u74 + u61
local u76 = u75 + u65
local TextBoxGray = Constants.Color.TextBoxGray

local function formatHexSsrc(a1) -- Line: 37; types: a1: number?
    if type(a1) == "number" and a1 == a1 and a1 % 1 == 0 then
        return string.format("0x%08X", a1)
    end

    return "—"
end

local function formatOrDash(a1) -- Line: 44
    if a1 ~= nil and a1 ~= "" then
        return (tostring(a1))
    end

    return "—"
end

local function formatBool(a1) -- Line: 51; types: a1: boolean?
    if type(a1) ~= "boolean" then
        return "—"
    end

    if a1 then
        return "Yes"
    end

    return "No"
end

local function formatBitrate(a1) -- Line: 58
    if a1.culled == true then
        return "—"
    end

    local incomingBitrateKbps = a1.incomingBitrateKbps

    if type(incomingBitrateKbps) ~= "number" then
        return "—"
    end

    return string.format("%.2f kbps", incomingBitrateKbps)
end

local function formatCodec(a1) -- Line: 69
    if a1.culled == true then
        return "—"
    end

    local codecName = a1.codecName

    if codecName ~= nil and codecName ~= "" then
        return (tostring(codecName))
    end

    return "—"
end

local function HeaderCell(a1) -- Line: 76; upvalues: Roact (val), Constants (val)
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

local function SubscriptionsTable(a1)
    -- Line: 89
    -- upvalues: Roact (val), TextBoxGray (val), CellLabel (val), u37 (val), u41 (val), u37 (val), u45 (val), u70 (val)
    -- upvalues: u49 (val), u71 (val), u53 (val), u72 (val), u57 (val), u73 (val), u61 (val), u74 (val), u65 (val)
    -- upvalues: u75 (val), u69 (val), u76 (val), HeaderCell (val)
    -- types: a1: table
    local audioMid, audioSsrc, codecName, createElement_16, createElement_17, createElement_18, createElement_19,
        createElement_20, createElement_21, createElement_22, createElement_23, createElement_24, createElement_25,
        culled, feedReferenceId, incomingBitrateKbps, isMuted, isMutedLocally, userId, v1, v2, v3, v4, v5, v6
    local subscriptions = a1.subscriptions or {}
    local layoutOrder = a1.layoutOrder
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in subscriptions, v8, v9 do
        v6 = j.culled == true
        v1 = "subscription" .. i
        createElement_16 = Roact.createElement
        v2 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 20),
            LayoutOrder = i,
            BackgroundColor3 = TextBoxGray,
        }
        v2.BackgroundTransparency = if not v6 then 1 else 0.6
        v3 = {}
        createElement_17 = Roact.createElement
        v4 = {}
        audioSsrc = j.audioSsrc
        v4.text = if type(audioSsrc) ~= "number" then
            "—"
        else
            if audioSsrc ~= audioSsrc then
                "—"
            else
                if audioSsrc % 1 == 0 then string.format("0x%08X", audioSsrc) else "—"
        v4.size = UDim2.new(u37, UDim.new(1, 0))
        v4.pos = UDim2.new(0, 0, 0, 0)
        v3.AudioSsrc = createElement_17(CellLabel, v4)
        createElement_18 = Roact.createElement
        v4 = {}
        feedReferenceId = j.feedReferenceId
        v4.text = if feedReferenceId == nil then
            "—"
        else
            if feedReferenceId ~= "" then tostring(feedReferenceId) else "—"
        v4.size = UDim2.new(u41, UDim.new(1, 0))
        v4.pos = UDim2.new(u37, UDim.new(0, 0))
        v3.FeedId = createElement_18(CellLabel, v4)
        createElement_19 = Roact.createElement
        v4 = {}
        userId = j.userId
        v4.text = if userId == nil then "—" else if userId ~= "" then tostring(userId) else "—"
        v4.size = UDim2.new(u45, UDim.new(1, 0))
        v4.pos = UDim2.new(u70, UDim.new(0, 0))
        v3.UserId = createElement_19(CellLabel, v4)
        createElement_20 = Roact.createElement
        v4 = {}
        audioMid = j.audioMid
        v4.text = if audioMid == nil then
            "—"
        else
            if audioMid ~= "" then tostring(audioMid) else "—"
        v4.size = UDim2.new(u49, UDim.new(1, 0))
        v4.pos = UDim2.new(u71, UDim.new(0, 0))
        v4.textTruncate = Enum.TextTruncate.AtEnd
        v3.AudioMid = createElement_20(CellLabel, v4)
        createElement_21 = Roact.createElement
        v4 = {}

        if j.culled ~= true then
            incomingBitrateKbps = j.incomingBitrateKbps
            v5 = if type(incomingBitrateKbps) == "number" then
                string.format("%.2f kbps", incomingBitrateKbps)
            else
                "—"
        else
            v5 = "—"
        end

        v4.text = v5
        v4.size = UDim2.new(u53, UDim.new(1, 0))
        v4.pos = UDim2.new(u72, UDim.new(0, 0))
        v3.Bitrate = createElement_21(CellLabel, v4)
        createElement_22 = Roact.createElement
        v4 = {}

        if j.culled ~= true then
            codecName = j.codecName
            v5 = if codecName == nil then
                "—"
            else
                if codecName ~= "" then tostring(codecName) else "—"
        else
            v5 = "—"
        end

        v4.text = v5
        v4.size = UDim2.new(u57, UDim.new(1, 0))
        v4.pos = UDim2.new(u73, UDim.new(0, 0))
        v4.textTruncate = Enum.TextTruncate.AtEnd
        v3.Codec = createElement_22(CellLabel, v4)
        createElement_23 = Roact.createElement
        v4 = {}
        culled = j.culled
        v4.text = if type(culled) == "boolean" then if not culled then "No" else "Yes" else "—"
        v4.size = UDim2.new(u61, UDim.new(1, 0))
        v4.pos = UDim2.new(u74, UDim.new(0, 0))
        v3.Culled = createElement_23(CellLabel, v4)
        createElement_24 = Roact.createElement
        v4 = {}
        isMuted = j.isMuted
        v4.text = if type(isMuted) == "boolean" then if not isMuted then "No" else "Yes" else "—"
        v4.size = UDim2.new(u65, UDim.new(1, 0))
        v4.pos = UDim2.new(u75, UDim.new(0, 0))
        v3.Muted = createElement_24(CellLabel, v4)
        createElement_25 = Roact.createElement
        v4 = {}
        isMutedLocally = j.isMutedLocally
        v4.text = if type(isMutedLocally) == "boolean" then
            if not isMutedLocally then "No" else "Yes"
        else
            "—"
        v4.size = UDim2.new(u69, UDim.new(1, 0))
        v4.pos = UDim2.new(u76, UDim.new(0, 0))
        v3.MutedLocally = createElement_25(CellLabel, v4)
        v7[v1] = (createElement_16("Frame", v2, v3))
    end

    if next(v7) == nil then
        v7.placeholder = Roact.createElement(
            CellLabel,
            {
                text = "—",
                layoutOrder = 1,
                size = UDim2.new(1, 0, 0, 20),
                pos = UDim2.new(),
            }
        )
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = layoutOrder,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {SortOrder = Enum.SortOrder.LayoutOrder}
            ),
            Header = Roact.createElement(
                "Frame",
                {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20)},
                {
                    AudioSsrc = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Audio Ssrc",
                            size = UDim2.new(u37, UDim.new(1, 0)),
                            pos = UDim2.new(0, 0, 0, 0),
                        }
                    ),
                    FeedId = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Feed ID",
                            size = UDim2.new(u41, UDim.new(1, 0)),
                            pos = UDim2.new(u37, UDim.new(0, 0)),
                        }
                    ),
                    UserId = Roact.createElement(
                        HeaderCell,
                        {
                            text = "User ID",
                            size = UDim2.new(u45, UDim.new(1, 0)),
                            pos = UDim2.new(u70, UDim.new(0, 0)),
                        }
                    ),
                    AudioMid = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Audio Mid",
                            size = UDim2.new(u49, UDim.new(1, 0)),
                            pos = UDim2.new(u71, UDim.new(0, 0)),
                        }
                    ),
                    Bitrate = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Bitrate",
                            size = UDim2.new(u53, UDim.new(1, 0)),
                            pos = UDim2.new(u72, UDim.new(0, 0)),
                        }
                    ),
                    Codec = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Codec",
                            size = UDim2.new(u57, UDim.new(1, 0)),
                            pos = UDim2.new(u73, UDim.new(0, 0)),
                        }
                    ),
                    Culled = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Culled",
                            size = UDim2.new(u61, UDim.new(1, 0)),
                            pos = UDim2.new(u74, UDim.new(0, 0)),
                        }
                    ),
                    Muted = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Muted",
                            size = UDim2.new(u65, UDim.new(1, 0)),
                            pos = UDim2.new(u75, UDim.new(0, 0)),
                        }
                    ),
                    MutedLocally = Roact.createElement(
                        HeaderCell,
                        {
                            text = "Muted Locally",
                            size = UDim2.new(u69, UDim.new(1, 0)),
                            pos = UDim2.new(u76, UDim.new(0, 0)),
                        }
                    ),
                }
            ),
            Rows = Roact.createElement(
                "Frame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {SortOrder = Enum.SortOrder.LayoutOrder}
                    ),
                    Rows = Roact.createFragment(v7),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 240
    -- upvalues: Roact (val), CollapsibleSection (val), SubscriptionsTable (val)
    -- types: a1: table
    return Roact.createElement(
        CollapsibleSection,
        {title = "Subscriptions", layoutOrder = a1.layoutOrder},
        {
            Table = Roact.createElement(
                SubscriptionsTable,
                {layoutOrder = 1, subscriptions = a1.subscriptions}
            ),
        }
    )
end