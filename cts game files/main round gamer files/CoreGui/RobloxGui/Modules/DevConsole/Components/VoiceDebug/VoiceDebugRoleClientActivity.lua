-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleClientActivity
-- Decompile time: 4.40 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local InfoBanner = require(Components.InfoBanner)
local VirtualList = require(Components.VirtualList)
local Constants = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local function visibleOperations(a1, a2)
    -- Line: 28
    -- upvalues: VoiceDebugRoleAccess (val)
    -- types: a1: table, a2: string
    local v1 = {}

    for i, j in a1 do
        if VoiceDebugRoleAccess.canSeeOperation(a2, j.operationType)
            and not VoiceDebugRoleAccess.canSeeOperationSummary(a2, j.operationType) then
            v1[#v1 + 1] = j
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 38
            return a2.timestampSeconds < a1.timestampSeconds
        end
    )

    return v1
end

local function labelRows(a1, a2)
    -- Line: 44
    -- upvalues: VoiceDebugRoleLabels (val), VoiceDebugViewerRole (val)
    -- types: a1: table, a2: string
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1, v4, v5 do
        v1 = VoiceDebugRoleLabels.labelForOperation(v6, j.operationType, j.name)

        if v6 ~= VoiceDebugViewerRole.Player or v1 ~= v3 then
            v2[#v2 + 1] = v1
        end

        v3 = v1
    end

    return v2
end

local function SummaryRow(a1)
    -- Line: 57
    -- upvalues: VoiceDebugRoleConstants (val), Roact (val), CellLabel (val), Constants (val)
    -- types: a1: table
    local v1 = VoiceDebugRoleConstants.SUMMARY_VALUE_WIDTH + VoiceDebugRoleConstants.SUMMARY_RATE_WIDTH
        + VoiceDebugRoleConstants.SUMMARY_COLUMN_GAP
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
            LayoutOrder = a1.layoutOrder,
        },
        {
            Label = Roact.createElement(
                CellLabel,
                {
                    text = a1.label,
                    size = UDim2.new(1, -v1, 1, 0),
                    pos = UDim2.new(0, 0, 0, 0),
                    textTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
            Count = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = string.format(VoiceDebugRoleConstants.Text.CountFormat, a1.summary.count),
                    Size = UDim2.new(0, VoiceDebugRoleConstants.SUMMARY_VALUE_WIDTH, 1, 0),
                    Position = UDim2.new(1, -v1, 0, 0),
                    Font = Constants.Font.MainWindowBold,
                    TextSize = Constants.DefaultFontSize.MainWindow,
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }
            ),
            Rate = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = string.format(VoiceDebugRoleConstants.Text.RateFormat, a1.summary.perMinute),
                    Size = UDim2.new(0, VoiceDebugRoleConstants.SUMMARY_RATE_WIDTH, 1, 0),
                    Position = UDim2.new(1, -VoiceDebugRoleConstants.SUMMARY_RATE_WIDTH, 0, 0),
                    Font = Constants.Font.MainWindow,
                    TextSize = Constants.DefaultFontSize.MainWindow,
                    TextColor3 = Constants.Color.BorderGray,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 106
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugRoleAccess (val), Roact (val), SummaryRow (val)
    -- upvalues: VoiceDebugOperationLabels (val), VoiceDebugRoleDerived (val), labelRows (val), visibleOperations (val)
    -- upvalues: VoiceDebugRoleConstants (val), CollapsibleSection (val), InfoBanner (val), VirtualList (val)
    -- upvalues: VoiceDebugRoleLogRow (val)
    -- types: a1: table
    local createElement_6, v1

    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    local remoteOperations = a1.remoteOperations or {}
    local operations = remoteOperations.operations or {}
    local viewerRole = a1.viewerRole
    local v2 = {}

    for i, j in VoiceDebugRoleAccess.getSummarizedOperationOrder() do
        if VoiceDebugRoleAccess.canSeeOperationSummary(viewerRole, j) then
            createElement_6 = Roact.createElement
            v1 = {
                label = VoiceDebugOperationLabels.labelForOperationType(j),
                summary = VoiceDebugRoleDerived.summarizeOperations(operations, j, remoteOperations.nativeNowSeconds),
                layoutOrder = i,
            }
            v2[j] = (createElement_6(SummaryRow, v1))
        end
    end

    local v3 = false

    if remoteOperations.operations ~= nil then
        v3 = remoteOperations.opQueueCaptureEnabled ~= true
    end

    local v4 = labelRows(visibleOperations(operations, viewerRole), viewerRole)
    local LOG_ROW_HEIGHT = VoiceDebugRoleConstants.LOG_ROW_HEIGHT

    return Roact.createElement(
        CollapsibleSection,
        {
            title = VoiceDebugRoleConstants.Text.ClientActivityTitle,
            layoutOrder = a1.layoutOrder,
        },
        {
            CaptureNotice = if not v3 then
                nil
            else
                Roact.createElement(
                    InfoBanner,
                    {
                        layoutOrder = 0,
                        text = VoiceDebugRoleConstants.Text.ActivityCaptureOffBanner,
                    }
                ),
            Summary = if next(v2) == nil then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        UIListLayout = Roact.createElement(
                            "UIListLayout",
                            {SortOrder = Enum.SortOrder.LayoutOrder}
                        ),
                        Rows = Roact.createFragment(v2),
                    }
                ),
            List = Roact.createElement(
                VirtualList,
                {
                    layoutOrder = 2,
                    items = v4,
                    rowHeight = LOG_ROW_HEIGHT,
                    renderItem = function(a1, a2) -- Line: 169; upvalues: Roact (upval), VoiceDebugRoleLogRow (upval)
                        return Roact.createElement(
                            VoiceDebugRoleLogRow,
                            {text = a1, layoutOrder = a2}
                        )
                    end,
                    size = UDim2.new(1, 0, 0, if not (#v4 > 0) then LOG_ROW_HEIGHT * VoiceDebugRoleConstants.EMPTY_LIST_ROW_COUNT else math.min(#v4 * LOG_ROW_HEIGHT, VoiceDebugRoleConstants.MAX_ACTIVITY_LIST_HEIGHT)),
                    emptyText = VoiceDebugRoleConstants.Text.NoActivityYet,
                }
            ),
        }
    )
end