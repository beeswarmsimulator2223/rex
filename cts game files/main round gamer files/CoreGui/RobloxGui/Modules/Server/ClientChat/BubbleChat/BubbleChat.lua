-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.BubbleChat.BubbleChat
-- Decompile time: 27.90 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Chat = game:GetService("Chat")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer

while LocalPlayer == nil do
    Players.ChildAdded:wait()

    LocalPlayer = Players.LocalPlayer
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local success, err = pcall(function() -- Line: 24
    return UserSettings():IsUserFeatureEnabled("UserShouldLocalizeGameChatBubble")
end)
local u36 = success and err
local success_2, err_2 = pcall(function() -- Line: 30
    return UserSettings():IsUserFeatureEnabled("UserFixBubbleChatText")
end)
local u42 = success_2 and err_2
local success_3, err_3 = pcall(function() -- Line: 37
    return UserSettings():IsUserFeatureEnabled("UserRoactBubbleChatBeta")
end)
local u48 = success_3 and err_3
local success_4, err_4 = pcall(function() -- Line: 44
    return UserSettings():IsUserFeatureEnabled("UserPreventOldBubbleChatOverlap")
end)
local u54 = success_4 and err_4

local function getMessageLength(a1) -- Line: 50
    return utf8.len(utf8.nfcnormalize(a1))
end

local SourceSans = Enum.Font.SourceSans
local Size24 = Enum.FontSize.Size24
local u64 = 128 - utf8.len(utf8.nfcnormalize("...")) - 1
local u65 = {WHITE = "dub", BLUE = "blu", GREEN = "gre", RED = "red"}
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BubbleChat"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local function lerpLength(a1, a2, a3) -- Line: 93
    return a2 + (a3 - a2) * math.min(utf8.len(utf8.nfcnormalize(a1)) / 75, 1)
end

local function createFifo() -- Line: 97
    local u0 = {data = {}}
    local BindableEvent = Instance.new("BindableEvent")
    u0.Emptied = BindableEvent.Event

    function u0.Size(a1) -- Line: 104; upvalues: u0 (val)
        return #u0.data
    end

    function u0.Empty(a1) -- Line: 108; upvalues: u0 (val)
        return (u0:Size()) <= 0
    end

    function u0.PopFront(a1) -- Line: 112; upvalues: u0 (val), BindableEvent (val)
        table.remove(u0.data, 1)

        if u0:Empty() then
            BindableEvent:Fire()
        end
    end

    function u0.Front(a1) -- Line: 117; upvalues: u0 (val)
        return u0.data[1]
    end

    function u0.Get(a1, a2) -- Line: 121; upvalues: u0 (val)
        return u0.data[a2]
    end

    function u0.PushBack(a1, a2) -- Line: 125; upvalues: u0 (val)
        table.insert(u0.data, a2)
    end

    function u0.GetData(a1) -- Line: 129; upvalues: u0 (val)
        return u0.data
    end

    return u0
end

local function createCharacterChats() -- Line: 136; upvalues: createFifo (val)
    return {Fifo = createFifo(), BillboardGui = nil}
end

local function createMap() -- Line: 145; upvalues: createFifo (val)
    local u0 = {data = {}}
    local u2 = 0

    function u0.Size(a1) -- Line: 150; upvalues: u2 (ref)
        return u2
    end

    function u0.Erase(a1, a2) -- Line: 154; upvalues: u0 (val), u2 (ref)
        if u0.data[a2] then
            u2 = u2 - 1
        end

        u0.data[a2] = nil
    end

    function u0.Set(a1, a2, a3) -- Line: 159; upvalues: u0 (val), u2 (ref)
        u0.data[a2] = a3

        if a3 then
            u2 = u2 + 1
        end
    end

    function u0.Get(a1, a2) -- Line: 164; upvalues: u0 (val), createFifo (upval)
        if not a2 then
            return
        end

        if not u0.data[a2] then
            u0.data[a2] = {Fifo = createFifo(), BillboardGui = nil}
            local u11 = nil
            u11 = (u0.data[a2].Fifo.Emptied:connect(function() -- Line: 169; upvalues: u11 (ref), u0 (upval), a2 (val)
                u11:disconnect()
                u0:Erase(a2)
            end))
        end

        return u0.data[a2]
    end

    function u0.GetData(a1) -- Line: 177; upvalues: u0 (val)
        return u0.data
    end

    return u0
