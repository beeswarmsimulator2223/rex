-- Script path: game:GetService("ReplicatedStorage").LoadLibrary.RbxGui
-- Decompile time: 506.68 ms

local u0 = {}

local function ScopedConnect(a1, a2, a3, a4, a5, a6) -- Line: 3
    local u6 = nil

    local function v1() -- Line: 6; upvalues: a1 (val), u6 (ref), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val)
        if not game:IsAncestorOf(a1) then
            if u6 then
                u6:disconnect()

                if a6 then
                    a6()
                end
            end

            return
        end

        if not u6 then
            u6 = a2[a3]:connect(a4)

            if a5 then
                a5()
            end
        end
    end

    local v2 = a1.AncestryChanged:connect(v1)

    v1()

    return v2
end

local function getLayerCollectorAncestor(a1) -- Line: 29
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return Parent
end

local function CreateButtons(a1, a2, a3, a4) -- Line: 37
    local TextButton
    local v1 = 1
    local v2 = {}
    local v3, v4, v5 = a1, a3, a4

    for i, v in ipairs(a2) do
        TextButton = Instance.new("TextButton")
        TextButton.Name = "Button" .. v1
        TextButton.Font = Enum.Font.Arial
        TextButton.FontSize = Enum.FontSize.Size18
        TextButton.AutoButtonColor = true
        TextButton.Modal = true

        if not v.Style then
            TextButton.Style = Enum.ButtonStyle.RobloxButton
        else
            TextButton.Style = v.Style
        end

        if v.ZIndex then
            TextButton.ZIndex = v.ZIndex
        end

        TextButton.Text = v.Text
        TextButton.TextColor3 = Color3.new(1, 1, 1)

        TextButton.MouseButton1Click:connect(v.Function)

        TextButton.Parent = v3
        v2[v1] = TextButton
        v1 = v1 + 1
    end

    local v6 = v1 - 1

    if v6 == 1 then
        v3.Button1.Position = UDim2.new(0.35, 0, v4.Scale, v4.Offset)
        v3.Button1.Size = UDim2.new(0.4, 0, v5.Scale, v5.Offset)

        return
    end

    if v6 == 2 then
        v3.Button1.Position = UDim2.new(0.1, 0, v4.Scale, v4.Offset)
        v3.Button1.Size = UDim2.new(0.26666666666666666, 0, v5.Scale, v5.Offset)
        v3.Button2.Position = UDim2.new(0.55, 0, v4.Scale, v4.Offset)
        v3.Button2.Size = UDim2.new(0.35, 0, v5.Scale, v5.Offset)

        return
    end

    if v6 >= 3 then
        local v7
        local v8 = 0.1 / v6
        local v9 = 0.9 / v6
        v1 = 1

        while v1 <= v6 do
            v7 = v2[v1]
            v7.Position = UDim2.new(v8 * v1 + (v1 - 1) * v9, 0, v4.Scale, v4.Offset)
            v2[v1].Size = UDim2.new(v9, 0, v5.Scale, v5.Offset)
            v1 = v1 + 1
        end
    end
end

local function setSliderPos(a1, a2, a3, a4, a5) -- Line: 87
    local v1 = a5 - 1
    local v2, v3 = math.modf((math.min(1, (math.max(0, (a1 - a4.AbsolutePosition.X) / a4.AbsoluteSize.X)))) * v1)

    if v3 > 0.5 then
        v2 = v2 + 1
    end

    local v4 = v2 / v1
    v3 = math.ceil(v4 * v1)

    if a3.Value ~= v3 + 1 then
        a3.Value = v3 + 1
        a2.Position = UDim2.new(v4, -a2.AbsoluteSize.X / 2, a2.Position.Y.Scale, a2.Position.Y.Offset)
    end
end

local function cancelSlide(a1) -- Line: 105
    a1.Visible = false
end

function u0.CreateStyledMessageDialog(a1, a2, a3, a4) -- Line: 109; upvalues: u0 (val), CreateButtons (val)
    local TextLabel, TextLabel_2
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0.5, 0, 0, 165)
    Frame.Position = UDim2.new(0.25, 0, 0.5, -72.5)
    Frame.Name = "MessageDialog"
    Frame.Active = true
    Frame.Style = Enum.FrameStyle.RobloxRound
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "StyleImage"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Position = UDim2.new(0, 5, 0, 15)

    if a3 ~= "error" and a3 ~= "Error" then
        if a3 ~= "notify" and a3 ~= "Notify" then
            if a3 ~= "confirm" and a3 ~= "Confirm" then
                return u0.CreateMessageDialog(a1, a2, a4)
            end

            ImageLabel.Size = UDim2.new(0, 74, 0, 76)
            ImageLabel.Image = "https://www.roblox.com/asset/?id=42557901"
            ImageLabel.Parent = Frame
            TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "Title"
            TextLabel.Text = a1
            TextLabel.TextStrokeTransparency = 0
            TextLabel.BackgroundTransparency = 1
            TextLabel.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
            TextLabel.Position = UDim2.new(0, 80, 0, 0)
            TextLabel.Size = UDim2.new(1, -80, 0, 40)
            TextLabel.Font = Enum.Font.ArialBold
            TextLabel.FontSize = Enum.FontSize.Size36
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center
            TextLabel.Parent = Frame
            TextLabel_2 = Instance.new("TextLabel")
            TextLabel_2.Name = "Message"
            TextLabel_2.Text = a2
            TextLabel_2.TextStrokeTransparency = 0
            TextLabel_2.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
            TextLabel_2.Position = UDim2.new(0.025, 80, 0, 45)
            TextLabel_2.Size = UDim2.new(0.95, -80, 0, 55)
            TextLabel_2.BackgroundTransparency = 1
            TextLabel_2.Font = Enum.Font.Arial
            TextLabel_2.FontSize = Enum.FontSize.Size18
            TextLabel_2.TextWrap = true
            TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
            TextLabel_2.Parent = Frame

            CreateButtons(Frame, a4, UDim.new(0, 105), UDim.new(0, 40))

            return Frame
        end

        ImageLabel.Size = UDim2.new(0, 71, 0, 71)
        ImageLabel.Image = "https://www.roblox.com/asset/?id=42604978"
        ImageLabel.Parent = Frame
        TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Title"
        TextLabel.Text = a1
        TextLabel.TextStrokeTransparency = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
        TextLabel.Position = UDim2.new(0, 80, 0, 0)
        TextLabel.Size = UDim2.new(1, -80, 0, 40)
        TextLabel.Font = Enum.Font.ArialBold
        TextLabel.FontSize = Enum.FontSize.Size36
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        TextLabel.Parent = Frame
        TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = "Message"
        TextLabel_2.Text = a2
        TextLabel_2.TextStrokeTransparency = 0
        TextLabel_2.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
        TextLabel_2.Position = UDim2.new(0.025, 80, 0, 45)
        TextLabel_2.Size = UDim2.new(0.95, -80, 0, 55)
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.Font = Enum.Font.Arial
        TextLabel_2.FontSize = Enum.FontSize.Size18
        TextLabel_2.TextWrap = true
        TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
        TextLabel_2.Parent = Frame

        CreateButtons(Frame, a4, UDim.new(0, 105), UDim.new(0, 40))

        return Frame
    end

    ImageLabel.Size = UDim2.new(0, 71, 0, 71)
    ImageLabel.Image = "https://www.roblox.com/asset/?id=42565285"
    ImageLabel.Parent = Frame
    TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Title"
    TextLabel.Text = a1
    TextLabel.TextStrokeTransparency = 0
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
    TextLabel.Position = UDim2.new(0, 80, 0, 0)
    TextLabel.Size = UDim2.new(1, -80, 0, 40)
    TextLabel.Font = Enum.Font.ArialBold
    TextLabel.FontSize = Enum.FontSize.Size36
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Parent = Frame
    TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "Message"
    TextLabel_2.Text = a2
    TextLabel_2.TextStrokeTransparency = 0
    TextLabel_2.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
    TextLabel_2.Position = UDim2.new(0.025, 80, 0, 45)
    TextLabel_2.Size = UDim2.new(0.95, -80, 0, 55)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Font = Enum.Font.Arial
    TextLabel_2.FontSize = Enum.FontSize.Size18
    TextLabel_2.TextWrap = true
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel_2.Parent = Frame

    CreateButtons(Frame, a4, UDim.new(0, 105), UDim.new(0, 40))

    return Frame
end

function u0.CreateMessageDialog(a1, a2, a3) -- Line: 169; upvalues: CreateButtons (val)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0.5, 0, 0.5, 0)
    Frame.Position = UDim2.new(0.25, 0, 0.25, 0)
    Frame.Name = "MessageDialog"
    Frame.Active = true
    Frame.Style = Enum.FrameStyle.RobloxRound
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Title"
    TextLabel.Text = a1
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
    TextLabel.Position = UDim2.new(0, 0, 0, 0)
    TextLabel.Size = UDim2.new(1, 0, 0.15, 0)
    TextLabel.Font = Enum.Font.ArialBold
    TextLabel.FontSize = Enum.FontSize.Size36
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Parent = Frame
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "Message"
    TextLabel_2.Text = a2
    TextLabel_2.TextColor3 = Color3.new(0.8666666666666667, 0.8666666666666667, 0.8666666666666667)
    TextLabel_2.Position = UDim2.new(0.025, 0, 0.175, 0)
    TextLabel_2.Size = UDim2.new(0.95, 0, 0.55, 0)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Font = Enum.Font.Arial
    TextLabel_2.FontSize = Enum.FontSize.Size18
    TextLabel_2.TextWrap = true
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel_2.Parent = Frame

    CreateButtons(Frame, a3, UDim.new(0.8, 0), UDim.new(0.15, 0))

    return Frame
end

function u0.CreateScrollingDropDownMenu(a1, a2, a3, a4) -- Line: 209
    local u8 = 0

    if type(a4) == "number" then
        u8 = a4
    end

    local v1 = {}
    local u10 = nil
    local Frame = Instance.new("Frame")
    Frame.Name = "DropDownMenuFrame"
    Frame.Size = a2
    Frame.Position = a3
    Frame.BackgroundTransparency = 1
    v1.Frame = Frame
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "CurrentSelectionName"
    TextButton.Size = UDim2.new(1, 0, 1, 0)
    TextButton.BackgroundTransparency = 1
    TextButton.Font = Enum.Font.SourceSansBold
    TextButton.FontSize = Enum.FontSize.Size18
    TextButton.TextXAlignment = Enum.TextXAlignment.Left
    TextButton.TextYAlignment = Enum.TextYAlignment.Center
    TextButton.TextColor3 = Color3.new(0.5, 0.5, 0.5)
    TextButton.TextWrap = true
    TextButton.ZIndex = u8
    TextButton.Style = Enum.ButtonStyle.RobloxRoundDropdownButton
    TextButton.Text = "Choose One"
    TextButton.Parent = Frame
    v1.CurrentSelectionButton = TextButton
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "DropDownIcon"
    ImageLabel.Size = UDim2.new(0, 16, 0, 12)
    ImageLabel.Position = UDim2.new(1, -17, 0.5, -6)
    ImageLabel.Image = "rbxasset://textures/ui/dropdown_arrow.png"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.ZIndex = u8
    ImageLabel.Parent = TextButton
    local u60 = nil
    local u61 = nil
    local u62 = 0
    local u63 = false

    local function onEntrySelected()
        -- Line: 257
        -- upvalues: ImageLabel (val), u61 (ref), TextButton (val), u60 (ref), u63 (ref)
        ImageLabel.Rotation = 0
        u61:TweenSize(UDim2.new(1, 0, 0, TextButton.AbsoluteSize.y), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.15, true)

        u60.ScrollBarThickness = 0
        u60:TweenSize(
            UDim2.new(1, -16, 0, 24),
            Enum.EasingDirection.InOut,
            Enum.EasingStyle.Sine,
            0.15,
            true,
            function() -- Line: 262; upvalues: u63 (upval), u60 (upval), u61 (upval)
                if not u63 then
                    u60.Visible = false
                    u61.Visible = false
                end
            end
        )

        u63 = false
    end

    TextButton.MouseButton1Click:connect(function()
        -- Line: 271
        -- upvalues: TextButton (val), u10 (ref), u63 (ref), onEntrySelected (val), ImageLabel (val), u60 (ref)
        -- upvalues: u61 (ref), u62 (ref)
        if TextButton.Active and #u10 ~= 0 then
            if u63 then
                onEntrySelected()
                return
            end

            u63 = true
            ImageLabel.Rotation = 180

            if u60 then
                u60.Visible = true
            end

            if u61 then
                u61.Visible = true
            end

            if u61 then
                u61:TweenSize(UDim2.new(1, 0, 0, u62 * 24 + 8), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.15, true)
            end

            if u60 then
                u60:TweenSize(
                    UDim2.new(1, -16, 0, u62 * 24),
                    Enum.EasingDirection.InOut,
                    Enum.EasingStyle.Sine,
                    0.15,
                    true,
                    function() -- Line: 287; upvalues: u60 (upval)
                        u60.ScrollBarThickness = 6
                    end
                )
            end
        end
    end)

    function v1.IsOpen() -- Line: 293; upvalues: u63 (ref)
        return u63
    end

    function v1.Close() -- Line: 297; upvalues: onEntrySelected (val)
        onEntrySelected()
    end

    function v1.Reset() -- Line: 301; upvalues: u63 (ref), ImageLabel (val), u60 (ref), u61 (ref)
        u63 = false
        ImageLabel.Rotation = 0
        u60.ScrollBarThickness = 0
        u60.Size = UDim2.new(1, -16, 0, 24)
        u60.Visible = false
        u61.Visible = false
    end

    function v1.SetVisible(a1) -- Line: 310; upvalues: Frame (val)
        if Frame then
            Frame.Visible = a1
        end
    end

    function v1.UpdateZIndex(a1) -- Line: 316; upvalues: TextButton (val), ImageLabel (val), u61 (ref), u60 (ref)
        TextButton.ZIndex = a1
        ImageLabel.ZIndex = a1

        if u61 then
            u61.ZIndex = a1 + 1
        end

        if u60 then
            u60.ZIndex = a1 + 2

            for k, v in pairs(u60:GetChildren()) do
                v.ZIndex = a1 + 4
            end
        end
    end

    function v1.SetActive(a1) -- Line: 328; upvalues: TextButton (val)
        TextButton.Active = a1
    end

    function v1.SetSelectionText(a1) -- Line: 332; upvalues: TextButton (val)
        TextButton.Text = a1
    end

    function v1.CreateList(a1_2)
        -- Line: 336
        -- upvalues: TextButton (val), u60 (ref), u61 (ref), u10 (ref), u62 (ref), u8 (ref), Frame (val)
        -- upvalues: onEntrySelected (val), a1 (val)
        TextButton.Text = "Choose One"

        if u60 then
            u60:Destroy()
        end

        if u61 then
            u61:Destroy()
        end

        u10 = a1_2
        local v1 = #a1_2
        u62 = math.min(6, v1)
        local v2 = u62 * 24
        u60 = Instance.new("ScrollingFrame")
        u60.Name = "ListMenu"
        u60.Size = UDim2.new(1, -16, 0, 24)
        u60.Position = UDim2.new(0, 12, 0, 32)
        u60.CanvasSize = UDim2.new(0, 0, 0, v1 * 24)
        u60.BackgroundTransparency = 1
        u60.BorderSizePixel = 0
        u60.ZIndex = u8 + 2
        u60.Visible = false
        u60.Active = true
        u60.BottomImage = "rbxasset://textures/ui/scroll-bottom.png"
        u60.MidImage = "rbxasset://textures/ui/scroll-middle.png"
        u60.TopImage = "rbxasset://textures/ui/scroll-top.png"
        u60.ScrollBarThickness = 0
        u60.Parent = Frame
        u61 = Instance.new("TextButton")
        u61.Name = "ScrollingBackground"
        u61.Size = UDim2.new(1, 0, 0, TextButton.AbsoluteSize.y)
        u61.Position = UDim2.new(0, 0, 0, 28)
        u61.BackgroundColor3 = Color3.new(1, 1, 1)
        u61.Style = Enum.ButtonStyle.RobloxRoundDropdownButton
        u61.ZIndex = u8 + 1
        u61.Text = ""
        u61.Visible = false
        u61.AutoButtonColor = false
        u61.Parent = Frame

        for i = 1, v1 do
            v2 = a1_2[i]
            local TextButton_2 = Instance.new("TextButton")
            TextButton_2.Name = v2
            TextButton_2.Size = UDim2.new(1, 0, 0, 24)
            TextButton_2.Position = UDim2.new(0, 0, 0, (i - 1) * 24)
            TextButton_2.BackgroundTransparency = 0
            TextButton_2.BackgroundColor3 = Color3.new(1, 1, 1)
            TextButton_2.BorderSizePixel = 0
            TextButton_2.Font = Enum.Font.SourceSans
            TextButton_2.FontSize = Enum.FontSize.Size18
            TextButton_2.TextColor3 = Color3.new(0.5, 0.5, 0.5)
            TextButton_2.TextXAlignment = Enum.TextXAlignment.Left
            TextButton_2.TextYAlignment = Enum.TextYAlignment.Center
            TextButton_2.Text = v2
            TextButton_2.ZIndex = u8 + 4
            TextButton_2.AutoButtonColor = false
            TextButton_2.Parent = u60

            TextButton_2.MouseButton1Click:connect(function()
                -- Line: 393
                -- upvalues: TextButton (upval), TextButton_2 (val), onEntrySelected (upval), a1 (upval)
                TextButton.Text = TextButton_2.Text
                onEntrySelected()

                TextButton_2.Font = Enum.Font.SourceSans
                TextButton_2.TextColor3 = Color3.new(0.5, 0.5, 0.5)
                TextButton_2.BackgroundColor3 = Color3.new(1, 1, 1)

                a1(TextButton_2.Text)
            end)

            TextButton_2.MouseEnter:connect(function() -- Line: 402; upvalues: TextButton_2 (val)
                TextButton_2.TextColor3 = Color3.new(1, 1, 1)
                TextButton_2.BackgroundColor3 = Color3.new(0.75, 0.75, 0.75)
            end)

            TextButton_2.MouseLeave:connect(function() -- Line: 406; upvalues: TextButton_2 (val)
                TextButton_2.TextColor3 = Color3.new(0.5, 0.5, 0.5)
                TextButton_2.BackgroundColor3 = Color3.new(1, 1, 1)
            end)
        end
    end

    return v1
end

