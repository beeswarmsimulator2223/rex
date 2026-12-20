-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ActionBindingsTab
-- Decompile time: 15.85 ms

local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
local CorePackages = game:GetService("CorePackages")

CoreGui:WaitForChild("RobloxGui")

local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local u34 = Color3.new(0.1, 0, 0)
local u39 = Color3.new(0, 0, 0)

TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

local u57 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, true, 0)
local u62 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local u63 = nil
local u64 = {}
local u65 = {}
local u66 = {}
local u67 = {}
local u68 = {}
local u69 = {}
local u70 = {}
local u71 = {}
local u72 = true

local function sortInputTypeRows(a1, a2) -- Line: 43; upvalues: u65 (val)
    local v1 = u65[a1]
    local v2 = u65[a2]

    return (tostring(v1)) < tostring(v2)
end

local function sortActionRows(a1, a2) -- Line: 49; upvalues: u67 (val), u68 (val)
    local v1 = u67[a1]
    local v2 = u67[a2]

    if v1 and v2 then
        local v3 = u68[a1]
        local v4 = u68[a2]

        if v3 ~= v4 then
            return (tostring(v3)) < tostring(v4)
        end

        if v1.isCore and not v2.isCore then
            return true
        end

        if not v1.isCore and v2.isCore then
            return false
        end

        local stackOrder = v1.stackOrder
        local stackOrder_2 = v2.stackOrder

        if stackOrder and stackOrder_2 then
            return stackOrder_2 < stackOrder
        end

        return true
    end

    return true
end

local function createEmptyRow(a1, a2) -- Line: 75; upvalues: Create (val)
    local v1 = Create("Frame")({
        BackgroundTransparency = 1,
        ZIndex = 6,
        Name = a1,
        Size = UDim2.new(1, 0, 0, a2 or 0),
    })
    Create("UIListLayout")({
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 5),
        Parent = v1,
    })

    return v1
end

local function createButtonRow(a1, a2) -- Line: 91; upvalues: Create (val)
    local v1 = Create("TextButton")({
        BackgroundTransparency = 1,
        ZIndex = 6,
        Text = "",
        Name = a1,
        Size = UDim2.new(1, 0, 0, a2 or 0),
    })
    Create("UIListLayout")({
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 5),
        Parent = v1,
    })

    return v1
end