end

local function createChatLine(a1, a2, a3) -- Line: 184
    local v1 = {
        ComputeBubbleLifetime = function(a1, a2, a3) -- Line: 187
            if a3 then
                return 8 + 7 * math.min(utf8.len(utf8.nfcnormalize(a2)) / 75, 1)
            end

            return 12 + 8 * math.min(utf8.len(utf8.nfcnormalize(a2)) / 75, 1)
        end,
        Origin = nil,
        RenderBubble = nil,
        Message = a1,
    }
    v1.BubbleDieDelay = v1:ComputeBubbleLifetime(a1, a3)
    v1.BubbleColor = a2
    v1.IsLocalPlayer = a3

    return v1
end

local function createPlayerChatLine(a1, a2, a3) -- Line: 205; upvalues: createChatLine (val)
    local v1 = createChatLine(a2, "dub", a3)

    if a1 then
        v1.User = a1.Name
        v1.Origin = a1.Character
    end

    return v1
end

local function createGameChatLine(a1, a2, a3, a4) -- Line: 216; upvalues: createChatLine (val)
    local v1 = createChatLine(a2, a4, a3)
    v1.Origin = a1

    return v1
end

function createChatBubbleMain(a1, a2) -- Line: 223
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "ChatBubble"
    ImageLabel.ScaleType = Enum.ScaleType.Slice
    ImageLabel.SliceCenter = a2
    ImageLabel.Image = "rbxasset://textures/" .. (tostring(a1)) .. ".png"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    ImageLabel.Position = UDim2.new(0, 0, 0, 0)

    return ImageLabel
end

function createChatBubbleTail(a1, a2) -- Line: 237
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "ChatBubbleTail"
    ImageLabel.Image = "rbxasset://textures/ui/dialog_tail.png"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Position = a1
    ImageLabel.Size = a2

    return ImageLabel
end

function createChatBubbleWithTail(a1, a2, a3, a4) -- Line: 249
    local v1 = createChatBubbleMain(a1, a4)
    createChatBubbleTail(a2, a3).Parent = v1

    return v1
end

function createScaledChatBubbleWithTail(a1, a2, a3, a4) -- Line: 258
    local v1 = createChatBubbleMain(a1, a4)
    local Frame = Instance.new("Frame")
    Frame.Name = "ChatBubbleTailFrame"
    Frame.BackgroundTransparency = 1
    Frame.SizeConstraint = Enum.SizeConstraint.RelativeXX
    Frame.Position = UDim2.new(0.5, 0, 1, 0)
    Frame.Size = UDim2.new(a2, 0, a2, 0)
    Frame.Parent = v1
    createChatBubbleTail(a3, UDim2.new(1, 0, 0.5, 0)).Parent = Frame

    return v1
end

function createChatImposter(a1, a2, a3) -- Line: 275
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "DialogPlaceholder"
    ImageLabel.Image = "rbxasset://textures/" .. (tostring(a1)) .. ".png"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Position = UDim2.new(0, 0, -1.25, 0)
    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    local ImageLabel_2 = Instance.new("ImageLabel")
    ImageLabel_2.Name = "DotDotDot"
    ImageLabel_2.Image = "rbxasset://textures/" .. (tostring(a2)) .. ".png"
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.BorderSizePixel = 0
    ImageLabel_2.Position = UDim2.new(0.001, 0, a3, 0)
    ImageLabel_2.Size = UDim2.new(1, 0, 0.7, 0)
    ImageLabel_2.Parent = ImageLabel

    return ImageLabel
end

local u83 = {ChatBubble = {}, ChatBubbleWithTail = {}, ScalingChatBubbleWithTail = {}}
u83.CharacterSortedMsg = createMap()

