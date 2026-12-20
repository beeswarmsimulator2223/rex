-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.MainViewClientOperationQueuePanel
-- Decompile time: 6.87 ms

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

local function filterOperations(a1, a2, a3) -- Line: 22; types: a1: table, a2: table, a3: boolean
    local v1 = {}

    for i, j in a1 do
        if not a3 then
            if j.operationType ~= "ClientCullingOperation" and not a2[j.operationType] then
                v1[#v1 + 1] = j
            end
        elseif j.operationType == "ClientCullingOperation" then
            v1[#v1 + 1] = j
        end
    end

    return v1
end

local function nextChipState(a1, a2) -- Line: 43; types: a1: string, a2: table
    if a1 == "ClientCullingOperation" then
        return {
            excludedNames = a2.excludedNames,
            showCullingExclusively = not a2.showCullingExclusively,
        }
    end

    local v1 = table.clone(a2.excludedNames)

    if not a2.showCullingExclusively then
        v1[a1] = not v1[a1] or nil
    else
        v1[a1] = nil
    end

    return {showCullingExclusively = false, excludedNames = v1}
end

local v1 = Roact.Component:extend("ClientOperationQueuePanel")

function v1.init(a1) -- Line: 64; upvalues: MergeObservedNames (val), nextChipState (val)
    local v1 = {}
    MergeObservedNames(
        (a1.props.remoteOperations or {}).operations or {},
        v1,
        "operationType"
    )

    a1.state = {showCullingExclusively = false, observedNames = v1, excludedNames = {}}

    function a1.onChipActivated(a1_2) -- Line: 74; upvalues: a1 (val), nextChipState (upval)
        a1:setState(function(a1) -- Line: 75; upvalues: nextChipState (upval), a1_2 (val)
            return (nextChipState(a1_2, a1))
        end)
    end
end

function v1.didUpdate(a1, a2) -- Line: 81; upvalues: MergeObservedNames (val)
    if a2.remoteOperations == a1.props.remoteOperations then
        return
    end

    local remoteOperations = a1.props.remoteOperations or {}
    local operations = remoteOperations.operations or {}
    local v1 = table.clone(a1.state.observedNames)

    if MergeObservedNames(operations, v1, "operationType") then
        a1:setState({observedNames = v1})
    end
end

function v1.render(a1)
    -- Line: 92
    -- upvalues: filterOperations (val), Roact (val), FilterChip (val), VoiceDebugOperationLabels (val)
    -- upvalues: CollapsibleSection (val), InfoBanner (val), VirtualList (val), OperationRow (val)
    local v1
    local remoteOperations = a1.props.remoteOperations or {}
    local layoutOrder = a1.props.layoutOrder
    local excludedNames = a1.state.excludedNames
    local showCullingExclusively = a1.state.showCullingExclusively
    local v2 = filterOperations(
        remoteOperations.operations or {},
        excludedNames,
        showCullingExclusively
    )

    table.sort(
        v2,
        function(a1, a2) -- Line: 99
            return a2.timestampSeconds < a1.timestampSeconds
        end
    )

    local v3 = {}
    local v4 = 0
    local v5 = nil
    local v6 = nil

    for i in a1.state.observedNames, v5, v6 do
        v4 = v4 + 1
        v1 = "chip" .. i
        v3[v1] = (Roact.createElement(
            FilterChip,
            {
                name = VoiceDebugOperationLabels.labelForOperationType(i),
                isOn = if i ~= "ClientCullingOperation" then
                    not showCullingExclusively and not excludedNames[i]
                else
                    showCullingExclusively,
                layoutOrder = v4,
                onActivated = function() -- Line: 111; upvalues: a1 (val), i (val)
                    a1.onChipActivated(i)
                end,
            }
        ))
    end

    local v7 = remoteOperations.operations ~= nil
    v5 = remoteOperations.opQueueCaptureEnabled == true
    local createElement = Roact.createElement
    v1 = {}
    local v8 = v7
        and not v5
            and Roact.createElement(
                InfoBanner,
                {
                    layoutOrder = 1,
                    text = "Operation capture is off. Executed operations appear here once it is on.",
                }
            )
        or nil
    v1.CaptureNotice = v8
    v1.Filters = Roact.createElement(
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
            Chips = Roact.createFragment(v3),
        }
    )
    local createElement_4 = Roact.createElement
    local v9 = {
        rowHeight = 22,
        layoutOrder = 3,
        emptyText = "No activity observed yet.",
        items = v2,
        renderItem = function(a1, a2)
            -- Line: 147
            -- upvalues: VoiceDebugOperationLabels (upval), Roact (upval), OperationRow (upval)
            return Roact.createElement(
                OperationRow,
                {
                    tag = "op",
                    timestampText = a1.timestampText,
                    name = (VoiceDebugOperationLabels.labelForOperationType(a1.operationType))
                        .. ": "
                            .. VoiceDebugOperationLabels.humanizeName(a1.name:match("::(.+)$") or a1.name),
                    layoutOrder = a2,
                }
            )
        end,
    }
    v9.size = UDim2.new(1, 0, 0, #v2 > 0 and math.min(#v2 * 22, 320) or 44)
    v1.List = createElement_4(VirtualList, v9)

    return createElement(
        CollapsibleSection,
        {title = "Client Activity", layoutOrder = layoutOrder},
        v1
    )
end

v1._filterOperations = filterOperations

function v1._isChipOn(a1, a2, a3) -- Line: 36; types: a1: string, a2: table, a3: boolean
    if a1 == "ClientCullingOperation" then
        return a3
    end

    return not a3 and not a2[a1]
end

v1._nextChipState = nextChipState

return v1