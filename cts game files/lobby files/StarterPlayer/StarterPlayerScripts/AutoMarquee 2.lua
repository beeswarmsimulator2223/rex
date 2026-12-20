-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["AutoMarquee 2"]
-- Decompile time: 36.99 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local u15 = {"TextColor3", "TextStrokeColor3", "TextStrokeTransparency", "TextYAlignment", "ZIndex"}
local u21 = {"FontFace", "RichText", "LineHeight"}

local function uiScale() -- Line: 24
    local CurrentCamera = workspace.CurrentCamera
    return (math.max(1, (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080))
end

local u26 = {Tag = "AutoMarquee"}
local u28 = {}
local u29 = {}
local u30 = {}
local u31 = false
local u32 = {}
local u33 = {}
local u34 = {}
local u35 = nil
local u36 = {}
local u37 = 0
local u38 = {}
local u39 = nil

local function shown(a1) -- Line: 51
    local Parent = a1

    while Parent do
        if not Parent:IsA("GuiObject") then
            if Parent:IsA("LayerCollector") then
                return Parent.Enabled
            end
        elseif not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return false
end

local function rewind(a1) -- Line: 66
    a1.phase = "restStart"
    a1.timer = 1.5
    a1.offset = 0

    if a1.lastX ~= 0 then
        a1.lastX = 0
        a1.child.Position = UDim2.new(0, 0, 0.5, 0)
    end
end

local function stepScrolls(a1) -- Line: 76; upvalues: u34 (val), u33 (val), u28 (val), shown (val), u35 (ref)
    local child, offset_3, scrollDistance, v1, v2
    table.clear(u34)

    local v3 = 0
    local v4 = a1

    for k, v in pairs(u33) do
        if u28[k] ~= v or not k.Parent then
            u33[k] = nil
        elseif not shown(k) then
            v.phase = "restStart"
            v.timer = 1.5
            v.offset = 0

            if v.lastX ~= 0 then
                v.lastX = 0
                v.child.Position = UDim2.new(0, 0, 0.5, 0)
            end
        else
            u34[k] = v

            if v.phase == "scroll" then
                v3 = v3 + 1
            end
        end
    end

    local CurrentCamera = workspace.CurrentCamera
    local v5 = 35
        * math.max(1, (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080)

    for k2, i in pairs(u34) do
        child = i.child

        if i.phase ~= "scroll" then
            i.timer = i.timer - v4

            if i.timer <= 0 then
                if i.phase == "restEnd" then
                    i.phase = "restStart"
                    i.timer = 1.5
                    i.lastX = 0
                    child.Position = UDim2.new(0, 0, 0.5, 0)
                elseif not (v3 < 8) then
                    i.timer = 0.25
                else
                    i.phase = "scroll"
                    i.offset = 0
                    v3 = v3 + 1
                end
            end
        else
            scrollDistance = i.scrollDistance
            v1 = i.offset + v5 * v4
            i.offset = math.min(scrollDistance, v1)
            v2 = -math.floor(i.offset)

            if v2 ~= i.lastX then
                i.lastX = v2
                child.Position = UDim2.new(0, v2, 0.5, 0)
            end

            offset_3 = i.offset

            if i.scrollDistance <= offset_3 then
                i.phase = "restEnd"
                i.timer = 1.5
            end
        end
    end

    table.clear(u34)

    if next(u33) == nil and u35 then
        u35:Disconnect()

        u35 = nil
    end
end

local function addScroll(a1, a2) -- Line: 130; upvalues: u33 (val), u35 (ref), RunService (val), stepScrolls (val)
    u33[a1] = a2

    if not u35 then
        u35 = RunService.Heartbeat:Connect(stepScrolls)
    end
end

local function isTextLabel(a1) -- Line: 137
    return a1:IsA("TextLabel") or a1:IsA("TextButton")
end

local function contentWidth(a1) -- Line: 141
    local X = a1.AbsoluteSize.X
    local v1 = X
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        v1 = v1 - (UIPadding.PaddingLeft.Scale * X + UIPadding.PaddingLeft.Offset)
        v1 = v1 - (UIPadding.PaddingRight.Scale * X + UIPadding.PaddingRight.Offset)
    end

    return (math.max(0, v1))
end

local function intendedScaledHeight(a1) -- Line: 152
    local Y = a1.AbsoluteSize.Y
    local v1 = Y
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        v1 = v1 - (UIPadding.PaddingTop.Scale * Y + UIPadding.PaddingTop.Offset)
        v1 = v1 - (UIPadding.PaddingBottom.Scale * Y + UIPadding.PaddingBottom.Offset)
    end

    local UITextSizeConstraint = a1:FindFirstChildOfClass("UITextSizeConstraint")

    return (math.max(1, (math.min(v1, (math.min(UITextSizeConstraint and UITextSizeConstraint.MaxTextSize or 100, 100)) * (math.max(a1.LineHeight, 1))))))
end

local function lineRatio(a1) -- Line: 165; upvalues: u36 (val), u38 (val), TextService (val), u37 (ref), u39 (ref)
    local ContentText = a1.ContentText
    local FontFace = a1.FontFace
    local u12 = FontFace.Family
        .. "|"
            .. FontFace.Weight.Name
                .. "|" .. FontFace.Style.Name .. "|" .. ContentText
    local v1 = u36[u12]

    if v1 then
        return v1
    end

    local v2 = u38[u12]

    if v2 then
        v2[a1] = true
        return nil
    end

    local u21 = {[a1] = true}
    u38[u12] = u21

    task.spawn(function()
        -- Line: 180
        -- upvalues: ContentText (val), FontFace (val), TextService (upval), u37 (upval), u36 (upval), u12 (val)
        -- upvalues: u38 (upval), u21 (ref), u39 (upval)
        local success, err = pcall(function()
            -- Line: 181
            -- upvalues: ContentText (upval), FontFace (upval), TextService (upval)
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
            GetTextBoundsParams.Text = ContentText
            GetTextBoundsParams.Font = FontFace
            GetTextBoundsParams.Size = 100

            return TextService:GetTextBoundsAsync(GetTextBoundsParams)
        end)

        if u37 >= 512 then
            table.clear(u36)

            u37 = 0
        end

        u36[u12] = success and 0 < err.Y and err.X / err.Y or 0
        u37 = u37 + 1
        u38[u12] = nil

        for k in pairs(u21) do
            u39(k)
        end
    end)

    return nil
end

local function dropMirror(a1) -- Line: 202
    if a1 and a1:IsDescendantOf(game) then
        a1:Destroy()
    end
end

local function adopt(a1) -- Line: 208; upvalues: u28 (val)
    local v1 = u28[a1]

    for i, v in ipairs(a1:GetChildren()) do
        if v.Name == "__AutoMarquee" and v:IsA("TextLabel") then
            if not v1 or v1.child ~= v then
                local Attribute = v:GetAttribute("TextTransparency")
                local Attribute_2 = v:GetAttribute("ClipsDescendants")
                local Attribute_3 = v:GetAttribute("AutomaticSize")

                pcall(function()
                    -- Line: 215
                    -- upvalues: a1 (val), Attribute (val), v (val), Attribute_2 (val), Attribute_3 (val)
                    a1.TextTransparency = if type(Attribute) ~= "number" then
                        v.TextTransparency
                    else
                        Attribute

                    if type(Attribute_2) == "boolean" then
                        a1.ClipsDescendants = Attribute_2
                    end

                    if type(Attribute_3) == "string" then
                        a1.AutomaticSize = Enum.AutomaticSize[Attribute_3]
                    end
                end)

                v:Destroy()
            end
        end
    end
end

local function stopMarquee(a1) -- Line: 229; upvalues: u28 (val), u33 (val)
    local u2 = u28[a1]

    if not u2 then
        return
    end

    u28[a1] = nil
    u33[a1] = nil
    local child = u2.child

    if child and child:IsDescendantOf(game) then
        child:Destroy()
    end

    pcall(function() -- Line: 238; upvalues: a1 (val), u2 (val)
        a1.TextTransparency = u2.saved.textTransparency
        a1.ClipsDescendants = u2.saved.clips

        if u2.saved.autoSize then
            a1.AutomaticSize = u2.saved.autoSize
        end
    end)
end

local function startMarquee(a1)
    -- Line: 247
    -- upvalues: u28 (val), u33 (val), intendedScaledHeight (val), RunService (val), u35 (ref), stepScrolls (val)
    local v1 = u28[a1] ~= nil
    local u7 = u28[a1]

    if u7 then
        u28[a1] = nil
        u33[a1] = nil
        local child = u7.child

        if child and child:IsDescendantOf(game) then
            child:Destroy()
        end

        pcall(function() -- Line: 238; upvalues: a1 (val), u7 (val)
            a1.TextTransparency = u7.saved.textTransparency
            a1.ClipsDescendants = u7.saved.clips

            if u7.saved.autoSize then
                a1.AutomaticSize = u7.saved.autoSize
            end
        end)
    end

    if a1.Parent and a1.Visible then
        local CurrentCamera, CurrentCamera_2, UIPadding, X, X_2, v2, v3, v4
        local Text = a1.Text

        if Text == "" then
            return
        end

        local v5 = {
            clips = a1.ClipsDescendants,
            textTransparency = a1.TextTransparency,
            autoSize = a1.AutomaticSize,
        }
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "__AutoMarquee"
        TextLabel.BackgroundTransparency = 1
        TextLabel.BorderSizePixel = 0
        TextLabel.AnchorPoint = Vector2.new(0, 0.5)
        TextLabel.Position = UDim2.fromScale(0, 0.5)
        TextLabel.Size = UDim2.fromScale(1, 1)
        TextLabel.AutomaticSize = Enum.AutomaticSize.None
        TextLabel.ClipsDescendants = false
        TextLabel.TextScaled = false
        TextLabel.TextWrapped = false
        TextLabel.RichText = a1.RichText
        TextLabel.FontFace = a1.FontFace
        TextLabel.TextColor3 = a1.TextColor3
        TextLabel.TextStrokeColor3 = a1.TextStrokeColor3
        TextLabel.TextStrokeTransparency = a1.TextStrokeTransparency
        TextLabel.LineHeight = a1.LineHeight
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextYAlignment = a1.TextYAlignment
        TextLabel.ZIndex = a1.ZIndex
        TextLabel.Text = Text
        TextLabel.TextTransparency = 1

        TextLabel:SetAttribute("TextTransparency", v5.textTransparency)
        TextLabel:SetAttribute("ClipsDescendants", v5.clips)
        TextLabel:SetAttribute("AutomaticSize", v5.autoSize.Name)

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("UIStroke") or v:IsA("UIGradient") then
                v:Clone().Parent = TextLabel
            end
        end

        local v6 = {window = 0, child = TextLabel, saved = v5, text = Text}
        u28[a1] = v6
        TextLabel.Parent = a1

        if v1 then
            a1.TextTransparency = 1
        end

        if not a1.TextScaled then
            TextLabel.TextSize = a1.TextSize
            RunService.Heartbeat:Wait()

            if u28[a1] == v6 and a1.Parent then
                X = TextLabel.TextBounds.X
                X_2 = a1.AbsoluteSize.X
                v4 = X_2
                UIPadding = a1:FindFirstChildOfClass("UIPadding")

                if UIPadding then
                    v4 = v4
                        - (UIPadding.PaddingLeft.Scale * X_2
                            + UIPadding.PaddingLeft.Offset)
                    v4 = v4
                        - (UIPadding.PaddingRight.Scale * X_2
                            + UIPadding.PaddingRight.Offset)
                end

                v2 = math.max(0, v4)
                v6.window = v2
                v3 = X - v2
                a1.AutomaticSize = Enum.AutomaticSize.None
                a1.ClipsDescendants = true
                a1.TextTransparency = 1
                TextLabel.TextTransparency = v6.saved.textTransparency
                v6.ready = true
                CurrentCamera = workspace.CurrentCamera

                if v3
                    <= 4
                        * math.max(1, (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080) then
                    if v3 > 0 and X > 0 then
                        TextLabel.TextSize = math.max(1, TextLabel.TextSize * v2 / X)
                    end

                    TextLabel.TextXAlignment = a1.TextXAlignment
                    TextLabel.Size = UDim2.fromScale(1, 1)
                    TextLabel.Position = UDim2.new(0, 0, 0.5, 0)

                    return
                end

                TextLabel.Size = UDim2.new(0, math.ceil(X), 1, 0)
                v6.phase = "restStart"
                v6.timer = 1.5
                v6.offset = 0
                v6.lastX = 0
                CurrentCamera_2 = workspace.CurrentCamera
                v6.scrollDistance = v3
                    + 4
                        * math.max(1, (CurrentCamera_2 and CurrentCamera_2.ViewportSize.Y or 1080) / 1080)
                TextLabel.Position = UDim2.new(0, 0, 0.5, 0)
                u33[a1] = v6

                if not u35 then
                    u35 = RunService.Heartbeat:Connect(stepScrolls)
                end

                return
            end

            if TextLabel and TextLabel:IsDescendantOf(game) then
                TextLabel:Destroy()
            end

            return
        end

        v5 = intendedScaledHeight(a1)
        v6.targetHeight = v5
        TextLabel.TextSize = math.clamp(v5, 1, 100)

        RunService.Heartbeat:Wait()

        if u28[a1] == v6 and a1.Parent then
            local Y = TextLabel.TextBounds.Y

            if Y > 0 then
                TextLabel.TextSize = math.clamp(TextLabel.TextSize * v5 / Y, 1, 100)
            end

            RunService.Heartbeat:Wait()

            if u28[a1] == v6 and a1.Parent then
                X = TextLabel.TextBounds.X
                X_2 = a1.AbsoluteSize.X
                v4 = X_2
                UIPadding = a1:FindFirstChildOfClass("UIPadding")

                if UIPadding then
                    v4 = v4
                        - (UIPadding.PaddingLeft.Scale * X_2
                            + UIPadding.PaddingLeft.Offset)
                    v4 = v4
                        - (UIPadding.PaddingRight.Scale * X_2
                            + UIPadding.PaddingRight.Offset)
                end

                v2 = math.max(0, v4)
                v6.window = v2
                v3 = X - v2
                a1.AutomaticSize = Enum.AutomaticSize.None
                a1.ClipsDescendants = true
                a1.TextTransparency = 1
                TextLabel.TextTransparency = v6.saved.textTransparency
                v6.ready = true
                CurrentCamera = workspace.CurrentCamera

                if v3
                    <= 4
                        * math.max(1, (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080) then
                    if v3 > 0 and X > 0 then
                        TextLabel.TextSize = math.max(1, TextLabel.TextSize * v2 / X)
                    end

                    TextLabel.TextXAlignment = a1.TextXAlignment
                    TextLabel.Size = UDim2.fromScale(1, 1)
                    TextLabel.Position = UDim2.new(0, 0, 0.5, 0)

                    return
                end

                TextLabel.Size = UDim2.new(0, math.ceil(X), 1, 0)
                v6.phase = "restStart"
                v6.timer = 1.5
                v6.offset = 0
                v6.lastX = 0
                CurrentCamera_2 = workspace.CurrentCamera
                v6.scrollDistance = v3
                    + 4
                        * math.max(1, (CurrentCamera_2 and CurrentCamera_2.ViewportSize.Y or 1080) / 1080)
                TextLabel.Position = UDim2.new(0, 0, 0.5, 0)
                u33[a1] = v6

                if not u35 then
                    u35 = RunService.Heartbeat:Connect(stepScrolls)
                end

                return
            end

            if TextLabel and TextLabel:IsDescendantOf(game) then
                TextLabel:Destroy()
            end

            return
        end

        if TextLabel and TextLabel:IsDescendantOf(game) then
            TextLabel:Destroy()
        end
    end
end

local function needsMarquee(a1) -- Line: 357; upvalues: intendedScaledHeight (val), lineRatio (val)
    if a1.Visible and not (a1.AbsoluteSize.X <= 0) and a1.Text ~= "" then
        if not a1.TextFits then
            return true
        end

        if not a1.TextScaled then
            return false
        end

        local v1 = intendedScaledHeight(a1) - 1

        if a1.TextBounds.Y < v1 then
            return true
        end

        local v2 = lineRatio(a1)
        local v3 = false

        if v2 ~= nil then
            local v4 = v2 * v1
            local X = a1.AbsoluteSize.X
            local v5 = X
            local UIPadding = a1:FindFirstChildOfClass("UIPadding")

            if UIPadding then
                v5 = v5
                    - (UIPadding.PaddingLeft.Scale * X + UIPadding.PaddingLeft.Offset)
                v5 = v5
                    - (UIPadding.PaddingRight.Scale * X + UIPadding.PaddingRight.Offset)
            end

            v3 = math.max(0, v5) + 1 < v4
        end

        return v3
    end

    return false
end

local function evaluate(a1)
    -- Line: 376
    -- upvalues: u28 (val), u33 (val), needsMarquee (val), intendedScaledHeight (val), startMarquee (val)
    if not a1.Parent then
        local u3 = u28[a1]

        if not u3 then
            return
        end

        u28[a1] = nil
        u33[a1] = nil
        local child = u3.child

        if child and child:IsDescendantOf(game) then
            child:Destroy()
        end

        pcall(function() -- Line: 238; upvalues: a1 (val), u3 (val)
            a1.TextTransparency = u3.saved.textTransparency
            a1.ClipsDescendants = u3.saved.clips

            if u3.saved.autoSize then
                a1.AutomaticSize = u3.saved.autoSize
            end
        end)

        return
    end

    local v1 = u28[a1]

    if not needsMarquee(a1) then
        if v1 then
            local u81 = u28[a1]

            if not u81 then
                return
            end

            u28[a1] = nil
            u33[a1] = nil
            local child_2 = u81.child

            if child_2 and child_2:IsDescendantOf(game) then
                child_2:Destroy()
            end

            pcall(function() -- Line: 238; upvalues: a1 (val), u81 (val)
                a1.TextTransparency = u81.saved.textTransparency
                a1.ClipsDescendants = u81.saved.clips

                if u81.saved.autoSize then
                    a1.AutomaticSize = u81.saved.autoSize
                end
            end)
        end

        return
    end

    if not v1 then
        startMarquee(a1)
        return
    end

    if not v1.dirty and v1.text == a1.Text then
        local window = v1.window
        local X = a1.AbsoluteSize.X
        local v2 = X
        local UIPadding = a1:FindFirstChildOfClass("UIPadding")

        if UIPadding then
            v2 = v2 - (UIPadding.PaddingLeft.Scale * X + UIPadding.PaddingLeft.Offset)
            v2 = v2 - (UIPadding.PaddingRight.Scale * X + UIPadding.PaddingRight.Offset)
        end

        if not (2 < (math.abs(window - (math.max(0, v2))))) then
            if v1.targetHeight
                and 2 < (math.abs(v1.targetHeight - (intendedScaledHeight(a1)))) then
                startMarquee(a1)
                return
            end

            return
        end
    end

    startMarquee(a1)
end

function u39(a1) -- Line: 401; upvalues: u30 (val), u29 (val), evaluate (val)
    if u30[a1] then
        return
    end

    u30[a1] = true
    task.defer(function() -- Line: 406; upvalues: u30 (upval), a1 (val), u29 (upval), evaluate (upval)
        u30[a1] = nil

        if u29[a1] then
            evaluate(a1)
        end
    end)
end

local function register(a1) -- Line: 414; upvalues: u29 (val), adopt (val), u39 (ref), u15 (val), u28 (val), u21 (val)
    local v1 = a1:IsA("TextLabel") or a1:IsA("TextButton")

    if v1 and not u29[a1] then
        adopt(a1)

        local u16 = {}

        local function watch(a1_2, a2) -- Line: 420; upvalues: u16 (val), a1 (val)
            u16[#u16 + 1] = ((a1:GetPropertyChangedSignal(a1_2)):Connect(a2))
        end

        local function queue() -- Line: 423; upvalues: u39 (upval), a1 (val)
            u39(a1)
        end

        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("TextFits")):Connect(queue))
        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("TextBounds")):Connect(queue))
        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("Text")):Connect(queue))
        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(queue))
        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("Visible")):Connect(queue))
        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("TextScaled")):Connect(queue))

        for i, v in ipairs(u15) do
            u16[#u16 + 1] = ((a1:GetPropertyChangedSignal(v)):Connect(function()
                -- Line: 434
                -- upvalues: u28 (upval), a1 (val), v (val)
                local v1 = u28[a1]

                if v1 then
                    v1.child[v] = a1[v]
                end
            end))
        end

        for i2, i3 in ipairs(u21) do
            u16[#u16 + 1] = ((a1:GetPropertyChangedSignal(i3)):Connect(function()
                -- Line: 442
                -- upvalues: u28 (upval), a1 (val), u39 (upval)
                local v1 = u28[a1]

                if v1 then
                    v1.dirty = true
                end

                u39(a1)
            end))
        end

        u16[#u16 + 1] = ((a1:GetPropertyChangedSignal("TextTransparency")):Connect(function()
            -- Line: 450
            -- upvalues: u28 (upval), a1 (val)
            local v1 = u28[a1]
            local TextTransparency = a1.TextTransparency

            if v1 and TextTransparency < 1 then
                v1.saved.textTransparency = TextTransparency
                v1.child:SetAttribute("TextTransparency", TextTransparency)

                if v1.ready then
                    v1.child.TextTransparency = TextTransparency
                    a1.TextTransparency = 1
                end
            end
        end))
        u29[a1] = {conns = u16}

        u39(a1)
    end
