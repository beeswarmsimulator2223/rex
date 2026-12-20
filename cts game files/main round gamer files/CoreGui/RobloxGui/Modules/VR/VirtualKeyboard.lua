-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VirtualKeyboard
-- Decompile time: 75.37 ms

local FindAncestorOfType
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

game:GetService("UserInputService")
game:GetService("GuiService")

local HttpService = game:GetService("HttpService")
local ContextActionService = game:GetService("ContextActionService")

game:GetService("Players")

local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local CorePackages = game:GetService("CorePackages")

CoreGui:WaitForChild("RobloxGui")

local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local u64 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local u69 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local u74 = Color3.new(0, 0.6352941176470588, 1)
local u79 = Color3.new(0, 0.6352941176470588, 1)
local u84 = Color3.new(1, 1, 1)
local u88 = HttpService:JSONDecode("[\n  [\n    {\n      \"a\": 7,\n      \"w\": 0.8\n    },\n    \"*\",\n    \"Q\",\n    \"W\",\n    \"E\",\n    \"R\",\n    \"T\",\n    \"Y\",\n    \"U\",\n    \"I\",\n    \"O\",\n    \"P\",\n    {\n      \"w\": 1.8\n    },\n    \"Delete\"\n  ],\n  [\n    {\n      \"w\": 1.6\n    },\n    \"Caps\",\n    \"A\",\n    \"S\",\n    \"D\",\n    \"F\",\n    \"G\",\n    \"H\",\n    \"J\",\n    \"K\",\n    \"L\",\n    \"?\",\n    {\n      \"h\": 2,\n      \"w2\": 2.4,\n      \"h2\": 1,\n      \"x2\": -1.4,\n      \"y2\": 1\n    },\n    \"Enter\"\n  ],\n  [\n    {\n      \"w\": 2.2\n    },\n    \"Shift\",\n    \"Z\",\n    \"X\",\n    \"C\",\n    \"V\",\n    \"B\",\n    \"N\",\n    \"M\",\n    \".\"\n  ],\n  [\n    {\n      \"w\": 2.2\n    },\n    \"123/sym\",\n    {\n      \"w\": 8\n    },\n    \"\",\n    {\n      \"w\": 2.4\n    },\n    \"<Speaker>\"\n  ]\n]\n")
local u92 = HttpService:JSONDecode("[\n  [\n    {\n      \"a\": 7,\n      \"w\": 0.8\n    },\n    \"*\",\n    \"1\",\n    \"2\",\n    \"3\",\n    \"4\",\n    \"5\",\n    \"6\",\n    \"7\",\n    \"8\",\n    \"9\",\n    \"0\",\n    {\n      \"w\": 1.8\n    },\n    \"Delete\"\n  ],\n  [\n    {\n      \"w\": 1.6\n    },\n    \"!\",\n    \"@\",\n    \"#\",\n    \"$\",\n    \"%\",\n    \"^\",\n    \"&\",\n    \"(\",\n    \")\",\n    \"=\",\n    \"?\",\n    {\n      \"h\": 2,\n      \"w2\": 2.4,\n      \"h2\": 1,\n      \"x2\": -1.4,\n      \"y2\": 1\n    },\n    \"Enter\"\n  ],\n  [\n    {\n      \"w\": 1.2\n    },\n    \"/\",\n    \"-\",\n    \"+\",\n    \"_\",\n    \":\",\n    \";\",\n    \"'\",\n    \"\\\"\",\n    \",\",\n    \".\"\n  ],\n  [\n    {\n      \"w\": 2.2\n    },\n    \"abc\",\n    {\n      \"w\": 8\n    },\n    \"\",\n    {\n      \"w\": 2.4\n    },\n    \"<Speaker>\"\n  ]\n]\n")
local u93 = {}

for k, v in pairs({
    "ASR_STATUS_OK",
    "ASR_STATUS_CANCELLED",
    "ASR_STATUS_UNKNOWN",
    "ASR_STATUS_INVALID_ARGUMENTS",
    "ASR_STATUS_DEADLINE_EXCEEDED",
    "ASR_STATUS_NOT_FOUND",
    "ASR_STATUS_ALREADY_EXISTS",
    "ASR_STATUS_PERMISSION_DENIED",
    "ASR_STATUS_UNAUTHENTICATED",
    "ASR_STATUS_RESOURCE_EXHAUSTED",
    "ASR_STATUS_FAILED_PRECONDITION",
    "ASR_STATUS_ABORTED",
    "ASR_STATUS_OUT_OF_RANGE",
    "ASR_STATUS_UNIMPLEMENTED",
    "ASR_STATUS_INTERNAL",
    "ASR_STATUS_UNAVAILABLE",
    "ASR_STATUS_DATA_LOSS",
    "ASR_STATUS_NOT_ENABLED",
    "ASR_STATUS_LOW_CONFIDENCE",
    "ASR_STATUS_INVALID_JSON",
}) do
    u93[v] = k - 1
end

local function tokenizeString(a1, a2) -- Line: 223
    local v1 = {}

    for i in string.gmatch(a1, "([^" .. a2 .. "]+)") do
        table.insert(v1, i)
    end

    return v1
end

local function ConvertFontSizeEnumToInt(a1) -- Line: 231
    local v1 = string.match(a1.Name, "%d+")
    return v1 and tostring(v1) or 12
end

local function RayPlaneIntersection(a1, a2, a3) -- Line: 240
    local unit = a2.unit
    local Unit = a1.Unit
    local v1 = unit:Dot(Unit.Direction)

    if v1 == 0 then
        return nil
    end

    local v2 = unit:Dot(a3 - Unit.Origin) / v1

    if v2 < 0 then
        return nil
    end

    return Unit.Origin + Unit.Direction * v2
end

function Clamp(a1, a2, a3) -- Line: 261
    return (math.max(a1, (math.min(a2, a3))))
end

local function PointInGuiObject(a1, a2, a3) -- Line: 266
    local AbsolutePosition = a1.AbsolutePosition
    local v1 = a1.AbsolutePosition + a1.AbsoluteSize

    if AbsolutePosition.X <= a2
        and a2 <= v1.X
        and AbsolutePosition.Y <= a3
        and a3 <= v1.Y then
        return true
    end

    return false
end

function FindAncestorOfType(a1, a2) -- Line: 275; upvalues: FindAncestorOfType (val)
    if not a1 then
        return nil
    end

    local Parent = a1.Parent

    if Parent and Parent:IsA(a2) then
        return Parent
    end

    return FindAncestorOfType(Parent, a2)
end

