-- Script path: game:GetService("CoreGui").RobloxGui.Modules.KeyboardUINavigation
-- Decompile time: 5.79 ms

local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local SendNotificationInfo = CoreGui:WaitForChild("RobloxGui"):WaitForChild("SendNotificationInfo")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u41 = nil

local function LocalizedGetString(a1, a2) -- Line: 18; upvalues: RobloxTranslator (val)
    pcall(function() -- Line: 19; upvalues: a2 (ref), RobloxTranslator (upval), a1 (val)
        a2 = RobloxTranslator:FormatByKey(a1)
    end)
    return a2
end

local function ScrollSelectedElement(a1, a2, a3) -- Line: 25; upvalues: GuiService (val)
    local v1

    if a2 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end

    local SelectedObject = GuiService.SelectedObject

    if SelectedObject == nil then
        return Enum.ContextActionResult.Pass
    end

    local v2 = nil

    if SelectedObject.ClassName ~= "ScrollingFrame" then
        v1 = SelectedObject:FindFirstAncestorOfClass("ScrollingFrame")

        if v1 ~= nil then
            v2 = v1
        end
    else
        v2 = SelectedObject
    end

    if v2 == nil then
        return Enum.ContextActionResult.Pass
    end

    v1 = 0

    if a3.KeyCode == Enum.KeyCode.PageUp or a3.KeyCode == Enum.KeyCode.Home then
        v1 = -100
    elseif a3.KeyCode == Enum.KeyCode.PageDown or a3.KeyCode == Enum.KeyCode.End then
        v1 = 100
    end

    local X = v2.CanvasPosition.X
    local Y = v2.CanvasPosition.Y

    if a3.KeyCode == Enum.KeyCode.PageUp or a3.KeyCode == Enum.KeyCode.PageDown then
        Y = math.max(0, (math.min(Y + v1, v2.AbsoluteCanvasSize.Y)))
    elseif a3.KeyCode == Enum.KeyCode.Home or a3.KeyCode == Enum.KeyCode.End then
        X = math.max(0, (math.min(X + v1, v2.AbsoluteCanvasSize.X)))
    end

    v2.CanvasPosition = Vector2.new(X, Y)

    return Enum.ContextActionResult.Pass
end

local function EnableKeyboardNavigation(a1, a2, a3)
    -- Line: 73
    -- upvalues: GameSettings (val), GuiService (val), u41 (ref), Players (val), RobloxTranslator (val)
    -- upvalues: SendNotificationInfo (val)
    if not GameSettings.UiNavigationKeyBindEnabled
        or a2 ~= Enum.UserInputState.Begin
        or not GuiService.AutoSelectGuiEnabled then
        return Enum.ContextActionResult.Pass
    end

    if GuiService.SelectedObject then
        GuiService.SelectedObject = nil
        return Enum.ContextActionResult.Sink
    end

    if u41 == nil then
        u41 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    end

    GuiService:Select(u41)

    if GuiService.SelectedObject then
        local u30 = nil
        local u31 = "InGame.NotificationScript2.UINavigation.Title"

        pcall(function() -- Line: 19; upvalues: u30 (ref), RobloxTranslator (upval), u31 (val)
            u30 = RobloxTranslator:FormatByKey(u31)
        end)

        local u36 = nil
        local u37 = "InGame.NotificationScript2.UINavigation.Text"

        pcall(function() -- Line: 19; upvalues: u36 (ref), RobloxTranslator (upval), u37 (val)
            u36 = RobloxTranslator:FormatByKey(u37)
        end)

        SendNotificationInfo:Fire({Duration = 3, Title = u30, Text = u36})
    end

    return Enum.ContextActionResult.Sink
end

local u45 = {}
u45.__index = u45

function u45.new()
    -- Line: 116
    -- upvalues: u45 (val), ContextActionService (val), EnableKeyboardNavigation (val), ScrollSelectedElement (val)
    -- upvalues: GameSettings (val), GuiService (val)
    local v1 = setmetatable(
        {},
        u45
    )
    ContextActionService:BindAction("EnableKeyboardUINavigation", EnableKeyboardNavigation, false, Enum.KeyCode.BackSlash)
    ContextActionService:BindAction("ScrollSelectedElement", ScrollSelectedElement, false, Enum.KeyCode.PageUp, Enum.KeyCode.PageDown, Enum.KeyCode.Home, Enum.KeyCode.End)

    ;(GameSettings:GetPropertyChangedSignal("UiNavigationKeyBindEnabled")):Connect(function()
        -- Line: 121
        -- upvalues: GameSettings (upval), GuiService (upval)
        if not GameSettings.UiNavigationKeyBindEnabled then
            GuiService.SelectedObject = nil
        end
    end)

    return v1
end

return (u45.new())