function u0.CreateDropDownMenu(a1, a2, a3, a4, a5) -- Line: 416
    local u9 = 0

    if type(a5) == "number" then
        u9 = a5
    end

    local v1 = UDim.new(0, 100)
    local v2 = UDim.new(0, 32)
    local Frame = Instance.new("Frame")
    local u454 = Color3.new(1, 1, 1)

    if a4 then
        u454 = Color3.new(0.5, 0.5, 0.5)
    end

    Frame.Name = "DropDownMenu"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(v1, v2)
    local u402 = Instance.new("TextButton")
    u402.Name = "DropDownMenuButton"
    u402.TextWrap = true
    u402.TextColor3 = u454
    u402.Text = "Choose One"
    u402.Font = Enum.Font.ArialBold
    u402.FontSize = Enum.FontSize.Size18
    u402.TextXAlignment = Enum.TextXAlignment.Left
    u402.TextYAlignment = Enum.TextYAlignment.Center
    u402.BackgroundTransparency = 1
    u402.AutoButtonColor = true

    if not a4 then
        u402.Style = Enum.ButtonStyle.RobloxButton
    else
        u402.Style = Enum.ButtonStyle.RobloxRoundDropdownButton
    end

    u402.Size = UDim2.new(1, 0, 1, 0)
    u402.Parent = Frame
    u402.ZIndex = u9 + 2
    v1 = Instance.new("ImageLabel")
    v1.Name = "Icon"
    v1.Active = false

    if not a4 then
        v1.Image = "https://www.roblox.com/asset/?id=45732894"
        v1.Size = UDim2.new(0, 11, 0, 6)
        v1.Position = UDim2.new(1, -11, 0.5, -2)
    else
        v1.Image = "rbxasset://textures/ui/dropdown_arrow.png"
        v1.Size = UDim2.new(0, 16, 0, 12)
        v1.Position = UDim2.new(1, -17, 0.5, -6)
    end

    v1.BackgroundTransparency = 1
    v1.Parent = u402
    v1.ZIndex = u9 + 2
    local u113 = #a1
    local u118 = #a1
    local u117 = false

    if u118 > 6 then
        u117 = true
        u118 = 6
    end

    local TextButton = Instance.new("TextButton")
    TextButton.Name = "List"
    TextButton.Text = ""
    TextButton.BackgroundTransparency = 1

    if not a4 then
        TextButton.Style = Enum.ButtonStyle.RobloxButton
    else
        TextButton.Style = Enum.ButtonStyle.RobloxRoundDropdownButton
    end

    TextButton.Visible = false
    TextButton.Active = true
    TextButton.Position = UDim2.new(0, 0, 0, 0)
    TextButton.Size = UDim2.new(1, 0, (u118 + 1) * 0.8, 0)
    TextButton.Parent = Frame
    TextButton.ZIndex = u9 + 2
    local TextButton_3 = Instance.new("TextButton")
    TextButton_3.Name = "ChoiceButton"
    TextButton_3.BackgroundTransparency = 1
    TextButton_3.BorderSizePixel = 0
    TextButton_3.Text = "ReplaceMe"
    TextButton_3.TextColor3 = u454
    TextButton_3.TextXAlignment = Enum.TextXAlignment.Left
    TextButton_3.TextYAlignment = Enum.TextYAlignment.Center
    TextButton_3.BackgroundColor3 = Color3.new(1, 1, 1)
    TextButton_3.Font = Enum.Font.Arial
    TextButton_3.FontSize = Enum.FontSize.Size18

    if not u117 then
        TextButton_3.Size = UDim2.new(1, 0, 0.8 / ((u118 + 1) * 0.8), 0)
    else
        TextButton_3.Size = UDim2.new(1, -13, 0.8 / ((u118 + 1) * 0.8), 0)
    end

    TextButton_3.TextWrap = true
    TextButton_3.ZIndex = u9 + 2
    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.Name = "AreaSoak"
    TextButton_2.Text = ""
    TextButton_2.BackgroundTransparency = 1
    TextButton_2.Active = true
    TextButton_2.Size = UDim2.new(1, 0, 1, 0)
    TextButton_2.Visible = false
    TextButton_2.ZIndex = u9 + 3
    local u210 = false
    local u211 = nil
    local u212 = nil
    local u213 = 0

    local function u214(a1) -- Line: 529; upvalues: TextButton (val), u211 (ref), u212 (ref)
        TextButton.ZIndex = a1 + 1

        if u211 then
            u211.ZIndex = a1 + 3
        end

        if u212 then
            u212.ZIndex = a1 + 3
        end

        local Children = TextButton:GetChildren()

        if Children then
            for i, v in ipairs(Children) do
                if v.Name == "ChoiceButton" then
                    v.ZIndex = a1 + 2
                elseif v.Name == "ClickCaptureButton" then
                    v.ZIndex = a1
                end
            end
        end
    end

    local u216 = 1

    local function u414()
        -- Line: 551
        -- upvalues: u211 (ref), u216 (ref), u212 (ref), u118 (ref), u113 (val), TextButton (val), u454 (ref)
        local new, v1

        if u211 then
            u211.Active = u216 > 1
        end

        if u212 then
            u212.Active = u216 + u118 <= u113
        end

        local Children = TextButton:GetChildren()

        if not Children then
            return
        end

        local v2 = 1

        for i, v in ipairs(Children) do
            if v.Name == "ChoiceButton" then
                if v2 < u216 then
                    v.Visible = false
                elseif not (u216 + u118 <= v2) then
                    new = UDim2.new
                    v1 = (v2 - u216 + 1) * 0.8 / ((u118 + 1) * 0.8)
                    v.Position = new(0, 0, v1, 0)
                    v.Visible = true
                else
                    v.Visible = false
                end

                v.TextColor3 = u454
                v.BackgroundTransparency = 1
                v2 = v2 + 1
            end
        end
    end

    local function v3()
        -- Line: 578
        -- upvalues: u210 (ref), TextButton_2 (val), u402 (val), TextButton (val), u214 (val), u9 (ref), u117 (ref)
        -- upvalues: u414 (val)
        u210 = not u210
        TextButton_2.Visible = not TextButton_2.Visible
        u402.Visible = not u210
        TextButton.Visible = u210

        if not u210 then
            u214(u9 + 2)
        else
            u214(u9 + 4)
        end

        if u117 then
            u414()
        end
    end

    TextButton.MouseButton1Click:connect(v3)

    local function u391(a1)
        -- Line: 595
        -- upvalues: TextButton (val), u216 (ref), a4 (val), u454 (ref), u402 (val), u118 (ref), u113 (val)
        local v1 = false
        local Children = TextButton:GetChildren()
        local v2 = 1

        if Children then
            for i, v in ipairs(Children) do
                if v.Name == "ChoiceButton" then
                    if v.Text ~= a1 then
                        v.Font = Enum.Font.Arial

                        if a4 then
                            v.TextColor3 = u454
                        end
                    else
                        v.Font = Enum.Font.ArialBold
                        v1 = true
                        u216 = v2

                        if a4 then
                            v.TextColor3 = Color3.new(0.35294117647058826, 0.5568627450980392, 0.9137254901960784)
                        end
                    end

                    v2 = v2 + 1
                end
            end
        end

        if not a1 then
            u402.Text = "Choose One"
            u216 = 1

            return
        end

        if not v1 then
            error("Invalid Selection Update -- " .. a1)
        end

        local v3 = u216 + u118

        if u113 + 1 < v3 then
            u216 = u113 - u118 + 1
        end

        u402.Text = a1
    end

    local function scrollDown() -- Line: 635; upvalues: u216 (ref), u118 (ref), u113 (val), u414 (val)
        if not (u216 + u118 <= u113) then
            return false
        end

        u216 = u216 + 1
        u414()

        return true
    end

    local function scrollUp() -- Line: 643; upvalues: u216 (ref), u414 (val)
        if not (u216 > 1) then
            return false
        end

        u216 = u216 - 1
        u414()

        return true
    end

    if u117 then
        u211 = Instance.new("ImageButton")
        u211.Name = "ScrollUpButton"
        u211.BackgroundTransparency = 1
        u211.Image = "rbxasset://textures/ui/scrollbuttonUp.png"
        u211.Size = UDim2.new(0, 17, 0, 17)
        local new_4 = UDim2.new
        local v4 = 0.8 / ((u118 + 1) * 0.8)
        u211.Position = new_4(1, -11, v4, 0)

        u211.MouseButton1Click:connect(function() -- Line: 661; upvalues: u213 (ref)
            u213 = u213 + 1
        end)

        u211.MouseLeave:connect(function() -- Line: 665; upvalues: u213 (ref)
            u213 = u213 + 1
        end)

        u211.MouseButton1Down:connect(function() -- Line: 669; upvalues: u213 (ref), u216 (ref), u414 (val)
            local v1
            u213 = u213 + 1

            if u216 > 1 then
                u216 = u216 - 1
                u414()
            end

            local v2 = u213
            wait(0.5)

            while v2 == u213 do
                if not (u216 > 1) then
                    v1 = false
                else
                    u216 = u216 - 1
                    u414()

                    v1 = true
                end

                if not v1 then
                    break
                end

                wait(0.1)
            end
        end)

        u211.Parent = TextButton
        u212 = Instance.new("ImageButton")
        u212.Name = "ScrollDownButton"
        u212.BackgroundTransparency = 1
        u212.Image = "rbxasset://textures/ui/scrollbuttonDown.png"
        u212.Size = UDim2.new(0, 17, 0, 17)
        u212.Position = UDim2.new(1, -11, 1, -11)
        u212.Parent = TextButton

        u212.MouseButton1Click:connect(function() -- Line: 693; upvalues: u213 (ref)
            u213 = u213 + 1
        end)

        u212.MouseLeave:connect(function() -- Line: 697; upvalues: u213 (ref)
            u213 = u213 + 1
        end)

        u212.MouseButton1Down:connect(function()
            -- Line: 701
            -- upvalues: u213 (ref), u216 (ref), u118 (ref), u113 (val), u414 (val)
            local v1
            u213 = u213 + 1

            if u216 + u118 <= u113 then
                u216 = u216 + 1
                u414()
            end

            local v2 = u213
            wait(0.5)

            while v2 == u213 do
                if not (u216 + u118 <= u113) then
                    v1 = false
                else
                    u216 = u216 + 1
                    u414()

                    v1 = true
                end

                if not v1 then
                    break
                end

                wait(0.1)
            end
        end)

        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "ScrollBar"
        ImageLabel.Image = "rbxasset://textures/ui/scrollbar.png"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Size = UDim2.new(0, 18, u118 * 0.8 / ((u118 + 1) * 0.8), -32)
        ImageLabel.Position = UDim2.new(1, -11, 0.8 / ((u118 + 1) * 0.8), 19)
        ImageLabel.Parent = TextButton
    end

    for i, v in ipairs(a1) do
        local u375 = TextButton_3:clone()

        if a3 then
            u375.RobloxLocked = true
        end

        u375.Text = v
        u375.Parent = TextButton

        if a4 then
            u375.TextColor3 = u454
        end

        u375.MouseButton1Click:connect(function()
            -- Line: 736
            -- upvalues: a4 (val), u375 (val), u391 (val), v (val), a2 (val), u210 (ref), TextButton_2 (val), u402 (val)
            -- upvalues: TextButton (val), u214 (val), u9 (ref), u117 (ref), u414 (val)
            if not a4 then
                u375.TextColor3 = Color3.new(1, 1, 1)
            end

            u375.BackgroundTransparency = 1
            u391(v)
            a2(v)

            u210 = not u210
            TextButton_2.Visible = not TextButton_2.Visible
            u402.Visible = not u210
            TextButton.Visible = u210

            if not u210 then
                u214(u9 + 2)
            else
                u214(u9 + 4)
            end

            if u117 then
                u414()
            end
        end)

        u375.MouseEnter:connect(function() -- Line: 748; upvalues: a4 (val), u375 (val)
            if not a4 then
                u375.TextColor3 = Color3.new(0, 0, 0)
            end

            u375.BackgroundTransparency = 0
        end)

        u375.MouseLeave:connect(function() -- Line: 756; upvalues: a4 (val), u375 (val)
            if not a4 then
                u375.TextColor3 = Color3.new(1, 1, 1)
            end

            u375.BackgroundTransparency = 1
        end)
    end

    u414()

    Frame.AncestryChanged:connect(function(a1, a2) -- Line: 767; upvalues: TextButton_2 (val), Frame (val)
        if a2 == nil then
            TextButton_2.Parent = nil
            return
        end

        local Parent = Frame

        while Parent do
            if Parent:IsA("LayerCollector") then
                break
            end

            Parent = Parent.Parent
        end

        TextButton_2.Parent = Parent
    end)

    u402.MouseButton1Click:connect(v3)
    TextButton_2.MouseButton1Click:connect(v3)

    return Frame, u391
end

function u0.CreatePropertyDropDownMenu(a1, a2, a3) -- Line: 780; upvalues: u0 (val)
    local EnumItems = a3:GetEnumItems()
    local v1 = {}
    local u7 = {}

    for i, v in ipairs(EnumItems) do
        v1[i] = v.Name
        u7[v.Name] = v
    end

    local v2, v3 = u0.CreateDropDownMenu(
        v1,
        function(a1_2) -- Line: 792; upvalues: a1 (val), a2 (val), u7 (val)
            a1[a2] = u7[a1_2]
        end
    )
    local u32 = v2
    local u33 = v3

    local function u34(a1_2) -- Line: 795; upvalues: a2 (val), u33 (ref), a1 (val)
        if a1_2 == a2 then
            u33(a1[a2].Name)
        end
    end

    local function u35() -- Line: 800; upvalues: u33 (ref), a1 (val), a2 (val)
        u33(a1[a2].Name)
    end

    local u36 = nil
    local u37 = "Changed"
    local u38 = nil

    function v1() -- Line: 6; upvalues: u32 (val), u36 (ref), a1 (val), u37 (val), u34 (val), u35 (val), u38 (val)
        if not game:IsAncestorOf(u32) then
            if u36 then
                u36:disconnect()

                if u38 then
                    u38()
                end
            end

            return
        end

        if not u36 then
            u36 = a1[u37]:connect(u34)

            if u35 then
                u35()
            end
        end
    end

    u32.AncestryChanged:connect(v1)
    v1()

    return u32
end

function u0.GetFontHeight(a1, a2) -- Line: 807
    if a1 == nil or a2 == nil then
        error("Font and FontSize must be non-nil")
    end

    local v1 = tonumber((a2.Name:match("%d+")))

    if a1 == Enum.Font.Legacy then
        return (math.ceil(v1 * 1.5))
    end

    return v1
end

local function layoutGuiObjectsHelper(a1, a2, a3) -- Line: 821
    local v1, v2
    local Y = a1.AbsoluteSize.Y
    local Y_2 = a1.AbsoluteSize.Y

    for i, v in ipairs(a2) do
        if v:IsA("TextLabel") then
            v1 = v:IsA("TextLabel")
            v2 = if not v1 then
                Y_2 - v3.TextButtonPositionPadY
            else
                Y_2 - v3.TextLabelPositionPadY
            v.Position = UDim2.new(v.Position.X.Scale, v.Position.X.Offset, 0, Y - v2)
            v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v2)

            if not v.TextFits or not (v.TextBounds.Y < v2) then
                v.Visible = false
                Y_2 = -1
            else
                v.Visible = true

                if not v1 then
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v.TextBounds.Y + v3.TextButtonSizePadY)
                else
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v.TextBounds.Y + v3.TextLabelSizePadY)
                end

                while not v.TextFits do
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v.AbsoluteSize.Y + 1)
                end

                v2 = v2 - v.AbsoluteSize.Y
                Y_2 = if not v1 then
                    v2 - v3.TextButtonPositionPadY
                else
                    v2 - v3.TextLabelPositionPadY
            end
        elseif not v:IsA("TextButton") then
            v.Position = UDim2.new(v.Position.X.Scale, v.Position.X.Offset, 0, Y - Y_2)
            Y_2 = Y_2 - v.AbsoluteSize.Y
            v1 = Y_2 >= 0
            v.Visible = v1
        else
            v1 = v:IsA("TextLabel")
            v2 = if not v1 then
                Y_2 - v3.TextButtonPositionPadY
            else
                Y_2 - v3.TextLabelPositionPadY
            v.Position = UDim2.new(v.Position.X.Scale, v.Position.X.Offset, 0, Y - v2)
            v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v2)

            if not v.TextFits or not (v.TextBounds.Y < v2) then
                v.Visible = false
                Y_2 = -1
            else
                v.Visible = true

                if not v1 then
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v.TextBounds.Y + v3.TextButtonSizePadY)
                else
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v.TextBounds.Y + v3.TextLabelSizePadY)
                end

                while not v.TextFits do
                    v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0, v.AbsoluteSize.Y + 1)
                end

                v2 = v2 - v.AbsoluteSize.Y
                Y_2 = if not v1 then
                    v2 - v3.TextButtonPositionPadY
                else
                    v2 - v3.TextLabelPositionPadY
            end
        end
    end
end

function u0.LayoutGuiObjects(a1, a2, a3) -- Line: 867; upvalues: layoutGuiObjectsHelper (val)
    if not a1:IsA("GuiObject") then
        error("Frame must be a GuiObject")
    end

    for i, v in ipairs(a2) do
        if not v:IsA("GuiObject") then
            error("All elements that are layed out must be of type GuiObject")
        end
    end

    if not a3 then
        a3 = {}
    end

    if not a3.TextLabelSizePadY then
        a3.TextLabelSizePadY = 0
    end

    if not a3.TextLabelPositionPadY then
        a3.TextLabelPositionPadY = 0
    end

    if not a3.TextButtonSizePadY then
        a3.TextButtonSizePadY = 12
    end

    if not a3.TextButtonPositionPadY then
        a3.TextButtonPositionPadY = 2
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "WrapperFrame"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Parent = a1

    for i2, i3 in ipairs(a2) do
        i3.Parent = Frame
    end

    a1.Changed:connect(function(a1)
        -- Line: 910
        -- upvalues: layoutGuiObjectsHelper (upval), Frame (val), a2 (val), a3 (ref)
        if a1 == "AbsoluteSize" then
            wait()
            layoutGuiObjectsHelper(Frame, a2, a3)
        end
    end)

    a1.AncestryChanged:connect(function()
        -- Line: 904
        -- upvalues: layoutGuiObjectsHelper (upval), Frame (val), a2 (val), a3 (ref)
        wait()
        layoutGuiObjectsHelper(Frame, a2, a3)
    end)

    layoutGuiObjectsHelper(Frame, a2, a3)
end

function u0.CreateSlider(a1, a2, a3) -- Line: 921; upvalues: setSliderPos (val)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    Frame.Name = "SliderGui"
    local IntValue_2 = Instance.new("IntValue")
    IntValue_2.Name = "SliderSteps"
    IntValue_2.Value = a1
    IntValue_2.Parent = Frame
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "AreaSoak"
    TextButton.Text = ""
    TextButton.BackgroundTransparency = 1
    TextButton.Active = false
    TextButton.Size = UDim2.new(1, 0, 1, 0)
    TextButton.Visible = false
    TextButton.ZIndex = 4

    Frame.AncestryChanged:connect(function(a1, a2) -- Line: 941; upvalues: TextButton (val), Frame (val)
        if a2 == nil then
            TextButton.Parent = nil
            return
        end

        local Parent = Frame

        while Parent do
            if Parent:IsA("LayerCollector") then
                break
            end

            Parent = Parent.Parent
        end

        TextButton.Parent = Parent
    end)

    local IntValue = Instance.new("IntValue")
    IntValue.Name = "SliderPosition"
    IntValue.Value = 0
    IntValue.Parent = Frame

    math.random(1, 100)

    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.Text = ""
    TextButton_2.AutoButtonColor = false
    TextButton_2.Name = "Bar"
    TextButton_2.BackgroundColor3 = Color3.new(0, 0, 0)

    if type(a2) ~= "number" then
        TextButton_2.Size = UDim2.new(0, 200, 0, 5)
    else
        TextButton_2.Size = UDim2.new(0, a2, 0, 5)
    end

    TextButton_2.BorderColor3 = Color3.new(0.37254901960784315, 0.37254901960784315, 0.37254901960784315)
    TextButton_2.ZIndex = 2
    TextButton_2.Parent = Frame

    if a3.X
        and a3.X.Scale
        and a3.X.Offset
        and a3.Y
        and a3.Y.Scale
        and a3.Y.Offset then
        TextButton_2.Position = a3
    end

    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "Slider"
    ImageButton.BackgroundTransparency = 1
    ImageButton.Image = "rbxasset://textures/ui/Slider.png"
    ImageButton.Position = UDim2.new(0, 0, 0.5, -10)
    ImageButton.Size = UDim2.new(0, 20, 0, 20)
    ImageButton.ZIndex = 3
    ImageButton.Parent = TextButton_2
    local u112 = nil

    TextButton.MouseLeave:connect(function() -- Line: 985; upvalues: TextButton (val)
        if TextButton.Visible then
            TextButton.Visible = false
        end
    end)

    TextButton.MouseButton1Up:connect(function() -- Line: 990; upvalues: TextButton (val)
        if TextButton.Visible then
            TextButton.Visible = false
        end
    end)

    ImageButton.MouseButton1Down:connect(function()
        -- Line: 996
        -- upvalues: TextButton (val), u112 (ref), setSliderPos (upval), ImageButton (val), IntValue (val)
        -- upvalues: TextButton_2 (val), a1 (val)
        TextButton.Visible = true

        if u112 then
            u112:disconnect()
        end

        u112 = TextButton.MouseMoved:connect(function(a1_2, a2)
            -- Line: 999
            -- upvalues: setSliderPos (upval), ImageButton (upval), IntValue (upval), TextButton_2 (upval), a1 (upval)
            setSliderPos(a1_2, ImageButton, IntValue, TextButton_2, a1)
        end)
    end)

    ImageButton.MouseButton1Up:connect(function() -- Line: 1004; upvalues: TextButton (val)
        TextButton.Visible = false
    end)

    IntValue.Changed:connect(function(a1_2) -- Line: 1006; upvalues: IntValue (val), a1 (val), ImageButton (val)
        IntValue.Value = math.min(a1, (math.max(1, IntValue.Value)))
        ImageButton.Position = UDim2.new((IntValue.Value - 1) / (a1 - 1), -ImageButton.AbsoluteSize.X / 2, ImageButton.Position.Y.Scale, ImageButton.Position.Y.Offset)
    end)

    TextButton_2.MouseButton1Down:connect(function(a1_2, a2)
        -- Line: 1012
        -- upvalues: setSliderPos (upval), ImageButton (val), IntValue (val), TextButton_2 (val), a1 (val)
        setSliderPos(a1_2, ImageButton, IntValue, TextButton_2, a1)
    end)

    return Frame, IntValue, IntValue_2
end