local function initChatBubbleType(a1, a2, a3, a4, a5) -- Line: 304; upvalues: u83 (val)
    u83.ChatBubble[a1] = (createChatBubbleMain(a2, a5))
    u83.ChatBubbleWithTail[a1] = (createChatBubbleWithTail(a2, UDim2.new(0.5, -14, 1, if not a4 then 0 else -1), UDim2.new(0, 30, 0, 14), a5))
    u83.ScalingChatBubbleWithTail[a1] = (createScaledChatBubbleWithTail(a2, 0.5, UDim2.new(-0.5, 0, 0, if not a4 then 0 else -1), a5))
end

initChatBubbleType("dub", "ui/dialog_white", "ui/chatBubble_white_notify_bkg", false, Rect.new(5, 5, 15, 15))
initChatBubbleType("blu", "ui/dialog_blue", "ui/chatBubble_blue_notify_bkg", true, Rect.new(7, 7, 33, 33))
initChatBubbleType("red", "ui/dialog_red", "ui/chatBubble_red_notify_bkg", true, Rect.new(7, 7, 33, 33))
initChatBubbleType("gre", "ui/dialog_green", "ui/chatBubble_green_notify_bkg", true, Rect.new(7, 7, 33, 33))

function u83.SanitizeChatLine(a1, a2) -- Line: 315; upvalues: u64 (val)
    if u64 < (utf8.len(utf8.nfcnormalize(a2))) then
        return (string.sub(a2, 1, (utf8.offset(a2, u64 + (utf8.len((utf8.nfcnormalize("...")))) + 1)) - 1))
    end

    return a2
end

local function createBillboardInstance(a1) -- Line: 324; upvalues: ScreenGui (val), u83 (val)
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Adornee = a1
    BillboardGui.Size = UDim2.new(0, 400, 0, 250)
    BillboardGui.StudsOffset = Vector3.new(0, 1.5, 2)
    BillboardGui.Parent = ScreenGui
    local Frame = Instance.new("Frame")
    Frame.Name = "BillboardFrame"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(0, 0, -0.5, 0)
    Frame.BackgroundTransparency = 1
    Frame.Parent = BillboardGui
    local u29 = nil
    u29 = (Frame.ChildRemoved:connect(function() -- Line: 339; upvalues: Frame (val), u29 (ref), BillboardGui (val)
        if #Frame:GetChildren() <= 1 then
            u29:disconnect()
            BillboardGui:Destroy()
        end
    end))
    u83:CreateSmallTalkBubble("dub").Parent = Frame

    return BillboardGui
end

function u83.CreateBillboardGuiHelper(a1, a2, a3) -- Line: 351; upvalues: u83 (val), createBillboardInstance (val)
    if a2 and not u83.CharacterSortedMsg:Get(a2).BillboardGui then
        if not a3 and a2:IsA("BasePart") then
            local v1 = createBillboardInstance(a2)
            u83.CharacterSortedMsg:Get(a2).BillboardGui = v1

            return
        end

        if a2:IsA("Model") then
            local Head = a2:FindFirstChild("Head")

            if Head and Head:IsA("BasePart") then
                local v2 = createBillboardInstance(Head)
                u83.CharacterSortedMsg:Get(a2).BillboardGui = v2
            end
        end
    end
end

local function distanceToBubbleOrigin(a1) -- Line: 373
    if not a1 then
        return 100000
    end

    return (a1.Position - game.Workspace.CurrentCamera.CoordinateFrame.Position).magnitude
end

local function isPartOfLocalPlayer(a1) -- Line: 379; upvalues: Players (val)
    if a1 and Players.LocalPlayer.Character then
        return a1:IsDescendantOf(Players.LocalPlayer.Character)
    end
end

