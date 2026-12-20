-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.RequestOrchestrator.OrchestratorRow
-- Decompile time: 14.33 ms

local v1
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local Mono = Constants.Font.Mono
local u18 = {}
u18.inflight = Color3.fromRGB(255, 165, 0)
u18.retrying = Color3.fromRGB(255, 165, 0)
u18.success = Color3.fromRGB(66, 135, 245)
u18.failure = Color3.fromRGB(220, 50, 50)
u18.exhausted = Color3.fromRGB(220, 50, 50)
u18.queueOp = Color3.fromRGB(0, 149, 235)
u18.queueRetry = Color3.fromRGB(239, 68, 68)
u18.batchOutline = Color3.fromRGB(255, 171, 37)
u18.labelText = Color3.fromRGB(200, 200, 200)
u18.queueText = Color3.fromRGB(160, 160, 160)
u18.cacheHot = Color3.fromRGB(100, 255, 180)
u18.cacheCold = Color3.fromRGB(60, 120, 95)
u18.cacheEmpty = Constants.Color.BaseGray
u18.idleText = Color3.fromRGB(70, 70, 70)
u18.timelineTick = Color3.fromRGB(50, 50, 50)
u18.timelineBackground = Color3.fromRGB(20, 20, 20)
u18.rowBackground = Color3.fromRGB(28, 28, 28)

local function lerp(a1, a2, a3) -- Line: 66
    return a1 + (a2 - a1) * a3
end

local function smooth(a1) -- Line: 71
    return a1 * a1 * (3 - 2 * a1)
end

local function renderTypeLabel(a1) -- Line: 75; upvalues: Roact (val), u18 (val), Mono (val)
    return Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextSize = 12,
            Size = UDim2.new(0, 130, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            Text = a1,
            TextColor3 = u18.labelText,
            Font = Mono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )
end

local function resolveMaxSize(a1) -- Line: 90
    local observedMaxBatchSize = a1.observedMaxBatchSize

    if observedMaxBatchSize and observedMaxBatchSize > 0 then
        return observedMaxBatchSize
    end

    return nil
end

local function renderBatchOutline(a1, a2) -- Line: 99; upvalues: Roact (val), u18 (val), Mono (val)
    local v1 = math.min(a2, 30)
    local panelWidth = a1.panelWidth

    if panelWidth and panelWidth > 0 then
        v1 = math.min(v1, (math.floor((panelWidth - 374 - 8 - 8 + 3) / 19)))
    end

    local v2 = math.max(1, v1)

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, v2 * 16 + math.max(0, v2 - 1) * 3 + 8, 0, 21),
            Position = UDim2.new(0, 374, 0, 1.5),
        },
        {
            Corner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 4)}
            ),
            Stroke = Roact.createElement(
                "UIStroke",
                {Thickness = 1.5, Transparency = 0.15, Color = u18.batchOutline}
            ),
            Overflow = if not (v2 < a2) then
                nil
            else
                Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = "»",
                        TextSize = 12,
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, -2, 0.5, 0),
                        Size = UDim2.new(0, 10, 1, 0),
                        TextColor3 = u18.batchOutline,
                        Font = Mono,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    }
                ),
        }
    )
end

local function renderIdleQueue() -- Line: 143; upvalues: Roact (val), u18 (val), Mono (val)
    return Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = "idle",
            TextSize = 10,
            Size = UDim2.new(1, 0, 1, 0),
            TextColor3 = u18.idleText,
            Font = Mono,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
end

local function renderCacheChildren(a1, a2) -- Line: 155; upvalues: Roact (val), u18 (val), Mono (val)
    local items, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = #(if not a1 then {} else a1.items)
    v7.Count = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextSize = 10,
            Size = UDim2.new(1, 0, 0, 12),
            Position = UDim2.new(0, 0, 0, 0),
            Text = string.format("cache %d", v8),
            TextColor3 = u18.queueText,
            Font = Mono,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )

    for i, v in ipairs(items) do
        if i > 48 then
            break
        end

        v2 = math.floor((i - 1) / 12)
        v3 = 0

        if v.lastHitTime then
            v3 = math.clamp(1 - (a2 - v.lastHitTime) / 0.6, 0, 1)
        end

        v4 = "c" .. i
        v7[v4] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Position = UDim2.new(0, (i - 1) % 12 * 10, 0, v2 * 10 + 12),
                Size = UDim2.new(0, 8, 0, 8),
                BackgroundColor3 = u18.cacheCold:Lerp(u18.cacheHot, v3),
            },
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 2)}
                ),
            }
        ))
    end

    for i2 = v8 + 1, 48 do
        v5 = (i2 - 1) % 12
        v6 = math.floor((i2 - 1) / 12)
        v1 = "e" .. i2
        v7[v1] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Position = UDim2.new(0, v5 * 10, 0, v6 * 10 + 12),
                Size = UDim2.new(0, 8, 0, 8),
                BackgroundColor3 = u18.cacheEmpty,
            },
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 2)}
                ),
            }
        ))
    end

    return v7
end

