-- Script path: game:GetService("ReplicatedStorage").Focus
-- Decompile time: 117.77 ms

local u0 = {}
u0.services = {
    ts = game:GetService("TweenService"),
    rs = game:GetService("RunService"),
    l = game:GetService("Lighting"),
    uis = game:GetService("UserInputService"),
    gs = game:GetService("GuiService"),
}
u0.CONTAINER = nil
u0.FOCUS_ELEMENT = nil
u0.EXTRA = nil
u0.MAIN_PROMPT = nil
u0.HIGHLIGHT = nil
u0.HIGHLIGHT_TWEEN = nil
u0.HIGHLIGHT_TWEEN2 = nil
u0.HIGHLIGHT_THREAD = nil
u0.HIGHLIGHT_THREAD2 = nil
u0.HIGHLIGHT_STEP = nil
u0.OBJECT_FOCUS_THREAD = nil
u0.TWEENINFO = TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut)
u0.TWEENINFO2 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
u0.TWEENINFO3 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
u0.TWEENINFO4 = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
u0.TWEENINFO5 = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
u0.PADDING = Vector2.new(5, 5)
u0.MODULE_PADDING = Vector2.new(10, 10)
u0.ADDITIONAL_POSITIONING = Vector2.new(17, 0)
u0.ALLOWED = {
    "Frame",
    "TextButton",
    "ImageButton",
    "TextBox",
    "ViewportFrame",
    "TextLabel",
    "CanvasGroup",
    "ImageLabel",
}
u0.SPECIAL = {"ImageLabel", "ImageButton"}
u0.DEFAULT_HIGHLIGHT_INFO = {Thickness = 1, Color = Color3.fromRGB(255, 255, 255)}
u0.ELEMENTS = {}
u0.PROMPT_LABEL_TWEENS = {}
u0.TRANSPARENCY_CACHE = {}
u0.PROMPT_TEXT_TRANSPARENCY = 0.1
u0.ENTRY_TEXT_TRANSPARENCY = 0.1
u0.ENTRY_LABEL_PADDING = 15
u0.PROMPT_TEXT_STROKE_TRANSPARENCY = 0.8
u0.SHOWING_TRANSPARENCY = 0.5
u0.BLUR_SIZE = 7
u0.HIGHLIGHT_SIZE = 2
u0.OBJECT_HIGHLIGHT = Instance.new("Highlight")
local u106 = {"Engine", "Transmission", "Vertical Drive", "Horizontal Drive"}

function getPartScreenSize(a1) -- Line: 52
    local v1, v2
    local CFrame_2 = a1.CFrame
    local v3 = a1.Size * 0.5
    local v4 = {
        (CFrame_2 * (CFrame.new(-v3.X, -v3.Y, -v3.Z))).Position,
        (CFrame_2 * (CFrame.new(v3.X, -v3.Y, -v3.Z))).Position,
        (CFrame_2 * (CFrame.new(-v3.X, v3.Y, -v3.Z))).Position,
        (CFrame_2 * (CFrame.new(v3.X, v3.Y, -v3.Z))).Position,
        (CFrame_2 * (CFrame.new(-v3.X, -v3.Y, v3.Z))).Position,
        (CFrame_2 * (CFrame.new(v3.X, -v3.Y, v3.Z))).Position,
        (CFrame_2 * CFrame.new(-v3.X, v3.Y, v3.Z)).Position,
        (CFrame_2 * CFrame.new(v3.X, v3.Y, v3.Z)).Position,
    }
    local v5 = (1 / 0)
    local v6 = (1 / 0)
    local v7 = (-1 / 0)
    local v8 = (-1 / 0)

    for k, v in pairs(v4) do
        v1, v2 = workspace.CurrentCamera:WorldToViewportPoint(v)

        if v2 then
            v5 = math.min(v5, v1.X)
            v6 = math.min(v6, v1.Y)
            v7 = math.max(v7, v1.X)
            v8 = math.max(v8, v1.Y)
        end
    end

    if v5 <= v7 and v6 <= v8 then
        return Vector2.new(v7 - v5, v8 - v6)
    end

    return Vector2.new(0, 0)
end