function u0.CreateSliderNew(a1, a2, a3) -- Line: 1020; upvalues: setSliderPos (val)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundTransparency = 1
    Frame.Name = "SliderGui"
    local IntValue_2 = Instance.new("IntValue")
    IntValue_2.Name = "SliderSteps"
    IntValue_2.Value = a1
    IntValue_2.Parent = Frame
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "AreaSoak"
    TextButton.Text = ""
    TextButton.BackgroundTransparency = 1
    TextButton.Active = false
    TextButton.Size = UDim2.new(1, 0, 1, 0)
    TextButton.Visible = false
    TextButton.ZIndex = 6

    Frame.AncestryChanged:connect(function(a1, a2) -- Line: 1040; upvalues: TextButton (val), Frame (val)
        if a2 == nil then
            TextButton.Parent = nil
            return
        end

        local Parent = Frame

        while Parent do
            if Parent:IsA("LayerCollector") then
                break
            end

            Parent = Parent.Parent
        end

        TextButton.Parent = Parent
    end)

    local IntValue = Instance.new("IntValue")
    IntValue.Name = "SliderPosition"
    IntValue.Value = 0
    IntValue.Parent = Frame

    math.random(1, 100)

    local ImageButton = Instance.new("ImageButton")
    ImageButton.BackgroundTransparency = 1
    ImageButton.Image = "rbxasset://textures/ui/Slider-BKG-Center.png"
    ImageButton.Name = "Bar"
    local v1 = 200

    if type(a2) ~= "number" then
        ImageButton.Size = UDim2.new(0, 200, 0, 7)
    else
        ImageButton.Size = UDim2.new(0, a2 - 8, 0, 7)
        v1 = a2 - 8
    end

    ImageButton.ZIndex = 3
    ImageButton.Parent = Frame

    if a3.X
        and a3.X.Scale
        and a3.X.Offset
        and a3.Y
        and a3.Y.Scale
        and a3.Y.Offset then
        ImageButton.Position = a3
    end

    local v2 = ImageButton:clone()
    v2.Name = "BarLeft"
    v2.Image = "rbxasset://textures/ui/Slider-BKG-Left-Cap.png"
    v2.Size = UDim2.new(0, 4, 0, 7)
    v2.Position = UDim2.new(a3.X.Scale, a3.X.Offset - 4, a3.Y.Scale, a3.Y.Offset)
    v2.Parent = Frame
    v2.ZIndex = 3
    local v3 = v2:clone()
    v3.Name = "BarRight"
    v3.Image = "rbxasset://textures/ui/Slider-BKG-Right-Cap.png"
    v3.Position = UDim2.new(a3.X.Scale, a3.X.Offset + v1, a3.Y.Scale, a3.Y.Offset)
    v3.Parent = Frame
    v3 = v2:clone()
    v3.Name = "FillLeft"
    v3.Image = "rbxasset://textures/ui/Slider-Fill-Left-Cap.png"
    v3.Parent = Frame
    v3.ZIndex = 4
    local u137 = v3:clone()
    u137.Name = "Fill"
    u137.Image = "rbxasset://textures/ui/Slider-Fill-Center.png"
    u137.Parent = ImageButton
    u137.ZIndex = 4
    u137.Position = UDim2.new(0, 0, 0, 0)
    u137.Size = UDim2.new(0.5, 0, 1, 0)
    local u156 = Instance.new("ImageButton")
    u156.Name = "Slider"
    u156.BackgroundTransparency = 1
    u156.Image = "rbxasset://textures/ui/slider_new_tab.png"
    u156.Position = UDim2.new(0, 0, 0.5, -14)
    u156.Size = UDim2.new(0, 28, 0, 28)
    u156.ZIndex = 5
    u156.Parent = ImageButton
    local u173 = nil

    TextButton.MouseLeave:connect(function() -- Line: 1114; upvalues: TextButton (val)
        if TextButton.Visible then
            TextButton.Visible = false
        end
    end)

    TextButton.MouseButton1Up:connect(function() -- Line: 1119; upvalues: TextButton (val)
        if TextButton.Visible then
            TextButton.Visible = false
        end
    end)

    u156.MouseButton1Down:connect(function()
        -- Line: 1125
        -- upvalues: TextButton (val), u173 (ref), setSliderPos (upval), u156 (val), IntValue (val), ImageButton (val)
        -- upvalues: a1 (val)
        TextButton.Visible = true

        if u173 then
            u173:disconnect()
        end

        u173 = TextButton.MouseMoved:connect(function(a1_2, a2)
            -- Line: 1128
            -- upvalues: setSliderPos (upval), u156 (upval), IntValue (upval), ImageButton (upval), a1 (upval)
            setSliderPos(a1_2, u156, IntValue, ImageButton, a1)
        end)
    end)

    u156.MouseButton1Up:connect(function() -- Line: 1133; upvalues: TextButton (val)
        TextButton.Visible = false
    end)

    IntValue.Changed:connect(function(a1_2) -- Line: 1135; upvalues: IntValue (val), a1 (val), u156 (val), u137 (val)
        IntValue.Value = math.min(a1, (math.max(1, IntValue.Value)))
        local v1 = (IntValue.Value - 1) / (a1 - 1)
        u156.Position = UDim2.new(v1, -u156.AbsoluteSize.X / 2, u156.Position.Y.Scale, u156.Position.Y.Offset)
        u137.Size = UDim2.new(v1, 0, 1, 0)
    end)

    ImageButton.MouseButton1Down:connect(function(a1_2, a2)
        -- Line: 1142
        -- upvalues: setSliderPos (upval), u156 (val), IntValue (val), ImageButton (val), a1 (val)
        setSliderPos(a1_2, u156, IntValue, ImageButton, a1)
    end)

    u137.MouseButton1Down:connect(function(a1_2, a2)
        -- Line: 1146
        -- upvalues: setSliderPos (upval), u156 (val), IntValue (val), ImageButton (val), a1 (val)
        setSliderPos(a1_2, u156, IntValue, ImageButton, a1)
    end)

    v3.MouseButton1Down:connect(function(a1_2, a2)
        -- Line: 1150
        -- upvalues: setSliderPos (upval), u156 (val), IntValue (val), ImageButton (val), a1 (val)
        setSliderPos(a1_2, u156, IntValue, ImageButton, a1)
    end)

    return Frame, IntValue, IntValue_2
end

function u0.CreateTrueScrollingFrame() -- Line: 1158
    local Frame_5, drillDownSetHighLow, v1
    local u0 = nil
    local u1 = nil
    local u2 = nil
    local u3 = nil
    local u4 = false
    local u5 = {}
    local Frame = Instance.new("Frame")
    Frame.Name = "ScrollingFrame"
    Frame.Active = true
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.ClipsDescendants = true
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "ControlFrame"
    Frame_2.BackgroundTransparency = 1
    Frame_2.Size = UDim2.new(0, 18, 1, 0)
    Frame_2.Position = UDim2.new(1, -20, 0, 0)
    Frame_2.Parent = Frame
    local BoolValue = Instance.new("BoolValue")
    BoolValue.Value = false
    BoolValue.Name = "ScrollBottom"
    BoolValue.Parent = Frame_2
    local BoolValue_2 = Instance.new("BoolValue")
    BoolValue_2.Value = false
    BoolValue_2.Name = "scrollUp"
    BoolValue_2.Parent = Frame_2
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "ScrollUpButton"
    TextButton.Text = ""
    TextButton.AutoButtonColor = false
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    TextButton.BorderColor3 = Color3.new(1, 1, 1)
    TextButton.BackgroundTransparency = 0.5
    TextButton.Size = UDim2.new(0, 18, 0, 18)
    TextButton.ZIndex = 2
    TextButton.Parent = Frame_2

    for i = 1, 6 do
        Frame_5 = Instance.new("Frame")
        Frame_5.BorderColor3 = Color3.new(1, 1, 1)
        Frame_5.Name = "tri" .. tostring(i)
        Frame_5.ZIndex = 3
        Frame_5.BackgroundTransparency = 0.5
        Frame_5.Size = UDim2.new(0, 12 - (i - 1) * 2, 0, 0)
        Frame_5.Position = UDim2.new(0, i - 1 + 3, 0.5, 2 - (i - 1))
        Frame_5.Parent = TextButton
    end

    TextButton.MouseEnter:connect(function() -- Line: 1212; upvalues: TextButton (val)
        TextButton.BackgroundTransparency = 0.1
        local Children = TextButton:GetChildren()
        local v1 = #Children

        for i = 1, v1 do
            Children[i].BackgroundTransparency = 0.1
        end
    end)

    TextButton.MouseLeave:connect(function() -- Line: 1219; upvalues: TextButton (val)
        TextButton.BackgroundTransparency = 0.5
        local Children = TextButton:GetChildren()
        local v1 = #Children

        for i = 1, v1 do
            Children[i].BackgroundTransparency = 0.5
        end
    end)

    local u124 = TextButton:clone()
    u124.Name = "ScrollDownButton"
    u124.Position = UDim2.new(0, 0, 1, -18)
    local Children = u124:GetChildren()
    local v2 = #Children

    for j = 1, v2 do
        v1 = Children[j]
        v1.Position = UDim2.new(0, j - 1 + 3, 0.5, j - 1 + -2)
    end

    u124.MouseEnter:connect(function() -- Line: 1234; upvalues: u124 (val)
        u124.BackgroundTransparency = 0.1
        local Children = u124:GetChildren()
        local v1 = #Children

        for i = 1, v1 do
            Children[i].BackgroundTransparency = 0.1
        end
    end)

    u124.MouseLeave:connect(function() -- Line: 1241; upvalues: u124 (val)
        u124.BackgroundTransparency = 0.5
        local Children = u124:GetChildren()
        local v1 = #Children

        for i = 1, v1 do
            Children[i].BackgroundTransparency = 0.5
        end
    end)

    u124.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "ScrollTrack"
    Frame_3.BackgroundTransparency = 1
    Frame_3.Size = UDim2.new(0, 18, 1, -38)
    Frame_3.Position = UDim2.new(0, 0, 0, 19)
    Frame_3.Parent = Frame_2
    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.BackgroundColor3 = Color3.new(0, 0, 0)
    TextButton_2.BorderColor3 = Color3.new(1, 1, 1)
    TextButton_2.BackgroundTransparency = 0.5
    TextButton_2.AutoButtonColor = false
    TextButton_2.Text = ""
    TextButton_2.Active = true
    TextButton_2.Name = "ScrollBar"
    TextButton_2.ZIndex = 2
    TextButton_2.BackgroundTransparency = 0.5
    TextButton_2.Size = UDim2.new(0, 18, 0.1, 0)
    TextButton_2.Position = UDim2.new(0, 0, 0, 0)
    TextButton_2.Parent = Frame_3
    local Frame_4 = Instance.new("Frame")
    Frame_4.Name = "ScrollNub"
    Frame_4.BorderColor3 = Color3.new(1, 1, 1)
    Frame_4.Size = UDim2.new(0, 10, 0, 0)
    Frame_4.Position = UDim2.new(0.5, -5, 0.5, 0)
    Frame_4.ZIndex = 2
    Frame_4.BackgroundTransparency = 0.5
    Frame_4.Parent = TextButton_2
    local u245 = Frame_4:clone()
    u245.Position = UDim2.new(0.5, -5, 0.5, -2)
    u245.Parent = TextButton_2
    local u254 = Frame_4:clone()
    u254.Position = UDim2.new(0.5, -5, 0.5, 2)
    u254.Parent = TextButton_2

    TextButton_2.MouseEnter:connect(function()
        -- Line: 1288
        -- upvalues: TextButton_2 (val), Frame_4 (val), u245 (val), u254 (val)
        TextButton_2.BackgroundTransparency = 0.1
        Frame_4.BackgroundTransparency = 0.1
        u245.BackgroundTransparency = 0.1
        u254.BackgroundTransparency = 0.1
    end)

    TextButton_2.MouseLeave:connect(function()
        -- Line: 1294
        -- upvalues: TextButton_2 (val), Frame_4 (val), u245 (val), u254 (val)
        TextButton_2.BackgroundTransparency = 0.5
        Frame_4.BackgroundTransparency = 0.5
        u245.BackgroundTransparency = 0.5
        u254.BackgroundTransparency = 0.5
    end)

    local ImageButton = Instance.new("ImageButton")
    ImageButton.Active = false
    ImageButton.Size = UDim2.new(1.5, 0, 1.5, 0)
    ImageButton.AutoButtonColor = false
    ImageButton.BackgroundTransparency = 1
    ImageButton.Name = "mouseDrag"
    ImageButton.Position = UDim2.new(-0.25, 0, -0.25, 0)
    ImageButton.ZIndex = 10

    local function positionScrollBar(a1, a2, a3)
        -- Line: 1310
        -- upvalues: TextButton_2 (val), Frame_3 (val), BoolValue (val), BoolValue_2 (val)
        local Position = TextButton_2.Position

        if a2 < Frame_3.AbsolutePosition.y then
            TextButton_2.Position = UDim2.new(TextButton_2.Position.X.Scale, TextButton_2.Position.X.Offset, 0, 0)
            return Position ~= TextButton_2.Position
        end

        local v1 = TextButton_2.AbsoluteSize.Y / Frame_3.AbsoluteSize.Y

        if Frame_3.AbsolutePosition.y + Frame_3.AbsoluteSize.y < a2 then
            TextButton_2.Position = UDim2.new(TextButton_2.Position.X.Scale, TextButton_2.Position.X.Offset, 1 - v1, 0)
            return Position ~= TextButton_2.Position
        end

        local v2 = (a2 - Frame_3.AbsolutePosition.y - a3) / Frame_3.AbsoluteSize.y

        if 1 < v2 + v1 then
            v2 = 1 - v1
            BoolValue.Value = true
            BoolValue_2.Value = false
        else
            if not (v2 <= 0) then
                BoolValue_2.Value = false
            else
                v2 = 0
                BoolValue_2.Value = true
            end

            BoolValue.Value = false
        end

        TextButton_2.Position = UDim2.new(TextButton_2.Position.X.Scale, TextButton_2.Position.X.Offset, v2, 0)

        return Position ~= TextButton_2.Position
    end

    function drillDownSetHighLow(a1)
        -- Line: 1342
        -- upvalues: Frame_2 (val), u0 (ref), u1 (ref), drillDownSetHighLow (val)
        if a1 and a1:IsA("GuiObject") then
            if a1 == Frame_2 or a1:IsDescendantOf(Frame_2) or not a1.Visible then
                return
            end

            if not u0 then
                if not u0 then
                    u0 = a1.AbsolutePosition.Y
                end
            elseif a1.AbsolutePosition.Y < u0 or not u0 then
                u0 = a1.AbsolutePosition.Y
            end

            if not u1 then
                if not u1 then
                    u1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
                end
            elseif u1 < a1.AbsolutePosition.Y + a1.AbsoluteSize.Y or not u1 then
                u1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
            end

            local Children = a1:GetChildren()
            local v1 = #Children

            for i = 1, v1 do
                drillDownSetHighLow(Children[i])
            end
        end
    end

    local function resetHighLow() -- Line: 1364; upvalues: Frame (val), drillDownSetHighLow (val)
        local Children = Frame:GetChildren()
        local v1 = #Children

        for i = 1, v1 do
            drillDownSetHighLow(Children[i])
        end
    end

    local function recalculate()
        -- Line: 1372
        -- upvalues: u4 (ref), TextButton_2 (val), Frame_3 (val), Frame (val), u1 (ref), u0 (ref), Frame_2 (val)
        -- upvalues: drillDownSetHighLow (val)
        local v1
        u4 = true
        local v2 = 0

        if 0 < TextButton_2.Position.Y.Scale then
            v2 = if not TextButton_2.Visible then
                0
            else
                TextButton_2.Position.Y.Scale
                    / ((Frame_3.AbsoluteSize.Y - TextButton_2.AbsoluteSize.Y)
                        / Frame_3.AbsoluteSize.Y)
        end

        if v2 > 0.99 then
            v2 = 1
        end

        local v3 = (Frame.AbsoluteSize.Y - (u1 - u0)) * v2
        v2 = Frame:GetChildren()
        local v4 = #v2

        for i = 1, v4 do
            if v2[i] ~= Frame_2 then
                v1 = v2[i]
                v1.Position = UDim2.new(v2[i].Position.X.Scale, v2[i].Position.X.Offset, 0, (math.ceil(v2[i].AbsolutePosition.Y)) - math.ceil(u0) + v3)
            end
        end

        u0 = nil
        u1 = nil
        local Children = Frame:GetChildren()
        v4 = #Children

        for j = 1, v4 do
            drillDownSetHighLow(Children[j])
        end

        u4 = false
    end

    local function setSliderSizeAndPosition()
        -- Line: 1401
        -- upvalues: u1 (ref), u0 (ref), TextButton_2 (val), u124 (val), TextButton (val), u2 (ref), u3 (ref)
        -- upvalues: Frame (val), recalculate (val), Frame_3 (val)
        if u1 and u0 then
            local v1 = math.abs(u1 - u0)

            if v1 == 0 then
                TextButton_2.Visible = false
                u124.Visible = false
                TextButton.Visible = false

                if u2 then
                    u2:disconnect()

                    u2 = nil
                end

                if u3 then
                    u3:disconnect()

                    u3 = nil
                end

                return
            end

            local v2 = Frame.AbsoluteSize.Y / v1

            if not (v2 >= 1) then
                TextButton_2.Visible = true
                u124.Visible = true
                TextButton.Visible = true
                TextButton_2.Size = UDim2.new(TextButton_2.Size.X.Scale, TextButton_2.Size.X.Offset, v2, 0)
            else
                TextButton_2.Visible = false
                u124.Visible = false
                TextButton.Visible = false

                recalculate()
            end

            TextButton_2.Position = UDim2.new(TextButton_2.Position.X.Scale, TextButton_2.Position.X.Offset, (Frame.AbsolutePosition.Y - u0) / v1, -TextButton_2.AbsoluteSize.X / 2)

            if TextButton_2.AbsolutePosition.y < Frame_3.AbsolutePosition.y then
                TextButton_2.Position = UDim2.new(TextButton_2.Position.X.Scale, TextButton_2.Position.X.Offset, 0, 0)
            end

            local v3 = TextButton_2.AbsolutePosition.y + TextButton_2.AbsoluteSize.Y

            if Frame_3.AbsolutePosition.y + Frame_3.AbsoluteSize.y < v3 then
                TextButton_2.Position = UDim2.new(TextButton_2.Position.X.Scale, TextButton_2.Position.X.Offset, 1 - TextButton_2.AbsoluteSize.Y / Frame_3.AbsoluteSize.Y, 0)
            end
        end
    end

    local u330 = false

    local function doScrollUp()
        -- Line: 1444
        -- upvalues: u330 (ref), positionScrollBar (val), TextButton_2 (val), recalculate (val)
        if u330 then
            return
        end

        u330 = true

        if positionScrollBar(0, TextButton_2.AbsolutePosition.Y - 7, 0) then
            recalculate()
        end

        u330 = false
    end

    local u332 = false

    local function doScrollDown()
        -- Line: 1455
        -- upvalues: u332 (ref), positionScrollBar (val), TextButton_2 (val), recalculate (val)
        if u332 then
            return
        end

        u332 = true

        if positionScrollBar(0, TextButton_2.AbsolutePosition.Y + 7, 0) then
            recalculate()
        end

        u332 = false
    end

    local function scrollUp(a1)
        -- Line: 1465
        -- upvalues: TextButton (val), ImageButton (val), TextButton_2 (val), u330 (ref), positionScrollBar (val)
        -- upvalues: recalculate (val)
        if TextButton.Active then
            scrollStamp = tick()
            local _scrollStamp = scrollStamp
            local u6 = nil
            u6 = (ImageButton.MouseButton1Up:connect(function() -- Line: 1470; upvalues: ImageButton (upval), u6 (ref)
                scrollStamp = tick()
                ImageButton.Parent = nil

                u6:disconnect()
            end))
            local v1 = ImageButton
            local Parent = TextButton_2

            while Parent do
                if Parent:IsA("LayerCollector") then
                    break
                end

                Parent = Parent.Parent
            end

            v1.Parent = Parent

            if not u330 then
                u330 = true

                if positionScrollBar(0, TextButton_2.AbsolutePosition.Y - 7, 0) then
                    recalculate()
                end

                u330 = false
            end

            wait(0.2)

            v1 = tick()
            local v2 = 0.1
            local v3 = a1

            while scrollStamp == _scrollStamp do
                if not u330 then
                    u330 = true

                    if positionScrollBar(0, TextButton_2.AbsolutePosition.Y - 7, 0) then
                        recalculate()
                    end

                    u330 = false
                end

                if v3 and TextButton_2.AbsolutePosition.y < v3 then
                    break
                end

                if not TextButton.Active then
                    break
                end

                if 5 < tick() - v1 then
                    v2 = 0
                elseif 2 < tick() - v1 then
                    v2 = 0.06
                end

                wait(v2)
            end
        end
    end

    local function scrollDown(a1)
        -- Line: 1496
        -- upvalues: u124 (val), ImageButton (val), TextButton_2 (val), u332 (ref), positionScrollBar (val)
        -- upvalues: recalculate (val)
        if u124.Active then
            scrollStamp = tick()
            local _scrollStamp = scrollStamp
            local u6 = nil
            u6 = (ImageButton.MouseButton1Up:connect(function() -- Line: 1501; upvalues: ImageButton (upval), u6 (ref)
                scrollStamp = tick()
                ImageButton.Parent = nil

                u6:disconnect()
            end))
            local v1 = ImageButton
            local Parent = TextButton_2

            while Parent do
                if Parent:IsA("LayerCollector") then
                    break
                end

                Parent = Parent.Parent
            end

            v1.Parent = Parent

            if not u332 then
                u332 = true

                if positionScrollBar(0, TextButton_2.AbsolutePosition.Y + 7, 0) then
                    recalculate()
                end

                u332 = false
            end

            wait(0.2)

            v1 = tick()
            local v2 = 0.1
            local v3 = a1

            while scrollStamp == _scrollStamp do
                if not u332 then
                    u332 = true

                    if positionScrollBar(0, TextButton_2.AbsolutePosition.Y + 7, 0) then
                        recalculate()
                    end

                    u332 = false
                end

                if v3
                    and v3 < TextButton_2.AbsolutePosition.y + TextButton_2.AbsoluteSize.x then
                    break
                end

                if not u124.Active then
                    break
                end

                if 5 < tick() - v1 then
                    v2 = 0
                elseif 2 < tick() - v1 then
                    v2 = 0.06
                end

                wait(v2)
            end
        end
    end

    TextButton_2.MouseButton1Down:connect(function(a1, a2)
        -- Line: 1527
        -- upvalues: TextButton_2 (val), u2 (ref), u3 (ref), ImageButton (val), positionScrollBar (val)
        -- upvalues: recalculate (val)
        if TextButton_2.Active then
            scrollStamp = tick()
            local u9 = a2 - TextButton_2.AbsolutePosition.y

            if u2 then
                u2:disconnect()

                u2 = nil
            end

            if u3 then
                u3:disconnect()

                u3 = nil
            end

            local u22 = false
            u2 = ImageButton.MouseMoved:connect(function(a1, a2)
                -- Line: 1535
                -- upvalues: u22 (ref), positionScrollBar (upval), u9 (val), recalculate (upval)
                if u22 then
                    return
                end

                u22 = true

                if positionScrollBar(a1, a2, u9) then
                    recalculate()
                end

                u22 = false
            end)
            u3 = ImageButton.MouseButton1Up:connect(function()
                -- Line: 1545
                -- upvalues: ImageButton (upval), u2 (upval), u3 (upval)
                scrollStamp = tick()
                ImageButton.Parent = nil

                u2:disconnect()

                u2 = nil
                u3:disconnect()

                drag = nil
            end)
            local v1 = ImageButton
            local Parent = TextButton_2

            while Parent do
                if Parent:IsA("LayerCollector") then
                    break
                end

                Parent = Parent.Parent
            end

            v1.Parent = Parent
        end
    end)

    TextButton.MouseButton1Down:connect(function() -- Line: 1557; upvalues: scrollUp (val)
        scrollUp()
    end)

    TextButton.MouseButton1Up:connect(function() -- Line: 1560
        scrollStamp = tick()
    end)

    u124.MouseButton1Up:connect(function() -- Line: 1564
        scrollStamp = tick()
    end)

    u124.MouseButton1Down:connect(function() -- Line: 1567; upvalues: scrollDown (val)
        scrollDown()
    end)

    TextButton_2.MouseButton1Up:connect(function() -- Line: 1571
        scrollStamp = tick()
    end)

    local function heightCheck(a1) -- Line: 1575; upvalues: u1 (ref), setSliderSizeAndPosition (val)
        if u1 then
            local v1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y

            if u1 < v1 or not u1 then
                u1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
            end
        elseif not u1 then
            u1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y
        end

        setSliderSizeAndPosition()
    end

    local function highLowRecheck()
        -- Line: 1584
        -- upvalues: u0 (ref), u1 (ref), Frame (val), drillDownSetHighLow (val), setSliderSizeAndPosition (val)
        local v1 = u0
        local v2 = u1
        u0 = nil
        u1 = nil
        local Children = Frame:GetChildren()
        local v3 = #Children

        for i = 1, v3 do
            drillDownSetHighLow(Children[i])
        end

        if u0 ~= v1 or u1 ~= v2 then
            setSliderSizeAndPosition()
        end
    end

    local function descendantChanged(a1, a2)
        -- Line: 1596
        -- upvalues: u4 (ref), u0 (ref), u1 (ref), Frame (val), drillDownSetHighLow (val)
        -- upvalues: setSliderSizeAndPosition (val)
        local Children, v1, v2, v3

        if u4 or not a1.Visible then
            return
        end

        if a2 == "Size" then
            wait()

            v1 = u0
            v2 = u1
            u0 = nil
            u1 = nil
            Children = Frame:GetChildren()
            v3 = #Children

            for i = 1, v3 do
                drillDownSetHighLow(Children[i])
            end

            if u0 ~= v1 or u1 ~= v2 then
                setSliderSizeAndPosition()
            end
        elseif a2 == "Position" then
            wait()

            v1 = u0
            v2 = u1
            u0 = nil
            u1 = nil
            Children = Frame:GetChildren()
            v3 = #Children

            for j = 1, v3 do
                drillDownSetHighLow(Children[j])
            end

            if u0 ~= v1 or u1 ~= v2 then
                setSliderSizeAndPosition()
            end
        end
    end

    Frame.DescendantAdded:connect(function(a1)
        -- Line: 1606
        -- upvalues: u0 (ref), u1 (ref), Frame (val), drillDownSetHighLow (val), setSliderSizeAndPosition (val)
        -- upvalues: u5 (val), u4 (ref)
        if not a1:IsA("GuiObject") then
            return
        end

        if a1.Visible then
            wait()

            local v1 = u0
            local v2 = u1
            u0 = nil
            u1 = nil
            local Children = Frame:GetChildren()
            local v3 = #Children

            for i = 1, v3 do
                drillDownSetHighLow(Children[i])
            end

            if u0 ~= v1 or u1 ~= v2 then
                setSliderSizeAndPosition()
            end
        end

        u5[a1] = (a1.Changed:connect(function(a1_2)
            -- Line: 1614
            -- upvalues: a1 (val), u4 (upval), u0 (upval), u1 (upval), Frame (upval), drillDownSetHighLow (upval)
            -- upvalues: setSliderSizeAndPosition (upval)
            local Children, v1, v2, v3

            if u4 or not a1.Visible then
                return
            end

            if a1_2 == "Size" then
                wait()

                v1 = u0
                v2 = u1
                u0 = nil
                u1 = nil
                Children = Frame:GetChildren()
                v3 = #Children

                for i = 1, v3 do
                    drillDownSetHighLow(Children[i])
                end

                if u0 ~= v1 or u1 ~= v2 then
                    setSliderSizeAndPosition()
                end
            elseif a1_2 == "Position" then
                wait()

                v1 = u0
                v2 = u1
                u0 = nil
                u1 = nil
                Children = Frame:GetChildren()
                v3 = #Children

                for j = 1, v3 do
                    drillDownSetHighLow(Children[j])
                end

                if u0 ~= v1 or u1 ~= v2 then
                    setSliderSizeAndPosition()
                end
            end
        end))
    end)

    Frame.DescendantRemoving:connect(function(a1)
        -- Line: 1617
        -- upvalues: u5 (val), u0 (ref), u1 (ref), Frame (val), drillDownSetHighLow (val)
        -- upvalues: setSliderSizeAndPosition (val)
        if not a1:IsA("GuiObject") then
            return
        end

        if u5[a1] then
            u5[a1]:disconnect()

            u5[a1] = nil
        end

        wait()

        local v1 = u0
        local v2 = u1
        u0 = nil
        u1 = nil
        local Children = Frame:GetChildren()
        local v3 = #Children

        for i = 1, v3 do
            drillDownSetHighLow(Children[i])
        end

        if u0 ~= v1 or u1 ~= v2 then
            setSliderSizeAndPosition()
        end
    end)

    Frame.Changed:connect(function(a1)
        -- Line: 1627
        -- upvalues: u1 (ref), u0 (ref), Frame (val), drillDownSetHighLow (val), setSliderSizeAndPosition (val)
        if a1 ~= "AbsoluteSize" then
            return
        end

        if u1 and u0 then
            local v1 = u0
            local v2 = u1
            u0 = nil
            u1 = nil
            local Children = Frame:GetChildren()
            local v3 = #Children

            for i = 1, v3 do
                drillDownSetHighLow(Children[i])
            end

            if u0 ~= v1 or u1 ~= v2 then
                setSliderSizeAndPosition()
            end

            setSliderSizeAndPosition()
        end
    end)

    return Frame, Frame_2