function u83.SetBillboardLODNear(a1, a2) -- Line: 385; upvalues: Players (val)
    local Adornee = a2.Adornee
    local v1 = if not Adornee or not Players.LocalPlayer.Character then
        nil
    else
        Adornee:IsDescendantOf(Players.LocalPlayer.Character)
    a2.Size = UDim2.new(0, 400, 0, 250)
    a2.StudsOffset = Vector3.new(0, if not v1 then 2.5 else 1.5, if not v1 then 0.1 else 2)
    a2.Enabled = true
    local Children = a2.BillboardFrame:GetChildren()
    local v2 = #Children

    for i = 1, v2 do
        Children[i].Visible = true
    end

    a2.BillboardFrame.SmallTalkBubble.Visible = false
end

function u83.SetBillboardLODDistant(a1, a2) -- Line: 397; upvalues: Players (val)
    local Adornee = a2.Adornee
    local v1 = if not Adornee or not Players.LocalPlayer.Character then
        nil
    else
        Adornee:IsDescendantOf(Players.LocalPlayer.Character)
    a2.Size = UDim2.new(4, 0, 3, 0)
    a2.StudsOffset = Vector3.new(0, 3, if not v1 then 0.1 else 2)
    a2.Enabled = true
    local Children = a2.BillboardFrame:GetChildren()
    local v2 = #Children

    for i = 1, v2 do
        Children[i].Visible = false
    end

    a2.BillboardFrame.SmallTalkBubble.Visible = true
end

function u83.SetBillboardLODVeryFar(a1, a2) -- Line: 409
    a2.Enabled = false
end

function u83.SetBillboardGuiLOD(a1, a2, a3) -- Line: 413; upvalues: u83 (val)
    local magnitude

    if not a3 then
        return
    end

    if a3:IsA("Model") then
        local Head = a3:FindFirstChild("Head")
        a3 = if Head then Head else a3.PrimaryPart
    end

    if (if a3 then
        (a3.Position - game.Workspace.CurrentCamera.CoordinateFrame.Position).magnitude
    else
        100000)
        < 65 then
        u83:SetBillboardLODNear(a2)
        return
    end

    if magnitude >= 65 and magnitude < 100 then
        u83:SetBillboardLODDistant(a2)
        return
    end

    u83:SetBillboardLODVeryFar(a2)
end

function u83.CameraCFrameChanged(a1) -- Line: 433; upvalues: u83 (val)
    local BillboardGui

    for k, v in pairs(u83.CharacterSortedMsg:GetData()) do
        BillboardGui = v.BillboardGui

        if BillboardGui then
            u83:SetBillboardGuiLOD(BillboardGui, k)
        end
    end
end

function u83.CreateBubbleText(a1, a2, a3) -- Line: 440; upvalues: u42 (ref), SourceSans (val), Size24 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "BubbleText"
    TextLabel.BackgroundTransparency = 1

    if not u42 then
        TextLabel.Position = UDim2.new(0, 15, 0, 0)
        TextLabel.Size = UDim2.new(1, -30, 1, 0)
    else
        TextLabel.Size = UDim2.fromScale(1, 1)
    end

    TextLabel.Font = SourceSans
    TextLabel.ClipsDescendants = true
    TextLabel.TextWrapped = true
    TextLabel.FontSize = Size24
    TextLabel.Text = a2
    TextLabel.Visible = false
    TextLabel.AutoLocalize = a3

    if u42 then
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingTop = UDim.new(0, 12)
        UIPadding.PaddingRight = UDim.new(0, 12)
        UIPadding.PaddingBottom = UDim.new(0, 12)
        UIPadding.PaddingLeft = UDim.new(0, 12)
        UIPadding.Parent = TextLabel
    end

    return TextLabel
end

function u83.CreateSmallTalkBubble(a1, a2) -- Line: 472; upvalues: u83 (val)
    local v1 = u83.ScalingChatBubbleWithTail[a2]:Clone()
    v1.Name = "SmallTalkBubble"
    v1.AnchorPoint = Vector2.new(0, 0.5)
    v1.Position = UDim2.new(0, 0, 0.5, 0)
    v1.Visible = false
    local v2 = u83:CreateBubbleText("...")
    v2.TextScaled = true
    v2.TextWrapped = false
    v2.Visible = true
    v2.Parent = v1

    return v1