function ready() -- Line: 87; upvalues: u0 (val)
    local v1
    assert(u0.CONTAINER, "No Container Element")
    assert(u0.FOCUS_ELEMENT, "No Focus Element")

    if not next(u0.ELEMENTS) then
        for k, v in pairs(u0.FOCUS_ELEMENT:GetDescendants()) do
            if table.find(u0.ALLOWED, v.ClassName) then
                table.insert(u0.ELEMENTS, v)
            end
        end
    end

    if not u0.services.l:FindFirstChild("FocusModuleBlur") then
        v1 = Instance.new("BlurEffect", u0.services.l)
        v1.Name = "FocusModuleBlur"
        v1.Size = 0
    end

    v1 = u0.ELEMENTS[math.random(1, #u0.ELEMENTS)]
    local BackgroundTransparency = not table.find(u0.SPECIAL, v1.ClassName)
        and v1.BackgroundTransparency
        or v1.ImageTransparency

    if BackgroundTransparency ~= u0.SHOWING_TRANSPARENCY then
        local TWEENINFO, TWEENINFO_2, TWEENINFO_3, ts, ts_2, ts_3, v2
        u0.CONTAINER.Enabled = true

        for k2, i in pairs(u0.ELEMENTS) do
            if i:GetAttribute("OrigTransparency") then
                if table.find(u0.SPECIAL, i.ClassName) then
                    ts = u0.services.ts
                    TWEENINFO = u0.TWEENINFO
                    v2 = {ImageTransparency = i:GetAttribute("OrigTransparency")}

                    ts:Create(i, TWEENINFO, v2):Play()
                elseif i:IsA("TextLabel") then
                    ts_3 = u0.services.ts
                    TWEENINFO_3 = u0.TWEENINFO
                    v2 = {TextTransparency = u0.PROMPT_TEXT_TRANSPARENCY}

                    ts_3:Create(i, TWEENINFO_3, v2):Play()
                else
                    ts_2 = u0.services.ts
                    TWEENINFO_2 = u0.TWEENINFO
                    v2 = {Transparency = i:GetAttribute("OrigTransparency")}

                    ts_2:Create(i, TWEENINFO_2, v2):Play()
                end
            end
        end
    end
end

function u0.getEntryLabelByLastInput() -- Line: 124; upvalues: u0 (val)
    if _G.LAST_INPUT ~= Enum.UserInputType.Keyboard
        and _G.LAST_INPUT ~= Enum.UserInputType.MouseMovement then
        if _G.LAST_INPUT == Enum.UserInputType.Gamepad1 then
            return (u0.MAIN_PROMPT:WaitForChild("GamepadEntry")), "gamepad"
        end

        if _G.LAST_INPUT == Enum.UserInputType.Touch then
            return (u0.MAIN_PROMPT:WaitForChild("MobileEntry")), "mobile"
        end

        return nil
    end

    return (u0.MAIN_PROMPT:WaitForChild("KeyboardEntry")), "keyboard"
end

function u0.init(a1, a2) -- Line: 136; upvalues: u0 (val)
    assert(a1 ~= nil, "Container Argument is nil")

    local v1 = false

    if a2 ~= nil then
        v1 = table.find(u0.ALLOWED, a2.ClassName)
    end

    assert(v1, "Invalid Element Argument or nil")

    u0.CONTAINER = a1
    u0.FOCUS_ELEMENT = a2

    u0.hide(true)

    if not u0.CONTAINER.Enabled then
        u0.CONTAINER.Enabled = true
    end

    u0.EXTRA = u0.FOCUS_ELEMENT:WaitForChild("Extra")
    u0.MAIN_PROMPT = u0.EXTRA:WaitForChild("Prompt")
    local v2 = 20

    if not u0.services.uis.TouchEnabled then
        v2 = if not (1800 < u0.CONTAINER.AbsoluteSize.X) then
            40
        else
            if not (980 < u0.CONTAINER.AbsoluteSize.Y) then
                40
            else
                if not (u0.CONTAINER.AbsoluteSize.X < 3500) then
                    40
                else
                    if not (u0.CONTAINER.AbsoluteSize.Y < 1800) then 40 else 30
    end

    u0.MAIN_PROMPT.TextSize = v2

    return true
end

function u0.focusOnUIElement(a1, a2, a3) -- Line: 167; upvalues: u0 (val)
    ready()

    local u5 = true
    assert(a1, "UI Argument is nil")
    assert(table.find(u0.ALLOWED, a1.ClassName), "Invalid UI Argument")

    if u0.OBJECT_FOCUS_THREAD then
        u0.OBJECT_FOCUS_THREAD:Disconnect()

        u0.OBJECT_FOCUS_THREAD = nil
    end

    local AbsolutePosition = a1.AbsolutePosition
    local ADDITIONAL_POSITIONING = a1:HasTag("FrameBox") and u0.ADDITIONAL_POSITIONING
        or Vector2.new(0, 0)
    local v1 = AbsolutePosition - ADDITIONAL_POSITIONING
    local v2 = a1.AbsoluteSize + u0.PADDING

    if u0.services.l:FindFirstChild("FocusModuleBlur") then
        u0.services.ts:Create(
            u0.services.l.FocusModuleBlur,
            u0.TWEENINFO,
            {Size = u0.BLUR_SIZE}
        ):Play()
    end

    local u80 = 0

    if a1:GetAttribute("UseExtraPadding") then
        u80 = 4.5
    end

    u0.services.ts:Create(
        u0.FOCUS_ELEMENT,
        u0.TWEENINFO,
        {
            Position = UDim2.new(0, v1.X - u80, 0, v1.Y - u80),
            Size = UDim2.new(0, v2.X, 0, v2.Y),
        }
    ):Play()

    task.spawn(function() -- Line: 195; upvalues: u0 (upval), u5 (ref)
        task.wait(u0.TWEENINFO.Time)

        u5 = false
    end)

    if a2
        and a3
        and u0.EXTRA:FindFirstChild("Outline")
        and u0.EXTRA.Outline:FindFirstChild("UIStroke") then
        if u0.HIGHLIGHT_THREAD then
            u0.HIGHLIGHT_THREAD:Disconnect()

            u0.HIGHLIGHT_THREAD = nil
            u0.HIGHLIGHT_STEP = 1
            v2 = u0.EXTRA.Outline:FindFirstChild("UIStroke")
            u0.HIGHLIGHT_TWEEN = u0.services.ts:Create(v2, u0.TWEENINFO2, u0.DEFAULT_HIGHLIGHT_INFO)
        end

        if not u0.HIGHLIGHT_STEP and next(a3) then
            u0.HIGHLIGHT_STEP = 1
        end

        local u191 = u0.EXTRA.Outline:FindFirstChild("UIStroke")

        if u0.HIGHLIGHT_TWEEN then
            u0.HIGHLIGHT_TWEEN:Cancel()

            u0.HIGHLIGHT_TWEEN = nil
        end

        if #a3 ~= 1 then
            u0.HIGHLIGHT_THREAD = u0.services.rs.RenderStepped:Connect(function()
                -- Line: 237
                -- upvalues: u0 (upval), u5 (ref), a1 (val), u80 (ref), u191 (val), a3 (val)
                local v1

                if _G.NO_HIGHLIGHT then
                    u0.HIGHLIGHT_THREAD:Disconnect()

                    u0.HIGHLIGHT_THREAD = nil
                    u0.HIGHLIGHT_STEP = 1

                    return
                end

                if not u5 then
                    local AbsolutePosition = a1.AbsolutePosition
                    local ADDITIONAL_POSITIONING = a1:HasTag("FrameBox") and u0.ADDITIONAL_POSITIONING
                        or Vector2.new(0, 0)
                    v1 = AbsolutePosition - ADDITIONAL_POSITIONING
                    local v2 = a1.AbsoluteSize + u0.PADDING
                    u0.FOCUS_ELEMENT.Position = UDim2.new(0, v1.X - u80, 0, v1.Y - u80)
                    u0.FOCUS_ELEMENT.Size = UDim2.new(0, v2.X, 0, v2.Y)
                end

                if not u0.HIGHLIGHT_TWEEN and u0.HIGHLIGHT_STEP and u0.HIGHLIGHT_THREAD then
                    u0.HIGHLIGHT_TWEEN = u0.services.ts:Create(u191, not (u0.HIGHLIGHT_STEP ~= 1) and u0.TWEENINFO2 or u0.TWEENINFO3, a3[u0.HIGHLIGHT_STEP])
                    u0.HIGHLIGHT_TWEEN:Play()
                    u0.HIGHLIGHT_TWEEN.Completed:Wait()

                    v1 = u0
                    v1.HIGHLIGHT_STEP = v1.HIGHLIGHT_STEP + 1
                    u0.HIGHLIGHT_TWEEN = nil

                    if not a3[u0.HIGHLIGHT_STEP] then
                        u0.HIGHLIGHT_STEP = 1
                    end
                end
            end)
        else
            u0.HIGHLIGHT_TWEEN = u0.services.ts:Create(u191, not (u0.HIGHLIGHT_STEP ~= 1) and u0.TWEENINFO2 or u0.TWEENINFO3, a3[u0.HIGHLIGHT_STEP])
            u0.HIGHLIGHT_TWEEN:Play()
            u0.HIGHLIGHT_TWEEN.Completed:Wait()

            local v3 = u0
            v3.HIGHLIGHT_STEP = v3.HIGHLIGHT_STEP + 1
            u0.HIGHLIGHT_TWEEN = nil

            if not a3[u0.HIGHLIGHT_STEP] then
                u0.HIGHLIGHT_STEP = 1
            end
        end
    end
end

function u0.focusOnWorldElement(a1, a2, a3) -- Line: 272; upvalues: u0 (val), u106 (val)
    local Size
    ready()
    assert(a1, "Obj Argument is nil")
    assert(a1:IsA("BasePart") or a1:IsA("Model") and a1.PrimaryPart, "Invalid Obj Argument")

    local u31 = false
    local u24 = a1

    if a1:IsA("Model") and a1.PrimaryPart then
        a1 = a1.PrimaryPart
        u31 = true
    end

    if u0.OBJECT_FOCUS_THREAD then
        u0.OBJECT_FOCUS_THREAD:Disconnect()

        u0.OBJECT_FOCUS_THREAD = nil
    end

    u0.FOCUS_ELEMENT.Visible = true

    if a2 and a3 then
        if u0.OBJECT_HIGHLIGHT then
            u0.OBJECT_HIGHLIGHT:Destroy()

            u0.OBJECT_HIGHLIGHT = nil
        end

        local OBJECT_HIGHLIGHT = u0.OBJECT_HIGHLIGHT

        if not OBJECT_HIGHLIGHT then
            u0.OBJECT_HIGHLIGHT = Instance.new("Highlight")
            OBJECT_HIGHLIGHT = u0.OBJECT_HIGHLIGHT
        end

        OBJECT_HIGHLIGHT.Parent = u31 and u24 or a1
        local v1 = u31 and u24 or a1
        OBJECT_HIGHLIGHT.Adornee = v1

        if u0.HIGHLIGHT_THREAD2 then
            u0.HIGHLIGHT_THREAD2:Disconnect()

            u0.HIGHLIGHT_THREAD2 = nil
            u0.HIGHLIGHT_STEP2 = 1
        end

        if not u0.HIGHLIGHT_STEP2 and next(a3) then
            u0.HIGHLIGHT_STEP2 = 1
        end

        if u0.HIGHLIGHT_TWEEN2 then
            u0.HIGHLIGHT_TWEEN2:Cancel()

            u0.HIGHLIGHT_TWEEN2 = nil
        end

        if a3[1] then
            for k, v in pairs(a3[1]) do
                OBJECT_HIGHLIGHT[tostring(k)] = v
            end
        end

        if not u0.TRANSPARENCY_CACHE[a1] then
            u0.TRANSPARENCY_CACHE[a1] = a1.Transparency

            if a1:GetAttribute("KeepTransparency") == nil or not a1:GetAttribute("KeepTransparency") then
                a1.Transparency = 0
            end
        end

        if #a3 ~= 1 then
            u0.HIGHLIGHT_THREAD2 = u0.services.rs.RenderStepped:Connect(function()
                -- Line: 351
                -- upvalues: u0 (upval), OBJECT_HIGHLIGHT (ref), a3 (val), u31 (ref), u24 (val), a1 (ref)
                if _G.NO_HIGHLIGHT then
                    u0.HIGHLIGHT_THREAD2:Disconnect()

                    u0.HIGHLIGHT_THREAD2 = nil
                    u0.HIGHLIGHT_STEP2 = 1

                    return
                end

                if not u0.HIGHLIGHT_TWEEN2 and u0.HIGHLIGHT_STEP2 and u0.HIGHLIGHT_THREAD2 then
                    local v1 = u0
                    local ts = u0.services.ts
                    local TWEENINFO2 = not (u0.HIGHLIGHT_STEP2 ~= 1) and u0.TWEENINFO2
                        or u0.TWEENINFO3
                    local v2 = a3[u0.HIGHLIGHT_STEP2]
                    v1.HIGHLIGHT_TWEEN2 = ts:Create(OBJECT_HIGHLIGHT, TWEENINFO2, v2)

                    u0.HIGHLIGHT_TWEEN2:Play()
                    u0.HIGHLIGHT_TWEEN2.Completed:Wait()

                    v1 = u0
                    v1.HIGHLIGHT_STEP2 = v1.HIGHLIGHT_STEP2 + 1
                    u0.HIGHLIGHT_TWEEN2 = nil

                    if not a3[u0.HIGHLIGHT_STEP2] then
                        u0.HIGHLIGHT_STEP2 = 1
                    end
                end

                if not OBJECT_HIGHLIGHT.Adornee or not OBJECT_HIGHLIGHT.Parent then
                    OBJECT_HIGHLIGHT.Parent = u31 and u24 or a1
                    OBJECT_HIGHLIGHT.Adornee = u31 and u24 or a1
                    OBJECT_HIGHLIGHT.Enabled = true
                else
                    local v3 = u31 and u24 or a1

                    if OBJECT_HIGHLIGHT.Parent ~= v3 then
                        OBJECT_HIGHLIGHT.Parent = u31 and u24 or a1
                        OBJECT_HIGHLIGHT.Adornee = u31 and u24 or a1
                        OBJECT_HIGHLIGHT.Enabled = true
                    else
                        v3 = u31 and u24 or a1

                        if OBJECT_HIGHLIGHT.Adornee ~= v3 then
                            OBJECT_HIGHLIGHT.Parent = u31 and u24 or a1
                            OBJECT_HIGHLIGHT.Adornee = u31 and u24 or a1
                            OBJECT_HIGHLIGHT.Enabled = true
                        end
                    end
                end
            end)
        else
            v1 = u0
            local ts = u0.services.ts
            local TWEENINFO2 = not (u0.HIGHLIGHT_STEP2 ~= 1) and u0.TWEENINFO2
                or u0.TWEENINFO3
            local v2 = a3[u0.HIGHLIGHT_STEP2]
            v1.HIGHLIGHT_TWEEN2 = ts:Create(OBJECT_HIGHLIGHT, TWEENINFO2, v2)

            u0.HIGHLIGHT_TWEEN2:Play()
            u0.HIGHLIGHT_TWEEN2.Completed:Wait()

            v1 = u0
            v1.HIGHLIGHT_STEP2 = v1.HIGHLIGHT_STEP2 + 1
            u0.HIGHLIGHT_TWEEN2 = nil

            if not a3[u0.HIGHLIGHT_STEP2] then
                u0.HIGHLIGHT_STEP2 = 1
            end
        end
    end

    if not u31 then
        Size = a1.Size
    else
        local BoundingBox, BoundingBox_2 = u24:GetBoundingBox()
        _ = BoundingBox
        Size = BoundingBox_2
    end

    local u283 = not not table.find(u106, a1.Name)
    u0.OBJECT_FOCUS_THREAD = u0.services.rs.RenderStepped:Connect(function()
        -- Line: 393
        -- upvalues: a1 (ref), u0 (upval), Size (ref), u283 (val)
        local v1, v2 = workspace.CurrentCamera:WorldToScreenPoint(a1.CFrame.Position)

        if v2 then
            local v3 = getPartScreenSize(a1)
            u0.FOCUS_ELEMENT.Size = UDim2.new(0, (math.clamp(v3.X, 25.6 * (Size.X + 1.5), (1 / 0))) + u0.PADDING.X + (u283 and u0.MODULE_PADDING.X or 0), 0, (math.clamp(v3.Y, 25.6 * (Size.Y + 1.5), (1 / 0))) + u0.PADDING.Y + (u283 and u0.MODULE_PADDING.Y or 0))
            u0.FOCUS_ELEMENT.Position = UDim2.new(0, v1.X - u0.FOCUS_ELEMENT.Size.X.Offset / 2, 0, v1.Y - u0.FOCUS_ELEMENT.Size.Y.Offset / 2)
        end
    end)
end

function u0.selectionBoxFlash(a1, a2) -- Line: 406; upvalues: u0 (val)
    ready()
    assert(a1, "Obj Argument is nil")
    assert(a1:IsA("SelectionBox"), "Invalid Obj Argument")

    if u0.OBJECT_FOCUS_THREAD then
        u0.OBJECT_FOCUS_THREAD:Disconnect()

        u0.OBJECT_FOCUS_THREAD = nil
    end

    u0.FOCUS_ELEMENT.Visible = false

    if a2 then
        if u0.HIGHLIGHT_THREAD then
            u0.HIGHLIGHT_THREAD:Disconnect()

            u0.HIGHLIGHT_THREAD = nil
            u0.HIGHLIGHT_STEP = nil
        end

        if not u0.HIGHLIGHT_STEP and next(a2) then
            u0.HIGHLIGHT_STEP = 1
        end

        if u0.HIGHLIGHT_TWEEN then
            u0.HIGHLIGHT_TWEEN:Cancel()

            u0.HIGHLIGHT_TWEEN = nil
        end

        if a2[1] then
            for k, v in pairs(a2[1]) do
                a1[tostring(k)] = v
            end
        end

        if not u0.TRANSPARENCY_CACHE[a1] then
            u0.TRANSPARENCY_CACHE[a1] = a1.Transparency

            if a1:GetAttribute("KeepTransparency") == nil or not a1:GetAttribute("KeepTransparency") then
                a1.Transparency = 0
            end
        end

        if #a2 ~= 1 then
            u0.HIGHLIGHT_THREAD = u0.services.rs.RenderStepped:Connect(function()
                -- Line: 465
                -- upvalues: u0 (upval), a1 (val), a2 (val), a1 (val)
                if not u0.HIGHLIGHT_TWEEN and u0.HIGHLIGHT_STEP and u0.HIGHLIGHT_THREAD then
                    local v1 = u0
                    v1.HIGHLIGHT_TWEEN = u0.services.ts:Create(a1, not (u0.HIGHLIGHT_STEP ~= 1) and u0.TWEENINFO4 or u0.TWEENINFO5, a2[u0.HIGHLIGHT_STEP])

                    u0.HIGHLIGHT_TWEEN:Play()
                    u0.HIGHLIGHT_TWEEN.Completed:Wait()

                    if u0.HIGHLIGHT_STEP then
                        v1 = u0
                        v1.HIGHLIGHT_STEP = v1.HIGHLIGHT_STEP + 1
                        u0.HIGHLIGHT_TWEEN = nil
                    end

                    if not u0.HIGHLIGHT_THREAD then
                        a1.Visible = false
                        return
                    end

                    if a2[u0.HIGHLIGHT_STEP] then
                        return
                    end

                    u0.HIGHLIGHT_STEP = 1

                    return
                end

                if u0.HIGHLIGHT_THREAD then
                    return
                end

                a1.Visible = false
            end)
        else
            u0.HIGHLIGHT_TWEEN = u0.services.ts:Create(a1, not (u0.HIGHLIGHT_STEP ~= 1) and u0.TWEENINFO4 or u0.TWEENINFO5, a2[u0.HIGHLIGHT_STEP])
            u0.HIGHLIGHT_TWEEN:Play()
            u0.HIGHLIGHT_TWEEN.Completed:Wait()

            local v1 = u0
            v1.HIGHLIGHT_STEP = v1.HIGHLIGHT_STEP + 1
            u0.HIGHLIGHT_TWEEN = nil

            if not a2[u0.HIGHLIGHT_STEP] then
                u0.HIGHLIGHT_STEP = 1
            end
        end
    end
end

function u0.updatePromptLabel(a1, a2, a3) -- Line: 494; upvalues: u0 (val)
    local v1
    assert(a1, "No Prompt Element")

    for k, v in pairs(u0.PROMPT_LABEL_TWEENS) do
        v:Cancel()
    end

    u0.PROMPT_LABEL_TWEENS = {}

    if a2 then
        a1.Text = a2
        v1 = u0.services.ts:Create(
            a1,
            u0.TWEENINFO,
            {
                TextTransparency = u0.PROMPT_TEXT_TRANSPARENCY,
                TextStrokeTransparency = u0.PROMPT_TEXT_STROKE_TRANSPARENCY,
            }
        )

        v1:Play()
        table.insert(u0.PROMPT_LABEL_TWEENS, v1)

        if a3 and u0.getEntryLabelByLastInput() then
            local v2 = u0.getEntryLabelByLastInput()
            v2.BackgroundTransparency = 0
            v2.Visible = true
            v2.Text = a3
            v2.Position = UDim2.new(1, v2.AbsoluteSize.X + u0.ENTRY_LABEL_PADDING, 0.5, 0)
        end

        a1.Visible = true

        return
    end

    if not a3 and u0.getEntryLabelByLastInput() then
        v1 = u0.getEntryLabelByLastInput()
        v1.Visible = false
    end

    v1 = u0.services.ts:Create(
        a1,
        u0.TWEENINFO,
        {TextTransparency = 1, TextStrokeTransparency = 1}
    )
    v1:Play()
    table.insert(u0.PROMPT_LABEL_TWEENS, v1)

    if not v1 then
        a1.Visible = false
        a1.Text = ""

        return
    end

    v1.Completed:Wait()

    a1.Visible = false
    a1.Text = ""
end

function u0.tweenToUIElement(a1) -- Line: 542; upvalues: u0 (val)
    ready()
    assert(a1, "UI Argument is nil")
    assert(table.find(u0.ALLOWED, a1.ClassName), "Invalid UI Argument")

    local AbsolutePosition = a1.AbsolutePosition
    local v1 = a1.AbsoluteSize + u0.PADDING

    if u0.services.l:FindFirstChild("FocusModuleBlur") then
        u0.services.ts:Create(
            u0.services.l.FocusModuleBlur,
            u0.TWEENINFO,
            {Size = u0.BLUR_SIZE}
        ):Play()
    end

    u0.services.ts:Create(
        u0.FOCUS_ELEMENT,
        u0.TWEENINFO,
        {
            Position = UDim2.new(0, AbsolutePosition.X, 0, AbsolutePosition.Y),
            Size = UDim2.new(0, v1.X, 0, v1.Y),
        }
    ):Play()
end

function u0.hide(a1) -- Line: 558; upvalues: u0 (val)
    local ImageTransparency

    if not a1 then
        ready()
    end

    local v1 = nil

    if not next(u0.ELEMENTS) then
        for k, v in pairs(u0.FOCUS_ELEMENT:GetDescendants()) do
            if table.find(u0.ALLOWED, v.ClassName) then
                table.insert(u0.ELEMENTS, v)
            end
        end
    end

    for k2, i in pairs(u0.ELEMENTS) do
        if not i:GetAttribute("OrigTransparency") then
            ImageTransparency = table.find(u0.SPECIAL, i.ClassName)
                and i.ImageTransparency
                or i.Transparency
            i:SetAttribute("OrigTransparency", ImageTransparency)
        end

        if v1 then
            if not table.find(u0.SPECIAL, i.ClassName) then
                u0.services.ts:Create(
                    i,
                    u0.TWEENINFO,
                    {Transparency = 1}
                ):Play()
            else
                u0.services.ts:Create(
                    i,
                    u0.TWEENINFO,
                    {ImageTransparency = 1}
                ):Play()
            end
        else
            v1 = if not table.find(u0.SPECIAL, i.ClassName) then
                u0.services.ts:Create(
                    i,
                    u0.TWEENINFO,
                    {Transparency = 1}
                )
            else
                u0.services.ts:Create(
                    i,
                    u0.TWEENINFO,
                    {ImageTransparency = 1}
                )
        end
    end

    if u0.services.l:FindFirstChild("FocusModuleBlur") then
        u0.services.ts:Create(
            u0.services.l.FocusModuleBlur,
            u0.TWEENINFO,
            {Size = 0}
        ):Play()
    end

    v1:Play()
    v1.Completed:Wait()

    u0.CONTAINER.Enabled = false
end

return u0