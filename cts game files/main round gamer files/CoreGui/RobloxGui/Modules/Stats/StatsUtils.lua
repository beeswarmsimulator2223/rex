-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsUtils
-- Decompile time: 6.42 ms

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local GameSettings = (UserSettings()).GameSettings
local StyleWidgets = require(CoreGui.RobloxGui.Modules.StyleWidgets)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local mutedError = require(CorePackages.Workspace.Packages.Loggers).mutedError

function LocalizeWithFallback(a1, a2) -- Line: 20; upvalues: RobloxTranslator (val)
    local success, err = pcall(function() -- Line: 21; upvalues: RobloxTranslator (upval), a1 (val)
        return RobloxTranslator:FormatByKey(a1)
    end)

    if success and err then
        return err
    end

    return a2
end

local u35 = {}
u35.SelectedBackgroundColor = Color3.new(0.4, 0.4, 0.4)
u35.FontColor = Color3.new(1, 1, 1)
u35.GraphBarGreenColor = Color3.new(0.49411764705882355, 0.8274509803921568, 0.12941176470588237)
u35.GraphBarYellowColor = Color3.new(0.8196078431372549, 0.8274509803921568, 0.12941176470588237)
u35.GraphBarRedColor = Color3.new(0.8274509803921568, 0.34509803921568627, 0.12941176470588237)
u35.GraphAverageLineColor = Color3.new(0.8156862745098039, 0.00392156862745098, 0.10588235294117647)
u35.GraphAverageLineBorderColor = Color3.new(1, 1, 1)
u35.NormalColor = Color3.fromRGB(31, 31, 31)
u35.Transparency = 0.5
u35.MiniPanelTitleFontSize = Enum.FontSize.Size12
u35.MiniPanelValueFontSize = Enum.FontSize.Size10
u35.PanelTitleFontSize = Enum.FontSize.Size24
u35.PanelValueFontSize = Enum.FontSize.Size14
u35.PanelGraphFontSize = Enum.FontSize.Size10
u35.ButtonHeight = 36 + StyleWidgets.TabSelectionHeight
u35.ViewerTopMargin = 10
u35.ViewerHeight = 144
u35.ViewerWidth = 306
u35.TextZIndex = 5
u35.GraphZIndex = 2
u35.GraphTargetLineInnerThickness = 2
u35.GraphAverageLineInnerThickness = 2
u35.GraphAverageLineBorderThickness = 1
u35.GraphAverageLineTotalThickness = u35.GraphAverageLineInnerThickness
    + 2 * u35.GraphAverageLineBorderThickness
u35.TextPanelTitleHeightY = 52
u35.TextPanelLegendItemHeightY = 20
u35.TextPanelLeftMarginPix = 10
u35.TextPanelTopMarginPix = 10
u35.DecorationSize = 12
u35.OvalKeySize = 8
u35.TargetKeyWidth = 11
u35.TargetKeyHeight = 2
u35.DecorationMargin = 6
u35.StatType_Memory = "st_Memory"
u35.StatType_CPU = "st_CPU"
u35.StatType_GPU = "st_GPU"
u35.StatType_NetworkSent = "st_NetworkSent"
u35.StatType_NetworkReceived = "st_NetworkReceived"
u35.StatType_Ping = "st_Ping"
u35.AllStatTypes = {
    u35.StatType_Memory,
    u35.StatType_CPU,
    u35.StatType_GPU,
    u35.StatType_NetworkSent,
    u35.StatType_NetworkReceived,
    u35.StatType_Ping,
}
u35.StatNames = {
    [u35.StatType_Memory] = "Memory",
    [u35.StatType_CPU] = "CPU",
    [u35.StatType_GPU] = "GPU",
    [u35.StatType_NetworkSent] = "NetworkSent",
    [u35.StatType_NetworkReceived] = "NetworkReceived",
    [u35.StatType_Ping] = "Ping",
}
u35.StatMaxNames = {
    [u35.StatType_Memory] = "MaxMemory",
    [u35.StatType_CPU] = "MaxCPU",
    [u35.StatType_GPU] = "MaxGPU",
    [u35.StatType_NetworkSent] = "MaxNetworkSent",
    [u35.StatType_NetworkReceived] = "MaxNetworkReceived",
    [u35.StatType_Ping] = "MaxPing",
}
u35.NumButtonTypes = #u35.AllStatTypes
local v1 = LocalizeWithFallback("InGame.UnknownNamespace.Network", "Network")
u35.TypeToName = {
    [u35.StatType_Memory] = "Memory",
    [u35.StatType_CPU] = "CPU",
    [u35.StatType_GPU] = "GPU",
    [u35.StatType_NetworkSent] = (LocalizeWithFallback("InGame.UnknownNamespace.Sent", "Sent")) .. "\n" .. v1,
    [u35.StatType_NetworkReceived] = (LocalizeWithFallback("InGame.UnknownNamespace.Received", "Received")) .. "\n" .. v1,
    [u35.StatType_Ping] = "NetworkPing",
}
u35.TypeToShortName = {
    [u35.StatType_Memory] = "Mem",
    [u35.StatType_CPU] = "CPU",
    [u35.StatType_GPU] = "GPU",
    [u35.StatType_NetworkSent] = "Sent",
    [u35.StatType_NetworkReceived] = "Recv",
    [u35.StatType_Ping] = "NetworkPing",
}
u35.MemoryAnalyzerTypeToName = {
    HumanoidTexture = "Humanoid Textures",
    HumanoidTextureOrphan = "Humanoid Textures (Unused)",
    OtherTexture = "Other Textures",
    OtherTextureOrphan = "Other Textures (Unused)",
    CoreScript = "Core Scripts",
    UserScript = "User Scripts",
    Sounds = "Sounds",
    CSG = "Solid Models",
    Meshes = "Meshes",
}

