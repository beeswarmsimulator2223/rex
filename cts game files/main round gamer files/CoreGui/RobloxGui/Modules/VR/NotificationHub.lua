-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.NotificationHub
-- Decompile time: 26.90 ms

local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local v1 = (CFrame.Angles(-0.08726646259971647, 0, 0)) * CFrame.new(0, 4, 0)
    * CFrame.Angles(-0.2617993877991494, 0, 0)
local u63 = Color3.new(0.3058823529411765, 0.32941176470588235, 0.3764705882352941)
local u68 = Color3.new(0.3215686274509804, 0.396078431372549, 0.5529411764705883)
local u73 = Color3.new(0.0784313725490196, 0.0784313725490196, 0.0784313725490196)
local u78 = Color3.new(0.2, 0.2, 0.2)
local u83 = Create("ImageLabel")({BackgroundTransparency = 1, Image = ""})
local u88 = Color3.new(1, 1, 1)
local u89 = {
    ModuleName = "Notifications",
    KeepVRTopbarOpen = true,
    VRIsExclusive = true,
    VRClosesNonExclusive = true,
}

function u89.UnreadCountChanged(...) -- Line: 79
end

u89.SetVisible = nil

VRHub:RegisterModule(u89)

local Notifications = Panel3D.Get("Notifications")
local NotificationDetails = Panel3D.Get("NotificationDetails")

local function IsDeveloperGroupEnabled() -- Line: 88
    return false
end

local v2 = {}
local u110 = {}
local u111 = {__index = v2}

function v2.new(a1, a2, a3)
    -- Line: 96
    -- upvalues: u110 (val), Create (val), u63 (val), u88 (val), u73 (val), u111 (val)
    local u3 = {}
    table.insert(u110, u3)

    u3.zeroCF = a1.localCF
    u3.zOffset = 0
    u3.isPopping = false
    u3.isAnimating = false
    u3.tweener = nil
    u3.panel = a1
    u3.SetPopOut = nil

    function u3.panel.OnMouseEnter() -- Line: 106; upvalues: u110 (upval), u3 (val)
        for k, v in pairs(u110) do
            if v ~= u3 then
                v:SetPopOut(false)
            end
        end

        u3:SetPopOut(true)
    end

    u3.titlebar = Create("ImageLabel")({
        Name = "TitlebarBackground",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
        Parent = a2,
        Position = UDim2.new(0, -1, 0, -1),
        Size = UDim2.new(1, 2, 0, 74),
        ImageColor3 = u63,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(10, 10, 10, 10),
    })
    u3.titleText = Create("TextLabel")({
        Name = "TitleText",
        BackgroundTransparency = 1,
        Parent = u3.titlebar,
        Position = UDim2.new(0, 1, 0, 1),
        Size = UDim2.new(1, -2, 1, -2),
        Text = a3,
        TextColor3 = u88,
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size36,
    })
    u3.content = Create("ImageLabel")({
        Name = "ContentFrame",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
        ImageTransparency = 0.5,
        Parent = a2,
        Position = UDim2.new(0, -1, 0, 74),
        Size = UDim2.new(1, 2, 1, -76),
        ImageColor3 = u73,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(10, 10, 10, 10),
    })

    return (setmetatable(u3, u111))
end

function v2:SetTitle(a2) -- Line: 163
    self.titleText.Text = a2
end

function v2:AddCloseButton(a2) -- Line: 167; upvalues: Create (val)
    self.closeButton = Create("ImageButton")({
        Name = "CloseButton",
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/Keyboard/close_button_icon.png",
        Parent = self.titlebar,
        Position = UDim2.new(0, 22, 0, 22),
        Size = UDim2.new(0, 32, 0, 32),
        SelectionImageObject = Create("ImageButton")({
            Name = "CloseButtonHover",
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png",
            Position = UDim2.new(0, -11, 0, -11),
            Size = UDim2.new(1, 22, 1, 22),
        }),
    })
    self.closeButton.MouseButton1Click:connect(a2)