end

function u83.UpdateChatLinesForOrigin(a1, a2, a3) -- Line: 487; upvalues: u83 (val)
    local BubbleText, ChatBubbleTail, RenderBubble
    local Fifo = u83.CharacterSortedMsg:Get(a2).Fifo
    local v1 = Fifo:Size()
    local Data = Fifo:GetData()

    if #Data <= 1 then
        return
    end

    local v2 = a3

    for i = #Data - 1, 1, -1 do
        RenderBubble = Data[i].RenderBubble

        if not RenderBubble then
            return
        end

        if 1 < v1 - i + 1 then
            ChatBubbleTail = RenderBubble:FindFirstChild("ChatBubbleTail")

            if ChatBubbleTail then
                ChatBubbleTail:Destroy()
            end

            BubbleText = RenderBubble:FindFirstChild("BubbleText")

            if BubbleText then
                BubbleText.TextTransparency = 0.5
            end
        end

        RenderBubble:TweenPosition(UDim2.new(RenderBubble.Position.X.Scale, RenderBubble.Position.X.Offset, 1, v2 - RenderBubble.Size.Y.Offset - 14), Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 0.1, true)

        v2 = v2 - RenderBubble.Size.Y.Offset - 14
    end
end

function u83.DestroyBubble(a1, a2, a3) -- Line: 513
    if not a2 or a2:Empty() then
        return
    end

    local RenderBubble = a2:Front().RenderBubble

    if not RenderBubble then
        a2:PopFront()
        return
    end

    spawn(function() -- Line: 523; upvalues: a2 (val), a3 (val), RenderBubble (ref)
        local v1, v2

        while a2:Front().RenderBubble ~= a3 do
            wait()
        end

        RenderBubble = a2:Front().RenderBubble
        local BubbleText = RenderBubble:FindFirstChild("BubbleText")
        local ChatBubbleTail = RenderBubble:FindFirstChild("ChatBubbleTail")

        while RenderBubble do
            if not (RenderBubble.ImageTransparency < 1) then
                break
            end

            v1 = wait()

            if RenderBubble then
                v2 = v1 * 1.5
                RenderBubble.ImageTransparency = RenderBubble.ImageTransparency + v2

                if BubbleText then
                    BubbleText.TextTransparency = BubbleText.TextTransparency + v2
                end

                if ChatBubbleTail then
                    ChatBubbleTail.ImageTransparency = ChatBubbleTail.ImageTransparency + v2
                end
            end
        end

        if RenderBubble then
            RenderBubble:Destroy()
            a2:PopFront()
        end
    end)
end

function u83.CreateChatLineRender(a1, a2, a3, a4, a5, a6)
    -- Line: 551
    -- upvalues: u83 (val), TextService (val), SourceSans (val), u42 (ref)
    if not a2 then
        return
    end

    if not u83.CharacterSortedMsg:Get(a2).BillboardGui then
        u83:CreateBillboardGuiHelper(a2, a4)
    end

    local BillboardGui = u83.CharacterSortedMsg:Get(a2).BillboardGui

    if BillboardGui then
        local v1, v2
        local u34 = u83.ChatBubbleWithTail[a3.BubbleColor]:Clone()
        u34.Visible = false
        local u42_2 = u83:CreateBubbleText(a3.Message, a6)
        u42_2.Parent = u34
        u34.Parent = BillboardGui.BillboardFrame
        a3.RenderBubble = u34
        local TextSize = TextService:GetTextSize(u42_2.Text, 24, SourceSans, (Vector2.new(400, 250)))
        local v3 = TextSize.Y / 24

        if not u42 then
            v1 = math.max((TextSize.X + 30) / 400, 0.1)
            u34.Size = UDim2.new(0, 0, 0, 0)
            u34.Position = UDim2.new(0.5, 0, 1, 0)
            v2 = v3 * 34

            u34:TweenSizeAndPosition(
                UDim2.new(v1, 0, 0, v2),
                UDim2.new((1 - v1) / 2, 0, 1, -v2),
                Enum.EasingDirection.Out,
                Enum.EasingStyle.Elastic,
                0.1,
                true,
                function() -- Line: 610; upvalues: u42_2 (val)
                    u42_2.Visible = true
                end
            )
        else
            v1 = math.ceil(TextSize.X + 24)
            v2 = v3 * 34
            u34.Size = UDim2.fromOffset(0, 0)
            u34.Position = UDim2.fromScale(0.5, 1)

            u34:TweenSizeAndPosition(
                UDim2.fromOffset(v1, v2),
                UDim2.new(0.5, -v1 / 2, 1, -v2),
                Enum.EasingDirection.Out,
                Enum.EasingStyle.Elastic,
                0.1,
                true,
                function() -- Line: 590; upvalues: u42_2 (val)
                    u42_2.Visible = true
                end
            )
        end

        u83:SetBillboardGuiLOD(BillboardGui, a3.Origin)
        u83:UpdateChatLinesForOrigin(a3.Origin, -v2)

        delay(
            a3.BubbleDieDelay,
            function() -- Line: 617; upvalues: u83 (upval), a5 (val), u34 (val)
                u83:DestroyBubble(a5, u34)
            end
        )
    end