local function renderTimelineChildren(a1, a2) -- Line: 207; upvalues: u18 (val), Roact (val)
    local attempts, inflight, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = a2 - 30
    local v10 = {}

    for k, v in pairs(a1) do
        attempts = v.attempts or {}
        v2 = #attempts

        for i, i2 in ipairs(attempts) do
            v3 = i2.finish or v1

            if v9 <= v3 then
                v4 = math.max(0, (i2.start - v9) / 30)
                v5 = math.min(1, (v3 - v9) / 30)

                if v4 < v5 then
                    inflight = if i ~= v2 then
                        u18.retrying
                    else
                        u18[v.state] or u18.inflight
                    v6 = "batch_" .. k .. "_" .. i
                    v10[v6] = (Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Position = UDim2.new(v4, 0, 0, 2),
                            Size = UDim2.new(v5 - v4, 0, 1, -4),
                            BackgroundColor3 = inflight,
                        },
                        {
                            Corner = Roact.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, 4)}
                            ),
                        }
                    ))
                end
            end
        end
    end

    for j = 0, 2 do
        v7 = 1 - j * 10 / 30
        v8 = "tick_" .. j
        v10[v8] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Position = UDim2.new(v7, 0, 0, 0),
                Size = UDim2.new(0, 1, 1, 0),
                BackgroundColor3 = u18.timelineTick,
            }
        ))
    end

    return v10
end

local v2 = Roact.Component:extend("OrchestratorRow")

function v2.init(a1) -- Line: 255
    a1.opAnim = {}
end

function v2:renderQueueChildren(a2, a3, a4) -- Line: 260; upvalues: Roact (val), u18 (val), Mono (val)
    local fromX, fromX_2, id, queueOp, toX, toX_2, v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = {}
    local _ipairs = ipairs
    local retryOps = a2.retryOps or {}

    for i, v in _ipairs(retryOps) do
        table.insert(
            v9,
            {isRetry = true, id = v}
        )
    end

    local _ipairs_2 = ipairs
    local ops = a2.ops or {}

    for i2, i3 in _ipairs_2(ops) do
        table.insert(
            v9,
            {isRetry = false, id = i3}
        )
    end

    local v10 = a4 - a2.createdTime
    local v11 = #v9
    local createElement = Roact.createElement
    local v12 = {
        BackgroundTransparency = 1,
        TextSize = 10,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 120, 1, 0),
    }
    local v13 = if not a3 then
        string.format("%d ops  %.1fs", v11, v10)
    else
        string.format("%d/%d ops  %.1fs", v11, a3, v10)
    v12.Text = v13
    v12.TextColor3 = u18.queueText
    v12.Font = Mono
    v12.TextXAlignment = Enum.TextXAlignment.Left
    v8.Info = createElement("TextLabel", v12)
    local v14 = {}

    for i4, j in ipairs(v9) do
        if i4 > 30 then
            break
        end

        id = j.id

        if v14[id] then
            id = id .. "#" .. i4
        end

        v14[id] = true
        v1 = 120 + (i4 - 1) * 19
        v2 = v15.opAnim[id]

        if not v2 then
            v2 = {fromX = if not j.isRetry then v1 else v1 - 19, toX = v1, start = v7}
            v15.opAnim[id] = v2
        elseif v2.toX ~= v1 then
            fromX = v2.fromX
            toX = v2.toX
            v6 = math.clamp((v7 - v2.start) / 0.25, 0, 1)
            v5 = v6 * v6 * (3 - 2 * v6)
            v2.fromX = fromX + (toX - fromX) * v5
            v2.toX = v1
            v2.start = v7
        end

        fromX_2 = v2.fromX
        toX_2 = v2.toX
        v6 = math.clamp((v7 - v2.start) / 0.25, 0, 1)
        v5 = v6 * v6 * (3 - 2 * v6)
        v3 = fromX_2 + (toX_2 - fromX_2) * v5
        queueOp = u18.queueOp
        v4 = 0

        if j.isRetry then
            queueOp = u18.queueRetry
            v4 = (math.sin(v7 * 7) * 0.5 + 0.5) * 0.75
        end

        v5 = "op_" .. id
        v8[v5] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Position = UDim2.new(0, v3, 0.5, -8),
                Size = UDim2.new(0, 16, 0, 16),
                BackgroundColor3 = queueOp,
                BackgroundTransparency = v4,
            },
            {
                Corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 3)}
                ),
            }
        ))
    end

    for k in pairs(v15.opAnim) do
        if not v14[k] then
            v15.opAnim[k] = nil
        end
    end

    return v8
end

function v2.render(a1)
    -- Line: 346
    -- upvalues: renderTypeLabel (val), Roact (val), renderCacheChildren (val), renderBatchOutline (val)
    -- upvalues: renderIdleQueue (val), u18 (val), renderTimelineChildren (val)
    local v1
    local orchestratorType = a1.props.orchestratorType
    local batches = a1.props.batches
    local queue = a1.props.queue
    local now = a1.props.now
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local v2 = {Label = renderTypeLabel(orchestratorType)}
    v2.CacheGrid = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(0, 120, 1, 0),
            Position = UDim2.new(0, 134, 0, 0),
        },
        (renderCacheChildren(a1.props.cache, now))
    )
    local observedMaxBatchSize = a1.props.observedMaxBatchSize
    local v3 = if not observedMaxBatchSize then
        nil
    else
        if not (observedMaxBatchSize > 0) then nil else observedMaxBatchSize

    if v3 then
        v2.BatchOutline = renderBatchOutline(a1.props, v3)
    end

    if not queue then
        a1.opAnim = {}
        v1 = {Idle = renderIdleQueue()}
    else
        v1 = a1:renderQueueChildren(queue, v3, now)
    end

    v2.Queue = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(1, -258, 0, 24),
            Position = UDim2.new(0, 258, 0, 0),
        },
        v1
    )
    v2.Timeline = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Size = UDim2.new(1, -258, 0, 28),
            Position = UDim2.new(0, 258, 0, 24),
            BackgroundColor3 = u18.timelineBackground,
        },
        (renderTimelineChildren(batches, now))
    )

    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = size,
            BackgroundColor3 = u18.rowBackground,
            LayoutOrder = layoutOrder,
        },
        v2
    )
end

return v2