local function ExtendedInstance(a1) -- Line: 286
    local v1 = {}
    local v2 = {
        __index = function(a1_2, a2) -- Line: 291; upvalues: a1 (val)
            return a1[a2]
        end,
        __newindex = function(a1_2, a2, a3) -- Line: 295; upvalues: a1 (val)
            a1[a2] = a3
        end,
    }

    setmetatable(v1, v2)

    return v1
end

local function CreateVRButton(a1) -- Line: 304; upvalues: ExtendedInstance (val)
    local v1 = ExtendedInstance(a1)
    rawset(
        v1,
        "OnEnter",
        function(a1) -- Line: 307
        end
    )

    rawset(
        v1,
        "OnLeave",
        function(a1) -- Line: 309
        end
    )

    rawset(
        v1,
        "OnDown",
        function(a1) -- Line: 311
        end
    )

    rawset(
        v1,
        "OnUp",
        function(a1) -- Line: 313
        end
    )

    rawset(
        v1,
        "ContainsPoint",
        function(a1_2, a2, a3) -- Line: 315; upvalues: a1 (val)
            local AbsolutePosition = a1.AbsolutePosition
            local v1 = a1.AbsolutePosition + a1.AbsoluteSize

            if AbsolutePosition.X <= a2
                and a2 <= v1.X
                and AbsolutePosition.Y <= a3
                and a3 <= v1.Y then
                return true
            end

            return false
        end
    )

    rawset(
        v1,
        "Update",
        function(a1) -- Line: 318
        end
    )

    return v1
end

Create("ImageLabel")({
    Name = "SelectionRing",
    Image = "rbxasset://textures/ui/menu/buttonHover.png",
    BackgroundTransparency = 1,
    Size = UDim2.new(1, -6, 1, -6),
    Position = UDim2.new(0, 4, 0, 3),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(47, 47, 47, 47),
})

local u160 = {["<Speaker>"] = {Asset = "rbxasset://textures/ui/Keyboard/mic_icon.png", AspectRatio = 0.615}}