end

function u83.OnPlayerChatMessage(a1, a2, a3, a4)
    -- Line: 623
    -- upvalues: u83 (val), Players (val), createChatLine (val), u65 (val)
    if not u83:BubbleChatEnabled() then
        return
    end

    local LocalPlayer = Players.LocalPlayer
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = a2 ~= LocalPlayer
    end

    local v2 = createChatLine(u83:SanitizeChatLine(a3), u65.WHITE, not v1)

    if a2 then
        v2.User = a2.Name
        v2.Origin = a2.Character
    end

    if a2 and v2.Origin then
        local Fifo = u83.CharacterSortedMsg:Get(v2.Origin).Fifo
        Fifo:PushBack(v2)
        u83:CreateChatLineRender(a2.Character, v2, true, Fifo, false)
    end
end

function u83.OnGameChatMessage(a1, a2, a3, a4)
    -- Line: 642
    -- upvalues: u48 (ref), u54 (ref), Chat (val), Players (val), u83 (val), createChatLine (val), u36 (val)
    if u48 then
        return
    end

    if u54 and Chat.BubbleChatEnabled then
        return
    end

    local LocalPlayer = Players.LocalPlayer
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = LocalPlayer.Character ~= a2
    end

    local v2 = "dub"

    if a4 == Enum.ChatColor.Blue then
        v2 = "blu"
    elseif a4 == Enum.ChatColor.Green then
        v2 = "gre"
    elseif a4 == Enum.ChatColor.Red then
        v2 = "red"
    end

    local v3 = createChatLine(u83:SanitizeChatLine(a3), v2, not v1)
    v3.Origin = a2

    u83.CharacterSortedMsg:Get(v3.Origin).Fifo:PushBack(v3)

    if u36 then
        u83:CreateChatLineRender(a2, v3, false, (u83.CharacterSortedMsg:Get(v3.Origin)).Fifo, true)
        return
    end

    u83:CreateChatLineRender(a2, v3, false, (u83.CharacterSortedMsg:Get(v3.Origin)).Fifo, false)
end

function u83.BubbleChatEnabled(a1) -- Line: 668; upvalues: u48 (ref), u54 (ref), Chat (val), Players (val)
    if u48 then
        return false
    end

    if u54 and Chat.BubbleChatEnabled then
        return false
    end

    local ClientChatModules = Chat:FindFirstChild("ClientChatModules")

    if ClientChatModules then
        local ChatSettings = ClientChatModules:FindFirstChild("ChatSettings")

        if ChatSettings then
            local v1 = require(ChatSettings)

            if v1.BubbleChatEnabled ~= nil then
                return v1.BubbleChatEnabled
            end
        end
    end

    return Players.BubbleChat
