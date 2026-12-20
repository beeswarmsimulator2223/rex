-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.MainViewRemoteOperationsPanel
-- Decompile time: 7.42 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local FilterChip = require(Components.FilterChip)
local InfoBanner = require(Components.InfoBanner)
local MergeObservedNames = require(Components.MergeObservedNames)
local OperationRow = require(Components.OperationRow)
local VirtualList = require(Components.VirtualList)
local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)

local function mergeChronologically(a1, a2) -- Line: 20; types: a1: table, a2: table
    local v1
    local v2 = table.create(#a1 + #a2)
    local v3 = 1
    local v4 = 1
    local v5, v6 = a1, a2

    while true do
        if v3 <= #v5 then
            if not (v3 <= #v5) then
                v1 = v6[v4]
                v2[#v2 + 1] = {
                    tag = "srv",
                    name = v1.name,
                    timestampSeconds = v1.timestampSeconds,
                    timestampText = v1.timestampText,
                }
                v4 = v4 + 1
            elseif #v6 < v4 then
                v1 = v5[v3]
                v2[#v2 + 1] = {
                    tag = "snt",
                    name = v1.name,
                    timestampSeconds = v1.timestampSeconds,
                    timestampText = v1.timestampText,
                }
                v3 = v3 + 1
            elseif not (v5[v3].timestampSeconds <= v6[v4].timestampSeconds) then
                v1 = v6[v4]
                v2[#v2 + 1] = {
                    tag = "srv",
                    name = v1.name,
                    timestampSeconds = v1.timestampSeconds,
                    timestampText = v1.timestampText,
                }
                v4 = v4 + 1
            else
                v1 = v5[v3]
                v2[#v2 + 1] = {
                    tag = "snt",
                    name = v1.name,
                    timestampSeconds = v1.timestampSeconds,
                    timestampText = v1.timestampText,
                }
                v3 = v3 + 1
            end

            continue
        end

        if not (v4 <= #v6) then
            break
        end

        if not (v3 <= #v5) then
            v1 = v6[v4]
            v2[#v2 + 1] = {
                tag = "srv",
                name = v1.name,
                timestampSeconds = v1.timestampSeconds,
                timestampText = v1.timestampText,
            }
            v4 = v4 + 1
        elseif #v6 < v4 then
            v1 = v5[v3]
            v2[#v2 + 1] = {
                tag = "snt",
                name = v1.name,
                timestampSeconds = v1.timestampSeconds,
                timestampText = v1.timestampText,
            }
            v3 = v3 + 1
        elseif not (v5[v3].timestampSeconds <= v6[v4].timestampSeconds) then
            v1 = v6[v4]
            v2[#v2 + 1] = {
                tag = "srv",
                name = v1.name,
                timestampSeconds = v1.timestampSeconds,
                timestampText = v1.timestampText,
            }
            v4 = v4 + 1
        else
            v1 = v5[v3]
            v2[#v2 + 1] = {
                tag = "snt",
                name = v1.name,
                timestampSeconds = v1.timestampSeconds,
                timestampText = v1.timestampText,
            }
            v3 = v3 + 1
        end
    end

    return v2
end

local v1 = Roact.Component:extend("RemoteOperationsPanel")

function v1.init(a1) -- Line: 39; upvalues: MergeObservedNames (val)
    local v1 = {}
    local remoteOperations = a1.props.remoteOperations or {}

    MergeObservedNames(
        remoteOperations.sent or {},
        v1,
        "name"
    )

    MergeObservedNames(
        remoteOperations.received or {},
        v1,
        "name"
    )

    a1.state = {observedNames = v1, excludedNames = {}}

    function a1.onChipActivated(a1_2) -- Line: 50; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 51; upvalues: a1_2 (val)
            local v1 = table.clone(a1.excludedNames)
            v1[a1_2] = not v1[a1_2] or nil

            return {excludedNames = v1}
        end)
    end
end

function v1.didUpdate(a1, a2) -- Line: 59; upvalues: MergeObservedNames (val)
    if a2.remoteOperations == a1.props.remoteOperations then
        return
    end

    local remoteOperations = a1.props.remoteOperations or {}
    local v1 = table.clone(a1.state.observedNames)
    local v2 = MergeObservedNames(
        remoteOperations.sent or {},
        v1,
        "name"
    )
    local v3 = MergeObservedNames(
        remoteOperations.received or {},
        v1,
        "name"
    )

    if v2 or v3 then
        a1:setState({observedNames = v1})
    end
end

function v1.render(a1)
    -- Line: 72
    -- upvalues: mergeChronologically (val), Roact (val), FilterChip (val), VoiceDebugOperationLabels (val)
    -- upvalues: CollapsibleSection (val), InfoBanner (val), VirtualList (val), OperationRow (val)
    local v1, v2
    local remoteOperations = a1.props.remoteOperations or {}
    local layoutOrder = a1.props.layoutOrder
    local excludedNames = a1.state.excludedNames
    local v3 = mergeChronologically(
        remoteOperations.sent or {},
        remoteOperations.received or {}
    )
    local v4 = {}

    for i = #v3, 1, -1 do
        v2 = v3[i]

        if not excludedNames[v2.name] then
            v4[#v4 + 1] = v2
        end
    end

    local v5 = {}
    local v6 = 0

    for j in a1.state.observedNames do
        v6 = v6 + 1
        v1 = "chip" .. j
        v5[v1] = (Roact.createElement(
            FilterChip,
            {
                name = VoiceDebugOperationLabels.labelForEventName(j),
                isOn = not excludedNames[j],
                layoutOrder = v6,
                onActivated = function() -- Line: 94; upvalues: a1 (val), j (val)
                    a1.onChipActivated(j)
                end,
            }
        ))
    end

    local v7 = remoteOperations.sent ~= nil
    v2 = remoteOperations.receivedCaptureEnabled == true
    local v8 = remoteOperations.sentCaptureEnabled == true
    local createElement = Roact.createElement
    v1 = {title = "Message Log"}
    v1.layoutOrder = layoutOrder
    local v9 = {}
    local v10 = v7
        and not v2
            and Roact.createElement(
                InfoBanner,
                {
                    layoutOrder = 1,
                    text = "Remote operation capture is off. Sent and received events appear here once it is on.",
                }
            )
        or v7
            and not v8
                and Roact.createElement(
                    InfoBanner,
                    {
                        layoutOrder = 1,
                        text = "Sent-event capture is off (FFlag::VoiceChatEventReplicatorWrapperEnabled). Received events are still shown below.",
                    }
                )
            or nil
    v9.Banner = v10
    v9.Filters = Roact.createElement(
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
                {
                    Wraps = true,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
            Chips = Roact.createFragment(v5),
        }
    )
    local createElement_4 = Roact.createElement
    local v11 = {
        rowHeight = 22,
        layoutOrder = 3,
        items = v4,
        renderItem = function(a1, a2)
            -- Line: 134
            -- upvalues: Roact (upval), OperationRow (upval), VoiceDebugOperationLabels (upval)
            return Roact.createElement(
                OperationRow,
                {
                    timestampText = a1.timestampText,
                    tag = a1.tag,
                    name = VoiceDebugOperationLabels.labelForEventName(a1.name),
                    layoutOrder = a2,
                }
            )
        end,
    }
    v11.size = UDim2.new(1, 0, 0, #v4 > 0 and math.min(#v4 * 22, 280) or 44)
    v11.emptyText = if not (#v3 > 0) then "No messages observed yet." else "No messages match filter."
    v9.List = createElement_4(VirtualList, v11)

    return createElement(CollapsibleSection, v1, v9)
end

v1._mergeChronologically = mergeChronologically

return v1