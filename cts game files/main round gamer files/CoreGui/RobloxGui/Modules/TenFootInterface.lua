-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TenFootInterface
-- Decompile time: 11.75 ms

local u4 = Color3.new(0.10588235294117647, 0.9882352941176471, 0.4196078431372549)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local u37 = (require(CorePackages.Workspace.Packages.AppCommonLib)).isTenFootInterface()

local function CreateModule() -- Line: 30; upvalues: Create (val), RobloxGui (val), u4 (val), Players (val)
    local u0 = {Container = nil}
    local u2 = {}
    local BindableEvent = Instance.new("BindableEvent")
    local BindableEvent_2 = Instance.new("BindableEvent")

    local function createContainer() -- Line: 39; upvalues: u0 (val), Create (upval), RobloxGui (upval)
        if not u0.Container then
            u0.Container = Create("ImageButton")({
                Name = "TopRightContainer",
                AutoButtonColor = false,
                Image = "",
                Active = false,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 350, 0, 100),
                Position = UDim2.new(1, -415, 0, 10),
                Parent = RobloxGui,
            })
        end
    end

    function removeFromDisplayStack(a1) -- Line: 55; upvalues: u2 (val), BindableEvent (val)
        local v1
        local v2 = nil
        local v3 = #u2

        for i = 1, v3 do
            if u2[i] == a1 then
                v2 = i + 1
                break
            end
        end

        v3 = a1
        local v4 = #u2

        for j = v2, v4 do
            v1 = u2[j]
            v1.Position = UDim2.new(v1.Position.X.Scale, v1.Position.X.Offset, v1.Position.Y.Scale, v3.AbsolutePosition.Y)
            v3 = v1
        end

        BindableEvent:Fire()
    end

    function addBackToDisplayStack(a1) -- Line: 75; upvalues: u2 (val), BindableEvent (val)
        local v1
        local v2 = 0
        local v3 = #u2

        for i = 1, v3 do
            if u2[i] == a1 then
                v2 = i + 1
                break
            end
        end

        v3 = a1
        local v4 = #u2

        for j = v2, v4 do
            v1 = u2[j]
            v1.Position = UDim2.new(v1.Position.X.Scale, v1.Position.X.Offset, v1.Position.Y.Scale, v3.AbsolutePosition.Y + v3.AbsoluteSize.Y + 4)
            v3 = v1
        end

        BindableEvent:Fire()
    end

    function addToDisplayStack(self)
        -- Line: 96
        -- upvalues: u2 (val), createContainer (val), u0 (val), BindableEvent (val)
        local v1 = nil

        if #u2 > 0 then
            v1 = u2[#u2]
        end

        u2[#u2 + 1] = self
        local v2 = 0

        if v1 then
            v2 = v1.AbsolutePosition.Y + v1.AbsoluteSize.Y + 4
        end

        self.Position = UDim2.new(self.Position.X.Scale, self.Position.X.Offset, self.Position.Y.Scale, v2)
        createContainer()

        self.Parent = u0.Container
        self.Changed:connect(function(a1) -- Line: 114; upvalues: self (val)
            if a1 == "Visible" then
                if not self.Visible then
                    removeFromDisplayStack(self)
                    return
                end

                addBackToDisplayStack(self)
            end
        end)

        BindableEvent:Fire()
    end

    function u0.CreateHealthBar(a1)
        -- Line: 126
        -- upvalues: u0 (val), Create (upval), u4 (upval), createContainer (val), BindableEvent_2 (val)
        u0.HealthContainer = Create("Frame")({
            Name = "HealthContainer",
            BorderSizePixel = 0,
            BackgroundTransparency = 0.5,
            Size = UDim2.new(1, -86, 0, 50),
            Position = UDim2.new(0, 92, 0, 0),
            BackgroundColor3 = Color3.new(0, 0, 0),
        })
        local v1 = Create("Frame")({
            Name = "HealthFillHolder",
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -10, 1, -10),
            Position = UDim2.new(0, 5, 0, 5),
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = u0.HealthContainer,
        })
        local v2 = Create("Frame")({
            Name = "HealthFill",
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = u4,
            Parent = v1,
        })

        Create("TextLabel")({
            Name = "HealthText",
            BackgroundTransparency = 0.5,
            Text = "Health",
            BorderSizePixel = 0,
            Size = UDim2.new(0, 98, 0, 50),
            Position = UDim2.new(0, -100, 0, 0),
            BackgroundColor3 = Color3.new(0, 0, 0),
            Font = Enum.Font.SourceSans,
            FontSize = Enum.FontSize.Size36,
            TextColor3 = Color3.new(1, 1, 1),
            Parent = u0.HealthContainer,
        })

        local v3 = Create("TextLabel")({Visible = false})
        local v4 = Create("TextLabel")({Visible = false})

        addToDisplayStack(u0.HealthContainer)
        createContainer()

        u0.HealthContainer.Changed:connect(function() -- Line: 181; upvalues: BindableEvent_2 (upval)
            BindableEvent_2:Fire()
        end)

        return u0.Container, v3, u0.HealthContainer, v2, v4
    end

    function u0.CreateAccountType(a1, a2) -- Line: 188; upvalues: u0 (val), Create (upval), RobloxGui (upval)
        u0.AccountTypeContainer = Create("Frame")({
            Name = "AccountTypeContainer",
            BorderSizePixel = 0,
            BackgroundTransparency = 0.5,
            Size = UDim2.new(0, 50, 0, 50),
            Position = UDim2.new(1, -55, 0, 10),
            BackgroundColor3 = Color3.new(0, 0, 0),
            Parent = RobloxGui,
        })
        Create("TextLabel")({
            Name = "AccountTypeText",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = Color3.new(0, 0, 0),
            Font = Enum.Font.SourceSans,
            FontSize = Enum.FontSize.Size36,
            Text = a2,
            TextColor3 = Color3.new(1, 1, 1),
            Parent = u0.AccountTypeContainer,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
        })
    end

    function u0.SetupTopStat(a1) -- Line: 216; upvalues: Create (upval), Players (upval)
        local u1 = true
        local u2 = nil
        local u3 = nil
        local u4 = nil
        local u5 = nil
        local u6 = nil

        local function makeTenFootInterfaceStat() -- Line: 224; upvalues: u6 (ref), Create (upval)
            if u6 then
                return
            end

            u6 = Create("Frame")({
                Name = "OneStatFrame",
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 36),
                Position = UDim2.new(0, 0, 0, 0),
            })
            local v1 = Create("TextLabel")({
                Name = "StatName",
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0,
                Text = " StatName:",
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Size = UDim2.new(0.5, 0, 0, 36),
                Font = Enum.Font.SourceSans,
                FontSize = Enum.FontSize.Size36,
                TextStrokeColor3 = Color3.new(0.40784313725490196, 0.40784313725490196, 0.40784313725490196),
                TextColor3 = Color3.new(1, 1, 1),
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = u6,
            }):clone()
            v1.Position = UDim2.new(0.5, 0, 0, 0)
            v1.Name = "StatValue"
            v1.Text = "123,643,231"
            v1.TextXAlignment = Enum.TextXAlignment.Right
            v1.Parent = u6

            addToDisplayStack(u6)
        end

        local updateTenFootStat = nil

        local function setDisplayedStat(a1)
            -- Line: 261
            -- upvalues: u3 (ref), u4 (ref), u2 (ref), makeTenFootInterfaceStat (val), updateTenFootStat (ref)
            if u3 then
                u3:disconnect()

                u3 = nil
            end

            if u4 then
                u4:disconnect()

                u4 = nil
            end

            u2 = a1

            if u2 then
                makeTenFootInterfaceStat()
                updateTenFootStat(u2)

                u4 = u2.AncestryChanged:connect(function()
                    -- Line: 276
                    -- upvalues: updateTenFootStat (upval), u2 (upval)
                    updateTenFootStat(u2, "Parent")
                end)
                u3 = u2.Changed:connect(function(a1) -- Line: 277; upvalues: updateTenFootStat (upval), u2 (upval)
                    updateTenFootStat(u2, a1)
                end)
            end
        end

        function updateTenFootStat(a1, a2) -- Line: 281; upvalues: u6 (ref), setDisplayedStat (val), u1 (ref)
            if a2 and a2 == "Parent" then
                u6.StatName.Text = ""
                u6.StatValue.Text = ""

                setDisplayedStat(nil)
                tenFootInterfaceChanged()

                return
            end

            if u1 then
                u6.StatName.Text = " " .. (tostring(a1.Name)) .. ":"
                u6.StatValue.Text = tostring(a1.Value)

                return
            end

            u6.StatName.Text = ""
            u6.StatValue.Text = ""
        end

        local function isValidStat(a1) -- Line: 299
            return a1:IsA("StringValue")
                or a1:IsA("IntValue")
                    or a1:IsA("BoolValue")
                        or a1:IsA("NumberValue")
                            or a1:IsA("DoubleConstrainedValue") or a1:IsA("IntConstrainedValue")
        end

        local function tenFootInterfaceNewStat(a1)
            -- Line: 304
            -- upvalues: u2 (ref), isValidStat (val), setDisplayedStat (val)
            if not u2 and isValidStat(a1) then
                setDisplayedStat(a1)
            end
        end

        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players.PlayerAdded:wait()

            LocalPlayer = Players.LocalPlayer
        end

        function tenFootInterfaceChanged()
            -- Line: 316
            -- upvalues: LocalPlayer (ref), u2 (ref), isValidStat (val), setDisplayedStat (val), u5 (ref)
            local leaderstats = LocalPlayer:FindFirstChild("leaderstats")

            if leaderstats then
                local v1
                local Children = leaderstats:GetChildren()
                local v2 = #Children

                for i = 1, v2 do
                    v1 = Children[i]

                    if not u2 and isValidStat(v1) then
                        setDisplayedStat(v1)
                    end
                end

                if u5 then
                    u5:disconnect()
                end

                u5 = leaderstats.ChildAdded:connect(function(a1)
                    -- Line: 324
                    -- upvalues: u2 (upval), isValidStat (upval), setDisplayedStat (upval)
                    if not u2 and isValidStat(a1) then
                        setDisplayedStat(a1)
                    end
                end)
            end
        end

        if not LocalPlayer:FindFirstChild("leaderstats") then
            LocalPlayer.ChildAdded:connect(tenFootInterfaceChanged)
        else
            tenFootInterfaceChanged()
        end

        return {
            SetTopStatEnabled = function(a1, a2) -- Line: 341; upvalues: u1 (ref), u2 (ref), updateTenFootStat (ref)
                u1 = a2

                if u2 then
                    updateTenFootStat(u2, "")
                end
            end,
        }
    end

    return u0
end

local v1 = {}
local u41 = CreateModule()

function v1.IsEnabled(a1) -- Line: 361; upvalues: u37 (val)
    return u37
end

function v1.CreateHealthBar(a1) -- Line: 365; upvalues: u41 (val)
    return u41:CreateHealthBar()
end

function v1.CreateAccountType(a1, a2) -- Line: 369; upvalues: u41 (val)
    return u41:CreateAccountType(a2)
end

function v1.SetupTopStat(a1) -- Line: 373; upvalues: u41 (val)
    return u41:SetupTopStat()
end

return v1