end

local function unregister(a1) -- Line: 466; upvalues: u29 (val), u28 (val), u33 (val)
    local v1 = u29[a1]

    if v1 then
        for i, v in ipairs(v1.conns) do
            v:Disconnect()
        end

        u29[a1] = nil
    end

    local u23 = u28[a1]

    if not u23 then
        return
    end

    u28[a1] = nil
    u33[a1] = nil
    local child = u23.child

    if child and child:IsDescendantOf(game) then
        child:Destroy()
    end

    pcall(function() -- Line: 238; upvalues: a1 (val), u23 (val)
        a1.TextTransparency = u23.saved.textTransparency
        a1.ClipsDescendants = u23.saved.clips

        if u23.saved.autoSize then
            a1.AutomaticSize = u23.saved.autoSize
        end
    end)
end

function u26.start()
    -- Line: 477
    -- upvalues: u31 (ref), u26 (val), RunService (val), CollectionService (val), register (val), u32 (ref)
    -- upvalues: unregister (val)
    if u31 then
        return u26
    end

    u31 = true

    if not RunService:IsClient() then
        return u26
    end

    for i, v in ipairs(CollectionService:GetTagged("AutoMarquee")) do
        register(v)
    end

    u32 = {
        (CollectionService:GetInstanceAddedSignal("AutoMarquee")):Connect(register),
        ((CollectionService:GetInstanceRemovedSignal("AutoMarquee")):Connect(unregister)),
    }

    return u26
end

function u26.stop() -- Line: 495; upvalues: u32 (ref), u29 (val), u28 (val), u33 (val), u35 (ref), u31 (ref)
    local child, v1

    for i, v in ipairs(u32) do
        v:Disconnect()
    end

    table.clear(u32)

    for k in pairs(u29) do
        v1 = u29[k]

        if v1 then
            for i2, i3 in ipairs(v1.conns) do
                i3:Disconnect()
            end

            u29[k] = nil
        end

        local u58 = u28[k]

        if u58 then
            u28[k] = nil
            u33[k] = nil
            child = u58.child

            if child and child:IsDescendantOf(game) then
                child:Destroy()
            end

            pcall(function() -- Line: 238; upvalues: k (val), u58 (val)
                k.TextTransparency = u58.saved.textTransparency
                k.ClipsDescendants = u58.saved.clips

                if u58.saved.autoSize then
                    k.AutomaticSize = u58.saved.autoSize
                end
            end)
        end
    end

    if u35 then
        u35:Disconnect()

        u35 = nil
    end

    table.clear(u33)

    u31 = false
end

u26.start()

return u26