-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.Record
-- Decompile time: 8.87 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local VRService = game:GetService("VRService")

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local Enums = require(CorePackages.Workspace.Packages.SocialLuaAnalytics).Analytics.Enums
local EventNames = require(CorePackages.Workspace.Packages.CapturesInExperience).Analytics.EventNames
local Utility = require(RobloxGui.Modules.Settings.Utility)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local Contexts = Enums.Contexts
local EventTypes = Enums.EventTypes
local u84 = (function()
    -- Line: 37
    -- upvalues: RobloxGui (val), uiblox (val), BuilderIcons (val), VRService (val), Theme (val), Create (val)
    -- upvalues: TextService (val), Utility (val), RbxAnalyticsService (val), Contexts (val), EventTypes (val)
    -- upvalues: EventNames (val), CoreGui (val)
    local u8 = require(RobloxGui.Modules.Settings.SettingsPageFactory):CreateNewPage()
    local u9 = false
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "RecordingEvent"
    u8.RecordingChanged = BindableEvent.Event

    function u8.IsRecording(a1) -- Line: 45; upvalues: u9 (ref)
        return u9
    end

    local v1 = uiblox["icons/controls/screenrecord"]
    u8.TabHeader.TabLabel.Icon.Text = v1.name
    u8.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    u8.TabHeader.Name = "RecordTab"
    u8.TabHeader.TabLabel.Title.Text = "Record"
    u8.TabHeader.Visible = not VRService.VREnabled

    ;(VRService:GetPropertyChangedSignal("VREnabled")):connect(function()
        -- Line: 55
        -- upvalues: u8 (val), VRService (upval)
        u8.TabHeader.Visible = not VRService.VREnabled
    end)

    u8.Page.Name = "Record"

    local function makeTextLabel(a1, a2, a3, a4, a5)
        -- Line: 64
        -- upvalues: Theme (upval), Create (upval), TextService (upval)
        local u17 = 10
        local u18 = 0
        local u19 = 10
        local v1 = Theme.textSize(24)
        local v2 = Theme.font(Enum.Font.SourceSans)

        if a3 then
            u17 = 10
            u18 = 0
            u19 = 0
            v1 = Theme.textSize(36)
            v2 = Theme.font(Enum.Font.SourceSansBold, "Bold")
        end

        local u41 = Create("Frame")({
            BackgroundTransparency = 1,
            ZIndex = 2,
            Name = a1 .. "Container",
            LayoutOrder = a5,
            Parent = a4,
        })
        local u71 = Create("TextLabel")({
            BackgroundTransparency = 1,
            TextWrapped = true,
            ZIndex = 2,
            Name = a1,
            Text = a2,
            Font = v2,
            TextSize = v1,
            TextColor3 = Color3.new(1, 1, 1),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            Position = UDim2.new(0, u17, 0, 0),
            Size = UDim2.new(1, -(u17 + u18), 1, 0),
            Parent = u41,
        })
        u41.Size = UDim2.new(1, 0, 0, (TextService:GetTextSize(a2, u71.TextSize, u71.Font, (Vector2.new(a4.AbsoluteSize.X - u17 - u18, 10000)))).Y + u19)

        a4.Changed:connect(function(a1)
            -- Line: 96
            -- upvalues: TextService (upval), a2 (val), u71 (val), a4 (val), u17 (ref), u18 (ref), u41 (val), u19 (ref)
            if a1 == "AbsoluteSize" then
                u41.Size = UDim2.new(1, 0, 0, (TextService:GetTextSize(a2, u71.TextSize, u71.Font, (Vector2.new(a4.AbsoluteSize.X - u17 - u18, 10000)))).Y + u19)
            end
        end)

        return u71, u41
    end

    function u8.SetHub(a1, a2)
        -- Line: 110
        -- upvalues: u8 (val), makeTextLabel (val), Utility (upval), RbxAnalyticsService (upval), Contexts (upval)
        -- upvalues: EventTypes (upval), u9 (ref), EventNames (upval), BindableEvent (val), CoreGui (upval)
        local u70
        u8.HubRef = a2

        local function v1() -- Line: 114; upvalues: u8 (upval)
            u8.HubRef:SetVisibility(false, true)
        end

        makeTextLabel("ScreenshotTitle", "Screenshot", true, u8.Page, 1)
        makeTextLabel("ScreenshotBody", "By clicking the 'Take Screenshot' button, the menu will close and take a screenshot and save it to your computer.", false, u8.Page, 2)

        local v2 = u8
        local v3 = u8
        local v4, v5 = Utility:AddButtonRow(u8, "ScreenshotButton", "Take Screenshot", UDim2.new(0, 300, 0, 44), v1)
        v2.ScreenshotButtonRow = v4
        v3.ScreenshotButton = v5
        u8.ScreenshotButtonRow.LayoutOrder = 3

        makeTextLabel("VideoTitle", "Video", true, u8.Page, 4)
        makeTextLabel("VideoBody", "By clicking the 'Record Video' button, the menu will close and start recording your screen.", false, u8.Page, 5)

        v4, u70 = Utility:AddButtonRow(u8, "RecordButton", "Record Video", UDim2.new(0, 300, 0, 44), v1)
        v4.LayoutOrder = 6

        u70.MouseButton1Click:connect(function()
            -- Line: 130
            -- upvalues: RbxAnalyticsService (upval), Contexts (upval), EventTypes (upval), u9 (upval)
            -- upvalues: EventNames (upval), BindableEvent (upval)
            local v1 = RbxAnalyticsService
            local Captures = Contexts.Captures
            local ButtonClick = EventTypes.ButtonClick
            local v2 = {}
            local CapturesLegacyVideoRecordActivated = if u9 then
                EventNames.CapturesLegacyVideoRecordDeactivated
            else
                EventNames.CapturesLegacyVideoRecordActivated
            v2.btn = CapturesLegacyVideoRecordActivated

            v1:SendEventDeferred("mobile", Captures, ButtonClick, v2)
            BindableEvent:Fire(not u9)
        end)

        local v6 = settings():FindFirstChild("Game Options")

        if v6 then
            v6.VideoRecordingChangeRequest:connect(function(a1) -- Line: 142; upvalues: u9 (upval), u70 (val)
                u9 = a1

                if a1 then
                    u70.RecordButtonTextLabel.Text = "Stop Recording"
                    return
                end

                u70.RecordButtonTextLabel.Text = "Record Video"
            end)
        end

        u70.Activated:Connect(function() -- Line: 152; upvalues: CoreGui (upval)
            CoreGui:ToggleRecording()
        end)

        u8.ScreenshotButton.Activated:Connect(function() -- Line: 155; upvalues: CoreGui (upval)
            CoreGui:TakeScreenshot()
        end)

        u8.Page.Size = UDim2.new(1, 0, 0, 400)
    end

    return u8
end)()

u84.Displayed.Event:connect(function(a1) -- Line: 169; upvalues: GuiService (val), u84 (ref)
    if a1 then
        GuiService.SelectedCoreObject = u84.ScreenshotButton
    end
end)

return u84