end

function u83.ShowOwnFilteredMessage(a1) -- Line: 685; upvalues: Chat (val)
    local ClientChatModules = Chat:FindFirstChild("ClientChatModules")

    if ClientChatModules then
        local ChatSettings = ClientChatModules:FindFirstChild("ChatSettings")

        if ChatSettings then
            return require(ChatSettings).ShowUserOwnFilteredMessage
        end
    end

    return false
end

function findPlayer(a1) -- Line: 697; upvalues: Players (val)
    for k, v in pairs(Players:GetPlayers()) do
        if v.Name == a1 then
            return v
        end
    end
end

Chat.Chatted:connect(function(a1, a2, a3) -- Line: 705; upvalues: u83 (val)
    u83:OnGameChatMessage(a1, a2, a3)
end)

local u180 = nil

if game.Workspace.CurrentCamera then
    u180 = (game.Workspace.CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(function(a1)
        -- Line: 709
        -- upvalues: u83 (val)
        u83:CameraCFrameChanged()
    end)
end

game.Workspace.Changed:Connect(function(a1) -- Line: 712; upvalues: u180 (ref), u83 (val)
    if a1 == "CurrentCamera" then
        if u180 then
            u180:disconnect()
        end

        if game.Workspace.CurrentCamera then
            u180 = (game.Workspace.CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(function(a1)
                -- Line: 716
                -- upvalues: u83 (upval)
                u83:CameraCFrameChanged()
            end)
        end
    end
end)

local u190 = nil

function getAllowedMessageTypes() -- Line: 724; upvalues: u190 (ref), Chat (val)
    if u190 then
        return u190
    end

    local ClientChatModules = Chat:FindFirstChild("ClientChatModules")

    if not ClientChatModules then
        return {"Message", "Whisper"}
    end

    local ChatSettings = ClientChatModules:FindFirstChild("ChatSettings")

    if ChatSettings then
        local v1 = require(ChatSettings)

        if v1.BubbleChatMessageTypes then
            u190 = v1.BubbleChatMessageTypes
            return u190
        end
    end

    local ChatConstants = ClientChatModules:FindFirstChild("ChatConstants")

    if ChatConstants then
        local v2 = require(ChatConstants)
        u190 = {v2.MessageTypeDefault, v2.MessageTypeWhisper}
    end

    return u190
end

function checkAllowedMessageType(a1) -- Line: 748
    local v1 = getAllowedMessageTypes()
    local v2 = #v1

    for i = 1, v2 do
        if v1[i] == a1.MessageType then
            return true
        end
    end

    return false
end

local DefaultChatSystemChatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local OnMessageDoneFiltering = DefaultChatSystemChatEvents:WaitForChild("OnMessageDoneFiltering")

;(DefaultChatSystemChatEvents:WaitForChild("OnNewMessage")).OnClientEvent:connect(function(a1, a2)
    -- Line: 762
    -- upvalues: LocalPlayer (ref), u83 (val)
    if not checkAllowedMessageType(a1) then
        return
    end

    local v1 = findPlayer(a1.FromSpeaker)

    if not v1 then
        return
    end

    if a1.IsFiltered and a1.FromSpeaker ~= LocalPlayer.Name then
        u83:OnPlayerChatMessage(v1, a1.Message, nil)
        return
    end

    if a1.FromSpeaker == LocalPlayer.Name and not u83:ShowOwnFilteredMessage() then
        u83:OnPlayerChatMessage(v1, a1.Message, nil)
    end
end)

OnMessageDoneFiltering.OnClientEvent:connect(function(a1, a2) -- Line: 781; upvalues: LocalPlayer (ref), u83 (val)
    if not checkAllowedMessageType(a1) then
        return
    end

    local v1 = findPlayer(a1.FromSpeaker)

    if not v1 then
        return
    end

    if a1.FromSpeaker == LocalPlayer.Name and not u83:ShowOwnFilteredMessage() then
        return
    end

    u83:OnPlayerChatMessage(v1, a1.Message, nil)
end)