local function createEmptyColumn(a1, a2) -- Line: 108; upvalues: Create (val)
    return (Create("Frame")({
        BackgroundTransparency = 0.75,
        BorderSizePixel = 0,
        ZIndex = 6,
        ClipsDescendants = true,
        Name = a2,
        BackgroundColor3 = Color3.new(0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        Parent = a1,
    }))
end

local function createImageColumn(a1, a2, a3, a4, a5) -- Line: 123; upvalues: createEmptyColumn (val), Create (val)
    local v1 = createEmptyColumn(a1, a2)
    Create("UIAspectRatioConstraint")({AspectRatio = a4 or 1, Parent = v1})

    Create("ImageLabel")({
        Name = "ColumnImage",
        BackgroundTransparency = 1,
        ZIndex = 6,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(a5 or 1, 0, a5 or 1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = a3,
        Parent = v1,
    })

    return v1
end

local function createTextColumn(a1, a2, a3) -- Line: 145; upvalues: createEmptyColumn (val), Create (val)
    local v1 = createEmptyColumn(a1, a2)
    Create("TextLabel")({
        Name = "ColumnText",
        BackgroundTransparency = 1,
        ZIndex = 6,
        TextSize = 18,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, -10, 1, -10),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Text = a3,
        TextColor3 = Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        Parent = v1,
    })

    return v1
end

local function createActionColumns(a1, a2) -- Line: 166; upvalues: createEmptyColumn (val), createTextColumn (val)
    local v1 = createEmptyColumn(a1, "Inset")
    v1.LayoutOrder = 0
    v1.BackgroundTransparency = 1
    v1.Size = UDim2.new(0, 30, 1, 0)
    local v2 = 35
    local v3 = createTextColumn(a1, "Priority", "Priority")
    v3.LayoutOrder = 1
    v3.BackgroundColor3 = a2
    v3.Size = UDim2.new(0, 80, 1, 0)
    v2 = v2 + 80 + 5
    local v4 = createTextColumn(a1, "Security", "Security")
    v4.LayoutOrder = 2
    v4.BackgroundColor3 = a2
    v4.Size = UDim2.new(0, 80, 1, 0)
    v2 = v2 + 80 + 5
    local v5 = createTextColumn(a1, "ActionName", "Action Name")
    v5.LayoutOrder = 3
    v5.BackgroundColor3 = a2
    v5.Size = UDim2.new(0.25, 0, 1, 0)
    local v6 = createTextColumn(a1, "InputTypes", "Input Types")
    v6.LayoutOrder = 4
    v6.BackgroundColor3 = a2
    v6.Size = UDim2.new(0.75, -v2 - 5, 1, 0)

    return v1, v3, v4, v5, v6
end

local function updateContainerCanvas()
    -- Line: 203
    -- upvalues: u72 (ref), u64 (val), sortInputTypeRows (val), u65 (val), u70 (val), u66 (val), sortActionRows (val)
    debug.profilebegin("updateContainerCanvas")

    if u72 then
        local v1, v2, v3, v4
        u72 = false
        local v5 = 1
        local v6 = {}

        for k, v in pairs(u64) do
            table.insert(v6, v)
        end

        table.sort(v6, sortInputTypeRows)

        for k2, i in pairs(v6) do
            v2 = u65[i]
            i.LayoutOrder = v5
            v5 = v5 + 1
            v3 = u70[v2]

            if v3 then
                v3.LayoutOrder = v5
                v5 = v5 + 1
            end

            v4 = u66[v2]

            if v4 then
                v1 = {}

                for k3, j in pairs(v4) do
                    table.insert(v1, j)
                end

                table.sort(v1, sortActionRows)

                for k4, k5 in pairs(v1) do
                    k5.LayoutOrder = v5
                    v5 = v5 + 1
                end
            end
        end
    end

    debug.profileend()
end

local function scrollContainerToRow(a1) -- Line: 245; upvalues: u63 (ref), TweenService (val), u62 (val)
    local v1 = a1.AbsolutePosition.Y - u63.AbsolutePosition.Y
    local v2 = u63.CanvasPosition + Vector2.new(0, v1)

    TweenService:Create(
        u63,
        u62,
        {CanvasPosition = v2}
    ):Play()
end

local u84 = {}

function u84.initializeGui(a1)
    -- Line: 253
    -- upvalues: Create (val), u63 (ref), u84 (val), ContextActionService (val), u72 (ref), updateContainerCanvas (val)
    local v1 = Create("ScrollingFrame")({
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        BackgroundTransparency = 1,
        ZIndex = 6,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, -10, 1, -10),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = a1,
    })
    u63 = v1
    local u30 = Create("UIListLayout")({Padding = UDim.new(0, 5), Parent = v1})
    u30.SortOrder = Enum.SortOrder.LayoutOrder

    ;(u30:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
        -- Line: 271
        -- upvalues: u63 (upval), u30 (val)
        u63.CanvasSize = UDim2.new(0, 0, 0, u30.AbsoluteContentSize.Y)
    end)

    u84.updateGuis()

    ContextActionService.BoundActionAdded:connect(function(a1, a2, a3, a4)
        -- Line: 275
        -- upvalues: u84 (upval), u72 (upval), updateContainerCanvas (upval)
        a3.isCore = a4
        u84.updateActionRows(a1, a3)

        u72 = true
        updateContainerCanvas()
    end)

    ContextActionService.BoundActionRemoved:connect(function(a1, a2, a3)
        -- Line: 282
        -- upvalues: u84 (upval), u72 (upval), updateContainerCanvas (upval)
        a2.isCore = a3
        u84.removeActionRows(a1, a2)

        u72 = true
        updateContainerCanvas()
    end)
end

function u84.updateBoundInputTypeRow(a1)
    -- Line: 291
    -- upvalues: u64 (val), createButtonRow (val), createImageColumn (val), createTextColumn (val), createEmptyRow (val)
    -- upvalues: createActionColumns (val), u39 (val), u65 (val), u69 (val), u70 (val), u63 (ref), TweenService (val)
    -- upvalues: u57 (val), u71 (val), u66 (val), updateContainerCanvas (val), scrollContainerToRow (val)
    if not u64[a1] then
        local v1, v2, v3, v4
        local u6 = createButtonRow("BoundInputType", 30)
        local u13 = createImageColumn(u6, "ExpandImage", "rbxasset://textures/ui/ExpandArrowSheet.png", 1, 0.35)
        u13.ColumnImage.ImageRectSize = Vector2.new(21, 21)
        u13.ColumnImage.ImageRectOffset = Vector2.new(0, 0)
        local u30 = createTextColumn(u6, "InputType", (tostring(a1)))
        u30.Size = UDim2.new(1, -35, 1, 0)
        u30.ColumnText.Font = Enum.Font.SourceSansBold
        local u42 = createEmptyRow("TableHeader", 20)
        u42.Visible = false
        _, v2, v3, v4, v1 = createActionColumns(u42, u39)
        v2.ColumnText.Font = Enum.Font.SourceSansBold
        v3.ColumnText.Font = Enum.Font.SourceSansBold
        v4.ColumnText.Font = Enum.Font.SourceSansBold
        v1.ColumnText.Font = Enum.Font.SourceSansBold
        u64[a1] = u6
        u65[u6] = a1
        u69[u42] = a1
        u70[a1] = u42
        u42.Parent = u63
        u6.Parent = u63

        TweenService:Create(
            u30,
            u57,
            {BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)}
        ):Play()

        u71[a1] = false
        u6.MouseButton1Click:connect(function()
            -- Line: 323
            -- upvalues: u71 (upval), a1 (val), u66 (upval), u13 (val), u42 (val), updateContainerCanvas (upval)
            -- upvalues: TweenService (upval), u30 (val), u57 (upval), scrollContainerToRow (upval), u6 (val)
            u71[a1] = not u71[a1]
            local v1 = u66[a1]

            if u71[a1] then
                u13.ColumnImage.ImageRectOffset = Vector2.new(21, 0)
                u42.Visible = true

                if v1 then
                    for k, v in pairs(v1) do
                        v.Visible = true
                    end
                end
            else
                u13.ColumnImage.ImageRectOffset = Vector2.new(0, 0)
                u42.Visible = false

                if v1 then
                    for k2, i in pairs(v1) do
                        i.Visible = false
                    end
                end
            end

            updateContainerCanvas()

            if u71[a1] then
                TweenService:Create(
                    u30,
                    u57,
                    {BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)}
                ):Play()

                scrollContainerToRow(u6)
            end
        end)
    end