end

function v2:TweenZOffsetTo(a2, a3, a4, a5) -- Line: 189; upvalues: Utility (val)
    if self.tweener and not self.tweener:IsFinished() then
        self.tweener:Cancel()
    end

    self.tweener = Utility:TweenProperty(self, "zOffset", self.zOffset, a2, a3, a4, a5)
end

function v2:AnimateOut(a2) -- Line: 196; upvalues: Utility (val)
    self.isAnimating = true
    self:TweenZOffsetTo(
        -100,
        0.25,
        Utility:GetEaseInOutQuad(),
        function() -- Line: 198; upvalues: a2 (val), self (val)
            if a2 then
                a2()
            end

            self.isAnimating = false
        end
    )
end

function v2:AnimateIn(a2) -- Line: 204; upvalues: Utility (val)
    self.zOffset = -100
    self:OnUpdate(0)

    self.isAnimating = true
    self:TweenZOffsetTo(
        0,
        0.25,
        Utility:GetEaseInOutQuad(),
        function() -- Line: 208; upvalues: a2 (val), self (val)
            if a2 then
                a2()
            end

            self.isAnimating = false
        end
    )
end

function v2:SetPopOut(a2) -- Line: 214; upvalues: Utility (val)
    if self.isAnimating then
        return
    end

    if a2 then
        self.isPopping = true
        self:TweenZOffsetTo(
            0.25,
            0.25,
            Utility:GetEaseInOutQuad(),
            function() -- Line: 221; upvalues: self (val)
                self.isPopping = false
            end
        )

        return
    end

    self.isPopping = true
    self:TweenZOffsetTo(
        0,
        0.25,
        Utility:GetEaseInOutQuad(),
        function() -- Line: 226; upvalues: self (val)
            self.isPopping = false
        end
    )
end

function v2:OnUpdate(a2) -- Line: 232; upvalues: u63 (val), u68 (val)
    self.panel.localCF = self.zeroCF * CFrame.new(0, 0, self.zOffset)
    local panel = self.panel
    local isAnimating = self.isAnimating or self.isPopping
    panel.needsLocalPositionUpdate = isAnimating

    if self.isPopping then
        local v1 = math.max(0, (math.min(1, self.zOffset / 0.25)))
        self.titlebar.ImageColor3 = u63:lerp(u68, v1)
    end
end

Notifications:SetType(Panel3D.Type.Standard)
Notifications:SetVisible(false)
Notifications:SetCanFade(false)
Notifications:ResizeStuds(2.277333324, 3.5, 150)

local u164 = v2.new(
    Notifications,
    Create("TextButton")({
        Name = "NotificationsListFrame",
        BackgroundTransparency = 1,
        Text = "",
        Selectable = true,
        Parent = Notifications:GetGUI(),
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, -4, 1, 0),
        SelectionImageObject = u83,
    }),
    "Notifications"
)
u164:AddCloseButton(function() -- Line: 263; upvalues: u89 (val)
    u89:SetVisible(false)
end)

function Notifications.OnUpdate(a1, a2) -- Line: 266; upvalues: u164 (ref)
    u164:OnUpdate(a2)
end

NotificationDetails:SetType(Panel3D.Type.Standard)
NotificationDetails:SetVisible(false)
NotificationDetails:SetCanFade(false)
NotificationDetails:ResizeStuds(3.4159999859999997, 3.5, 150)

local u214 = v2.new(
    NotificationDetails,
    Create("TextButton")({
        Name = "NotificationsDetailFrame",
        BackgroundTransparency = 1,
        Text = "",
        Selectable = true,
        Parent = NotificationDetails:GetGUI(),
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        SelectionImageObject = u83,
    }),
    "Friend Requests"
)

function NotificationDetails.OnUpdate(a1, a2) -- Line: 291; upvalues: u214 (ref)
    u214:OnUpdate(a2)
end

local u216 = {}
local u217 = {}
local u219 = nil

