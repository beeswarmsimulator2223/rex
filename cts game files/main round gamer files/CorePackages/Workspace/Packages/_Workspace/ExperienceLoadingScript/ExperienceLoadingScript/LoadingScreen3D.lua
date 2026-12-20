-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.LoadingScreen3D
-- Decompile time: 17.86 ms

local FadeElements
local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local SplashScreenManager = require(Parent.SplashScreenManager).SplashScreenManager
local u40 = game:DefineFastFlag("LoadingRemoveRemoteCallErrorPrint", false)
local Create = require(Parent.AppCommonLib).Create

function FadeElements(a1, a2, a3) -- Line: 22; upvalues: TweenService (val), FadeElements (val)
    local v1 = a3 or 0.5

    if a1 == nil then
        return
    end

    local v2 = TweenInfo.new(v1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

    if a1:IsA("ImageLabel") or a1:IsA("ImageButton") then
        TweenService:Create(
            a1,
            v2,
            {ImageTransparency = a2}
        ):Play()
    end

    if a1:IsA("GuiObject") then
        TweenService:Create(
            a1,
            v2,
            {BackgroundTransparency = a2}
        ):Play()
    end

    if a1:IsA("TextLabel") or a1:IsA("TextBox") or a1:IsA("TextButton") then
        TweenService:Create(
            a1,
            v2,
            {TextTransparency = a2}
        ):Play()
    end

    for k, v in pairs(a1:GetChildren()) do
        FadeElements(v, a2, v1)
    end
end

local u46 = {}
local BindableEvent = Instance.new("BindableEvent")
u46.Finished = false
u46.GameAssetInfo = nil
u46.LoadingFinishedEvent = BindableEvent.Event

function u46:GetGameName() -- Line: 51
    if self.GameAssetInfo ~= nil then
        return self.GameAssetInfo.Name
    end

    return ""
end

function u46:GetCreatorName() -- Line: 59
    if self.GameAssetInfo ~= nil then
        return self.GameAssetInfo.Creator.Name
    end

    return ""
end

function u46:IsReady() -- Line: 67
    return self.Finished
end

function u46.LoadAssetsAsync(a1) -- Line: 71; upvalues: MarketplaceService (val), u40 (val), BindableEvent (val)
    spawn(function() -- Line: 72; upvalues: a1 (val), MarketplaceService (upval), u40 (upval), BindableEvent (upval)
        while game.PlaceId <= 0 do
            wait()
        end

        local success, err = pcall(function() -- Line: 78; upvalues: a1 (upval), MarketplaceService (upval)
            a1.GameAssetInfo = MarketplaceService:GetProductInfoAsync(game.PlaceId)
        end)

        if not u40 and not success then
            print("LoadingScript->GameInfoProvider:LoadAssets:", err)
        end

        a1.Finished = true
        BindableEvent:Fire()
    end)
end

local u72 = Create("Frame")({
    Name = "VRLoadingScreenContainer",
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.new(0, 0, 0),
})
local v1 = Create("ImageLabel")({
    Name = "LoadingBackground",
    Image = "rbxasset://textures/ui/LoadingScreen/BackgroundLight.png",
    BackgroundTransparency = 1,
    Position = UDim2.new(0.25, 0, 0.25, 0),
    Size = UDim2.new(0.5, 0, 0.5, 0),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(70, 70, 110, 110),
    Parent = u72,
    ImageColor3 = Color3.new(0, 0, 0),
})
local u102 = 0
local u120 = Create("ImageLabel")({
    Name = "Spinner",
    Image = "rbxasset://textures/ui/LoadingScreen/LoadingSpinner.png",
    BackgroundTransparency = 1,
    Size = UDim2.new(0.25, 0, 0.25, 0),
    SizeConstraint = Enum.SizeConstraint.RelativeYY,
    Position = UDim2.new(0.375, 0, 0.325, 0),
    Parent = v1,
})
local u138 = Create("TextLabel")({
    Name = "LoadingText",
    Text = "Loading...",
    BackgroundTransparency = 1,
    Font = Enum.Font.SourceSans,
    FontSize = Enum.FontSize.Size60,
    Position = UDim2.new(0.5, 0, 0.2, 0),
    Parent = v1,
    TextColor3 = Color3.new(0.30196078431372547, 0.6392156862745098, 0.8784313725490196),
})
local u162 = Create("TextLabel")({
    Name = "GameNameText",
    Text = "",
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Font = Enum.Font.SourceSans,
    FontSize = Enum.FontSize.Size60,
    Size = UDim2.new(0.9, 0, 0.1, 0),
    Position = UDim2.new(0.05, 0, 0.65, 0),
    Parent = v1,
    TextColor3 = Color3.new(0.058823529411764705, 0.9294117647058824, 1),
})
local u179 = Create("Frame")({
    Name = "CreatorTextContainer",
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Size = UDim2.new(0.9, 0, 0.1, 0),
    Position = UDim2.new(0.05, 0, 0.77, 0),
    Parent = v1,
})
local u180 = 0
local u198 = Create("TextLabel")({
    Name = "CreatorText",
    Text = "",
    BackgroundTransparency = 1,
    Font = Enum.Font.SourceSans,
    FontSize = Enum.FontSize.Size42,
    Size = UDim2.new(1, 0, 1, 0),
    Parent = u179,
    TextColor3 = Color3.new(0.058823529411764705, 0.9294117647058824, 1),
})
local u258 = false
local u200 = true

delay(
    2.5,
    function() -- Line: 169; upvalues: u200 (ref)
        u200 = false
    end
)

local function UpdateLayout(a1)
    -- Line: 172
    -- upvalues: u198 (val), u179 (val), u200 (ref), u180 (ref), TweenService (val), u258 (ref), u162 (val), u120 (val)
    -- upvalues: u138 (val)
    if u198.TextBounds.X < u179.AbsoluteSize.X then
        u198.Position = UDim2.new(0, 0, 0, 0)
        u198.Size = UDim2.new(1, 0, 1, 0)
    elseif a1 ~= nil then
        u198.Size = UDim2.new(0, u198.TextBounds.X, 1, 0)

        if not u200 then
            local v1 = u180 - a1 * 25

            if not (v1 + u198.AbsoluteSize.X < u179.AbsoluteSize.X) then
                u180 = v1
            else
                u200 = true
                spawn(function()
                    -- Line: 182
                    -- upvalues: TweenService (upval), u198 (upval), u258 (upval), u180 (upval), u200 (upval)
                    local v1 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
                    TweenService:Create(
                        u198,
                        v1,
                        {TextTransparency = 1}
                    ):Play()

                    wait(1.5)

                    if u258 then
                        return
                    end

                    u180 = 0
                    TweenService:Create(
                        u198,
                        v1,
                        {TextTransparency = 0}
                    ):Play()

                    wait(1.5)

                    u200 = false
                end)
            end
        end

        u198.Position = UDim2.new(0, u180, 0, 0)
    end

    if not u162.TextFits then
        u162.Size = UDim2.new(0.9, 0, 0.3, 0)
        u162.Position = UDim2.new(0.05, 0, 0.5, 0)
        u162.TextScaled = true
        u162.TextWrapped = true
        u120.Position = UDim2.new(0.375, 0, 0.225, 0)
        u138.Position = UDim2.new(0.5, 0, 0.15, 0)
    end
end

local function CleanUp() -- Line: 213; upvalues: u258 (ref), FadeElements (val), u72 (val), RunService (val)
    if u258 then
        return
    end

    u258 = true
    FadeElements(u72, 1, 2.5)
    wait(2.5)
    RunService:UnbindFromRenderStep("LoadingGui3D")

    u72.Parent = nil
end

local function OnGameInfoLoaded() -- Line: 226; upvalues: u46 (val), u162 (val), u198 (val)
    local CreatorName = u46:GetCreatorName()

    if CreatorName and CreatorName ~= "" then
        CreatorName = string.format("By %s", (tostring(CreatorName)))
    end

    u162.Text = u46:GetGameName()
    u198.Text = CreatorName
end

local function OnDefaultLoadingGuiRemoved()
    -- Line: 235
    -- upvalues: u258 (ref), FadeElements (val), u72 (val), RunService (val)
    if u258 then
        return
    end

    u258 = true
    FadeElements(u72, 1, 2.5)
    wait(2.5)
    RunService:UnbindFromRenderStep("LoadingGui3D")

    u72.Parent = nil
end

local u210 = tick()

RunService:BindToRenderStep(
    "LoadingGui3D",
    Enum.RenderPriority.Last.Value,
    function() -- Line: 241; upvalues: u210 (ref), UpdateLayout (val), u102 (ref), u120 (val)
        local v1 = tick()
        local v2 = v1 - u210

        UpdateLayout(v2)

        local v3 = v2 * 0.5 * 360
        u102 = u102 + v3
        u120.Rotation = u102
        u210 = v1
    end
)

UpdateLayout()
u46:LoadAssetsAsync()

if u46:IsReady() then
    local CreatorName = u46:GetCreatorName()

    if CreatorName and CreatorName ~= "" then
        CreatorName = string.format("By %s", (tostring(CreatorName)))
    end

    u162.Text = u46:GetGameName()
    u198.Text = CreatorName
end

u46.LoadingFinishedEvent:Connect(OnGameInfoLoaded)

if not ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
    ReplicatedFirst.RemoveDefaultLoadingGuiSignal:connect(OnDefaultLoadingGuiRemoved)
elseif not u258 then
    u258 = true
    FadeElements(u72, 1, 2.5)
    wait(2.5)
    RunService:UnbindFromRenderStep("LoadingGui3D")

    u72.Parent = nil
end

GuiService.ErrorMessageChanged:connect(function() -- Line: 268
end)

GuiService.UiMessageChanged:connect(function(a1, a2) -- Line: 272
end)

SplashScreenManager.addStatusChangeListener(function(a1)
    -- Line: 276
    -- upvalues: u258 (ref), FadeElements (val), u72 (val), RunService (val)
    if a1 then
        if u258 then
            return
        end

        u258 = true
        FadeElements(u72, 1, 2.5)
        wait(2.5)
        RunService:UnbindFromRenderStep("LoadingGui3D")

        u72.Parent = nil
    end
end)

return u72