end

function u0.CreateScrollingFrame(a1, a2) -- Line: 1639
    local Frame = Instance.new("Frame")
    Frame.Name = "ScrollingFrame"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(1, 0, 1, 0)
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "ScrollUpButton"
    ImageButton.BackgroundTransparency = 1
    ImageButton.Image = "rbxasset://textures/ui/scrollbuttonUp.png"
    ImageButton.Size = UDim2.new(0, 17, 0, 17)
    local ImageButton_2 = Instance.new("ImageButton")
    ImageButton_2.Name = "ScrollDownButton"
    ImageButton_2.BackgroundTransparency = 1
    ImageButton_2.Image = "rbxasset://textures/ui/scrollbuttonDown.png"
    ImageButton_2.Size = UDim2.new(0, 17, 0, 17)
    local ImageButton_3 = Instance.new("ImageButton")
    ImageButton_3.Name = "ScrollBar"
    ImageButton_3.Image = "rbxasset://textures/ui/scrollbar.png"
    ImageButton_3.BackgroundTransparency = 1
    ImageButton_3.Size = UDim2.new(0, 18, 0, 150)
    local u49 = 0
    local ImageButton_4 = Instance.new("ImageButton")
    ImageButton_4.Image = "https://www.roblox.com/asset/?id=61367186"
    ImageButton_4.Size = UDim2.new(1, 0, 0, 16)
    ImageButton_4.BackgroundTransparency = 1
    ImageButton_4.Name = "ScrollDrag"
    ImageButton_4.Active = true
    ImageButton_4.Parent = ImageButton_3
    local ImageButton_5 = Instance.new("ImageButton")
    ImageButton_5.Active = false
    ImageButton_5.Size = UDim2.new(1.5, 0, 1.5, 0)
    ImageButton_5.AutoButtonColor = false
    ImageButton_5.BackgroundTransparency = 1
    ImageButton_5.Name = "mouseDrag"
    ImageButton_5.Position = UDim2.new(-0.25, 0, -0.25, 0)
    ImageButton_5.ZIndex = 10
    local u87 = "simple"

    if a2 and tostring(a2) then
        u87 = a2
    end

    local u88 = 1
    local u89 = 0
    local u90 = 0

    local function u91()
        -- Line: 1691
        -- upvalues: u90 (ref), a1 (val), Frame (val), ImageButton (val), ImageButton_2 (val), ImageButton_4 (val)
        -- upvalues: u88 (ref), u89 (ref)
        local v1
        u90 = 0
        local v2 = {}

        if not a1 then
            local Children = Frame:GetChildren()

            if Children then
                for i, v in ipairs(Children) do
                    if v:IsA("GuiObject") then
                        table.insert(v2, v)
                    end
                end
            end
        else
            for i2, i3 in ipairs(a1) do
                if i3.Parent == Frame then
                    table.insert(v2, i3)
                end
            end
        end

        if #v2 == 0 then
            ImageButton.Active = false
            ImageButton_2.Active = false
            ImageButton_4.Active = false
            u88 = 1

            return
        end

        local v3 = u88

        if #v2 < v3 then
            u88 = #v2
        end

        if u88 < 1 then
            u88 = 1
        end

        local Y = Frame.AbsoluteSize.Y
        local Y_2 = Frame.AbsoluteSize.Y
        local X = Frame.AbsoluteSize.X
        local X_2 = 0
        local v4 = 0
        local v5 = 0
        local v6 = #v2
        local Y_3 = 0
        v6 = u88

        while v6 <= #v2 do
            if not (v5 < Y) then
                break
            end

            X_2 = X_2 + v2[v6].AbsoluteSize.X

            if X <= X_2 then
                v5 = v5 + Y_3
                Y_3 = 0
                X_2 = v2[v6].AbsoluteSize.X
            end

            if Y_3 < v2[v6].AbsoluteSize.Y then
                Y_3 = v2[v6].AbsoluteSize.Y
            end

            v6 = v6 + 1
        end

        v5 = v5 + Y_3
        local Y_4 = 0
        v6 = u88 - 1
        local X_3 = 0

        while v5 + Y_4 < Y do
            if not (v6 >= 1) then
                break
            end

            X_3 = X_3 + v2[v6].AbsoluteSize.X
            v4 = v4 + 1

            if X <= X_3 then
                u89 = v4 - 1
                v4 = 0
                X_3 = v2[v6].AbsoluteSize.X

                if not (v5 + Y_4 <= Y) then
                    break
                end

                v5 = v5 + Y_4

                if u88 <= u89 then
                    u88 = 1
                    break
                end

                u88 = u88 - u89
                Y_4 = 0
            end

            if Y_4 < v2[v6].AbsoluteSize.Y then
                Y_4 = v2[v6].AbsoluteSize.Y
            end

            v6 = v6 - 1
        end

        if v6 == 0 and v5 + Y_4 <= Y then
            u88 = 1
        end

        local v7 = 0
        v4 = 0
        local v8 = true
        local AbsoluteSize_3 = 0
        local v9 = 0
        local v10 = nil

        if v2[1] then
            v10 = math.ceil((math.floor((math.fmod(Y, v2[1].AbsoluteSize.X)))) / 2)
            v9 = math.ceil((math.floor((math.fmod(X, v2[1].AbsoluteSize.Y)))) / 2)
        end

        for i4, j in ipairs(v2) do
            if i4 < u88 then
                j.Visible = false
            elseif not (Y_2 < 0) then
                if v8 then
                    v4 = v4 + 1
                end

                if X <= v7 + j.AbsoluteSize.X then
                    if v8 then
                        u89 = v4 - 1
                        v8 = false
                    end

                    v7 = 0
                    Y_2 = Y_2 - j.AbsoluteSize.Y
                end

                j.Position = UDim2.new(j.Position.X.Scale, v7 + v9, 0, Y - Y_2 + v10)
                v7 = v7 + j.AbsoluteSize.X
                v1 = 0 <= Y_2 - j.AbsoluteSize.Y
                j.Visible = v1

                if j.Visible then
                    u90 = u90 + 1
                end

                AbsoluteSize_3 = j.AbsoluteSize
            else
                j.Visible = false
            end
        end

        ImageButton.Active = u88 > 1

        if AbsoluteSize_3 ~= 0 then
            ImageButton_2.Active = Y_2 - AbsoluteSize_3.Y < 0
        else
            ImageButton_2.Active = false
        end

        local v11 = #v2
        ImageButton_4.Active = u90 < v11
        ImageButton_4.Visible = ImageButton_4.Active
    end

    local function u97()
        -- Line: 1845
        -- upvalues: u90 (ref), a1 (val), Frame (val), ImageButton (val), ImageButton_2 (val), ImageButton_4 (val)
        -- upvalues: u88 (ref)
        local v1 = {}
        u90 = 0

        if not a1 then
            local Children = Frame:GetChildren()

            if Children then
                for i, v in ipairs(Children) do
                    if v:IsA("GuiObject") then
                        table.insert(v1, v)
                    end
                end
            end
        else
            for i2, i3 in ipairs(a1) do
                if i3.Parent == Frame then
                    table.insert(v1, i3)
                end
            end
        end

        if #v1 == 0 then
            ImageButton.Active = false
            ImageButton_2.Active = false
            ImageButton_4.Active = false
            u88 = 1

            return
        end

        local v2 = u88

        if #v1 < v2 then
            u88 = #v1
        end

        local Y = Frame.AbsoluteSize.Y
        local Y_2 = Frame.AbsoluteSize.Y
        local v3 = 0
        local v4 = #v1

        while v3 < Y do
            if not (v4 >= 1) then
                break
            end

            if not (u88 <= v4) then
                if not (v3 + v1[v4].AbsoluteSize.Y <= Y) then
                    break
                end

                v3 = v3 + v1[v4].AbsoluteSize.Y

                if u88 <= 1 then
                    u88 = 1
                    break
                end

                u88 = u88 - 1
            else
                v3 = v3 + v1[v4].AbsoluteSize.Y
            end

            v4 = v4 - 1
        end

        for i4, j in ipairs(v1) do
            if i4 < u88 then
                j.Visible = false
            elseif not (Y_2 < 0) then
                j.Position = UDim2.new(j.Position.X.Scale, j.Position.X.Offset, 0, Y - Y_2)
                Y_2 = Y_2 - j.AbsoluteSize.Y

                if not (Y_2 >= 0) then
                    j.Visible = false
                else
                    j.Visible = true
                    u90 = u90 + 1
                end
            else
                j.Visible = false
            end
        end

        ImageButton.Active = u88 > 1
        ImageButton_2.Active = Y_2 < 0
        local v5 = #v1
        ImageButton_4.Active = u90 < v5
        ImageButton_4.Visible = ImageButton_4.Active
    end

    local function u98()
        -- Line: 1931
        -- upvalues: Frame (val), ImageButton_4 (val), u90 (ref), u88 (ref), ImageButton_3 (val)
        local v1 = 0
        local Children = Frame:GetChildren()

        if Children then
            for i, v in ipairs(Children) do
                if v:IsA("GuiObject") then
                    v1 = v1 + 1
                end
            end
        end

        if not ImageButton_4.Parent then
            return
        end

        local v2 = ImageButton_4.Parent.AbsoluteSize.y * (1 / (v1 - u90 + 1))

        if v2 < 16 then
            v2 = 16
        end

        ImageButton_4.Size = UDim2.new(ImageButton_4.Size.X.Scale, ImageButton_4.Size.X.Offset, ImageButton_4.Size.Y.Scale, v2)
        v2 = (u88 - 1) / (v1 - u90)

        if v2 > 1 then
            v2 = 1
        elseif v2 < 0 then
            v2 = 0
        end

        v1 = 0

        if v2 ~= 0 then
            v1 = v2 * ImageButton_3.AbsoluteSize.y - v2 * ImageButton_4.AbsoluteSize.y
        end

        ImageButton_4.Position = UDim2.new(ImageButton_4.Position.X.Scale, ImageButton_4.Position.X.Offset, ImageButton_4.Position.Y.Scale, v1)
    end

    local u100 = false

    local function u101() -- Line: 1961; upvalues: u100 (ref), u87 (ref), u91 (val), u97 (val), u98 (val)
        if u100 then
            return
        end

        u100 = true
        wait()

        local v1 = nil
        local v2 = nil

        if u87 == "grid" then
            local success, err = pcall(function() -- Line: 1969; upvalues: u91 (upval)
                u91()
            end)
            v1 = success
            v2 = err
        elseif u87 == "simple" then
            local success_2, err_2 = pcall(function() -- Line: 1971; upvalues: u97 (upval)
                u97()
            end)
            v1 = success_2
            v2 = err_2
        end

        if not v1 then
            print(v2)
        end

        u98()

        u100 = false
    end

    local function v1() -- Line: 1978; upvalues: u88 (ref), u89 (ref), u101 (val)
        u88 = u88 - u89

        if u88 < 1 then
            u88 = 1
        end

        u101(nil)
    end

    local function v2() -- Line: 1984; upvalues: u88 (ref), u89 (ref), u101 (val)
        u88 = u88 + u89
        u101(nil)
    end

    local function u105(a1)
        -- Line: 1989
        -- upvalues: ImageButton (val), u49 (ref), ImageButton_5 (val), ImageButton_3 (val), u88 (ref), u89 (ref)
        -- upvalues: u101 (val), ImageButton_4 (val)
        if ImageButton.Active then
            u49 = tick()
            local v1 = u49
            local u6 = nil
            u6 = (ImageButton_5.MouseButton1Up:connect(function()
                -- Line: 1994
                -- upvalues: u49 (upval), ImageButton_5 (upval), u6 (ref)
                u49 = tick()
                ImageButton_5.Parent = nil

                u6:disconnect()
            end))
            local v2 = ImageButton_5
            local Parent = ImageButton_3

            while Parent do
                if Parent:IsA("LayerCollector") then
                    break
                end

                Parent = Parent.Parent
            end

            v2.Parent = Parent
            u88 = u88 - u89

            if u88 < 1 then
                u88 = 1
            end

            u101(nil)
            wait(0.2)

            v2 = tick()
            local v3 = 0.1

            while u49 == v1 do
                u88 = u88 - u89

                if u88 < 1 then
                    u88 = 1
                end

                u101(nil)

                if v4 and ImageButton_4.AbsolutePosition.y < v4 then
                    break
                end

                if not ImageButton.Active then
                    break
                end

                if 5 < tick() - v2 then
                    v3 = 0
                elseif 2 < tick() - v2 then
                    v3 = 0.06
                end

                wait(v3)
            end
        end
    end

    local function u108(a1)
        -- Line: 2020
        -- upvalues: ImageButton_2 (val), u49 (ref), ImageButton_5 (val), ImageButton_3 (val), u88 (ref), u89 (ref)
        -- upvalues: u101 (val), ImageButton_4 (val)
        if ImageButton_2.Active then
            u49 = tick()
            local v1 = u49
            local u6 = nil
            u6 = (ImageButton_5.MouseButton1Up:connect(function()
                -- Line: 2025
                -- upvalues: u49 (upval), ImageButton_5 (upval), u6 (ref)
                u49 = tick()
                ImageButton_5.Parent = nil

                u6:disconnect()
            end))
            local v2 = ImageButton_5
            local Parent = ImageButton_3

            while Parent do
                if Parent:IsA("LayerCollector") then
                    break
                end

                Parent = Parent.Parent
            end

            v2.Parent = Parent
            u88 = u88 + u89

            u101(nil)
            wait(0.2)

            v2 = tick()
            local v3 = 0.1
            local v4 = a1

            while u49 == v1 do
                u88 = u88 + u89
                u101(nil)

                if v4
                    and v4 < ImageButton_4.AbsolutePosition.y + ImageButton_4.AbsoluteSize.x then
                    break
                end

                if not ImageButton_2.Active then
                    break
                end

                if 5 < tick() - v2 then
                    v3 = 0
                elseif 2 < tick() - v2 then
                    v3 = 0.06
                end

                wait(v3)
            end
        end
    end

    ImageButton_4.MouseButton1Down:connect(function(a1, a2)
        -- Line: 2052
        -- upvalues: ImageButton_4 (val), u49 (ref), ImageButton_5 (val), ImageButton_3 (val), Frame (val), u89 (ref)
        -- upvalues: u90 (ref), u88 (ref), u101 (val)
        if ImageButton_4.Active then
            u49 = tick()
            local u9 = a2 - ImageButton_4.AbsolutePosition.y
            local u11 = nil
            local u18 = ImageButton_5.MouseMoved:connect(function(a1, a2)
                -- Line: 2058
                -- upvalues: ImageButton_3 (upval), ImageButton_4 (upval), u9 (val), Frame (upval), u89 (upval)
                -- upvalues: u90 (upval), u88 (upval), u101 (upval)
                local y = ImageButton_3.AbsolutePosition.y
                local y_2 = ImageButton_3.AbsoluteSize.y
                local y_3 = ImageButton_4.AbsoluteSize.y
                local v1 = y + y_2 - y_3
                local v2 = a2 - u9
                v2 = (v2 < y and y or v1 < v2 and v1 or v2) - y
                v1 = 0
                local v3 = Frame:GetChildren()

                if v3 then
                    for i, v in ipairs(v3) do
                        if v:IsA("GuiObject") then
                            v1 = v1 + 1
                        end
                    end
                end

                v3 = v2 / (y_2 - y_3)
                local v4 = u89
                v1 = math.floor(v3 * (v1 - (u90 - 1)) + 0.5) + v4

                if v1 < u88 then
                    v4 = -v4
                end

                if v1 < 1 then
                    v1 = 1
                end

                u88 = v1
                u101(nil)
            end)
            u11 = (ImageButton_5.MouseButton1Up:connect(function()
                -- Line: 2093
                -- upvalues: u49 (upval), ImageButton_5 (upval), u18 (ref), u11 (ref)
                u49 = tick()
                ImageButton_5.Parent = nil

                u18:disconnect()

                u18 = nil
                u11:disconnect()

                drag = nil
            end))
            local v1 = ImageButton_5
            local Parent = ImageButton_3

            while Parent do
                if Parent:IsA("LayerCollector") then
                    break
                end

                Parent = Parent.Parent
            end

            v1.Parent = Parent
        end
    end)

    ImageButton.MouseButton1Down:connect(function() -- Line: 2106; upvalues: u105 (val)
        u105()
    end)

    ImageButton.MouseButton1Up:connect(function() -- Line: 2109; upvalues: u49 (ref)
        u49 = tick()
    end)

    ImageButton_2.MouseButton1Up:connect(function() -- Line: 2113; upvalues: u49 (ref)
        u49 = tick()
    end)

    ImageButton_2.MouseButton1Down:connect(function() -- Line: 2117; upvalues: u108 (val)
        u108()
    end)

    ImageButton_3.MouseButton1Up:connect(function() -- Line: 2121; upvalues: u49 (ref)
        u49 = tick()
    end)

    ImageButton_3.MouseButton1Down:connect(function(a1, a2)
        -- Line: 2125
        -- upvalues: ImageButton_4 (val), u108 (val), u105 (val)
        if ImageButton_4.AbsoluteSize.y + ImageButton_4.AbsolutePosition.y < a2 then
            u108(a2)
            return
        end

        if a2 < ImageButton_4.AbsolutePosition.y then
            u105(a2)
        end
    end)

    Frame.ChildAdded:connect(function() -- Line: 2133; upvalues: u101 (val)
        u101(nil)
    end)

    Frame.ChildRemoved:connect(function() -- Line: 2137; upvalues: u101 (val)
        u101(nil)
    end)

    Frame.Changed:connect(function(a1) -- Line: 2142; upvalues: u101 (val)
        if a1 == "AbsoluteSize" then
            u101(nil)
        end
    end)

    Frame.AncestryChanged:connect(function() -- Line: 2148; upvalues: u101 (val)
        u101(nil)
    end)

    return Frame, ImageButton, ImageButton_2, u101, ImageButton_3