function u35.GetMemoryAnalyzerStatName(a1) -- Line: 158; upvalues: u35 (val)
    if u35.MemoryAnalyzerTypeToName[a1] == nil then
        return a1
    end

    return u35.MemoryAnalyzerTypeToName[a1]
end

function u35.StyleFrame(a1) -- Line: 166; upvalues: u35 (val)
    a1.BackgroundColor3 = u35.NormalColor
    a1.BackgroundTransparency = u35.Transparency
end

function u35.StyleButton(a1) -- Line: 171; upvalues: u35 (val)
    a1.BackgroundColor3 = u35.NormalColor
    a1.BackgroundTransparency = u35.Transparency
end

function u35.StyleTextWidget(a1) -- Line: 176; upvalues: u35 (val)
    a1.BackgroundTransparency = 1
    a1.TextColor3 = u35.FontColor
    a1.Font = Enum.Font.SourceSansBold
end

function u35.StyleButtonSelected(a1, a2) -- Line: 182; upvalues: u35 (val)
    u35.StyleButton(a1)

    if a2 then
        a1.BackgroundColor3 = u35.SelectedBackgroundColor
    end
end

function u35.FormatTypedValue(a1, a2) -- Line: 189; upvalues: u35 (val)
    if a2 == u35.StatType_Memory then
        return string.format("%.2f MB", a1)
    end

    if a2 == u35.StatType_CPU or a2 == u35.StatType_GPU then
        return string.format("%.2f ms", a1)
    end

    if a2 == u35.StatType_NetworkSent or a2 == u35.StatType_NetworkReceived then
        return string.format("%.2f KB/s", a1)
    end

    if a2 == u35.StatType_Ping then
        return string.format("%.0f ms", a1)
    end
end

function u35.StyleAverageLine(a1) -- Line: 205; upvalues: u35 (val)
    a1.BackgroundColor3 = u35.GraphAverageLineColor
    a1.BorderSizePixel = u35.GraphAverageLineBorderThickness
    a1.BorderColor3 = u35.GraphAverageLineBorderColor
end

function u35.GetColorForValue(a1, a2) -- Line: 211; upvalues: u35 (val)
    if a1 < 0.666 * a2 then
        return u35.GraphBarGreenColor
    end

    if a1 < 1.333 * a2 then
        return u35.GraphBarYellowColor
    end

    return u35.GraphBarRedColor
end

function u35.PerformanceStatsShouldBeVisible() -- Line: 221; upvalues: Players (val), GameSettings (val)
    local LocalPlayer = Players.LocalPlayer
    return GameSettings.PerformanceStatsVisible and LocalPlayer ~= nil
end

return u35