local function CreateKeyboardKey(a1, a2, a3)
    -- Line: 340
    -- upvalues: Create (val), u84 (val), u64 (val), CreateVRButton (val), u160 (val), u74 (val), u69 (val), u79 (val)
    local width2 = a2.width2

    if width2 then
        width2 = a2.height2

        if width2 then
            width2 = a2.x2

            if width2 then
                width2 = a2.y2
            end
        end
    end

    local u26 = Create("ImageButton")({
        BorderSizePixel = 0,
        Image = "",
        BackgroundTransparency = 1,
        ZIndex = 1,
        Name = a3[1],
        Position = UDim2.new(a2.x, 0, a2.y, 0),
        Size = UDim2.new(a2.width, 0, a2.height, 0),
    })
    local u48 = Create("TextLabel")({
        Name = "KeyText",
        BackgroundTransparency = 1,
        Selectable = true,
        ZIndex = 2,
        Text = a3[#a3],
        Position = UDim2.new(0, -10, 0, -10),
        Size = UDim2.new(1, 0, 1, 0),
        Font = Enum.Font.SourceSansBold,
        FontSize = Enum.FontSize.Size96,
        TextColor3 = u84,
        Parent = u26,
    })
    local u66 = Create("Frame")({
        Name = "KeyBackground",
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -10, 1, -10),
        Position = UDim2.new(0, -5, 0, -5),
        BackgroundColor3 = u64,
        Parent = u26,
    })
    local u84_2 = Create("ImageLabel")({
        Name = "SelectionObject",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png",
        ImageTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(12, 12, 52, 52),
    })
    u26.SelectionImageObject = Create("ImageLabel")({Visible = false})
    local u122 = nil
    local u186 = nil
    local u190 = nil
    local u220 = nil

    if width2 then
        u122 = Create("ImageButton")({
            Name = "KeyBackground",
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Position = UDim2.new(a2.x2 / a2.width, -5, a2.y2 / a2.height, -5),
            Size = UDim2.new(a2.width2 / a2.width, 0, a2.height2 / a2.height, -10),
            BackgroundColor3 = u64,
            SelectionImageObject = u26.SelectionImageObject,
            Parent = u26,
        })

        if a2.x2 <= 0 then
            u48.Size = u122.Size - UDim2.new(0, 10, 0, 0)
            u48.Position = u122.Position
            u122.Size = u122.Size - UDim2.new(1, 0, 0, 0)
        end

        u186 = Create("Frame")({
            Name = "SpecialSelectionObject",
            Size = UDim2.new(1, 0, 0.5, 0),
            Position = UDim2.new(0, 0, 0.5, 0),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Create("ImageLabel")({
                Name = "Borders",
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png",
                ImageTransparency = 0,
                Position = UDim2.new(-1, 0, -1, 0),
                Size = UDim2.new(2, 0, 2, 0),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(12, 12, 52, 52),
            }),
        })
        u190 = u186:Clone()
        u190.Size = UDim2.new(1, 0, 0.5, 5)
        u190.Position = UDim2.new(0, 0, 0, 0)
        u190.Borders.Size = UDim2.new(1, 0, 1, 30)
        u190.Borders.Position = UDim2.new(0, 0, 0, 0)
        u220 = u186:Clone()
        u220.Size = UDim2.new(1, 5, 1, 0)
        u220.Position = UDim2.new(0, 0, 0, 0)
        u220.Borders.Size = UDim2.new(1, 30, 1, 0)
        u220.Borders.Position = UDim2.new(0, 0, 0, 0)
    end

    local u251 = CreateVRButton(u26)
    local u252 = false
    local u253 = false
    local u275 = false

    if #a3 == 1 then
        u275 = false

        if type(a3[1]) == "string" then
            u275 = false

            if #a3[1] == 1 then
                u275 = false

                if 65 <= (string.byte(a3[1])) then
                    u275 = (string.byte(a3[1])) <= 122
                end
            end
        end
    end

    local u308 = nil

    if a3[1] and u160[a3[1]] then
        u48.Visible = false
        u308 = Create("ImageLabel")({
            Name = "KeyIcon",
            BackgroundTransparency = 1,
            Size = UDim2.new(u160[a3[1]].AspectRatio, -20, 1, -20),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Image = u160[a3[1]].Asset,
            Parent = u66,
        })

        u308.Changed:connect(function(a1) -- Line: 472; upvalues: u308 (ref)
            if a1 == "AbsoluteSize" then
                u308.Position = UDim2.new(0.5, -u308.AbsoluteSize.X / 2, 0.5, -u308.AbsoluteSize.Y / 2)
            end
        end)

        local new_3 = UDim2.new
        local v1 = -u308.AbsoluteSize.X / 2
        u308.Position = new_3(0.5, v1, 0.5, -u308.AbsoluteSize.Y / 2)
    end

    local function onClicked() -- Line: 481; upvalues: u251 (val), a1 (val), u275 (val)
        local v1 = nil
        local CurrentKeyValue = u251:GetCurrentKeyValue()

        if CurrentKeyValue == "Shift" then
            a1:SetShift(not (a1:GetShift()))
        elseif CurrentKeyValue == "Caps" then
            a1:SetCaps(not (a1:GetCaps()))
        elseif CurrentKeyValue == "Enter" then
            a1:SubmitText(true, true)
        elseif CurrentKeyValue == "Delete" then
            a1:BackspaceAtCursor()
        elseif CurrentKeyValue == "123/sym" then
            a1:SetCurrentKeyset(2)
        elseif CurrentKeyValue == "abc" then
            a1:SetCurrentKeyset(1)
        elseif CurrentKeyValue ~= "<Speaker>" then
            v1 = if CurrentKeyValue ~= "Tab" then CurrentKeyValue else "\t"
        else
            a1:SetVoiceMode(true)
        end

        if v1 ~= nil then
            a1:SubmitCharacter(v1, u275)
        end
    end

    local function setKeyColor(a1, a2)
        -- Line: 510
        -- upvalues: u66 (val), u122 (ref), width2 (val), u186 (ref), u190 (ref), u220 (ref), u84_2 (val)
        u66.BackgroundColor3 = a1

        if u122 then
            u122.BackgroundColor3 = a1
        end

        if not width2 then
            u84_2.Parent = a2 and u66 or nil
            return
        end

        u186.Parent = a2 and u66 or nil
        u190.Parent = a2 and u66 or nil
        u220.Parent = a2 and u122 or nil
    end

    local function update()
        -- Line: 524
        -- upvalues: u251 (val), u253 (ref), u74 (upval), u66 (val), u122 (ref), width2 (val), u186 (ref), u190 (ref)
        -- upvalues: u220 (ref), u84_2 (val), u252 (ref), u69 (upval), a1 (val), u79 (upval), u64 (upval), u308 (ref)
        -- upvalues: u48 (val)
        local v1
        local CurrentKeyValue = u251:GetCurrentKeyValue()

        if u253 then
            v1 = u74
            u66.BackgroundColor3 = v1

            if u122 then
                u122.BackgroundColor3 = v1
            end

            if not width2 then
                u84_2.Parent = nil
            else
                u186.Parent = nil
                u190.Parent = nil
                u220.Parent = nil
            end
        elseif u252 then
            v1 = u69
            u66.BackgroundColor3 = v1

            if u122 then
                u122.BackgroundColor3 = v1
            end

            if not width2 then
                u84_2.Parent = u66 or nil
            else
                u186.Parent = u66 or nil
                u190.Parent = u66 or nil
                u220.Parent = u122 or nil
            end
        else
            v1 = if CurrentKeyValue ~= "Caps" then
                if CurrentKeyValue ~= "Shift" then
                    if CurrentKeyValue ~= "abc" then u64 else u79
                else
                    if a1:GetShift() then u79 else if CurrentKeyValue ~= "abc" then u64 else u79
            else
                if a1:GetCaps() then
                    u79
                else
                    if CurrentKeyValue ~= "Shift" then
                        if CurrentKeyValue ~= "abc" then u64 else u79
                    else
                        if a1:GetShift() then u79 else if CurrentKeyValue ~= "abc" then u64 else u79
            u66.BackgroundColor3 = v1

            if u122 then
                u122.BackgroundColor3 = v1
            end

            if not width2 then
                u84_2.Parent = nil
            else
                u186.Parent = nil
                u190.Parent = nil
                u220.Parent = nil
            end
        end

        if u308 then
            u308.ImageTransparency = 0.5
        end

        u48.Text = u251:GetCurrentKeyValue()
    end

    local u367 = {}

    rawset(
        u251,
        "OnEnter",
        function(a1) -- Line: 550; upvalues: u252 (ref), update (val)
            u252 = true
            update()
        end
    )

    rawset(
        u251,
        "OnLeave",
        function(a1) -- Line: 554; upvalues: u367 (val), u252 (ref), u253 (ref), update (val)
            if not next(u367) then
                u252 = false
                u253 = false

                update()
            end
        end
    )

    rawset(
        u251,
        "OnDown",
        function(a1) -- Line: 561; upvalues: u253 (ref), update (val), onClicked (val)
            u253 = true
            update()
            onClicked()
        end
    )

    rawset(
        u251,
        "OnUp",
        function(a1) -- Line: 569; upvalues: u253 (ref), update (val)
            u253 = false
            update()
        end
    )

    rawset(
        u251,
        "GetCurrentKeyValue",
        function(a1_2) -- Line: 573; upvalues: a1 (val), u275 (val), a3 (val)
            local Shift = a1:GetShift()
            local Caps = a1:GetCaps()

            if not u275 then
                if Shift then
                    return a3[1]
                end

                return a3[#a3]
            end

            if Caps and Shift then
                return string.lower(a3[#a3])
            end

            if not Caps and not Shift then
                return string.lower(a3[#a3])
            end

            return a3[1]
        end
    )

    rawset(
        u251,
        "ContainsPoint",
        function(a1, a2, a3) -- Line: 593; upvalues: u66 (val), u122 (ref)
            local AbsolutePosition = u66.AbsolutePosition
            local v1 = u66.AbsolutePosition + u66.AbsoluteSize
            local v2 = if not (AbsolutePosition.X <= a2) then
                false
            else
                if not (a2 <= v1.X) then
                    false
                else
                    if not (AbsolutePosition.Y <= a3) then false else not not (a3 <= v1.Y)

            if not v2 then
                v2 = u122

                if v2 then
                    local v3 = u122
                    local AbsolutePosition_2 = v3.AbsolutePosition
                    v1 = v3.AbsolutePosition + v3.AbsoluteSize

                    if AbsolutePosition_2.X <= a2
                        and a2 <= v1.X
                        and AbsolutePosition_2.Y <= a3
                        and a3 <= v1.Y then
                        return true
                    end

                    v2 = false
                end
            end

            return v2
        end
    )

    rawset(
        u251,
        "Update",
        function(a1) -- Line: 597; upvalues: update (val)
            update()
        end
    )

    rawset(
        u251,
        "GetInstance",
        function(a1) -- Line: 600; upvalues: u26 (val)
            return u26
        end
    )

    u26.MouseButton1Down:connect(function() -- Line: 604; upvalues: u251 (val)
        u251:OnDown()
    end)

    u26.MouseButton1Up:connect(function() -- Line: 605; upvalues: u251 (val)
        u251:OnUp()
    end)

    u26.SelectionGained:connect(function() -- Line: 606; upvalues: u367 (val), u26 (val), u251 (val)
        u367[u26] = true
        u251:OnEnter()
    end)

    u26.SelectionLost:connect(function() -- Line: 607; upvalues: u367 (val), u26 (val), u251 (val)
        u367[u26] = nil
        u251:OnLeave()
    end)

    if u122 then
        u122.MouseButton1Down:connect(function() -- Line: 613; upvalues: u251 (val)
            u251:OnDown()
        end)

        u122.MouseButton1Up:connect(function() -- Line: 614; upvalues: u251 (val)
            u251:OnUp()
        end)

        u122.SelectionGained:connect(function() -- Line: 615; upvalues: u367 (val), u122 (ref), u251 (val)
            u367[u122] = true
            u251:OnEnter()
        end)

        u122.SelectionLost:connect(function() -- Line: 619; upvalues: u367 (val), u122 (ref), u251 (val)
            u367[u122] = nil
            u251:OnLeave()
        end)
    end

    update()

    return u251
end

local function CreateBaseVoiceState() -- Line: 630
    return {
        Name = "Base",
        TransitionFrom = function(a1) -- Line: 634
        end,
        TransitionTo = function(a1) -- Line: 636
        end,
    }
end

local function CreateListeningVoiceState() -- Line: 642; upvalues: CreateBaseVoiceState (val), SoundService (val)
    local v1 = CreateBaseVoiceState()
    v1.Name = "Listening"

    function v1.TransitionTo(a1) -- Line: 647; upvalues: SoundService (upval)
        pcall(function() -- Line: 648; upvalues: SoundService (upval)
            SoundService:BeginRecording()
        end)
    end

    return v1
end

local function CreateProcessingVoiceState() -- Line: 654; upvalues: CreateBaseVoiceState (val), SoundService (val)
    local v1 = CreateBaseVoiceState()
    v1.Name = "Processing"
    local u3 = false
    local u4 = nil

    function v1.TransitionTo(a1) -- Line: 662; upvalues: u4 (ref), SoundService (upval), u3 (ref)
        coroutine.wrap(function() -- Line: 663; upvalues: u4 (upval), SoundService (upval), u3 (upval)
            pcall(function() -- Line: 664; upvalues: u4 (upval), SoundService (upval)
                u4 = SoundService:EndRecording()
            end)

            u3 = true
        end)()
    end

    function v1.GetResultAsync(a1) -- Line: 669; upvalues: u3 (ref), u4 (ref)
        while not u3 do
            wait()
        end

        return u4
    end

    return v1
end

local function CreateWaitingVoiceState() -- Line: 679; upvalues: CreateBaseVoiceState (val)
    local v1 = CreateBaseVoiceState()
    v1.Name = "Waiting"

    return v1
end

local u173 = {Listening = {Processing = true}, Processing = {Waiting = true}, Waiting = {Listening = true}}
local u177 = {}
local v1 = CreateBaseVoiceState()
v1.Name = "Waiting"
u177.CurrentState = v1
local BindableEvent = Instance.new("BindableEvent")

function u177:TransitionState(a2) -- Line: 695; upvalues: u173 (val), BindableEvent (val)
    if not u173[self.CurrentState.Name][a2.Name] then
        return false
    end

    self.CurrentState:TransitionFrom()

    self.CurrentState = a2
    self.CurrentState:TransitionTo()
    BindableEvent:Fire(self.CurrentState)

    return true
end

function u177:GetCurrentState() -- Line: 707
    return self.CurrentState
end

u177.StateTransitionedEvent = BindableEvent.Event

local function ConstructKeyboardUI(a1)
    -- Line: 716
    -- upvalues: CorePackages (val), Create (val), u79 (val), CreateVRButton (val), u64 (val), u84 (val)
    -- upvalues: RunService (val), ExtendedInstance (val), TextService (val), u177 (val), CreateBaseVoiceState (val)
    -- upvalues: SoundService (val), ContextActionService (val), CreateKeyboardKey (val), u93 (val)
    local h, h2, new_2, new_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, w, w2, x2, y2
    local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
    local Keyboard = Panel3D.Get("Keyboard")

    Keyboard:SetVisible(false)

    local v10 = {}
    local u996 = Create("Frame")({
        Name = "VirtualKeyboard",
        BackgroundTransparency = 1,
        Active = true,
        Visible = false,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
    })
    local v11 = Create("ImageLabel")({
        Name = "TextEntryBackground",
        Image = "",
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.new(0.5, 0, 0.125, 0),
        Position = UDim2.new(0.25, 0, 0, 0),
        BackgroundColor3 = Color3.new(0.12156862745098039, 0.12156862745098039, 0.12156862745098039),
        Parent = u996,
    })
    local v12 = Create("Frame")({
        Name = "TextfieldBackground",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Visible = true,
        Position = UDim2.new(0, 2, 0, 2),
        Size = UDim2.new(1, -4, 1, -4),
        BackgroundColor3 = Color3.new(0.8196078431372549, 0.8470588235294118, 0.8666666666666667),
        Parent = v11,
    })
    local u997 = Create("TextButton")({
        Name = "TextEntryField",
        Text = "",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 4, 0, 4),
        Size = UDim2.new(1, -8, 1, -8),
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size60,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v12,
    })
    local u114 = Create("Frame")({
        Name = "TextfieldCursor",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Visible = true,
        ZIndex = 2,
        Size = UDim2.new(0, 5, 0.9, 0),
        Position = UDim2.new(0, 0, 0.05, 0),
        BackgroundColor3 = u79,
        Parent = u997,
    })
    local v13 = Create("ImageButton")({
        Name = "CloseButton",
        Image = "rbxasset://textures/ui/Keyboard/close_button_background.png",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Size = UDim2.new(0.075, -10, 0.198, -10),
        Position = UDim2.new(0, -5, 0, -35),
        Parent = u996,
    })
    v13.SelectionImageObject = Create("ImageLabel")({
        Name = "Selection",
        Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png",
        BackgroundTransparency = 1,
        Size = UDim2.new(0.9, 0, 0.9, 0),
        Position = UDim2.new(0.05, 0, 0.05, 0),
    })

    Create("ImageLabel")({
        Name = "Icon",
        Image = "rbxasset://textures/ui/Keyboard/close_button_icon.png",
        BackgroundTransparency = 1,
        Size = UDim2.new(0.5, 0, 0.5, 0),
        Position = UDim2.new(0.25, 0, 0.25, 0),
        Parent = v13,
    })

    local v14 = CreateVRButton(v13)
    table.insert(v10, v14)

    local u189 = Create("Frame")({
        Name = "VoiceRecognitionContainer",
        BackgroundTransparency = 1,
        Active = true,
        Visible = false,
        Size = UDim2.new(1, 0, 0.85, 0),
        Position = UDim2.new(0, 0, 0.15, 0),
        Parent = u996,
    })
    local v15 = Create("Frame")({
        Name = "voiceRecognitionBackground1",
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Active = true,
        Size = UDim2.new(1, 0, 0.75, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = u64,
        Parent = u189,
    }):Clone()
    v15.Size = UDim2.new(0.8, 0, 0.25, 0)
    v15.Position = UDim2.new(0, 0, 0.75, 0)
    v15.Parent = u189
    local v16 = CreateVRButton(
        Create("TextButton")({
            Name = "DoneButton",
            Text = "Done",
            BackgroundTransparency = 0,
            AutoButtonColor = false,
            BorderSizePixel = 0,
            Size = UDim2.new(0.2, -5, 0.25, -5),
            Position = UDim2.new(0.8, 5, 0.75, 5),
            BackgroundColor3 = u79,
            Font = Enum.Font.SourceSansBold,
            FontSize = Enum.FontSize.Size96,
            TextColor3 = u84,
            Parent = u189,
        })
    )

    table.insert(v10, v16)

    local u1000 = Create("TextLabel")({
        Name = "VoiceProcessingStatus",
        Text = "",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.33, 0),
        Font = Enum.Font.SourceSansBold,
        FontSize = Enum.FontSize.Size96,
        TextColor3 = u84,
        Parent = u189,
    })
    local u1001 = (function() -- Line: 873; upvalues: Create (upval), u84 (upval), RunService (upval)
        local v1 = {}
        local u1 = {}
        local v2 = Create("Frame")({
            Name = "VoiceVisualizerContainer",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
        })
        v1.Container = v2

        for i = 1, 50 do
            table.insert(
                u1,
                (Create("Frame")({
                    Name = "Bar",
                    BackgroundTransparency = 0,
                    Size = UDim2.new(0.02, -4, 1, 0),
                    Position = UDim2.new(i / 50, 0, 0, 0),
                    BackgroundColor3 = u84,
                    Parent = v2,
                }))
            )
        end

        function v1.StartAnimation(a1) -- Line: 903; upvalues: RunService (upval), u1 (val)
            RunService:UnbindFromRenderStep("VoiceVisualizerWidget")

            RunService:BindToRenderStep(
                "VoiceVisualizerWidget",
                Enum.RenderPriority.First.Value,
                function() -- Line: 906; upvalues: u1 (upval)
                    local new, v1, v2, v3

                    for k, v in pairs(u1) do
                        v1 = (((math.abs((math.sin(tick() * 2.5 + k * 0.5026548245743669))))
                            + math.abs((math.cos(tick() * 2.5 + k * 0.5026548245743669))))
                            / 2
                            - 0.3)
                            * 1.4285714285714286
                        v.Size = UDim2.new(0.02, -4, v1, 0)
                        new = UDim2.new
                        v2 = k / 50
                        v3 = (1 - v1) / 2
                        v.Position = new(v2, 0, v3, 0)
                    end
                end
            )
        end

        function v1.StopAnimation(a1) -- Line: 917; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("VoiceVisualizerWidget")
        end

        return v1
    end)()
    u1001.Container.Parent = u189
    u1001.Container.Size = UDim2.new(0.5, 0, 0.4, 0)
    u1001.Container.Position = UDim2.new(0.25, 0, 0.4, 0)
    local u788 = ExtendedInstance(u996)
    local u1002 = nil
    local u1003 = {}
    local u293 = false
    local u294 = false
    local u1004 = 0
    local BindableEvent = Instance.new("BindableEvent")
    local BindableEvent_2 = Instance.new("BindableEvent")
    local u302 = false

    local function SetTextFieldCursorPosition(a1)
        -- Line: 943
        -- upvalues: u1004 (ref), u997 (val), TextService (upval), u114 (val)
        u1004 = Clamp(0, #u997.Text, a1)

        if not u997.TextFits then
            u1004 = #u997.Text
        end

        local v1 = string.sub(u997.Text, 1, u1004)
        local v2 = string.match(u997.FontSize.Name, "%d+")
        u114.Position = UDim2.new(0, (TextService:GetTextSize(v1, v2 and tostring(v2) or 12, u997.Font, u997.AbsoluteSize)).x, u114.Position.Y.Scale, u114.Position.Y.Offset)
    end

    local function UpdateTextEntryFieldText(a1)
        -- Line: 957
        -- upvalues: u997 (val), SetTextFieldCursorPosition (val), u1004 (ref)
        u997:SetTextFromInput(a1)
        SetTextFieldCursorPosition(u1004)
    end

    local u1006 = ""

    local function getBufferText() -- Line: 963; upvalues: u1002 (ref), u1006 (ref)
        if u1002 and u1002.TextBox then
            return u1002.TextBox.Text
        end

        return u1006
    end

    local function setBufferText(a1)
        -- Line: 969
        -- upvalues: u1002 (ref), u1006 (ref), u997 (val), SetTextFieldCursorPosition (val), u1004 (ref)
        if u1002 and u1002.TextBox then
            u1002.TextBox.Text = a1
            return
        end

        if u1006 ~= a1 then
            u997:SetTextFromInput(a1)
            SetTextFieldCursorPosition(u1004)
        end
    end

    local function calculateTextCursorPosition(a1, a2) -- Line: 978; upvalues: u997 (val), TextService (upval)
        local v1, v2, v3
        local v4 = a1 - u997.AbsolutePosition.x
        local v5 = a2 - u997.AbsolutePosition.y
        local v6 = #u997.Text

        for i = 1, v6 do
            v2 = TextService
            v3 = string.sub(u997.Text, 1, i)
            v1 = string.match(u997.FontSize.Name, "%d+")

            if v4
                < v2:GetTextSize(v3, v1 and tostring(v1) or 12, u997.Font, u997.AbsoluteSize).x then
                return i - 1
            end
        end

        return #u997.Text
    end

    local u309 = nil
    local Event = BindableEvent.Event

    rawset(u788, "OpenedEvent", Event)

    local Event_2 = BindableEvent_2.Event
    rawset(u788, "ClosedEvent", Event_2)

    rawset(
        u788,
        "GetCurrentKeyset",
        function(a1) -- Line: 1001; upvalues: u1003 (val), u309 (ref)
            return u1003[u309]
        end
    )

    rawset(
        u788,
        "SetCurrentKeyset",
        function(a1, a2) -- Line: 1005; upvalues: u309 (ref), u1003 (val)
            if a2 ~= u309 and u1003[a2] ~= nil then
                if u1003[u309] and u1003[u309].container then
                    u1003[u309].container.Visible = false
                end

                u309 = a2

                if u1003[u309] and u1003[u309].container then
                    u1003[u309].container.Visible = true
                end
            end
        end
    )

    rawset(
        u788,
        "SetVoiceMode",
        function(a1, a2)
            -- Line: 1019
            -- upvalues: u189 (val), u177 (upval), CreateBaseVoiceState (upval), SoundService (upval)
            local v1 = false
            local CurrentKeyset = a1:GetCurrentKeyset()

            if CurrentKeyset and CurrentKeyset.container then
                CurrentKeyset.container.Visible = not v1
            end

            u189.Visible = v1

            if v1 then
                local v2 = u177
                local v3 = CreateBaseVoiceState()
                v3.Name = "Listening"

                function v3.TransitionTo(a1) -- Line: 647; upvalues: SoundService (upval)
                    pcall(function() -- Line: 648; upvalues: SoundService (upval)
                        SoundService:BeginRecording()
                    end)
                end

                v2:TransitionState(v3)
            end
        end
    )

    rawset(
        u788,
        "GetCaps",
        function(a1) -- Line: 1035; upvalues: u293 (ref)
            return u293
        end
    )

    rawset(
        u788,
        "SetCaps",
        function(a1, a2) -- Line: 1039; upvalues: u293 (ref)
            u293 = a2

            for k, v in pairs(a1:GetCurrentKeyset().keys) do
                v:Update()
            end
        end
    )

    rawset(
        u788,
        "GetShift",
        function(a1) -- Line: 1046; upvalues: u294 (ref)
            return u294
        end
    )

    rawset(
        u788,
        "SetShift",
        function(a1, a2) -- Line: 1050; upvalues: u294 (ref)
            u294 = a2

            for k, v in pairs(a1:GetCurrentKeyset().keys) do
                v:Update()
            end
        end
    )

    local u355 = false
    local u356 = nil
    local u357 = nil
    local u358 = nil

    local function disconnectKeyboardEvents() -- Line: 1063; upvalues: u356 (ref), u357 (ref), u358 (ref)
        if u356 then
            u356:disconnect()
        end

        u356 = nil

        if u357 then
            u357:disconnect()
        end

        u357 = nil

        if u358 then
            u358:disconnect()
        end

        u358 = nil
    end

    rawset(
        u788,
        "Open",
        function(a1, a2)
            -- Line: 1072
            -- upvalues: u302 (ref), u1002 (ref), u996 (val), Keyboard (val), u356 (ref), u357 (ref), u358 (ref)
            -- upvalues: u997 (val), SetTextFieldCursorPosition (val), u1004 (ref), u355 (ref), u1006 (ref)
            -- upvalues: Panel3D (val), ContextActionService (upval), u309 (ref), u1003 (val), BindableEvent (val)
            if u302 then
                return
            end

            u302 = true
            u1002 = a2

            a1:SetCurrentKeyset(1)
            a1:SetVoiceMode(false)

            u996.Visible = true
            Keyboard:ResizeStuds(5.9, 2.25, 320)

            local v1 = CFrame.new()

            if u356 then
                u356:disconnect()
            end

            u356 = nil

            if u357 then
                u357:disconnect()
            end

            u357 = nil

            if u358 then
                u358:disconnect()
            end

            u358 = nil

            if a2.TextBox then
                u356 = a2.TextBox.Changed:connect(function(a1)
                    -- Line: 1088
                    -- upvalues: a2 (val), u997 (upval), SetTextFieldCursorPosition (upval), u1004 (upval)
                    if a1 == "Text" then
                        local Text = a2.TextBox.Text
                        u997:SetTextFromInput(Text)
                        SetTextFieldCursorPosition(u1004)
                    end
                end)
                u357 = a2.TextBox.FocusLost:connect(function(a1_2) -- Line: 1093; upvalues: u355 (upval), a1 (val)
                    if not u355 then
                        a1:Close(a1_2)
                    end
                end)

                if not a2.TextBox.ClearTextOnFocus then
                    local Text = a2.TextBox.Text
                    u997:SetTextFromInput(Text)
                    SetTextFieldCursorPosition(u1004)
                elseif not u1002 then
                    if u1006 ~= "" then
                        u1006 = ""
                        u997:SetTextFromInput(u1006)
                        SetTextFieldCursorPosition(u1004)
                    end
                elseif u1002.TextBox then
                    u1002.TextBox.Text = ""
                elseif u1006 ~= "" then
                    u1006 = ""
                    u997:SetTextFromInput(u1006)
                    SetTextFieldCursorPosition(u1004)
                end

                local u94 = Panel3D.FindContainerOf(a2.TextBox)

                if not u94 then
                    v1 = Panel3D.GetHeadLookXZ(true) * CFrame.Angles(0.39269908169872414, 0, 0)
                        * CFrame.new(0, -1, -5)
                else
                    u358 = Panel3D.OnPanelClosed.Event:connect(function(a1_2)
                        -- Line: 1107
                        -- upvalues: u94 (val), a1 (val)
                        if a1_2 == u94.name then
                            a1:Close(false)
                        end
                    end)
                    local v2 = a2.TextBox.AbsolutePosition
                        + (Vector2.new(0.5, 1)) * a2.TextBox.AbsoluteSize
                    v1 = u94:GetCFrameInCameraSpace()
                        * CFrame.new(u94:GetGuiPositionInPanelSpace(v2))
                        * CFrame.new(0, -Keyboard.height * 0.65, 0.5)
                        * CFrame.Angles(-0.39269908169872414, 0, 0)
                end
            elseif not u1002 then
                if u1006 ~= "" then
                    u1006 = ""
                    u997:SetTextFromInput(u1006)
                    SetTextFieldCursorPosition(u1004)
                end
            elseif u1002.TextBox then
                u1002.TextBox.Text = ""
            elseif u1006 ~= "" then
                u1006 = ""
                u997:SetTextFromInput(u1006)
                SetTextFieldCursorPosition(u1004)
            end

            local v3 = ContextActionService
            local ButtonL1 = Enum.KeyCode.ButtonL1
            local ButtonR1 = Enum.KeyCode.ButtonR1
            local ButtonL2 = Enum.KeyCode.ButtonL2
            local ButtonL3 = Enum.KeyCode.ButtonL3
            local ButtonX = Enum.KeyCode.ButtonX
            local ButtonY = Enum.KeyCode.ButtonY
            local ButtonR2 = Enum.KeyCode.ButtonR2
            local ButtonB = Enum.KeyCode.ButtonB

            v3:BindCoreAction(
                "VirtualKeyboardControllerInput",
                function(a1_2, a2, a3)
                    -- Line: 1125
                    -- upvalues: SetTextFieldCursorPosition (upval), u1004 (upval), a1 (val), u309 (upval)
                    -- upvalues: u1003 (upval)
                    if a2 == Enum.UserInputState.End then
                        if a3.KeyCode == Enum.KeyCode.ButtonL1 then
                            SetTextFieldCursorPosition(u1004 - 1)
                            return
                        end

                        if a3.KeyCode == Enum.KeyCode.ButtonR1 then
                            SetTextFieldCursorPosition(u1004 + 1)
                            return
                        end

                        if a3.KeyCode == Enum.KeyCode.ButtonX then
                            a1:BackspaceAtCursor()
                            return
                        end

                        if a3.KeyCode == Enum.KeyCode.ButtonY then
                            a1:SubmitCharacter(" ", false)
                            return
                        end

                        if a3.KeyCode ~= Enum.KeyCode.ButtonL2 then
                            if a3.KeyCode == Enum.KeyCode.ButtonL3 then
                                a1:SetCaps(not (a1:GetCaps()))
                                return
                            end

                            if a3.KeyCode == Enum.KeyCode.ButtonB then
                                a1:Close(false)
                            end
                        elseif u309 then
                            a1:SetCurrentKeyset(u309 % #u1003 + 1)
                        end
                    end
                end,
                false,
                ButtonL1,
                ButtonR1,
                ButtonL2,
                ButtonL3,
                ButtonX,
                ButtonY,
                ButtonR2,
                ButtonB
            )

            a1.Parent = Keyboard:GetGUI()
            Keyboard:SetType(
                Panel3D.Type.Fixed,
                {CFrame = v1}
            )

            Keyboard:SetCanFade(false)
            Keyboard:SetVisible(true, true)
            Keyboard:ForceShowUntilLookedAt()

            function Keyboard.OnUpdate(a1) -- Line: 1157
            end

            BindableEvent:Fire()
        end
    )

    rawset(
        u788,
        "Close",
        function(a1, a2)
            -- Line: 1163
            -- upvalues: u302 (ref), u356 (ref), u357 (ref), u358 (ref), ContextActionService (upval), Keyboard (val)
            -- upvalues: u996 (val), Panel3D (val), BindableEvent_2 (val)
            if not u302 then
                return
            end

            u302 = false

            if u356 then
                u356:disconnect()
            end

            u356 = nil

            if u357 then
                u357:disconnect()
            end

            u357 = nil

            if u358 then
                u358:disconnect()
            end

            u358 = nil
            ContextActionService:UnbindCoreAction("VirtualKeyboardControllerInput")
            Keyboard:OnMouseLeave()
            Keyboard:SetVisible(false, true)

            u996.Visible = false
            Panel3D.Get("Topbar3D"):SetVisible(true)
            a1:SubmitText(a2 == true, false)
            BindableEvent_2:Fire()
        end
    )

    rawset(
        u788,
        "SubmitText",
        function(a1, a2, a3)
            -- Line: 1183
            -- upvalues: u1002 (ref), u1006 (ref), Panel3D (val), Keyboard (val), u355 (ref)
            local TextBox = u1002 and u1002.TextBox

            if TextBox then
                if a2 then
                    TextBox.Text = if not u1002 then
                        u1006
                    else
                        if not u1002.TextBox then u1006 else u1002.TextBox.Text
                end

                local v1 = Panel3D.FindContainerOf(TextBox)
                local v2 = a3 and v1 and v1.linkedTo == Keyboard

                if v2 then
                    u355 = true
                end

                TextBox:ReleaseFocus(a2)

                if v2 then
                    TextBox:CaptureFocus()

                    u355 = false
                end
            end
        end
    )

    rawset(
        u788,
        "GetCurrentOptions",
        function(a1) -- Line: 1206; upvalues: u1002 (ref)
            return u1002
        end
    )

    rawset(
        u788,
        "BackspaceAtCursor",
        function(a1)
            -- Line: 1210
            -- upvalues: u1004 (ref), u1002 (ref), u1006 (ref), u997 (val), SetTextFieldCursorPosition (val)
            if u1004 >= 1 then
                local Text
                local v1 = (string.sub(if not u1002 then u1006 else if not u1002.TextBox then u1006 else u1002.TextBox.Text, 1, u1004 - 1))
                    .. string.sub(Text, u1004 + 1, #Text)

                if not u1002 then
                    if u1006 ~= v1 then
                        u997:SetTextFromInput(v1)
                        SetTextFieldCursorPosition(u1004)
                    end
                elseif u1002.TextBox then
                    u1002.TextBox.Text = v1
                elseif u1006 ~= v1 then
                    u997:SetTextFromInput(v1)
                    SetTextFieldCursorPosition(u1004)
                end

                SetTextFieldCursorPosition(u1004 - 1)
            end
        end
    )

    rawset(
        u788,
        "SubmitCharacter",
        function(a1, a2, a3)
            -- Line: 1220
            -- upvalues: u1002 (ref), u1006 (ref), u1004 (ref), u997 (val), SetTextFieldCursorPosition (val)
            local Text
            local v1 = u1004
            local v2 = (string.sub(if not u1002 then u1006 else if not u1002.TextBox then u1006 else u1002.TextBox.Text, 1, v1))
                .. a2 .. string.sub(Text, u1004 + 1, #Text)

            if not u1002 then
                if u1006 ~= v2 then
                    u997:SetTextFromInput(v2)
                    SetTextFieldCursorPosition(u1004)
                end
            elseif u1002.TextBox then
                u1002.TextBox.Text = v2
            elseif u1006 ~= v2 then
                u997:SetTextFromInput(v2)
                SetTextFieldCursorPosition(u1004)
            end

            SetTextFieldCursorPosition(u1004 + #a2)

            if a3 and a1:GetShift() then
                a1:SetShift(false)
            end
        end
    )

    for k, v in pairs(a1) do
        v1 = {}
        v2 = Create("Frame")({
            Name = "KeyboardSizeConstrainer",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, -20),
            Position = UDim2.new(0, 0, 0, 20),
            Parent = u996,
        })
        v3 = 0
        v4 = 0
        v5 = 0

        for k2, i in pairs(v) do
            v6 = 0
            w = 1
            h = 1
            w2 = nil
            h2 = nil
            x2 = nil
            y2 = nil

            for k3, j in pairs(i) do
                if type(j) == "table" then
                    if j.w then
                        w = j.w
                    end

                    if j.h then
                        h = j.h
                    end

                    if j.x then
                        v6 = v6 + j.x
                    end

                    if j.y then
                        v5 = v5 + j.y
                    end

                    if j.x2 then
                        x2 = j.x2
                    end

                    if j.y2 then
                        y2 = j.y2
                    end

                    if j.w2 then
                        w2 = j.w2
                    end

                    if j.h2 then
                        h2 = j.h2
                    end
                elseif type(j) == "string" then
                    if j == "" then
                        j = " "
                    end

                    v9 = {}

                    for k4 in string.gmatch(j, "([^\n]+)") do
                        table.insert(v9, k4)
                    end

                    table.insert(
                        v1,
                        (CreateKeyboardKey(
                            u788,
                            {
                                x = v6,
                                y = v5,
                                width = w,
                                height = h,
                                x2 = x2,
                                y2 = y2,
                                width2 = w2,
                                height2 = h2,
                            },
                            v9
                        ))
                    )

                    v6 = v6 + w
                    v3 = math.max(v3, v6)
                    v4 = math.max(v4, v5 + h)
                    w = 1
                    h = 1
                    w2 = nil
                    h2 = nil
                    x2 = nil
                    y2 = nil
                end
            end

            v5 = v5 + 1
        end

        for k5, n in pairs(v1) do
            new_2 = UDim2.new
            v7 = n.Position.X.Scale / v3
            v8 = n.Position.Y.Scale / v4
            n.Position = new_2(v7, 0, v8, 0)
            new_3 = UDim2.new
            v7 = n.Size.X.Scale / v3
            v8 = n.Size.Y.Scale / v4
            n.Size = new_3(v7, 0, v8, 0)
            n.Parent = v2
        end

        v2.SizeConstraint = Enum.SizeConstraint.RelativeXX
        v2.Size = UDim2.new(1, 0, -v4 / v3, 0)
        v2.Position = UDim2.new(0, 0, 1, 0)
        v2.Visible = false

        table.insert(
            u1003,
            {keys = v1, container = v2}
        )
    end

    u788:SetCurrentKeyset(1)

    u997.MouseButton1Click:connect(function()
        -- Line: 1301
        -- upvalues: SetTextFieldCursorPosition (val), calculateTextCursorPosition (val), Keyboard (val)
        SetTextFieldCursorPosition((calculateTextCursorPosition(Keyboard.lookAtPixel.X, Keyboard.lookAtPixel.Y)))
    end)

    v14.MouseButton1Click:connect(function() -- Line: 1305; upvalues: u788 (val)
        u788:Close(false)
    end)

    v16.MouseButton1Click:connect(function()
        -- Line: 1309
        -- upvalues: u177 (upval), CreateBaseVoiceState (upval), SoundService (upval)
        if u177:GetCurrentState().Name == "Listening" then
            local v1 = u177
            local v2 = CreateBaseVoiceState()
            v2.Name = "Processing"
            local u9 = false
            local u10 = nil

            function v2.TransitionTo(a1) -- Line: 662; upvalues: u10 (ref), SoundService (upval), u9 (ref)
                coroutine.wrap(function() -- Line: 663; upvalues: u10 (upval), SoundService (upval), u9 (upval)
                    pcall(function() -- Line: 664; upvalues: u10 (upval), SoundService (upval)
                        u10 = SoundService:EndRecording()
                    end)

                    u9 = true
                end)()
            end

            function v2.GetResultAsync(a1) -- Line: 669; upvalues: u9 (ref), u10 (ref)
                while not u9 do
                    wait()
                end

                return u10
            end

            v1:TransitionState(v2)
        end
    end)

    local function onVoiceProcessingStateChanged(a1)
        -- Line: 1315
        -- upvalues: u1000 (val), u1001 (val), u93 (upval), u1002 (ref), u1006 (ref), u997 (val)
        -- upvalues: SetTextFieldCursorPosition (val), u1004 (ref), u177 (upval), CreateBaseVoiceState (upval)
        -- upvalues: u788 (val)
        if a1.Name == "Listening" then
            u1000.Text = "Listening..."
        elseif a1.Name == "Processing" then
            u1000.Text = "Processing..."
        elseif a1.Name == "Waiting" then
            u1000.Text = "Done"
        end

        if a1.Name == "Processing" then
            coroutine.wrap(function()
                -- Line: 1326
                -- upvalues: u1001 (upval), a1 (val), u93 (upval), u1002 (upval), u1006 (upval), u997 (upval)
                -- upvalues: SetTextFieldCursorPosition (upval), u1004 (upval), u1000 (upval), u177 (upval)
                -- upvalues: CreateBaseVoiceState (upval)
                u1001:StopAnimation()

                local ResultAsync = a1:GetResultAsync()

                if not ResultAsync or ResultAsync.Status ~= u93.ASR_STATUS_OK then
                    u1000.Text = "An error occurred, please try again."
                    wait(2)
                else
                    local Response = ResultAsync.Response

                    if not u1002 then
                        if u1006 ~= Response then
                            u997:SetTextFromInput(Response)
                            SetTextFieldCursorPosition(u1004)
                        end
                    elseif u1002.TextBox then
                        u1002.TextBox.Text = Response
                    elseif u1006 ~= Response then
                        u997:SetTextFromInput(Response)
                        SetTextFieldCursorPosition(u1004)
                    end
                end

                local v1 = u177
                local v2 = CreateBaseVoiceState()
                v2.Name = "Waiting"

                v1:TransitionState(v2)
            end)()
            return
        end

        if a1.Name == "Listening" then
            u1001:StartAnimation()
            return
        end

        if a1.Name == "Waiting" then
            u788:SetVoiceMode(false)
        end
    end

    u177.StateTransitionedEvent:connect(onVoiceProcessingStateChanged)
    onVoiceProcessingStateChanged(u177:GetCurrentState())

    return u788
end

local u219 = nil

local function GetKeyboard() -- Line: 1352; upvalues: u219 (ref), ConstructKeyboardUI (val), u88 (val), u92 (val)
    if u219 == nil then
        u219 = ConstructKeyboardUI({u88, u92})
    end

    return u219
end

local v2 = {
    CreateVirtualKeyboardOptions = function(a1, a2) -- Line: 1363
        return {TextBox = a2}
    end,
    ShowVirtualKeyboard = function(a1, a2) -- Line: 1372
    end,
    CloseVirtualKeyboard = function(a1) -- Line: 1378
    end,
}

if u219 == nil then
    u219 = ConstructKeyboardUI({u88, u92})
end

v2.OpenedEvent = u219.OpenedEvent

if u219 == nil then
    u219 = ConstructKeyboardUI({u88, u92})
end

v2.ClosedEvent = u219.ClosedEvent

return v2