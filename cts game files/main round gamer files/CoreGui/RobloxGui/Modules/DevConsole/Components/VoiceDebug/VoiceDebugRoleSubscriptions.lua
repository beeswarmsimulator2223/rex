-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleSubscriptions
-- Decompile time: 9.04 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local Constants = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugRoleHeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)
local Text = VoiceDebugRoleConstants.Text
local u54 = UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE, 0)
local SSRC_COLUMN_INDEX = VoiceDebugRoleConstants.SSRC_COLUMN_INDEX
local u56 = {}
local v1 = {key = "culled", header = Text.CulledHeader}
local v2 = {key = "isMuted", header = Text.MutedHeader}
local v3 = {key = "isMutedLocally", header = Text.MutedLocallyHeader}
u56[1] = v1
u56[2] = v2
u56[3] = v3

local function columnPos(a1) -- Line: 27; upvalues: VoiceDebugRoleConstants (val); types: a1: number
    return UDim2.new(UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE * a1, 0), UDim.new(0, 0))
end

local function formatHexSsrc(a1) -- Line: 31; upvalues: Text (val); types: a1: number?
    if type(a1) == "number" and a1 == a1 and a1 % 1 == 0 then
        return string.format(Text.SsrcFormat, a1)
    end

    return Text.Unknown
end

local function formatYesNo(a1) -- Line: 38; upvalues: Text (val); types: a1: boolean?
    if type(a1) ~= "boolean" then
        return Text.Unknown
    end

    if a1 then
        return Text.Yes
    end

    return Text.No
end

local function Badge(a1)
    -- Line: 52
    -- upvalues: Roact (val), VoiceDebugRoleConstants (val), Constants (val)
    -- types: a1: table
    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = a1.size, Position = a1.pos},
        {
            Pill = Roact.createElement(
                "TextLabel",
                {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, VoiceDebugRoleConstants.CENTER_Y_SCALE),
                    Position = UDim2.new(0, 0, VoiceDebugRoleConstants.CENTER_Y_SCALE, 0),
                    Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstants.BADGE_HEIGHT),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Text = a1.text,
                    Font = Constants.Font.MainWindow,
                    TextSize = Constants.DefaultFontSize.MainWindow
                        + VoiceDebugRoleConstants.BADGE_TEXT_SIZE_DELTA,
                    TextColor3 = VoiceDebugRoleConstants.BADGE_TEXT_COLOR,
                    BackgroundColor3 = VoiceDebugRoleConstants.BADGE_BACKGROUND_COLOR,
                },
                {
                    Corner = Roact.createElement(
                        "UICorner",
                        {
                            CornerRadius = UDim.new(0, VoiceDebugRoleConstants.BADGE_CORNER_RADIUS),
                        }
                    ),
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, VoiceDebugRoleConstants.BADGE_PADDING_X),
                            PaddingRight = UDim.new(0, VoiceDebugRoleConstants.BADGE_PADDING_X),
                        }
                    ),
                }
            ),
        }
    )
end

local function FlagCell(a1)
    -- Line: 81
    -- upvalues: u54 (val), VoiceDebugRoleConstants (val), VoiceDebugViewerRole (val), Roact (val), Badge (val)
    -- upvalues: CellLabel (val), Text (val)
    -- types: a1: table
    local v1 = a1.subscription[a1.field]
    local v2 = UDim2.new(u54, UDim.new(1, 0))
    local v3 = UDim2.new(UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE * a1.index, 0), UDim.new(0, 0))

    if a1.viewerRole == VoiceDebugViewerRole.Player then
        if v1 == true then
            return Roact.createElement(
                Badge,
                {
                    text = VoiceDebugRoleConstants.PlayerSubscriptionBadges[a1.field],
                    size = v2,
                    pos = v3,
                }
            )
        end

        return nil
    end

    local createElement_2 = Roact.createElement
    local v4 = {}
    local Unknown = if type(v1) == "boolean" then
        if not v1 then Text.No else Text.Yes
    else
        Text.Unknown
    v4.text = Unknown
    v4.size = v2
    v4.pos = v3

    return createElement_2(CellLabel, v4)
end

local function HeaderCell(a1)
    -- Line: 109
    -- upvalues: Roact (val), VoiceDebugRoleHeaderCell (val), u54 (val), VoiceDebugRoleConstants (val)
    -- types: a1: table
    return Roact.createElement(
        VoiceDebugRoleHeaderCell,
        {
            text = a1.text,
            size = UDim2.new(u54, UDim.new(1, 0)),
            pos = UDim2.new(UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE * a1.index, 0), UDim.new(0, 0)),
        }
    )
end

return function(a1)
    -- Line: 117
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), Roact (val), HeaderCell (val), Text (val), SSRC_COLUMN_INDEX (val)
    -- upvalues: u56 (val), CellLabel (val), u54 (val), VoiceDebugRoleConstants (val), FlagCell (val), Constants (val)
    -- upvalues: CollapsibleSection (val)
    -- types: a1: table
    local audioSsrc, createElement_9, v1, v2, v3

    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    local subscriptions = a1.subscriptions or {}
    local viewerRole = a1.viewerRole
    local v4 = {
        AudioSsrc = Roact.createElement(
            HeaderCell,
            {text = Text.AudioSsrcHeader, index = SSRC_COLUMN_INDEX}
        ),
    }

    for i, j in u56 do
        v4[j.key] = (Roact.createElement(
            HeaderCell,
            {text = j.header, index = i}
        ))
    end

    local v5 = {}
    local v6 = nil
    local v7 = nil

    for k, n in subscriptions, v6, v7 do
        v1 = {}
        createElement_9 = Roact.createElement
        v3 = {}
        audioSsrc = n.audioSsrc
        v3.text = if type(audioSsrc) ~= "number" then
            Text.Unknown
        else
            if audioSsrc ~= audioSsrc then
                Text.Unknown
            else
                if audioSsrc % 1 == 0 then
                    string.format(Text.SsrcFormat, audioSsrc)
                else
                    Text.Unknown
        v3.size = UDim2.new(u54, UDim.new(1, 0))
        v3.pos = UDim2.new(UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE * SSRC_COLUMN_INDEX, 0), UDim.new(0, 0))
        v1.AudioSsrc = createElement_9(CellLabel, v3)

        for m, i5 in u56 do
            v1[i5.key] = (Roact.createElement(
                FlagCell,
                {subscription = n, field = i5.key, index = m, viewerRole = viewerRole}
            ))
        end

        v2 = "subscription" .. k
        v5[v2] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
                LayoutOrder = k,
                BackgroundColor3 = Constants.Color.TextBoxGray,
                BackgroundTransparency = if n.culled ~= true then 1 else VoiceDebugRoleConstants.CULLED_ROW_TRANSPARENCY,
            },
            v1
        ))
    end

    if next(v5) == nil then
        v5.placeholder = Roact.createElement(
            CellLabel,
            {
                layoutOrder = 1,
                text = Text.Unknown,
                size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
                pos = UDim2.new(),
            }
        )
    end

    return Roact.createElement(
        CollapsibleSection,
        {title = Text.SubscriptionsTitle, layoutOrder = a1.layoutOrder},
        {
            Table = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {SortOrder = Enum.SortOrder.LayoutOrder}
                    ),
                    Header = Roact.createElement(
                        "Frame",
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
                        },
                        v4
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
                            Rows = Roact.createFragment(v5),
                        }
                    ),
                }
            ),
        }
    )
end