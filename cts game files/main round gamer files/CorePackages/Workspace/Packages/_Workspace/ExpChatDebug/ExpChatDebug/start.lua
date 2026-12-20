-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatDebug.ExpChatDebug.start
-- Decompile time: 14.43 ms

local Parent = script.Parent.Parent
local GetFFlagTextChatEnableUniverseChatTabs = require(Parent.ExpChatShared).Flags.GetFFlagTextChatEnableUniverseChatTabs
local getFFlagExpChatProtectedChatInternalAPIs = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs

return function()
    -- Line: 6
    -- upvalues: getFFlagExpChatProtectedChatInternalAPIs (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    local CoreGui = game:GetService("CoreGui")
    local TextChatService = game:GetService("TextChatService")
    local EngineFeature = game:GetEngineFeature("ExpChatDebuggerIncomingMessageEvent")
    local v1 = game:DefineFastFlag("ExpChatDebugGlobalChat", false)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "ExperienceChatDebug"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = -1
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local u28 = 7
    local u29 = {}
    local v2 = {
        vertical = Enum.VerticalAlignment.Top,
        horizontal = Enum.HorizontalAlignment.Left,
    }
    local v3 = {
        vertical = Enum.VerticalAlignment.Top,
        horizontal = Enum.HorizontalAlignment.Center,
    }
    local v4 = {
        vertical = Enum.VerticalAlignment.Top,
        horizontal = Enum.HorizontalAlignment.Right,
    }
    local v5 = {
        vertical = Enum.VerticalAlignment.Center,
        horizontal = Enum.HorizontalAlignment.Left,
    }
    local v6 = {
        vertical = Enum.VerticalAlignment.Center,
        horizontal = Enum.HorizontalAlignment.Center,
    }
    local v7 = {
        vertical = Enum.VerticalAlignment.Center,
        horizontal = Enum.HorizontalAlignment.Right,
    }
    local v8 = {
        vertical = Enum.VerticalAlignment.Bottom,
        horizontal = Enum.HorizontalAlignment.Left,
    }
    local v9 = {
        vertical = Enum.VerticalAlignment.Bottom,
        horizontal = Enum.HorizontalAlignment.Center,
    }
    local v10 = {
        vertical = Enum.VerticalAlignment.Bottom,
        horizontal = Enum.HorizontalAlignment.Right,
    }
    u29[1] = v2
    u29[2] = v3
    u29[3] = v4
    u29[4] = v5
    u29[5] = v6
    u29[6] = v7
    u29[7] = v8
    u29[8] = v9
    u29[9] = v10
    local u57 = {}
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = ScreenGui

    local function updateContainerLayout() -- Line: 36; upvalues: u29 (val), u28 (ref), UIListLayout (val)
        local v1 = u29[u28]
        UIListLayout.VerticalAlignment = v1.vertical
        UIListLayout.HorizontalAlignment = v1.horizontal
    end

    v5 = u29[u28]
    UIListLayout.VerticalAlignment = v5.vertical
    UIListLayout.HorizontalAlignment = v5.horizontal
    local ImageButton = Instance.new("ImageButton")
    ImageButton.AutomaticSize = Enum.AutomaticSize.XY
    ImageButton.Size = UDim2.new(0, 200, 0, 20)
    ImageButton.BackgroundTransparency = 0.3
    ImageButton.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    ImageButton.Parent = ScreenGui

    ImageButton.Activated:Connect(function() -- Line: 50; upvalues: u28 (ref), u29 (val), UIListLayout (val)
        u28 = u28 + 1
        local v1 = u28

        if #u29 < v1 then
            u28 = 1
        end

        v1 = u29[u28]
        UIListLayout.VerticalAlignment = v1.vertical
        UIListLayout.HorizontalAlignment = v1.horizontal
    end)

    local function clearEntries() -- Line: 59; upvalues: u57 (ref)
        for i, j in u57 do
            j:Destroy()
        end

        u57 = {}
    end

    ImageButton.MouseButton2Click:Connect(clearEntries)
    ImageButton.TouchLongPress:Connect(clearEntries)

    local UIListLayout_2 = Instance.new("UIListLayout")
    UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Bottom
    UIListLayout_2.Parent = ImageButton

    local function addEntryToContainer(a1, a2, a3) -- Line: 72; upvalues: u57 (ref), ImageButton (val)
        local v1 = #u57

        if v1 > 10 then
            v1 = table.remove(u57, 1)

            if v1 then
                v1:Destroy()
            end
        end

        local TextLabel = Instance.new("TextLabel")
        TextLabel.AutomaticSize = Enum.AutomaticSize.X
        TextLabel.BackgroundTransparency = a3
        TextLabel.BackgroundColor3 = a2
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.Text = a1
        TextLabel.RichText = true
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextSize = 16
        TextLabel.FontFace = Font.fromEnum(Enum.Font.RobotoMono)
        TextLabel.Size = UDim2.new(0, 0, 0, 18)
        TextLabel.Parent = ImageButton

        table.insert(u57, TextLabel)
    end

    local u104 = utf8.char(128227)
    local u107 = utf8.char(128229)

    local function formatEntry(a1, a2)
        -- Line: 102
        -- upvalues: u104 (val), u107 (val), getFFlagExpChatProtectedChatInternalAPIs (upval), addEntryToContainer (val)
        -- types: a1: userdata, a2: string
        local v1
        local v2 = if a1.Status ~= Enum.TextChatMessageStatus.Sending then
            ("%* Rec."):format(u107)
        else
            ("%* Sent"):format(u104)
        local Name = if a2 ~= "Global" then
            if not a1.TextChannel then
                "Unknown"
            else
                if a2 ~= "Local" then "Unknown" else a1.TextChannel.Name
        else
            "RBXGlobal"
        local v3 = if not (if a1.Status == Enum.TextChatMessageStatus.Success then
            false
        else
            not (a1.Status == Enum.TextChatMessageStatus.Sending)) then
            ""
        else
            ("(%*)"):format(a1.Status.Name)
        local v4 = if not v1 then 1 else 0.5

        addEntryToContainer(("%* [%*%*] %* %*"):format(v2, Name, if not a1.TextChannel then "" else if not a1.TextChannel.DirectChatRequester then "" else " <font color='#00E344'>(Direct)</font>", if not getFFlagExpChatProtectedChatInternalAPIs() then a1.Text else a1.TextInternal, v3), if not v1 then Color3.fromRGB(32, 32, 32) else Color3.fromRGB(255, 0, 0), v4)
    end

    if not EngineFeature then
        TextChatService.MessageReceived:Connect(function(a1) -- Line: 139; upvalues: formatEntry (val)
            formatEntry(a1, "Local")
        end)

        TextChatService.SendingMessage:Connect(function(a1) -- Line: 142; upvalues: formatEntry (val)
            formatEntry(a1, "Local")
        end)
    else
        TextChatService.OnIncomingMessageEvent:Connect(function(a1) -- Line: 135; upvalues: formatEntry (val)
            formatEntry(a1, "Local")
        end)
    end

    if GetFFlagTextChatEnableUniverseChatTabs() and v1 then
        TextChatService.UniverseChatMessageReceived:Connect(function(a1) -- Line: 148; upvalues: formatEntry (val)
            formatEntry(a1, "Global")
        end)
    end

    ScreenGui.Parent = CoreGui
end