end

local function binaryGrow(a1, a2, a3) -- Line: 2152
    local v1

    if a2 < a1 then
        return a1
    end

    local v2 = a1
    local v3, v4, v5 = a1, a2, a3

    while v3 <= v4 do
        v1 = v3 + math.floor((v4 - v3) / 2)

        if not v5(v1) then
            v4 = v1 - 1
        elseif v2 == nil then
            v2 = v1
            v3 = v1 + 1
        elseif not (v2 < v1) then
            v4 = v1 - 1
        else
            v2 = v1
            v3 = v1 + 1
        end
    end

    return v2
end

local function binaryShrink(a1, a2, a3) -- Line: 2172
    local v1

    if a2 < a1 then
        return a1
    end

    local v2 = a2
    local v3, v4, v5 = a1, a2, a3

    while v3 <= v4 do
        v1 = v3 + math.floor((v4 - v3) / 2)

        if not v5(v1) then
            v3 = v1 + 1
        elseif v2 == nil then
            v2 = v1
            v4 = v1 - 1
        elseif not (v1 < v2) then
            v3 = v1 + 1
        else
            v2 = v1
            v4 = v1 - 1
        end
    end

    return v2
end

local function getGuiOwner(a1) -- Line: 2192
    local Parent

    while a1 ~= nil do
        if not a1:IsA("ScreenGui") and not a1:IsA("BillboardGui") then
            Parent = a1.Parent
            continue
        end

        return a1
    end

    return nil
end

function u0.AutoTruncateTextObject(a1)
    -- Line: 2202
    -- upvalues: getGuiOwner (val), binaryGrow (val), binaryShrink (val)
    local Text = a1.Text
    local u4 = a1:Clone()
    u4.Name = "Full" .. a1.Name
    u4.BorderSizePixel = 0
    u4.BackgroundTransparency = 0
    u4.Text = Text
    u4.TextXAlignment = Enum.TextXAlignment.Center
    u4.Position = UDim2.new(0, -3, 0, 0)
    u4.Size = UDim2.new(0, 100, 1, 0)
    u4.Visible = false
    u4.Parent = a1
    local u24 = nil
    local u25 = nil
    local u26 = nil

    local function u27()
        -- Line: 2220
        -- upvalues: getGuiOwner (upval), a1 (val), Text (ref), u25 (ref), u26 (ref), binaryGrow (upval), u24 (ref)
        -- upvalues: u4 (val), binaryShrink (upval)
        if getGuiOwner(a1) == nil then
            return
        end

        a1.Text = Text

        if a1.TextFits then
            if u25 then
                u25:disconnect()

                u25 = nil
            end

            if not u26 then
                return
            end

            u26:disconnect()

            u26 = nil

            return
        end

        local v1 = string.len(Text)
        a1.Text = Text .. "~"
        local v2 = binaryGrow(
            0,
            v1,
            function(a1_2) -- Line: 2240; upvalues: a1 (upval), Text (upval)
                if a1_2 ~= 0 then
                    a1.Text = (string.sub(Text, 1, a1_2)) .. "~"
                else
                    a1.Text = "~"
                end

                return a1.TextFits
            end
        )
        u24 = (string.sub(Text, 1, v2)) .. "~"
        a1.Text = u24

        if not u4.TextFits then
            u4.Size = UDim2.new(0, 10000, 1, 0)
        end

        v2 = binaryShrink(
            a1.AbsoluteSize.X,
            u4.AbsoluteSize.X,
            function(a1) -- Line: 2257; upvalues: u4 (upval)
                u4.Size = UDim2.new(0, a1, 1, 0)
                return u4.TextFits
            end
        )
        u4.Size = UDim2.new(0, v2 + 6, 1, 0)

        if u25 == nil then
            u25 = a1.MouseEnter:connect(function() -- Line: 2265; upvalues: u4 (upval), a1 (upval)
                u4.ZIndex = a1.ZIndex + 1
                u4.Visible = true
            end)
        end

        if u26 == nil then
            u26 = a1.MouseLeave:connect(function() -- Line: 2273; upvalues: u4 (upval)
                u4.Visible = false
            end)
        end
    end

    a1.AncestryChanged:connect(u27)

    a1.Changed:connect(function(a1) -- Line: 2282; upvalues: u27 (val)
        if a1 == "AbsoluteSize" then
            u27()
        end
    end)

    u27()

    return a1,
        function(a1) -- Line: 2290; upvalues: Text (ref), u4 (val), u27 (val)
            u4.Text = a1
            u27()
        end
end

local function TransitionTutorialPages(a1, a2, a3, a4) -- Line: 2299
    local Position, Size

    if a1 then
        a1.Visible = false

        if a3.Visible == false then
            a3.Size = a1.Size
            a3.Position = a1.Position
        end
    elseif a3.Visible == false then
        a3.Size = UDim2.new(0, 50, 0, 50)
        a3.Position = UDim2.new(0.5, -25, 0.5, -25)
    end

    a3.Visible = true
    a4.Value = nil

    if not a2 then
        Size = UDim2.new(0, 50, 0, 50)
        Position = UDim2.new(0.5, -25, 0.5, -25)
    else
        a2.Visible = true
        Size = a2.Size
        Position = a2.Position
        a2.Visible = false
    end

    a3:TweenSizeAndPosition(
        Size,
        Position,
        Enum.EasingDirection.InOut,
        Enum.EasingStyle.Quad,
        0.3,
        true,
        function(a1) -- Line: 2329; upvalues: a3 (val), a2 (val), a4 (val)
            if a1 == Enum.TweenStatus.Completed then
                a3.Visible = false

                if a2 then
                    a2.Visible = true
                    a4.Value = a2
                end
            end
        end
    )
end

function u0.CreateTutorial(a1, a2, a3) -- Line: 2340; upvalues: TransitionTutorialPages (val)
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Tutorial-" .. a1
    Frame_3.BackgroundTransparency = 1
    Frame_3.Size = UDim2.new(0.6, 0, 0.6, 0)
    Frame_3.Position = UDim2.new(0.2, 0, 0.2, 0)
    local Frame = Instance.new("Frame")
    Frame.Name = "TransitionFrame"
    Frame.Style = Enum.FrameStyle.RobloxRound
    Frame.Size = UDim2.new(0.6, 0, 0.6, 0)
    Frame.Position = UDim2.new(0.2, 0, 0.2, 0)
    Frame.Visible = false
    Frame.Parent = Frame_3
    local ObjectValue = Instance.new("ObjectValue")
    ObjectValue.Name = "CurrentTutorialPage"
    ObjectValue.Value = nil
    ObjectValue.Parent = Frame_3
    local BoolValue = Instance.new("BoolValue")
    BoolValue.Name = "Buttons"
    BoolValue.Value = a3
    BoolValue.Parent = Frame_3
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Pages"
    Frame_2.BackgroundTransparency = 1
    Frame_2.Size = UDim2.new(1, 0, 1, 0)
    Frame_2.Parent = Frame_3

    local function getVisiblePageAndHideOthers() -- Line: 2371; upvalues: Frame_2 (val)
        local v1 = nil
        local Children = Frame_2:GetChildren()

        if Children then
            for i, v in ipairs(Children) do
                if v.Visible then
                    if not v1 then
                        v1 = v
                    else
                        v.Visible = false
                    end
                end
            end
        end

        return v1
    end

    return Frame_3,
        function(a1)
            -- Line: 2388
            -- upvalues: a2 (val), getVisiblePageAndHideOthers (val), Frame_2 (val), TransitionTutorialPages (upval)
            -- upvalues: Frame (val), ObjectValue (val)
            if not a1 and UserSettings().GameSettings:GetTutorialState(a2) ~= false then
                return
            end

            print("Showing tutorial-", a2)

            local v1 = getVisiblePageAndHideOthers()
            local TutorialPage1 = Frame_2:FindFirstChild("TutorialPage1")

            if TutorialPage1 then
                TransitionTutorialPages(v1, TutorialPage1, Frame, ObjectValue)
                return
            end

            error("Could not find TutorialPage1")
        end,
        function()
            -- Line: 2402
            -- upvalues: getVisiblePageAndHideOthers (val), TransitionTutorialPages (upval), Frame (val)
            -- upvalues: ObjectValue (val), a2 (val)
            local v1 = getVisiblePageAndHideOthers()

            if v1 then
                TransitionTutorialPages(v1, nil, Frame, ObjectValue)
            end

            UserSettings().GameSettings:SetTutorialState(a2, true)
        end,
        function(a1)
            -- Line: 2412
            -- upvalues: Frame_2 (val), getVisiblePageAndHideOthers (val), TransitionTutorialPages (upval), Frame (val)
            -- upvalues: ObjectValue (val)
            local v1 = Frame_2:FindFirstChild("TutorialPage" .. a1)
            local v2 = getVisiblePageAndHideOthers()

            TransitionTutorialPages(v2, v1, Frame, ObjectValue)
        end
end

local function CreateBasicTutorialPage(a1, a2, a3, a4) -- Line: 2421
    local Frame = Instance.new("Frame")
    Frame.Name = "TutorialPage"
    Frame.Style = Enum.FrameStyle.RobloxRound
    Frame.Size = UDim2.new(0.6, 0, 0.6, 0)
    Frame.Position = UDim2.new(0.2, 0, 0.2, 0)
    Frame.Visible = false
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Header"
    TextLabel.Text = a1
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontSize = Enum.FontSize.Size24
    TextLabel.Font = Enum.Font.ArialBold
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.TextWrap = true
    TextLabel.Size = UDim2.new(1, -55, 0, 22)
    TextLabel.Position = UDim2.new(0, 0, 0, 0)
    TextLabel.Parent = Frame
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "SkipButton"
    ImageButton.AutoButtonColor = false
    ImageButton.BackgroundTransparency = 1
    ImageButton.Image = "rbxasset://textures/ui/closeButton.png"

    ImageButton.MouseButton1Click:connect(function() -- Line: 2447; upvalues: a3 (val)
        a3()
    end)

    ImageButton.MouseEnter:connect(function() -- Line: 2450; upvalues: ImageButton (val)
        ImageButton.Image = "rbxasset://textures/ui/closeButton_dn.png"
    end)

    ImageButton.MouseLeave:connect(function() -- Line: 2453; upvalues: ImageButton (val)
        ImageButton.Image = "rbxasset://textures/ui/closeButton.png"
    end)

    ImageButton.Size = UDim2.new(0, 25, 0, 25)
    ImageButton.Position = UDim2.new(1, -25, 0, 0)
    ImageButton.Parent = Frame

    if a4 then
        local TextButton = Instance.new("TextButton")
        TextButton.Name = "DoneButton"
        TextButton.Style = Enum.ButtonStyle.RobloxButtonDefault
        TextButton.Text = "Done"
        TextButton.TextColor3 = Color3.new(1, 1, 1)
        TextButton.Font = Enum.Font.ArialBold
        TextButton.FontSize = Enum.FontSize.Size18
        TextButton.Size = UDim2.new(0, 100, 0, 50)
        TextButton.Position = UDim2.new(0.5, -50, 1, -50)

        if a3 then
            TextButton.MouseButton1Click:connect(function() -- Line: 2472; upvalues: a3 (val)
                a3()
            end)
        end

        TextButton.Parent = Frame
    end

    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "ContentFrame"
    Frame_2.BackgroundTransparency = 1
    Frame_2.Position = UDim2.new(0, 0, 0, 25)
    Frame_2.Parent = Frame
    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.Name = "NextButton"
    TextButton_2.Text = "Next"
    TextButton_2.TextColor3 = Color3.new(1, 1, 1)
    TextButton_2.Font = Enum.Font.Arial
    TextButton_2.FontSize = Enum.FontSize.Size18
    TextButton_2.Style = Enum.ButtonStyle.RobloxButtonDefault
    TextButton_2.Size = UDim2.new(0, 80, 0, 32)
    TextButton_2.Position = UDim2.new(0.5, 5, 1, -32)
    TextButton_2.Active = false
    TextButton_2.Visible = false
    TextButton_2.Parent = Frame
    local TextButton_3 = Instance.new("TextButton")
    TextButton_3.Name = "PrevButton"
    TextButton_3.Text = "Previous"
    TextButton_3.TextColor3 = Color3.new(1, 1, 1)
    TextButton_3.Font = Enum.Font.Arial
    TextButton_3.FontSize = Enum.FontSize.Size18
    TextButton_3.Style = Enum.ButtonStyle.RobloxButton
    TextButton_3.Size = UDim2.new(0, 80, 0, 32)
    TextButton_3.Position = UDim2.new(0.5, -85, 1, -32)
    TextButton_3.Active = false
    TextButton_3.Visible = false
    TextButton_3.Parent = Frame

    if not a4 then
        Frame_2.Size = UDim2.new(1, 0, 1, -22)
    else
        Frame_2.Size = UDim2.new(1, 0, 1, -75)
    end

    local u194 = nil

    local function basicHandleResize() -- Line: 2518; upvalues: Frame (val), a2 (val)
        if Frame.Visible and Frame.Parent then
            a2(200, (math.min(Frame.Parent.AbsoluteSize.X, Frame.Parent.AbsoluteSize.Y)))
        end
    end

    Frame.Changed:connect(function(a1) -- Line: 2526; upvalues: u194 (ref), Frame (val), a2 (val)
        local v1

        if a1 == "Parent" then
            if u194 ~= nil then
                u194:disconnect()

                u194 = nil
            end

            if Frame.Parent and Frame.Parent:IsA("GuiObject") then
                u194 = Frame.Parent.Changed:connect(function(a1) -- Line: 2534; upvalues: Frame (upval), a2 (upval)
                    if a1 == "AbsoluteSize" then
                        wait()

                        if Frame.Visible and Frame.Parent then
                            local v1 = math.min(Frame.Parent.AbsoluteSize.X, Frame.Parent.AbsoluteSize.Y)
                            a2(200, v1)
                        end
                    end
                end)

                if Frame.Visible and Frame.Parent then
                    v1 = math.min(Frame.Parent.AbsoluteSize.X, Frame.Parent.AbsoluteSize.Y)
                    a2(200, v1)
                end
            end
        end

        if a1 == "Visible" and Frame.Visible and Frame.Parent then
            v1 = math.min(Frame.Parent.AbsoluteSize.X, Frame.Parent.AbsoluteSize.Y)
            a2(200, v1)
        end
    end)

    return Frame, Frame_2
end

function u0.CreateTextTutorialPage(a1, a2, a3)
    -- Line: 2552
    -- upvalues: binaryShrink (val), CreateBasicTutorialPage (val)
    local u3 = nil
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Text = a2
    TextLabel.TextWrap = true
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Font = Enum.Font.Arial
    TextLabel.FontSize = Enum.FontSize.Size14
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    local v1, v2 = CreateBasicTutorialPage(
        a1,
        function(a1, a2) -- Line: 2567; upvalues: binaryShrink (upval), u3 (ref), TextLabel (val)
            size = binaryShrink(
                a1,
                a2,
                function(a1) -- Line: 2569; upvalues: u3 (upval), TextLabel (upval)
                    u3.Size = UDim2.new(0, a1, 0, a1)
                    return TextLabel.TextFits
                end
            )
            u3.Size = UDim2.new(0, size, 0, size)
            u3.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2)
        end,
        a3
    )
    TextLabel.Parent = v2

    return v1
end

function u0.CreateImageTutorialPage(a1, a2, a3, a4, a5, a6)
    -- Line: 2583
    -- upvalues: binaryShrink (val), CreateBasicTutorialPage (val)
    local u6 = nil
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = a2
    ImageLabel.Size = UDim2.new(0, a3, 0, a4)
    ImageLabel.Position = UDim2.new(0.5, -a3 / 2, 0.5, -a4 / 2)
    local v1, v2 = CreateBasicTutorialPage(
        a1,
        function(a1, a2) -- Line: 2593; upvalues: binaryShrink (upval), a3 (val), a4 (val), ImageLabel (val), u6 (ref)
            size = binaryShrink(
                a1,
                a2,
                function(a1) -- Line: 2595; upvalues: a3 (upval), a4 (upval)
                    local v1 = false

                    if a3 <= a1 then
                        v1 = a4 <= a1
                    end

                    return v1
                end
            )
            local _size = size

            if a3 <= _size then
                local _size_2 = size

                if a4 <= _size_2 then
                    ImageLabel.Size = UDim2.new(0, a3, 0, a4)
                    ImageLabel.Position = UDim2.new(0.5, -a3 / 2, 0.5, -a4 / 2)
                elseif not (a4 < a3) then
                    ImageLabel.Size = UDim2.new(a3 / a4, 0, 1, 0)
                    ImageLabel.Position = UDim2.new(0.5 - a3 / a4 / 2, 0, 0, 0)
                else
                    ImageLabel.Size = UDim2.new(1, 0, a4 / a3, 0)
                    ImageLabel.Position = UDim2.new(0, 0, 0.5 - a4 / a3 / 2, 0)
                end
            elseif not (a4 < a3) then
                ImageLabel.Size = UDim2.new(a3 / a4, 0, 1, 0)
                ImageLabel.Position = UDim2.new(0.5 - a3 / a4 / 2, 0, 0, 0)
            else
                ImageLabel.Size = UDim2.new(1, 0, a4 / a3, 0)
                ImageLabel.Position = UDim2.new(0, 0, 0.5 - a4 / a3 / 2, 0)
            end

            size = size + 50
            u6.Size = UDim2.new(0, size, 0, size)
            u6.Position = UDim2.new(0.5, -size / 2, 0.5, -size / 2)
        end,
        a5,
        a6
    )
    ImageLabel.Parent = v2

    return v1
end