end

function u84.updateActionRowForInputType(a1, a2, a3)
    -- Line: 354
    -- upvalues: u66 (val), createEmptyRow (val), u71 (val), createActionColumns (val), u34 (val), u39 (val), u68 (val)
    -- upvalues: u67 (val), u63 (ref), TweenService (val), u57 (val), u64 (val)
    local v1 = u66[a3]

    if not v1 then
        u66[a3] = {}
    end

    if not v1[a1] then
        local v2, v3, v4, v5
        local v6 = createEmptyRow("BoundAction", 20)
        v6.Visible = u71[a3]
        local v7 = {}

        for k, v in pairs(a2.inputTypes) do
            v7[k] = (tostring(v))
        end

        _, v4, v5, v2, v3 = createActionColumns(v6, a2.isCore and u34 or u39)
        v4.ColumnText.Text = a2.priorityLevel or "Default"
        v5.ColumnText.Text = if not a2.isCore then "Developer" else "Core"
        v2.ColumnText.Text = a1
        v3.ColumnText.Text = table.concat(v7, ", ")

        if a2.isCore then
            v4.ColumnText.Font = Enum.Font.SourceSansItalic
            v5.ColumnText.Font = Enum.Font.SourceSansItalic
            v2.ColumnText.Font = Enum.Font.SourceSansItalic
            v3.ColumnText.Font = Enum.Font.SourceSansItalic
        end

        v1[a1] = v6
        u68[v6] = a3
        u67[v6] = a2
        v6.Parent = u63

        if not v6.Visible then
            local v8 = u64[a3]

            if v8 then
                TweenService:Create(
                    v8.InputType,
                    u57,
                    {BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)}
                ):Play()
            end
        else
            TweenService:Create(
                v2,
                u57,
                {BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)}
            ):Play()
        end
    end
end

function u84.updateActionRows(a1, a2) -- Line: 402; upvalues: u84 (val)
    for k, v in pairs(a2.inputTypes) do
        u84.updateBoundInputTypeRow(v)
        u84.updateActionRowForInputType(a1, a2, v)
    end
end

function u84.removeActionRows(a1, a2)
    -- Line: 409
    -- upvalues: u66 (val), u64 (val), u70 (val), updateContainerCanvas (val), u63 (ref)
    local v1, v2, v3, v4
    local v5 = a1

    for k, v in pairs(a2.inputTypes) do
        v3 = u66[v]

        if v3 then
            v3[v5]:Destroy()

            v3[v5] = nil
            v4 = true

            for k2, i in pairs(v3) do
                v4 = false
                break
            end

            if v4 then
                v1 = u64[v]

                if v1 then
                    v1:Destroy()

                    u64[v] = nil
                end

                v2 = u70[v]

                if v2 then
                    u70[v2] = nil
                    v2:Destroy()

                    u70[v] = nil
                end
            end
        end
    end

    updateContainerCanvas()
    u63.UIListLayout:ApplyLayout()
end

function u84.updateGuis()
    -- Line: 446
    -- upvalues: ContextActionService (val), u84 (val), u72 (ref), updateContainerCanvas (val)
    for k, v in pairs((ContextActionService:GetAllBoundCoreActionInfo())) do
        v.isCore = true
        u84.updateActionRows(k, v)
    end

    for k2, i in pairs((ContextActionService:GetAllBoundActionInfo())) do
        i.isCore = false
        u84.updateActionRows(k2, i)
    end

    u72 = true
    updateContainerCanvas()
end

return u84