local function layoutNotificationsGroups() -- Line: 303; upvalues: u217 (val), Notifications (val), u219 (ref)
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = 20

    for i, v in ipairs(u217) do
        v5 = #v.notifications

        if v5 > 0 then
            v5 = (math.min(3, #v.notifications) - 1) * 20 + 80
            v.frame.Position = UDim2.new(0.07500000000000001, 0, 0, v9)
            v.frame.Size = UDim2.new(0.85, -40, 0, v5)
            v9 = v9 + v5 + 20

            if v.notificationsDirty then
                v.notificationsDirty = false
                v6 = 0
                v7 = 0
                v8 = #v.notifications

                if v8 > 0 then
                    v1 = math.max(1, v8 - 3 + 1)
                    v2 = v8

                    for i2 = 1, v2 do
                        v3 = v.notifications[i2]

                        if not (v1 <= i2) then
                            v3.frame.Visible = false
                        else
                            v3.frame.Visible = true
                            v3.frame.Position = UDim2.new(0, v6, 0, v6)
                            v6 = v6 + 20

                            Notifications:SetSubpanelDepth(v3.frame, v7)

                            v7 = v7 + 0.25
                        end
                    end

                    if u219 == v then
                        v1 = math.max(1, v8 - 2 + 1)
                        v2 = 0

                        for j = 1, v8 do
                            v4 = v.notifications[j]

                            if not (v1 <= j) then
                                v4.detailsFrame.Visible = false
                            else
                                v4.detailsFrame.Visible = true
                                v4.detailsFrame.Position = UDim2.new(0, 20, v2, 20)
                                v4.detailsFrame.Size = UDim2.new(1, -40, 0.5, -40)
                                v2 = v2 + 0.5
                            end
                        end
                    end
                end
            end
        end
    end
end

local v3 = {}
local u222 = {__index = v3}

function v3.new(a1, a2, a3) -- Line: 362; upvalues: u222 (val), Create (val), u164 (ref), u216 (val), u217 (val)
    local v1 = setmetatable(
        {},
        u222
    )
    v1.key = a1
    v1.title = a2
    v1.order = a3
    v1.notifications = {}
    v1.notificationsDirty = false
    v1.frame = Create("Frame")({Name = "NotificationGroup", BackgroundTransparency = 1, Parent = u164.content})
    v1.detailsFrame = Create("Frame")({
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
    })
    u216[a1] = v1

    table.insert(u217, v1)

    return v1
end

function v3:Deactivate() -- Line: 389; upvalues: NotificationDetails (val)
    self.detailsFrame.Parent = nil

    for k, v in pairs(self.detailsFrame:GetChildren()) do
        NotificationDetails:RemoveSubpanel(v)
    end
end

function v3:SwitchTo() -- Line: 396; upvalues: u214 (ref), u216 (val), u219 (ref)
    u214:SetTitle(self.title)

    for k, v in pairs(u216) do
        if v ~= self then
            v:Deactivate()
        end
    end

    self.detailsFrame.Parent = u214.content
    u219 = self
    self.notificationsDirty = true
end

function v3.BringNotificationToFront(a1, a2) -- Line: 409; upvalues: u219 (ref), layoutNotificationsGroups (val)
    if u219 ~= a1 then
        a1:SwitchTo()
    end

    if #a1.notifications ~= 0 and a2 == a1.notifications[#a1.notifications] then
        layoutNotificationsGroups()
        return
    end

    for i, v in ipairs(a1.notifications) do
        if v == a2 then
            table.remove(a1.notifications, i)
            break
        end
    end

    table.insert(a1.notifications, a2)

    a1.notificationsDirty = true
    layoutNotificationsGroups()
end

function v3:RemoveNotification(a2)
    -- Line: 432
    -- upvalues: Notifications (val), NotificationDetails (val), layoutNotificationsGroups (val)
    for i, v in ipairs(self.notifications) do
        if v == a2 then
            table.remove(self.notifications, i)
            Notifications:RemoveSubpanel(a2.frame)
            NotificationDetails:RemoveSubpanel(a2.detailsFrame)
            a2.detailsFrame:Destroy()
            a2.frame:Destroy()

            self.notificationsDirty = true
            layoutNotificationsGroups()

            return
        end
    end
end

function v3.GetTopNotification(a1) -- Line: 448
    local v1 = #a1.notifications

    if v1 <= 0 then
        return nil
    end

    return a1.notifications[v1]
end

v3.new("Friends", "Friends", 1)
v3.new("BadgeAwards", "Badges", 2)
v3.new("PlayerPoints", "Points", 3)

if false then
    v3.new("Developer", "Other", 4)
end

table.sort(
    u217,
    function(a1, a2) -- Line: 298
        return a1.order < a2.order
    end
)

local function doCallback(a1, ...) -- Line: 465
    if not a1 then
        return
    end

    if type(a1) == "function" then
        a1(...)
        return
    end

    if a1:IsA("BindableEvent") then
        a1:Fire(...)
        return
    end

    if not a1:IsA("BindableFunction") then
        return
    end

    a1:Invoke(...)
end

local u257 = {}
local u258 = {__index = u257}

function u257.new(a1, a2)
    -- Line: 487
    -- upvalues: u258 (val), Create (val), u83 (val), u78 (val), u88 (val), NotificationDetails (val), doCallback (val)
    -- upvalues: layoutNotificationsGroups (val)
    local v1, v2
    local u5 = setmetatable(
        {},
        u258
    )
    u5.group = a1
    u5.frame = Create("ImageButton")({
        BackgroundTransparency = 1,
        Parent = a1.frame,
        Size = UDim2.new(1, 0, 0, 80),
        SelectionImageObject = u83,
    })

    u5.frame.MouseButton1Click:connect(function() -- Line: 498; upvalues: u5 (val)
        u5:OnClicked()
    end)

    u5.background = Create("ImageLabel")({
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/vr/rectBackgroundWhite.png",
        ImageTransparency = 0.1,
        Parent = u5.frame,
        Position = UDim2.new(0, -1, 0, -1),
        Size = UDim2.new(1, 2, 1, 2),
        ImageColor3 = u78,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(10, 10, 10, 10),
    })
    local ImageLabel_2 = Create("ImageLabel")
    local v3 = {
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/VR/circleWhite.png",
        Parent = u5.frame,
        Position = UDim2.new(0, 5, 0, 5),
        Size = UDim2.new(0, 70, 0, 70),
    }
    local imgBackgroundColor = a2.imgBackgroundColor or Color3.new(1, 1, 1)
    v3.ImageColor3 = imgBackgroundColor
    u5.imageBackground = ImageLabel_2(v3)
    u5.image = Create("ImageLabel")({
        BackgroundTransparency = 1,
        Parent = u5.imageBackground,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        Image = a2.Image,
    })
    local Text = a2.Text

    if a2.Title and a2.Text then
        Text = ("%s\n%s"):format(a2.Title, a2.Text)
    end

    u5.text = Create("TextLabel")({
        BackgroundTransparency = 1,
        TextWrapped = true,
        Parent = u5.frame,
        Position = UDim2.new(0, 80, 0, 0),
        Size = UDim2.new(1, -80, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = Text,
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        TextColor3 = u88,
    })
    u5.detailsFrame = Create("Frame")({BackgroundTransparency = 1, Parent = a1.detailsFrame})

    u5.detailsFrame.MouseEnter:connect(function() -- Line: 558; upvalues: NotificationDetails (upval), u5 (val)
        NotificationDetails:SetSubpanelDepth(u5.detailsFrame, 0.25)
    end)

    u5.detailsFrame.MouseLeave:connect(function() -- Line: 561; upvalues: NotificationDetails (upval), u5 (val)
        NotificationDetails:SetSubpanelDepth(u5.detailsFrame, 0)
    end)

    u5.detailsBackground = Create("ImageLabel")({
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/VR/rectBackgroundWhite.png",
        ImageTransparency = 0.1,
        Parent = u5.detailsFrame,
        Position = UDim2.new(0, -1, 0, -1),
        Size = UDim2.new(1, 2, 1, 2),
        ImageColor3 = Color3.new(0.2, 0.2, 0.2),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(10, 10, 10, 10),
    })
    local ImageLabel_5 = Create("ImageLabel")
    local v4 = {
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/VR/circleWhite.png",
        Parent = u5.detailsFrame,
        Position = UDim2.new(0, 20, 0, 10),
        Size = UDim2.new(0, 80, 0, 80),
    }
    local imgBackgroundColor_2 = a2.imgBackgroundColor or Color3.new(1, 1, 1)
    v4.ImageColor3 = imgBackgroundColor_2
    u5.detailsIconBackground = ImageLabel_5(v4)
    u5.detailsIcon = Create("ImageLabel")({
        BackgroundTransparency = 1,
        Parent = u5.detailsIconBackground,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        Image = a2.Image,
    })
    local DetailText = a2.DetailText or a2.Title
    local TextLabel_2 = Create("TextLabel")
    local v5 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        Parent = u5.detailsFrame,
        Position = UDim2.new(0, 110, 0, 10),
        Size = UDim2.new(1, -120, 0, 90),
        Text = DetailText,
        TextColor3 = u88,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSansBold,
        FontSize = Enum.FontSize.Size36,
    }
    u5.detailsText = TextLabel_2(v5)

    local function createButton(a1, a2, a3) -- Line: 614; upvalues: Create (upval), u5 (val), u83 (upval), u88 (upval)
        local u30 = Create("ImageButton")({
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButton.png",
            Parent = u5.detailsFrame,
            Position = UDim2.new(a1, 0, 0.55, 0),
            Size = UDim2.new(a2, 0, 0.29, 0),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(8, 6, 46, 44),
            SelectionImageObject = u83,
        })
        local v1 = Create("TextLabel")({
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, -6),
            Text = a3,
            TextColor3 = u88,
            Font = Enum.Font.SourceSansBold,
            FontSize = Enum.FontSize.Size24,
        })
        v1.Parent = u30

        u30.SelectionGained:connect(function() -- Line: 640; upvalues: u30 (val)
            u30.Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButtonSelected.png"
        end)

        u30.SelectionLost:connect(function() -- Line: 643; upvalues: u30 (val)
            u30.Image = "rbxasset://textures/ui/Settings/MenuBarAssets/MenuButton.png"
        end)

        return u30, v1
    end

    if not a2.Button1Text then
        if not a2.button2Text then
            v1, v2 = createButton(0.07, 0.86, a2.Button1Text or "Dismiss")
            u5.detailsButton1 = v1
            u5.detailsButton1Text = v2

            u5.detailsButton1.MouseButton1Click:connect(function()
                -- Line: 664
                -- upvalues: doCallback (upval), a2 (val), u5 (val)
                doCallback(a2.Callback, a2.Button1Text)
                u5:Dismiss()
            end)
        end
    elseif a2.Button2Text then
        v5, v1 = createButton(0.07, 0.415, a2.Button1Text)
        u5.detailsButton1 = v5
        u5.detailsButton1Text = v1
        v5, v1 = createButton(0.511, 0.415, a2.Button2Text)
        u5.detailsButton2 = v5
        u5.detailsButton2Text = v1

        u5.detailsButton1.MouseButton1Click:connect(function()
            -- Line: 653
            -- upvalues: doCallback (upval), a2 (val), u5 (val)
            doCallback(a2.Callback, a2.Button1Text)
            u5:Dismiss()
        end)

        u5.detailsButton2.MouseButton1Click:connect(function()
            -- Line: 657
            -- upvalues: doCallback (upval), a2 (val), u5 (val)
            doCallback(a2.Callback, a2.Button2Text)
            u5:Dismiss()
        end)
    elseif not a2.button2Text then
        v1, v2 = createButton(0.07, 0.86, a2.Button1Text or "Dismiss")
        u5.detailsButton1 = v1
        u5.detailsButton1Text = v2

        u5.detailsButton1.MouseButton1Click:connect(function()
            -- Line: 664
            -- upvalues: doCallback (upval), a2 (val), u5 (val)
            doCallback(a2.Callback, a2.Button1Text)
            u5:Dismiss()
        end)
    end

    table.insert(a1.notifications, u5)

    a1.notificationsDirty = true
    layoutNotificationsGroups()

    return u5
end

function u257:OnClicked() -- Line: 677; upvalues: layoutNotificationsGroups (val)
    self.group:SwitchTo()
    layoutNotificationsGroups()
end

function u257:Dismiss() -- Line: 685
    self.group:RemoveNotification(self)
end

local u268 = {}
local u269 = false
local u270 = 0

;(RobloxGui:WaitForChild("SendNotificationInfo")).Event:connect(function(a1)
    -- Line: 697
    -- upvalues: u216 (val), u257 (val), u269 (ref), u270 (ref), u89 (val)
    local GroupName = a1.GroupName and u216[a1.GroupName]

    if not GroupName then
        if true then
            return
        else
            GroupName = u216.Developer
        end
    end

    u257.new(GroupName, a1)

    if not u269 then
        u270 = u270 + 1
        u89.UnreadCountChanged(u270)
    end
end)

local function onMenuCloseShortcut(a1, a2, a3) -- Line: 716; upvalues: u89 (val)
    if a2 == Enum.UserInputState.Begin then
        u89:SetVisible(false)
    end
end

u89.VisibilityStateChanged = Create("BindableEvent")({Name = "VisibilityStateChanged"})

function u89.GetNumberOfPendingNotifications(a1) -- Line: 726; upvalues: u268 (val)
    return #u268
end

function u89.IsVisible(a1) -- Line: 730; upvalues: u269 (ref)
    return u269
end

function u89.SetVisible(a1, a2)
    -- Line: 734
    -- upvalues: u269 (ref), Panel3D (val), u270 (ref), u89 (val), Notifications (val), u164 (ref)
    -- upvalues: NotificationDetails (val), u214 (ref), ContextActionService (val), onMenuCloseShortcut (val)
    -- upvalues: VRHub (val)
    if u269 == a2 then
        return
    end

    u269 = a2
    Panel3D.Get("Topbar3D"):SetCanFade(not a2)

    if not a2 then
        spawn(function()
            -- Line: 766
            -- upvalues: u164 (upval), Notifications (upval), u214 (upval), NotificationDetails (upval)
            u164:AnimateOut(function() -- Line: 767; upvalues: Notifications (upval)
                Notifications:SetVisible(false)
            end)

            u214:AnimateOut(function() -- Line: 770; upvalues: NotificationDetails (upval)
                NotificationDetails:SetVisible(false)
            end)
        end)

        ContextActionService:UnbindCoreAction("NotificationsMenuCloseShortcut")
        VRHub:FireModuleClosed(u89.ModuleName)
    else
        u270 = 0
        u89.UnreadCountChanged(u270)

        Notifications.localCF = CFrame.new(-1.7079999929999998, 0, 0)
        u164.zeroCF = Notifications.localCF

        u164:AnimateIn(nil)

        NotificationDetails.localCF = CFrame.new(1.138666662, 0, 0)
        u214.zeroCF = NotificationDetails.localCF

        u214:AnimateIn(nil)
        Notifications:SetVisible(true)
        NotificationDetails:SetVisible(true)
        ContextActionService:BindCoreAction("NotificationsMenuCloseShortcut", onMenuCloseShortcut, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonStart)
        VRHub:FireModuleOpened(u89.ModuleName)
    end

    u89.VisibilityStateChanged:Fire(a2)
end

VRHub.ModuleOpened.Event:connect(function(a1, a2, a3, a4) -- Line: 788; upvalues: u89 (val)
    if a1 ~= u89.ModuleName then
        u89:SetVisible(false)
    end
end)

return u89