function u0.AddTutorialPage(a1, a2) -- Line: 2623; upvalues: TransitionTutorialPages (val)
    local TransitionFrame = a1.TransitionFrame
    local CurrentTutorialPage = a1.CurrentTutorialPage

    if not a1.Buttons.Value then
        a2.NextButton.Parent = nil
        a2.PrevButton.Parent = nil
    end

    local Children = a1.Pages:GetChildren()

    if Children and #Children > 0 then
        a2.Name = "TutorialPage" .. #Children + 1
        local u23 = Children[#Children]

        if not u23:IsA("GuiObject") then
            error("All elements under Pages must be GuiObjects")
        end

        if a1.Buttons.Value then
            if u23.NextButton.Active then
                error("NextButton already Active on previousPage, please only add pages with RbxGui.AddTutorialPage function")
            end

            u23.NextButton.MouseButton1Click:connect(function()
                -- Line: 2645
                -- upvalues: TransitionTutorialPages (upval), u23 (val), a2 (val), TransitionFrame (val)
                -- upvalues: CurrentTutorialPage (val)
                TransitionTutorialPages(u23, a2, TransitionFrame, CurrentTutorialPage)
            end)

            u23.NextButton.Active = true
            u23.NextButton.Visible = true

            if a2.PrevButton.Active then
                error("PrevButton already Active on tutorialPage, please only add pages with RbxGui.AddTutorialPage function")
            end

            a2.PrevButton.MouseButton1Click:connect(function()
                -- Line: 2655
                -- upvalues: TransitionTutorialPages (upval), a2 (val), u23 (val), TransitionFrame (val)
                -- upvalues: CurrentTutorialPage (val)
                TransitionTutorialPages(a2, u23, TransitionFrame, CurrentTutorialPage)
            end)

            a2.PrevButton.Active = true
            a2.PrevButton.Visible = true
        end

        a2.Parent = a1.Pages

        return
    end

    a2.Name = "TutorialPage1"
    a2.Parent = a1.Pages
end

function u0.CreateSetPanel(a1, a2, a3, a4, a5, a6, a7) -- Line: 2670; upvalues: u0 (val)
    local drillDownSetZIndex, u107, u110, u258, v1, v2

    if not a1 then
        error("CreateSetPanel: userIdsForSets (first arg) is nil, should be a table of number ids")
    end

    if type(a1) ~= "table" and type(a1) ~= "userdata" then
        error("CreateSetPanel: userIdsForSets (first arg) is of type " .. (type(a1)) .. ", should be of type table or userdata")
    end

    if not a2 then
        error("CreateSetPanel: objectSelected (second arg) is nil, should be a callback function!")
    end

    if type(a2) ~= "function" then
        error("CreateSetPanel: objectSelected (second arg) is of type " .. (type(a2)) .. ", should be of type function!")
    end

    if a3 and type(a3) ~= "function" then
        error("CreateSetPanel: dialogClosed (third arg) is of type " .. (type(a3)) .. ", should be of type function!")
    end

    if a6 == nil then
        a6 = false
    end

    local u63 = 1
    local u64 = {}
    local u65 = {}
    local u66 = nil
    local u67 = nil
    local u68 = "NegX"
    local u69 = "None"
    local u70 = nil
    local u72 = {CurrentCategory = nil, Category = {}}
    local u75 = {}
    local u76 = nil
    local v3 = string.gsub(game:GetService("ContentProvider").BaseUrl:lower(), "www", "assetgame")

    if not a7 then
        u107 = v3 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=420&ht=420&aid="
        u110 = v3 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=75&ht=75&aid="
    else
        u107 = v3 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=420&ht=420&assetversionid="
        u110 = v3 .. "Game/Tools/ThumbnailAsset.ashx?fmt=png&wd=75&ht=75&assetversionid="
    end

    function drillDownSetZIndex(a1, a2) -- Line: 2725; upvalues: drillDownSetZIndex (val)
        local Children = a1:GetChildren()
        local v1 = #Children
        local v2 = a2

        for i = 1, v1 do
            if Children[i]:IsA("GuiObject") then
                Children[i].ZIndex = v2
            end

            drillDownSetZIndex(Children[i], v2)
        end
    end

    local u112 = nil
    local u113 = {"Block", "Vertical Ramp", "Corner Wedge", "Inverse Corner Wedge", "Horizontal Ramp", "Auto-Wedge"}
    local u120 = {}
    local v4 = #u113

    for i = 1, v4 do
        u120[u113[i]] = i - 1
    end

    u120[u113[#u113]] = 6

    local function createWaterGui() -- Line: 2743; upvalues: u68 (ref), u69 (ref), u0 (upval)
        local Frame = Instance.new("Frame")
        Frame.Name = "WaterFrame"
        Frame.Style = Enum.FrameStyle.RobloxSquare
        Frame.Size = UDim2.new(0, 150, 0, 110)
        Frame.Visible = false
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "WaterForceLabel"
        TextLabel.BackgroundTransparency = 1
        TextLabel.Size = UDim2.new(1, 0, 0, 12)
        TextLabel.Font = Enum.Font.ArialBold
        TextLabel.FontSize = Enum.FontSize.Size12
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.Text = "Water Force"
        TextLabel.Parent = Frame
        local v1 = TextLabel:Clone()
        v1.Name = "WaterForceDirectionLabel"
        v1.Text = "Water Force Direction"
        v1.Position = UDim2.new(0, 0, 0, 50)
        v1.Parent = Frame
        local u59 = Instance.new("BindableEvent", Frame)
        u59.Name = "WaterTypeChangedEvent"
        local v2, v3 = u0.CreateDropDownMenu(
            {"NegX", "X", "NegY", "Y", "NegZ", "Z"},
            function(a1) -- Line: 2773; upvalues: u68 (upval), u59 (val), u69 (upval)
                u59:Fire({u69, a1})
            end
        )
        v2.Size = UDim2.new(1, 0, 0, 25)
        v2.Position = UDim2.new(0, 0, 1, 3)

        v3("NegX")

        v2.Parent = v1
        local v4, v5 = u0.CreateDropDownMenu(
            {"None", "Small", "Medium", "Strong", "Max"},
            function(a1) -- Line: 2777; upvalues: u69 (upval), u59 (val), u68 (upval)
                u59:Fire({a1, u68})
            end
        )

        v5("None")

        v4.Size = UDim2.new(1, 0, 0, 25)
        v4.Position = UDim2.new(0, 0, 1, 3)
        v4.Parent = TextLabel

        return Frame, u59
    end

    local function createSetGui() -- Line: 2797; upvalues: a5 (val), a4 (val), u0 (upval), drillDownSetZIndex (val)
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "SetGui"
        local Frame = Instance.new("Frame")
        Frame.Name = "SetPanel"
        Frame.Active = true
        Frame.BackgroundTransparency = 1

        if not a5 then
            Frame.Position = UDim2.new(0.2, 29, 0.1, 24)
        else
            Frame.Position = a5
        end

        if not a4 then
            Frame.Size = UDim2.new(0.6, -58, 0.64, 0)
        else
            Frame.Size = a4
        end

        Frame.Style = Enum.FrameStyle.RobloxRound
        Frame.ZIndex = 6
        Frame.Parent = ScreenGui
        local Frame_2 = Instance.new("Frame")
        Frame_2.Name = "ItemPreview"
        Frame_2.BackgroundTransparency = 1
        Frame_2.Position = UDim2.new(0.8, 5, 0.085, 0)
        Frame_2.Size = UDim2.new(0.21, 0, 0.9, 0)
        Frame_2.ZIndex = 6
        Frame_2.Parent = Frame
        local Frame_3 = Instance.new("Frame")
        Frame_3.Name = "TextPanel"
        Frame_3.BackgroundTransparency = 1
        Frame_3.Position = UDim2.new(0, 0, 0.45, 0)
        Frame_3.Size = UDim2.new(1, 0, 0.55, 0)
        Frame_3.ZIndex = 6
        Frame_3.Parent = Frame_2
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "RolloverText"
        TextLabel.BackgroundTransparency = 1
        TextLabel.Size = UDim2.new(1, 0, 0, 48)
        TextLabel.ZIndex = 6
        TextLabel.Font = Enum.Font.ArialBold
        TextLabel.FontSize = Enum.FontSize.Size24
        TextLabel.Text = ""
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextWrap = true
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top
        TextLabel.Parent = Frame_3
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "LargePreview"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Image = ""
        ImageLabel.Size = UDim2.new(1, 0, 0, 170)
        ImageLabel.ZIndex = 6
        ImageLabel.Parent = Frame_2
        local Frame_4 = Instance.new("Frame")
        Frame_4.Name = "Sets"
        Frame_4.BackgroundTransparency = 1
        Frame_4.Position = UDim2.new(0, 0, 0, 5)
        Frame_4.Size = UDim2.new(0.23, 0, 1, -5)
        Frame_4.ZIndex = 6
        Frame_4.Parent = Frame
        local v1 = Instance.new("Frame")
        v1.Name = "Line"
        v1.BackgroundColor3 = Color3.new(1, 1, 1)
        v1.BackgroundTransparency = 0.7
        v1.BorderSizePixel = 0
        v1.Position = UDim2.new(1, -3, 0.06, 0)
        v1.Size = UDim2.new(0, 3, 0.9, 0)
        v1.ZIndex = 6
        v1.Parent = Frame_4
        local v2, v3 = u0.CreateTrueScrollingFrame()
        v2.Size = UDim2.new(1, -6, 0.94, 0)
        v2.Position = UDim2.new(0, 0, 0.06, 0)
        v2.BackgroundTransparency = 1
        v2.Name = "SetsLists"
        v2.ZIndex = 6
        v2.Parent = Frame_4

        drillDownSetZIndex(v3, 7)

        local TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = "SetsHeader"
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.Size = UDim2.new(0, 47, 0, 24)
        TextLabel_2.ZIndex = 6
        TextLabel_2.Font = Enum.Font.ArialBold
        TextLabel_2.FontSize = Enum.FontSize.Size24
        TextLabel_2.Text = "Sets"
        TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
        TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
        TextLabel_2.Parent = Frame_4
        local TextButton = Instance.new("TextButton")
        TextButton.Name = "CancelButton"
        TextButton.Position = UDim2.new(1, -32, 0, -2)
        TextButton.Size = UDim2.new(0, 34, 0, 34)
        TextButton.Style = Enum.ButtonStyle.RobloxButtonDefault
        TextButton.ZIndex = 6
        TextButton.Text = ""
        TextButton.Modal = true
        TextButton.Parent = Frame
        v2 = Instance.new("ImageLabel")
        v2.Name = "CancelImage"
        v2.BackgroundTransparency = 1
        v2.Image = "https://www.roblox.com/asset/?id=54135717"
        v2.Position = UDim2.new(0, -2, 0, -2)
        v2.Size = UDim2.new(0, 16, 0, 16)
        v2.ZIndex = 6
        v2.Parent = TextButton

        return ScreenGui
    end

    local function createSetButton(a1) -- Line: 2920
        local TextButton = Instance.new("TextButton")

        if not a1 then
            TextButton.Text = ""
        else
            TextButton.Text = a1
        end

        TextButton.AutoButtonColor = false
        TextButton.BackgroundTransparency = 1
        TextButton.BackgroundColor3 = Color3.new(1, 1, 1)
        TextButton.BorderSizePixel = 0
        TextButton.Size = UDim2.new(1, -5, 0, 18)
        TextButton.ZIndex = 6
        TextButton.Visible = false
        TextButton.Font = Enum.Font.Arial
        TextButton.FontSize = Enum.FontSize.Size18
        TextButton.TextColor3 = Color3.new(1, 1, 1)
        TextButton.TextXAlignment = Enum.TextXAlignment.Left

        return TextButton
    end

    local function buildSetButton(a1, a2, a3, a4, a5) -- Line: 2941; upvalues: createSetButton (val)
        local v1 = createSetButton(a1)
        v1.Text = a1
        v1.Name = "SetButton"
        v1.Visible = true
        local IntValue = Instance.new("IntValue")
        IntValue.Name = "SetId"
        IntValue.Value = a2
        IntValue.Parent = v1
        local StringValue = Instance.new("StringValue")
        StringValue.Name = "SetName"
        StringValue.Value = a1
        StringValue.Parent = v1

        return v1
    end

    local function processCategory(a1) -- Line: 2960; upvalues: a6 (ref), createSetButton (val)
        local CategoryId, ImageAssetId, IntValue, Name, StringValue, v1, v2, v3, v4
        local v5 = {}
        local v6 = 0
        local v7 = #a1
        local v8 = a1

        for i = 1, v7 do
            if a6 or v8[i].Name ~= "Beta" then
                v3 = i - v6
                Name = v8[i].Name
                CategoryId = v8[i].CategoryId
                ImageAssetId = v8[i].ImageAssetId
                v1 = i - v6
                v2 = #v8
                v4 = createSetButton(Name)
                v4.Text = Name
                v4.Name = "SetButton"
                v4.Visible = true
                IntValue = Instance.new("IntValue")
                IntValue.Name = "SetId"
                IntValue.Value = CategoryId
                IntValue.Parent = v4
                StringValue = Instance.new("StringValue")
                StringValue.Name = "SetName"
                StringValue.Value = Name
                StringValue.Parent = v4
                v5[v3] = v4
            else
                v6 = v6 + 1
            end
        end

        return v5
    end

    local function handleResize() -- Line: 2973; upvalues: u67 (ref)
        wait()

        local ItemPreview = u67.SetPanel.ItemPreview
        ItemPreview.LargePreview.Size = UDim2.new(1, 0, 0, ItemPreview.AbsoluteSize.X)
        ItemPreview.LargePreview.Position = UDim2.new(0.5, -ItemPreview.LargePreview.AbsoluteSize.X / 2, 0, 0)
        ItemPreview.TextPanel.Position = UDim2.new(0, 0, 0, ItemPreview.LargePreview.AbsoluteSize.Y)
        ItemPreview.TextPanel.Size = UDim2.new(1, 0, 0, ItemPreview.AbsoluteSize.Y - ItemPreview.LargePreview.AbsoluteSize.Y)
    end

    local function makeInsertAssetButton() -- Line: 2984
        local Frame = Instance.new("Frame")
        Frame.Name = "InsertAssetButtonExample"
        Frame.Position = UDim2.new(0, 128, 0, 64)
        Frame.Size = UDim2.new(0, 64, 0, 64)
        Frame.BackgroundTransparency = 1
        Frame.ZIndex = 6
        Frame.Visible = false
        local IntValue = Instance.new("IntValue")
        IntValue.Name = "AssetId"
        IntValue.Value = 0
        IntValue.Parent = Frame
        local StringValue = Instance.new("StringValue")
        StringValue.Name = "AssetName"
        StringValue.Value = ""
        StringValue.Parent = Frame
        local TextButton = Instance.new("TextButton")
        TextButton.Name = "Button"
        TextButton.Text = ""
        TextButton.Style = Enum.ButtonStyle.RobloxButton
        TextButton.Position = UDim2.new(0.025, 0, 0.025, 0)
        TextButton.Size = UDim2.new(0.95, 0, 0.95, 0)
        TextButton.ZIndex = 6
        TextButton.Parent = Frame
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "ButtonImage"
        ImageLabel.Image = ""
        ImageLabel.Position = UDim2.new(0, -7, 0, -7)
        ImageLabel.Size = UDim2.new(1, 14, 1, 14)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.ZIndex = 7
        ImageLabel.Parent = TextButton
        local v1 = ImageLabel:clone()
        v1.Name = "ConfigIcon"
        v1.Visible = false
        v1.Position = UDim2.new(1, -23, 1, -24)
        v1.Size = UDim2.new(0, 16, 0, 16)
        v1.Image = ""
        v1.ZIndex = 6
        v1.Parent = Frame

        return Frame
    end

    local function showLargePreview(a1) -- Line: 3033; upvalues: u107 (ref), u67 (ref)
        if a1:FindFirstChild("AssetId") then
            delay(
                0,
                function() -- Line: 3035; upvalues: u107 (upval), a1 (val), u67 (upval)
                    (game:GetService("ContentProvider")):Preload(u107 .. (tostring(a1.AssetId.Value)))

                    u67.SetPanel.ItemPreview.LargePreview.Image = u107 .. tostring(a1.AssetId.Value)
                end
            )
        end

        if a1:FindFirstChild("AssetName") then
            u67.SetPanel.ItemPreview.TextPanel.RolloverText.Text = a1.AssetName.Value
        end
    end

    local function selectTerrainShape(a1) -- Line: 3045; upvalues: u112 (ref), a2 (val)
        if u112 then
            a2(tostring(u112.AssetName.Value), tonumber(u112.AssetId.Value), a1)
        end
    end

    local function createTerrainTypeButton(a1, a2_2) -- Line: 3051; upvalues: u120 (val), u112 (ref), a2 (val)
        local TextButton = Instance.new("TextButton")
        TextButton.Name = a1 .. "Button"
        TextButton.Font = Enum.Font.ArialBold
        TextButton.FontSize = Enum.FontSize.Size14
        TextButton.BorderSizePixel = 0
        TextButton.TextColor3 = Color3.new(1, 1, 1)
        TextButton.Text = a1
        TextButton.TextXAlignment = Enum.TextXAlignment.Left
        TextButton.BackgroundTransparency = 1
        TextButton.ZIndex = a2_2.ZIndex + 1
        TextButton.Size = UDim2.new(0, a2_2.Size.X.Offset - 2, 0, 16)
        TextButton.Position = UDim2.new(0, 1, 0, 0)

        TextButton.MouseEnter:connect(function() -- Line: 3065; upvalues: TextButton (val)
            TextButton.BackgroundTransparency = 0
            TextButton.TextColor3 = Color3.new(0, 0, 0)
        end)

        TextButton.MouseLeave:connect(function() -- Line: 3070; upvalues: TextButton (val)
            TextButton.BackgroundTransparency = 1
            TextButton.TextColor3 = Color3.new(1, 1, 1)
        end)

        TextButton.MouseButton1Click:connect(function()
            -- Line: 3075
            -- upvalues: TextButton (val), u120 (upval), u112 (upval), a2 (upval)
            TextButton.BackgroundTransparency = 1
            TextButton.TextColor3 = Color3.new(1, 1, 1)

            if TextButton.Parent and TextButton.Parent:IsA("GuiObject") then
                TextButton.Parent.Visible = false
            end

            local v1 = u120[TextButton.Text]

            if u112 then
                a2(tostring(u112.AssetName.Value), tonumber(u112.AssetId.Value), v1)
            end
        end)

        return TextButton
    end

    local function createTerrainDropDownMenu(a1)
        -- Line: 3087
        -- upvalues: u67 (ref), u113 (val), createTerrainTypeButton (val)
        local v1
        local Frame = Instance.new("Frame")
        Frame.Name = "TerrainDropDown"
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BorderColor3 = Color3.new(1, 0, 0)
        Frame.Size = UDim2.new(0, 200, 0, 0)
        Frame.Visible = false
        Frame.ZIndex = a1
        Frame.Parent = u67
        local v2 = #u113

        for i = 1, v2 do
            v1 = createTerrainTypeButton(u113[i], Frame)
            v1.Position = UDim2.new(0, 1, 0, (i - 1) * v1.Size.Y.Offset)
            v1.Parent = Frame
            Frame.Size = UDim2.new(0, 200, 0, Frame.Size.Y.Offset + v1.Size.Y.Offset)
        end

        Frame.MouseLeave:connect(function() -- Line: 3104; upvalues: Frame (val)
            Frame.Visible = false
        end)
    end

    local function createDropDownMenuButton(a1)
        -- Line: 3109
        -- upvalues: u67 (ref), createTerrainDropDownMenu (val), u112 (ref)
        local ImageButton = Instance.new("ImageButton")
        ImageButton.Name = "DropDownButton"
        ImageButton.Image = "https://www.roblox.com/asset/?id=67581509"
        ImageButton.BackgroundTransparency = 1
        ImageButton.Size = UDim2.new(0, 16, 0, 16)
        ImageButton.Position = UDim2.new(1, -24, 0, 6)
        ImageButton.ZIndex = a1.ZIndex + 2
        ImageButton.Parent = a1

        if not u67:FindFirstChild("TerrainDropDown") then
            createTerrainDropDownMenu(8)
        end

        ImageButton.MouseButton1Click:connect(function() -- Line: 3123; upvalues: u67 (upval), a1 (val), u112 (upval)
            u67.TerrainDropDown.Visible = true
            u67.TerrainDropDown.Position = UDim2.new(0, a1.AbsolutePosition.X, 0, a1.AbsolutePosition.Y)
            u112 = a1
        end)
    end

    local function buildInsertButton()
        -- Line: 3130
        -- upvalues: makeInsertAssetButton (val), u72 (val), createDropDownMenuButton (val), showLargePreview (val)
        local u1 = makeInsertAssetButton()
        u1.Name = "InsertAssetButton"
        u1.Visible = true

        if u72.Category[u72.CurrentCategory].SetName == "High Scalability" then
            createDropDownMenuButton(u1)
        end

        local u13 = nil

        return u1,
            (u1.MouseEnter:connect(function() -- Line: 3140; upvalues: u13 (ref), u1 (val), showLargePreview (upval)
                u13 = u1
                delay(
                    0.1,
                    function() -- Line: 3142; upvalues: u13 (upval), u1 (upval), showLargePreview (upval)
                        if u13 == u1 then
                            showLargePreview(u1)
                        end
                    end
                )
            end))
    end

    local function realignButtonGrid(a1) -- Line: 3151; upvalues: u64 (ref)
        local v1
        local v2 = 0
        local v3 = 0
        local v4 = #u64

        for i = 1, v4 do
            v1 = u64[i]
            v1.Position = UDim2.new(0, v2 * 64, 0, v3 * 64)
            v2 = v2 + 1

            if a1 <= v2 then
                v2 = 0
                v3 = v3 + 1
            end
        end
    end

    local function setInsertButtonImageBehavior(a1, a2_2, a3, a4)
        -- Line: 3164
        -- upvalues: u110 (ref), u65 (ref), u72 (val), u70 (ref), a2 (val)
        if not a2_2 then
            a1.Visible = false
            return
        end

        a1.AssetName.Value = a3
        a1.AssetId.Value = a4

        if u110 .. a4 ~= a1.Button.ButtonImage.Image then
            delay(
                0,
                function() -- Line: 3170; upvalues: u110 (upval), a4 (val), a1 (val)
                    (game:GetService("ContentProvider")):Preload(u110 .. a4)

                    if a1:findFirstChild("Button") then
                        a1.Button.ButtonImage.Image = u110 .. a4
                    end
                end
            )
        end

        table.insert(
            u65,
            (a1.Button.MouseButton1Click:connect(function()
                -- Line: 3178
                -- upvalues: a3 (val), u72 (upval), u70 (upval), a2 (upval), a4 (val)
                local v1 = false

                if a3 == "Water" then
                    v1 = u72.Category[u72.CurrentCategory].SetName == "High Scalability"
                end

                u70.Visible = v1

                if not v1 then
                    a2(a3, (tonumber(a4)))
                    return
                end

                local v2 = tonumber(a4)
                a2(a3, v2, nil)
            end))
        )

        a1.Visible = true
    end

    local function loadSectionOfItems(a1, a2, a3)
        -- Line: 3195
        -- upvalues: u63 (ref), u66 (ref), u64 (ref), buildInsertButton (val), u65 (ref), realignButtonGrid (val)
        -- upvalues: u72 (val), a7 (val), setInsertButtonImageBehavior (val)
        local AssetVersionId, v1, v2, v3, v4, v5
        local v6 = a2 * a3
        local v7 = u63

        if #u66 < v7 then
            return
        end

        v7 = u63
        local v8 = v6 + 1

        for i = 1, v8 do
            v4 = u63

            if #u66 + 1 <= v4 then
                break
            end

            v5 = u64
            v1 = u63
            v2, v3 = buildInsertButton()
            v5[v1] = v2

            table.insert(u65, v3)

            v5 = u64[u63]
            v5.Parent = a1.SetPanel.ItemsFrame
            u63 = u63 + 1
        end

        realignButtonGrid(a3)

        v8 = u63

        for j = v7, v8 do
            if not u64[j] or not u66[j] then
                break
            end

            if u66[j].Name == "Water"
                and u72.Category[u72.CurrentCategory].SetName == "High Scalability" then
                u64[j]:FindFirstChild("DropDownButton", true):Destroy()
            end

            AssetVersionId = if not a7 then u66[j].AssetId else u66[j].AssetVersionId
            setInsertButtonImageBehavior(u64[j], true, u66[j].Name, AssetVersionId)
        end
    end

    local function setSetIndex()
        -- Line: 3244
        -- upvalues: u72 (val), u67 (ref), u66 (ref), u64 (ref), u65 (ref), u63 (ref), loadSectionOfItems (val)
        local v1 = u72.Category[u72.CurrentCategory]
        v1.Index = 0
        rows = 7
        columns = math.floor(u67.SetPanel.ItemsFrame.AbsoluteSize.X / 64)
        u66 = u72.Category[u72.CurrentCategory].Contents

        if u66 then
            v1 = #u64

            for i = 1, v1 do
                u64[i]:remove()
            end

            v1 = #u65

            for j = 1, v1 do
                if u65[j] then
                    u65[j]:disconnect()
                end
            end

            u65 = {}
            u64 = {}
            u63 = 1

            loadSectionOfItems(u67, rows, columns)
        end
    end

    local function selectSet(a1, a2, a3, a4) -- Line: 3267; upvalues: u72 (val), u75 (val), setSetIndex (val)
        if a1 and u72.Category[u72.CurrentCategory] ~= nil then
            if a1 ~= u72.Category[u72.CurrentCategory].Button then
                u72.Category[u72.CurrentCategory].Button = a1

                if u75[a3] == nil then
                    u75[a3] = ((game:GetService("InsertService")):GetCollection(a3))
                end

                local v1 = u72.Category[u72.CurrentCategory]
                v1.Contents = u75[a3]
                u72.Category[u72.CurrentCategory].SetName = a2
                u72.Category[u72.CurrentCategory].SetId = a3
            end

            setSetIndex()
        end
    end

    local function selectCategoryPage(a1, a2) -- Line: 3284; upvalues: u72 (val), selectSet (val)
        if a1 ~= u72.CurrentCategory then
            if u72.CurrentCategory then
                for k, v in pairs(u72.CurrentCategory) do
                    v.Visible = false
                end
            end

            u72.CurrentCategory = a1

            if u72.Category[u72.CurrentCategory] ~= nil then
                local v1 = u72.Category[u72.CurrentCategory]
                v1.Button = nil

                selectSet(u72.Category[u72.CurrentCategory].ButtonFrame, u72.Category[u72.CurrentCategory].SetName, u72.Category[u72.CurrentCategory].SetId, u72.Category[u72.CurrentCategory].Index)
            else
                u72.Category[u72.CurrentCategory] = {}

                if #a1 > 0 then
                    selectSet(a1[1], a1[1].SetName.Value, a1[1].SetId.Value, 0)
                end
            end
        end
    end

    local function selectCategory(a1) -- Line: 3305; upvalues: selectCategoryPage (val)
        selectCategoryPage(a1, 0)
    end

    local function resetAllSetButtonSelection() -- Line: 3309; upvalues: u67 (ref)
        local Children = u67.SetPanel.Sets.SetsLists:GetChildren()
        local v1 = #Children

        for i = 1, v1 do
            if Children[i]:IsA("TextButton") then
                Children[i].Selected = false
                Children[i].BackgroundTransparency = 1
                Children[i].TextColor3 = Color3.new(1, 1, 1)
                Children[i].BackgroundColor3 = Color3.new(1, 1, 1)
            end
        end
    end

    local function populateSetsFrame()
        -- Line: 3321
        -- upvalues: u76 (ref), u67 (ref), resetAllSetButtonSelection (val), selectSet (val), selectCategoryPage (val)
        local v1 = 0
        local v2 = #u76

        for i = 1, v2 do
            local u9 = u76[i]
            u9.Visible = true
            u9.Position = UDim2.new(0, 5, 0, v1 * u9.Size.Y.Offset)
            u9.Parent = u67.SetPanel.Sets.SetsLists

            if i == 1 then
                u9.Selected = true
                u9.BackgroundColor3 = Color3.new(0, 0.8, 0)
                u9.TextColor3 = Color3.new(0, 0, 0)
                u9.BackgroundTransparency = 0
            end

            u9.MouseEnter:connect(function() -- Line: 3336; upvalues: u9 (val)
                if not u9.Selected then
                    u9.BackgroundTransparency = 0
                    u9.TextColor3 = Color3.new(0, 0, 0)
                end
            end)

            u9.MouseLeave:connect(function() -- Line: 3342; upvalues: u9 (val)
                if not u9.Selected then
                    u9.BackgroundTransparency = 1
                    u9.TextColor3 = Color3.new(1, 1, 1)
                end
            end)

            u9.MouseButton1Click:connect(function()
                -- Line: 3348
                -- upvalues: resetAllSetButtonSelection (upval), u9 (val), selectSet (upval), u76 (upval), i (val)
                resetAllSetButtonSelection()

                u9.Selected = not u9.Selected
                u9.BackgroundColor3 = Color3.new(0, 0.8, 0)
                u9.TextColor3 = Color3.new(0, 0, 0)
                u9.BackgroundTransparency = 0

                selectSet(u9, u9.Text, u76[i].SetId.Value, 0)
            end)

            v1 = v1 + 1
        end

        local Children = u67.SetPanel.Sets.SetsLists:GetChildren()

        if Children then
            v2 = #Children

            for j = 1, v2 do
                if Children[j]:IsA("TextButton") then
                    selectSet(Children[j], Children[j].Text, u76[j].SetId.Value, 0)
                    selectCategoryPage(u76, 0)

                    return
                end
            end
        end
    end

    u67 = createSetGui()
    local v5, v6 = createWaterGui()
    u70 = v5
    u70.Position = UDim2.new(0, 55, 0, 0)
    u70.Parent = u67

    u67.Changed:connect(function(a1) -- Line: 3377; upvalues: handleResize (val), setSetIndex (val)
        if a1 == "AbsoluteSize" then
            handleResize()
            setSetIndex()
        end
    end)

    v5, u258 = u0.CreateTrueScrollingFrame()
    v5.Size = UDim2.new(0.54, 0, 0.85, 0)
    v5.Position = UDim2.new(0.24, 0, 0.085, 0)
    v5.Name = "ItemsFrame"
    v5.ZIndex = 6
    v5.Parent = u67.SetPanel
    v5.BackgroundTransparency = 1

    drillDownSetZIndex(u258, 7)

    u258.Parent = u67.SetPanel
    u258.Position = UDim2.new(0.76, 5, 0, 0)
    local u286 = false

    u258.ScrollBottom.Changed:connect(function(a1)
        -- Line: 3398
        -- upvalues: u258 (val), u286 (ref), loadSectionOfItems (val), u67 (ref)
        if u258.ScrollBottom.Value == true then
            if u286 then
                return
            end

            u286 = true
            loadSectionOfItems(u67, rows, columns)

            u286 = false
        end
    end)

    v5 = {}
    local v7 = #a1

    for j = 1, v7 do
        v1 = (game:GetService("InsertService")):GetUserSets(a1[j])

        if v1 and #v1 > 2 then
            v2 = #v1

            for k = 3, v2 do
                if v1[k].Name ~= "High Scalability" then
                    table.insert(v5, v1[k])
                else
                    table.insert(v5, 1, v1[k])
                end
            end
        end
    end

    if v5 then
        u76 = (processCategory(v5))
    end

    rows = math.floor(u67.SetPanel.ItemsFrame.AbsoluteSize.Y / 64)
    columns = math.floor(u67.SetPanel.ItemsFrame.AbsoluteSize.X / 64)

    populateSetsFrame()

    u67.SetPanel.CancelButton.MouseButton1Click:connect(function() -- Line: 3431; upvalues: u67 (ref), a3 (val)
        u67.SetPanel.Visible = false

        if a3 then
            a3()
        end
    end)

    v7 = u67

    return v7,
        function(a1) -- Line: 3436; upvalues: u67 (ref)
            if a1 then
                u67.SetPanel.Visible = true
                return
            end

            u67.SetPanel.Visible = false
        end,
        function() -- Line: 3444; upvalues: u67 (ref)
            if u67 and u67:FindFirstChild("SetPanel") then
                return u67.SetPanel.Visible
            end

            return false
        end, v6
end

function u0.CreateTerrainMaterialSelector(a1, a2) -- Line: 3457; upvalues: u0 (val)
    local v1
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "TerrainMaterialSelectionChanged"
    local u121 = nil
    local Frame = Instance.new("Frame")
    Frame.Name = "TerrainMaterialSelector"

    if not a1 then
        Frame.Size = UDim2.new(0, 245, 0, 230)
    else
        Frame.Size = a1
    end

    if a2 then
        Frame.Position = a2
    end

    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.Active = true
    BindableEvent.Parent = Frame
    local u29 = {}
    local v2 = {
        "Grass",
        "Sand",
        "Brick",
        "Granite",
        "Asphalt",
        "Iron",
        "Aluminum",
        "Gold",
        "Plank",
        "Log",
        "Gravel",
        "Cinder Block",
        "Stone Wall",
        "Concrete",
        "Plastic (red)",
        "Plastic (blue)",
    }

    table.insert(v2, "Water")

    local u138 = 1

    function getEnumFromName(a1) -- Line: 3488
        if a1 == "Grass" then
            return 1
        end

        if a1 == "Sand" then
            return 2
        end

        if a1 == "Erase" then
            return 0
        end

        if a1 == "Brick" then
            return 3
        end

        if a1 == "Granite" then
            return 4
        end

        if a1 == "Asphalt" then
            return 5
        end

        if a1 == "Iron" then
            return 6
        end

        if a1 == "Aluminum" then
            return 7
        end

        if a1 == "Gold" then
            return 8
        end

        if a1 == "Plank" then
            return 9
        end

        if a1 == "Log" then
            return 10
        end

        if a1 == "Gravel" then
            return 11
        end

        if a1 == "Cinder Block" then
            return 12
        end

        if a1 == "Stone Wall" then
            return 13
        end

        if a1 == "Concrete" then
            return 14
        end

        if a1 == "Plastic (red)" then
            return 15
        end

        if a1 == "Plastic (blue)" then
            return 16
        end

        if a1 == "Water" then
            return 17
        end
    end

    function getNameFromEnum(a1) -- Line: 3509
        if a1 ~= Enum.CellMaterial.Grass and a1 ~= 1 then
            if a1 ~= Enum.CellMaterial.Sand and a1 ~= 2 then
                if a1 ~= Enum.CellMaterial.Empty and a1 ~= 0 then
                    if a1 ~= Enum.CellMaterial.Brick and a1 ~= 3 then
                        if a1 ~= Enum.CellMaterial.Granite and a1 ~= 4 then
                            if a1 ~= Enum.CellMaterial.Asphalt and a1 ~= 5 then
                                if a1 ~= Enum.CellMaterial.Iron and a1 ~= 6 then
                                    if a1 ~= Enum.CellMaterial.Aluminum and a1 ~= 7 then
                                        if a1 ~= Enum.CellMaterial.Gold and a1 ~= 8 then
                                            if a1 ~= Enum.CellMaterial.WoodPlank and a1 ~= 9 then
                                                if a1 ~= Enum.CellMaterial.WoodLog and a1 ~= 10 then
                                                    if a1 ~= Enum.CellMaterial.Gravel and a1 ~= 11 then
                                                        if a1 ~= Enum.CellMaterial.CinderBlock
                                                            and a1 ~= 12 then
                                                            if a1 ~= Enum.CellMaterial.MossyStone
                                                                and a1 ~= 13 then
                                                                if a1 ~= Enum.CellMaterial.Cement
                                                                    and a1 ~= 14 then
                                                                    if a1
                                                                            ~= Enum.CellMaterial.RedPlastic
                                                                        and a1 ~= 15 then
                                                                        if a1
                                                                                ~= Enum.CellMaterial.BluePlastic
                                                                            and a1 ~= 16 then
                                                                            if a1
                                                                                    ~= Enum.CellMaterial.Water
                                                                                and a1 ~= 17 then
                                                                                return
                                                                            end

                                                                            return "Water"
                                                                        end

                                                                        return "Plastic (blue)"
                                                                    end

                                                                    return "Plastic (red)"
                                                                end

                                                                return "Concrete"
                                                            end

                                                            return "Stone Wall"
                                                        end

                                                        return "Cinder Block"
                                                    end

                                                    return "Gravel"
                                                end

                                                return "Log"
                                            end

                                            return "Plank"
                                        end

                                        return "Gold"
                                    end

                                    return "Aluminum"
                                end

                                return "Iron"
                            end

                            return "Asphalt"
                        end

                        return "Granite"
                    end

                    return "Brick"
                end

                return "Erase"
            end

            return "Sand"
        end

        return "Grass"
    end

    local function updateMaterialChoice(a1) -- Line: 3533; upvalues: u138 (ref), BindableEvent (val)
        u138 = getEnumFromName(a1)
        BindableEvent:Fire(u138)
    end

    for k, v in pairs(v2) do
        u29[v] = {}

        if v == "Grass" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=56563112"
        elseif v == "Sand" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=62356652"
        elseif v == "Brick" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=65961537"
        elseif v == "Granite" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532153"
        elseif v == "Asphalt" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532038"
        elseif v == "Iron" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532093"
        elseif v == "Aluminum" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67531995"
        elseif v == "Gold" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532118"
        elseif v == "Plastic (red)" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67531848"
        elseif v == "Plastic (blue)" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67531924"
        elseif v == "Plank" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532015"
        elseif v == "Log" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532051"
        elseif v == "Gravel" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532206"
        elseif v == "Cinder Block" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532103"
        elseif v == "Stone Wall" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67531804"
        elseif v == "Concrete" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=67532059"
        elseif v ~= "Water" then
            u29[v].Regular = "https://www.roblox.com/asset/?id=66887593"
        else
            u29[v].Regular = "https://www.roblox.com/asset/?id=81407474"
        end
    end

    local u71, v3, v4, u153 = u0.CreateScrollingFrame(nil, "grid")
    u71.Size = UDim2.new(0.85, 0, 1, 0)
    u71.Position = UDim2.new(0, 0, 0, 0)
    u71.Parent = Frame
    v3.Parent = Frame
    v3.Visible = true
    v3.Position = UDim2.new(1, -19, 0, 0)
    v4.Parent = Frame
    v4.Visible = true
    v4.Position = UDim2.new(1, -19, 1, -17)

    local function goToNewMaterial(a1, a2) -- Line: 3574; upvalues: u138 (ref), BindableEvent (val), u121 (ref)
        u138 = getEnumFromName(a2)
        BindableEvent:Fire(u138)

        a1.BackgroundTransparency = 0
        u121.BackgroundTransparency = 1
        u121 = a1
    end

    local function createMaterialButton(a1)
        -- Line: 3581
        -- upvalues: u29 (val), u121 (ref), u138 (ref), BindableEvent (val)
        local TextButton = Instance.new("TextButton")
        TextButton.Text = ""
        TextButton.Size = UDim2.new(0, 32, 0, 32)
        TextButton.BackgroundColor3 = Color3.new(1, 1, 1)
        TextButton.BorderSizePixel = 0
        TextButton.BackgroundTransparency = 1
        TextButton.AutoButtonColor = false
        TextButton.Name = tostring(a1)
        local ImageButton = Instance.new("ImageButton")
        ImageButton.AutoButtonColor = false
        ImageButton.BackgroundTransparency = 1
        ImageButton.Size = UDim2.new(0, 30, 0, 30)
        ImageButton.Position = UDim2.new(0, 1, 0, 1)
        ImageButton.Name = tostring(a1)
        ImageButton.Parent = TextButton
        ImageButton.Image = u29[a1].Regular
        local NumberValue = Instance.new("NumberValue")
        NumberValue.Name = "EnumType"
        NumberValue.Parent = TextButton
        NumberValue.Value = 0

        ImageButton.MouseEnter:connect(function() -- Line: 3605; upvalues: TextButton (val)
            TextButton.BackgroundTransparency = 0
        end)

        ImageButton.MouseLeave:connect(function() -- Line: 3608; upvalues: u121 (upval), TextButton (val)
            if u121 ~= TextButton then
                TextButton.BackgroundTransparency = 1
            end
        end)

        ImageButton.MouseButton1Click:connect(function()
            -- Line: 3613
            -- upvalues: u121 (upval), TextButton (val), a1 (val), u138 (upval), BindableEvent (upval)
            if u121 ~= TextButton then
                local v1 = tostring(a1)
                u138 = getEnumFromName(v1)

                BindableEvent:Fire(u138)

                TextButton.BackgroundTransparency = 0
                u121.BackgroundTransparency = 1
                u121 = TextButton
            end
        end)

        return TextButton
    end

    local v5 = #v2

    for i = 1, v5 do
        v1 = createMaterialButton(v2[i])

        if v2[i] == "Grass" then
            u121 = v1
            v1.BackgroundTransparency = 0
        end

        v1.Parent = u71
    end

    Frame.Changed:connect(function(a1) -- Line: 3649; upvalues: u153 (val)
        if a1 == "AbsoluteSize" then
            u153()
        end
    end)

    u153()

    return Frame, BindableEvent,
        function(a1) -- Line: 3633; upvalues: u138 (ref), u71 (val), BindableEvent (val), u121 (ref)
            local v1

            if not a1 or u138 == a1 then
                return
            end

            local v2 = getNameFromEnum(a1)
            local Children = u71:GetChildren()
            local v3 = #Children

            for i = 1, v3 do
                if Children[i].Name == "Plastic (blue)" and v2 == "Plastic (blue)" then
                    v1 = Children[i]
                    u138 = getEnumFromName(v2)

                    BindableEvent:Fire(u138)

                    v1.BackgroundTransparency = 0
                    u121.BackgroundTransparency = 1
                    u121 = v1

                    return
                end

                if Children[i].Name == "Plastic (red)" and v2 == "Plastic (red)" then
                    v1 = Children[i]
                    u138 = getEnumFromName(v2)

                    BindableEvent:Fire(u138)

                    v1.BackgroundTransparency = 0
                    u121.BackgroundTransparency = 1
                    u121 = v1

                    return
                end

                if string.find(Children[i].Name, v2) then
                    v1 = Children[i]
                    u138 = getEnumFromName(v2)

                    BindableEvent:Fire(u138)

                    v1.BackgroundTransparency = 0
                    u121.BackgroundTransparency = 1
                    u121 = v1

                    return
                end
            end
        end
end

function u0.CreateLoadingFrame(a1, a2, a3) -- Line: 3659
    (game:GetService("ContentProvider")):Preload("https://www.roblox.com/asset/?id=35238053")

    local Frame = Instance.new("Frame")
    Frame.Name = "LoadingFrame"
    Frame.Style = Enum.FrameStyle.RobloxRound

    if not a2 then
        Frame.Size = UDim2.new(0, 300, 0, 160)
    else
        Frame.Size = a2
    end

    if not a3 then
        Frame.Position = UDim2.new(0.5, -150, 0.5, -80)
    else
        Frame.Position = a3
    end

    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "LoadingBar"
    Frame_2.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame_2.BorderColor3 = Color3.new(0.30980392156862746, 0.30980392156862746, 0.30980392156862746)
    Frame_2.Position = UDim2.new(0, 0, 0, 41)
    Frame_2.Size = UDim2.new(1, 0, 0, 30)
    Frame_2.Parent = Frame
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "LoadingGreenBar"
    ImageLabel.Image = "https://www.roblox.com/asset/?id=35238053"
    ImageLabel.Position = UDim2.new(0, 0, 0, 0)
    ImageLabel.Size = UDim2.new(0, 0, 1, 0)
    ImageLabel.Visible = false
    ImageLabel.Parent = Frame_2
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "LoadingPercent"
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.new(0, 0, 1, 0)
    TextLabel.Size = UDim2.new(1, 0, 0, 14)
    TextLabel.Font = Enum.Font.Arial
    TextLabel.Text = "0%"
    TextLabel.FontSize = Enum.FontSize.Size14
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Parent = Frame_2
    local v1 = Instance.new("TextButton")
    v1.Name = "CancelButton"
    v1.Position = UDim2.new(0.5, -60, 1, -40)
    v1.Size = UDim2.new(0, 120, 0, 40)
    v1.Font = Enum.Font.Arial
    v1.FontSize = Enum.FontSize.Size18
    v1.TextColor3 = Color3.new(1, 1, 1)
    v1.Text = "Cancel"
    v1.Style = Enum.ButtonStyle.RobloxButton
    v1.Parent = Frame
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "loadingName"
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Size = UDim2.new(1, 0, 0, 18)
    TextLabel_2.Position = UDim2.new(0, 0, 0, 2)
    TextLabel_2.Font = Enum.Font.Arial
    TextLabel_2.Text = a1
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.TextStrokeTransparency = 1
    TextLabel_2.FontSize = Enum.FontSize.Size18
    TextLabel_2.Parent = Frame
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "CancelButtonClicked"
    BindableEvent.Parent = v1

    v1.MouseButton1Click:connect(function() -- Line: 3724; upvalues: BindableEvent (val)
        BindableEvent:Fire()
    end)

    ImageLabel.Changed:connect(function(a1) -- Line: 3773; upvalues: TextLabel (val), ImageLabel (val)
        if a1 == "Size" then
            TextLabel.Text = (tostring((math.ceil(ImageLabel.Size.X.Scale * 100)))) .. "%"
        end
    end)

    return Frame,
        function(a1, a2, a3) -- Line: 3728; upvalues: ImageLabel (val)
            if a1 and type(a1) ~= "number" then
                error("updateLoadingGuiPercent expects number as argument, got", type(a1), "instead")
            end

            local u37 = if not (a1 < 0) then
                if not (a1 > 1) then UDim2.new(a1, 0, 1, 0) else UDim2.new(1, 0, 1, 0)
            else
                UDim2.new(0, 0, 1, 0)

            if not a2 then
                ImageLabel.Size = u37
                ImageLabel.Visible = 0 < u37.X.Scale
            else
                local v1

                if not a3 then
                    error("updateLoadingGuiPercent is set to tween new percentage, but got no tween time length! Please pass this in as third argument")
                end

                if not (0 < u37.X.Scale) then
                    v1 = ImageLabel
                    local Out_2 = Enum.EasingDirection.Out
                    local Quad_2 = Enum.EasingStyle.Quad

                    v1:TweenSize(
                        u37,
                        Out_2,
                        Quad_2,
                        a3,
                        true,
                        function() -- Line: 3760; upvalues: u37 (ref), ImageLabel (upval)
                            if u37.X.Scale < 0 then
                                ImageLabel.Visible = false
                            end
                        end
                    )
                else
                    ImageLabel.Visible = true
                    v1 = ImageLabel
                    local Out = Enum.EasingDirection.Out
                    local Quad = Enum.EasingStyle.Quad

                    v1:TweenSize(u37, Out, Quad, a3, true)
                end
            end
        end, BindableEvent
end

function u0.CreatePluginFrame(a1, a2, a3, a4, a5) -- Line: 3782; upvalues: u0 (val)
    local function createMenuButton(a1, a2, a3, a4, a5, a6) -- Line: 3783
        local u9 = Instance.new("TextButton", a6)
        u9.AutoButtonColor = false
        u9.Name = a5
        u9.BackgroundTransparency = 1
        u9.Position = a2
        u9.Size = a1
        u9.Font = Enum.Font.ArialBold
        u9.FontSize = a4
        u9.Text = a3
        u9.TextColor3 = Color3.new(1, 1, 1)
        u9.BorderSizePixel = 0
        u9.BackgroundColor3 = Color3.new(0.0784313725490196, 0.0784313725490196, 0.0784313725490196)

        u9.MouseEnter:connect(function() -- Line: 3797; upvalues: u9 (val)
            if u9.Selected then
                return
            end

            u9.BackgroundTransparency = 0
        end)

        u9.MouseLeave:connect(function() -- Line: 3801; upvalues: u9 (val)
            if u9.Selected then
                return
            end

            u9.BackgroundTransparency = 1
        end)

        return u9
    end

    local u9 = Instance.new("Frame", a5)
    u9.Name = (tostring(a1)) .. "DragBar"
    u9.BackgroundColor3 = Color3.new(0.15294117647058825, 0.15294117647058825, 0.15294117647058825)
    u9.BorderColor3 = Color3.new(0, 0, 0)

    if not a2 then
        u9.Size = UDim2.new(0, 183, 0, 20)
    else
        u9.Size = (UDim2.new(a2.X.Scale, a2.X.Offset, 0, 20))
            + UDim2.new(0, 20, 0, 0)
    end

    if a3 then
        u9.Position = a3
    end

    u9.Active = true
    u9.Draggable = true

    u9.MouseEnter:connect(function() -- Line: 3825; upvalues: u9 (val)
        u9.BackgroundColor3 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
    end)

    u9.MouseLeave:connect(function() -- Line: 3828; upvalues: u9 (val)
        u9.BackgroundColor3 = Color3.new(0.15294117647058825, 0.15294117647058825, 0.15294117647058825)
    end)

    local v1 = Instance.new("TextLabel", u9)
    v1.Name = "BarNameLabel"
    v1.Text = " " .. tostring(a1)
    v1.TextColor3 = Color3.new(1, 1, 1)
    v1.TextStrokeTransparency = 0
    v1.Size = UDim2.new(1, 0, 1, 0)
    v1.Font = Enum.Font.ArialBold
    v1.FontSize = Enum.FontSize.Size18
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.BackgroundTransparency = 1
    local u108 = createMenuButton(UDim2.new(0, 15, 0, 17), UDim2.new(1, -16, 0.5, -8), "X", Enum.FontSize.Size14, "CloseButton", u9)
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "CloseEvent"
    BindableEvent.Parent = u108

    u108.MouseButton1Click:connect(function() -- Line: 3847; upvalues: BindableEvent (val), u108 (val)
        BindableEvent:Fire()

        u108.BackgroundTransparency = 1
    end)

    local u135 = createMenuButton(UDim2.new(0, 15, 0, 17), UDim2.new(1, -51, 0.5, -8), "?", Enum.FontSize.Size14, "HelpButton", u9)
    local u139 = Instance.new("Frame", u9)
    u139.Name = "HelpFrame"
    u139.BackgroundColor3 = Color3.new(0, 0, 0)
    u139.Size = UDim2.new(0, 300, 0, 552)
    u139.Position = UDim2.new(1, 5, 0, 0)
    u139.Active = true
    u139.BorderSizePixel = 0
    u139.Visible = false

    u135.MouseButton1Click:connect(function() -- Line: 3862; upvalues: u139 (val), u135 (val)
        u139.Visible = not u139.Visible

        if not u139.Visible then
            u135.Selected = false
            u135.BackgroundTransparency = 1

            return
        end

        u135.Selected = true
        u135.BackgroundTransparency = 0
        local Parent = u139

        while Parent do
            if Parent:IsA("LayerCollector") then
                break
            end

            Parent = Parent.Parent
        end

        if not Parent then
            u139.Position = UDim2.new(1, 5, 0, 0)
            return
        end

        if Parent.AbsoluteSize.X < u139.AbsolutePosition.X + u139.AbsoluteSize.X then
            u139.Position = UDim2.new(0, -5 - u139.AbsoluteSize.X, 0, 0)
            return
        end

        u139.Position = UDim2.new(1, 5, 0, 0)
    end)

    local u183 = createMenuButton(UDim2.new(0, 16, 0, 17), UDim2.new(1, -34, 0.5, -8), "-", Enum.FontSize.Size14, "MinimizeButton", u9)
    u183.TextYAlignment = Enum.TextYAlignment.Top
    local u189 = Instance.new("Frame", u9)
    u189.Name = "MinimizeFrame"
    u189.BackgroundColor3 = Color3.new(0.28627450980392155, 0.28627450980392155, 0.28627450980392155)
    u189.BorderColor3 = Color3.new(0, 0, 0)
    u189.Position = UDim2.new(0, 0, 1, 0)

    if not a2 then
        u189.Size = UDim2.new(0, 183, 0, 50)
    else
        u189.Size = (UDim2.new(a2.X.Scale, a2.X.Offset, 0, 50))
            + UDim2.new(0, 20, 0, 0)
    end

    u189.Visible = false
    local v2 = Instance.new("TextButton", u189)
    v2.Position = UDim2.new(0.5, -50, 0.5, -20)
    v2.Name = "MinimizeButton"
    v2.Size = UDim2.new(0, 100, 0, 40)
    v2.Style = Enum.ButtonStyle.RobloxButton
    v2.Font = Enum.Font.ArialBold
    v2.FontSize = Enum.FontSize.Size18
    v2.TextColor3 = Color3.new(1, 1, 1)
    v2.Text = "Show"
    local v3 = Instance.new("Frame", u9)
    v3.Name = "SeparatingLine"
    v3.BackgroundColor3 = Color3.new(0.45098039215686275, 0.45098039215686275, 0.45098039215686275)
    v3.BorderSizePixel = 0
    v3.Position = UDim2.new(1, -18, 0.5, -7)
    v3.Size = UDim2.new(0, 1, 0, 14)
    local v4 = v3:clone()
    v4.Position = UDim2.new(1, -35, 0.5, -7)
    v4.Parent = u9
    local u294 = Instance.new("Frame", u9)
    u294.Name = "WidgetContainer"
    u294.BackgroundTransparency = 1
    u294.Position = UDim2.new(0, 0, 1, 0)
    u294.BorderColor3 = Color3.new(0, 0, 0)

    if not a4 then
        u294.BackgroundTransparency = 0
        u294.BackgroundColor3 = Color3.new(0.2823529411764706, 0.2823529411764706, 0.2823529411764706)
    end

    if not a2 then
        if not a4 then
            u294.Size = UDim2.new(0, u9.AbsoluteSize.X, 0, 400)
        else
            u294.Size = UDim2.new(0, 163, 0, 400)
        end
    elseif not a4 then
        u294.Size = UDim2.new(0, u9.AbsoluteSize.X, a2.Y.Scale, a2.Y.Offset)
    else
        u294.Size = a2
    end

    if a3 then
        u294.Position = a3 + UDim2.new(0, 0, 0, 20)
    end

    local u365 = nil
    local u366 = nil
    local u456 = nil

    if a4 then
        local v5, v6 = u0.CreateTrueScrollingFrame()
        u365 = v5
        u366 = v6
        u365.Size = UDim2.new(1, 0, 1, 0)
        u365.BackgroundColor3 = Color3.new(0.2823529411764706, 0.2823529411764706, 0.2823529411764706)
        u365.BorderColor3 = Color3.new(0, 0, 0)
        u365.Active = true
        u365.Parent = u294
        u366.Parent = u9
        u366.BackgroundColor3 = Color3.new(0.2823529411764706, 0.2823529411764706, 0.2823529411764706)
        u366.BorderSizePixel = 0
        u366.BackgroundTransparency = 0
        u366.Position = UDim2.new(1, -21, 1, 1)

        if not a2 then
            u366.Size = UDim2.new(0, 21, 0, 400)
        else
            u366.Size = UDim2.new(0, 21, a2.Y.Scale, a2.Y.Offset)
        end

        local ScrollDownButton = u366:FindFirstChild("ScrollDownButton")
        ScrollDownButton.Position = UDim2.new(0, 0, 1, -20)
        v3 = Instance.new("Frame", u366)
        v3.Name = "FakeLine"
        v3.BorderSizePixel = 0
        v3.BackgroundColor3 = Color3.new(0, 0, 0)
        v3.Size = UDim2.new(0, 1, 1, 1)
        v3.Position = UDim2.new(1, 0, 0, 0)
        u456 = Instance.new("TextButton", u294)
        u456.ZIndex = 2
        u456.AutoButtonColor = false
        u456.Name = "VerticalDragger"
        u456.BackgroundColor3 = Color3.new(0.19607843137254902, 0.19607843137254902, 0.19607843137254902)
        u456.BorderColor3 = Color3.new(0, 0, 0)
        u456.Size = UDim2.new(1, 20, 0, 20)
        u456.Position = UDim2.new(0, 0, 1, 0)
        u456.Active = true
        u456.Text = ""
        v3 = Instance.new("Frame", u456)
        v3.Name = "ScrubFrame"
        v3.BackgroundColor3 = Color3.new(1, 1, 1)
        v3.BorderSizePixel = 0
        v3.Position = UDim2.new(0.5, -5, 0.5, 0)
        v3.Size = UDim2.new(0, 10, 0, 1)
        v3.ZIndex = 5
        v5 = v3:clone()
        v5.Position = UDim2.new(0.5, -5, 0.5, -2)
        v5.Parent = u456
        v5 = v3:clone()
        v5.Position = UDim2.new(0.5, -5, 0.5, 2)
        v5.Parent = u456
        local new = Instance.new
        local Parent = a5

        while Parent do
            if Parent:IsA("LayerCollector") then
                break
            end

            Parent = Parent.Parent
        end

        local u548 = new("TextButton", Parent)
        u548.Name = "AreaSoak"
        u548.Size = UDim2.new(1, 0, 1, 0)
        u548.BackgroundTransparency = 1
        u548.BorderSizePixel = 0
        u548.Text = ""
        u548.ZIndex = 10
        u548.Visible = false
        u548.Active = true
        local u562 = false
        local u563 = nil

        u456.MouseEnter:connect(function() -- Line: 4011; upvalues: u456 (ref)
            u456.BackgroundColor3 = Color3.new(0.23529411764705882, 0.23529411764705882, 0.23529411764705882)
        end)

        u456.MouseLeave:connect(function() -- Line: 4014; upvalues: u456 (ref)
            u456.BackgroundColor3 = Color3.new(0.19607843137254902, 0.19607843137254902, 0.19607843137254902)
        end)

        u456.MouseButton1Down:connect(function(a1, a2) -- Line: 4017; upvalues: u562 (ref), u548 (val), u563 (ref)
            u562 = true
            u548.Visible = true
            u563 = a2
        end)

        u548.MouseButton1Up:connect(function() -- Line: 4022; upvalues: u562 (ref), u548 (val)
            u562 = false
            u548.Visible = false
        end)

        u548.MouseMoved:connect(function(a1, a2)
            -- Line: 4026
            -- upvalues: u562 (ref), u563 (ref), u366 (ref), u294 (val)
            if not u562 then
                return
            end

            local v1 = a2 - u563

            if not u366.ScrollDownButton.Visible and v1 > 0 then
                return
            end

            if u294.Size.Y.Offset + v1 < 150 then
                u294.Size = UDim2.new(u294.Size.X.Scale, u294.Size.X.Offset, u294.Size.Y.Scale, 150)
                u366.Size = UDim2.new(0, 21, 0, 150)

                return
            end

            u563 = a2

            if 0 <= u294.Size.Y.Offset + v1 then
                u294.Size = UDim2.new(u294.Size.X.Scale, u294.Size.X.Offset, u294.Size.Y.Scale, u294.Size.Y.Offset + v1)
                u366.Size = UDim2.new(0, 21, 0, u366.Size.Y.Offset + v1)
            end
        end)
    end

    local function switchMinimize()
        -- Line: 4049
        -- upvalues: u189 (val), a4 (val), u365 (ref), u456 (ref), u366 (ref), u294 (val), u183 (val)
        u189.Visible = not u189.Visible

        if not a4 then
            u294.Visible = not u294.Visible
        else
            u365.Visible = not u365.Visible
            u456.Visible = not u456.Visible
            u366.Visible = not u366.Visible
        end

        if u189.Visible then
            u183.Text = "+"
            return
        end

        u183.Text = "-"
    end

    v2.MouseButton1Click:connect(function()
        -- Line: 4066
        -- upvalues: u189 (val), a4 (val), u365 (ref), u456 (ref), u366 (ref), u294 (val), u183 (val)
        u189.Visible = not u189.Visible

        if not a4 then
            u294.Visible = not u294.Visible
        else
            u365.Visible = not u365.Visible
            u456.Visible = not u456.Visible
            u366.Visible = not u366.Visible
        end

        if u189.Visible then
            u183.Text = "+"
            return
        end

        u183.Text = "-"
    end)

    u183.MouseButton1Click:connect(function()
        -- Line: 4070
        -- upvalues: u189 (val), a4 (val), u365 (ref), u456 (ref), u366 (ref), u294 (val), u183 (val)
        u189.Visible = not u189.Visible

        if not a4 then
            u294.Visible = not u294.Visible
        else
            u365.Visible = not u365.Visible
            u456.Visible = not u456.Visible
            u366.Visible = not u366.Visible
        end

        if u189.Visible then
            u183.Text = "+"
            return
        end

        u183.Text = "-"
    end)

    if not a4 then
        return u9, u294, u139, BindableEvent
    end

    local v7 = u365

    return u9, v7, u139, BindableEvent
end

function u0.Help(a1) -- Line: 4082; upvalues: u0 (val)
    if a1 ~= "CreatePropertyDropDownMenu" and a1 ~= u0.CreatePropertyDropDownMenu then
        if a1 ~= "CreateDropDownMenu" and a1 ~= u0.CreateDropDownMenu then
            if a1 ~= "CreateMessageDialog" and a1 ~= u0.CreateMessageDialog then
                if a1 ~= "CreateStyledMessageDialog" and a1 ~= u0.CreateStyledMessageDialog then
                    if a1 ~= "GetFontHeight" and a1 ~= u0.GetFontHeight then
                        if a1 == "LayoutGuiObjects" then end

                        if a1 ~= "CreateScrollingFrame" and a1 ~= u0.CreateScrollingFrame then
                            if a1 ~= "CreateTrueScrollingFrame" and a1 ~= u0.CreateTrueScrollingFrame then
                                if a1 ~= "AutoTruncateTextObject" and a1 ~= u0.AutoTruncateTextObject then
                                    if a1 ~= "CreateSlider" and a1 ~= u0.CreateSlider then
                                        if a1 ~= "CreateSliderNew" and a1 ~= u0.CreateSliderNew then
                                            if a1 ~= "CreateLoadingFrame" and a1 ~= u0.CreateLoadingFrame then
                                                if a1 ~= "CreateTerrainMaterialSelector"
                                                    and a1 ~= u0.CreateTerrainMaterialSelector then
                                                    return
                                                end

                                                return "Function CreateTerrainMaterialSelector.  Arguments: (size, position) Side effect: Size and position are UDim2 values that specifies the selector's size and position.  Both size and position are optional arguments. This method returns 3 objects (terrainSelectorGui, terrainSelected, forceTerrainSelection).  terrainSelectorGui is just the gui object that we generate with this function, parent it as you like. TerrainSelected is a BindableEvent that is fired whenever a new terrain type is selected in the gui.  ForceTerrainSelection is a function that takes an argument of Enum.CellMaterial and will force the gui to show that material as currently selected."
                                            end

                                            return "Function CreateLoadingFrame.  Arguments: (name, size, position) Side effect: Creates a gui that can be manipulated to show progress for a particular action.  Name appears above the loading bar, and size and position are udim2 values (both size and position are optional arguments).  Returns 3 arguments, the first being the gui created. The second being updateLoadingGuiPercent, which is a bindable function.  This function takes one argument (two optionally), which should be a number between 0 and 1, representing the percentage the loading gui should be at.  The second argument to this function is a boolean value that if set to true will tween the current percentage value to the new percentage value, therefore our third argument is how long this tween should take. Our third returned argument is a BindableEvent, that when fired means that someone clicked the cancel button on the dialog."
                                        end

                                        return "Function CreateSliderNew.  Arguments: (steps, width, position) Side effect: returns 2 objects, (sliderGui, sliderPosition).  The 'steps' argument specifies how many different positions the slider can hold along the bar.  'width' specifies in pixels how wide the bar should be (modifiable afterwards if desired). 'position' argument should be a UDim2 for slider positioning. 'sliderPosition' is an IntValue whose current .Value specifies the specific step the slider is currently on."
                                    end

                                    return "Function CreateSlider.  Arguments: (steps, width, position) Side effect: returns 2 objects, (sliderGui, sliderPosition).  The 'steps' argument specifies how many different positions the slider can hold along the bar.  'width' specifies in pixels how wide the bar should be (modifiable afterwards if desired). 'position' argument should be a UDim2 for slider positioning. 'sliderPosition' is an IntValue whose current .Value specifies the specific step the slider is currently on."
                                end

                                return "Function AutoTruncateTextObject.  Arguments: (textLabel) Side effect: returns 2 objects, (textLabel, changeText).  The 'textLabel' input is modified to automatically truncate text (with ellipsis), if it gets too small to fit.  'changeText' is a function that can be used to change the text, it takes 1 string as an argument"
                            end

                            return "Function CreateTrueScrollingFrame.  Arguments: (nil) Side effect: returns 2 objects, (scrollFrame, controlFrame).  'scrollFrame' can be filled with GuiObjects, and they will be clipped if not inside the frame's bounds. controlFrame has children scrollup and scrolldown, as well as a slider.  controlFrame can be parented to any guiobject and it will readjust itself to fit."
                        end

                        return "Function CreateScrollingFrame.  Arguments: (orderList, style) Side effect: returns 4 objects, (scrollFrame, scrollUpButton, scrollDownButton, recalculateFunction).  'scrollFrame' can be filled with GuiObjects.  It will lay them out and allow scrollUpButton/scrollDownButton to interact with them.  Orderlist is optional (and specifies the order to layout the children.  Without orderlist, it uses the children order. style is also optional, and allows for a 'grid' styling if style is passed 'grid' as a string.  recalculateFunction can be called when a relayout is needed (when orderList changes)"
                    end

                    return "Function GetFontHeight.  Arguments: (font, fontSize). Side effect: returns the size in pixels of the given font + fontSize"
                end

                return "Function CreateStyledMessageDialog.  Arguments: (title, message, style, buttons). Side effect: Returns a gui object of a message box with 'title' and 'message' as passed in.  'buttons' input is an array of Tables contains a 'Text' and 'Function' field for the text/callback of each button, 'style' is a string, either Error, Notify or Confirm"
            end

            return "Function CreateMessageDialog.  Arguments: (title, message, buttons). Side effect: Returns a gui object of a message box with 'title' and 'message' as passed in.  'buttons' input is an array of Tables contains a 'Text' and 'Function' field for the text/callback of each button"
        end

        return "Function CreateDropDownMenu.  Arguments: (items, onItemSelected).  Side effect: Returns 2 results, a container to the gui object and a 'updateSelection' function for external updating.  The container is a drop-down-box created around a list of items"
    end

    return "Function CreatePropertyDropDownMenu.  Arguments: (instance, propertyName, enumType).  Side effect: returns a container with a drop-down-box that is linked to the 'property' field of 'instance' which is of type 'enumType'"
end

return u0