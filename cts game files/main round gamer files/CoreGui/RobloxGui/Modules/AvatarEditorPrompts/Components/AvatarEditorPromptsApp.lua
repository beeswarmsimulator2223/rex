-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.AvatarEditorPromptsApp
-- Decompile time: 4.58 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local t = require(CorePackages.Packages.t)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local Connection = require(script.Parent.Connection)
local Prompts = script.Parent.Prompts
local AllowInventoryReadAccessPrompt = require(Prompts.AllowInventoryReadAccessPrompt)
local SaveAvatarPrompt = require(Prompts.SaveAvatarPrompt)
local SaveAvatarTimeoutPrompt = require(Prompts.SaveAvatarTimeoutPrompt)
local CreateOutfitPrompt = require(Prompts.CreateOutfitPrompt)
local EnterOutfitNamePrompt = require(Prompts.EnterOutfitNamePrompt)
local SetFavoritePrompt = require(Prompts.SetFavoritePrompt)
local DeleteOutfitPrompt = require(Prompts.DeleteOutfitPrompt)
local RenameOutfitPrompt = require(Prompts.RenameOutfitPrompt)
local UpdateOutfitPrompt = require(Prompts.UpdateOutfitPrompt)
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent.Parent
local PromptType = require(Parent.PromptType)
local ScreenSizeUpdated = require(Parent.Actions.ScreenSizeUpdated)
local u93 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}
local u110 = {
    [PromptType.AllowInventoryReadAccess] = AllowInventoryReadAccessPrompt,
    [PromptType.SaveAvatar] = SaveAvatarPrompt,
    [PromptType.CreateOutfit] = CreateOutfitPrompt,
    [PromptType.EnterOutfitName] = EnterOutfitNamePrompt,
    [PromptType.SetFavorite] = SetFavoritePrompt,
    [PromptType.DeleteOutfit] = DeleteOutfitPrompt,
    [PromptType.RenameOutfit] = RenameOutfitPrompt,
    [PromptType.UpdateOutfit] = UpdateOutfitPrompt,
    [PromptType.SaveAvatarTimeout] = SaveAvatarTimeoutPrompt,
}
local v1 = Roact.PureComponent:extend("AvatarEditorPromptsApp")
v1.validateProps = t.strictInterface({promptType = t.optional(t.userdata), screenSizeUpdated = t.callback})

function v1.init(a1) -- Line: 70; upvalues: u93 (val), UserInputService (val), RoactGamepad (val)
    a1:setState({isGamepad = u93[UserInputService:GetLastInputType()] or false})

    function a1.absoluteSizeChanged(a1_2) -- Line: 75; upvalues: a1 (val)
        a1.props.screenSizeUpdated(a1_2.AbsoluteSize)
    end

    a1.focusController = RoactGamepad.createFocusController()
    a1.selectedCoreGuiObject = nil
    a1.selectedGuiObject = nil
end

function v1.render(a1)
    -- Line: 85
    -- upvalues: u110 (val), Roact (val), Connection (val), ExternalEventConnection (val), UserInputService (val)
    -- upvalues: u93 (val), RoactGamepad (val)
    local v1 = nil

    if a1.props.promptType then
        local v2 = u110[a1.props.promptType]

        if not v2 then
            error("Unexpected prompt type!")
        else
            v1 = Roact.createElement(v2)
        end
    end

    if v1 == nil then
        return nil
    end

    local createElement = Roact.createElement
    local v3 = {
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        AutoLocalize = false,
        DisplayOrder = -1,
    }
    v3[Roact.Change.AbsoluteSize] = a1.absoluteSizeChanged

    return (createElement(
        "ScreenGui",
        v3,
        {
            Connection = Roact.createElement(Connection),
            LastInputTypeConnection = Roact.createElement(
                ExternalEventConnection,
                {
                    event = UserInputService.LastInputTypeChanged,
                    callback = function(a1_2) -- Line: 110; upvalues: a1 (val), u93 (upval)
                        a1:setState({isGamepad = u93[a1_2] or false})
                    end,
                }
            )
                or nil,
            PromptFrame = Roact.createElement(
                RoactGamepad.Focusable.Frame,
                {
                    BackgroundTransparency = 1,
                    focusController = a1.focusController,
                    Size = UDim2.fromScale(1, 1),
                },
                {Prompt = v1}
            )
                or nil,
        }
    ))
end

function v1:revertSelectedGuiObject() -- Line: 128; upvalues: LocalPlayer (val), CoreGui (val), GuiService (val)
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildWhichIsA("PlayerGui")

    if not self.selectedCoreGuiObject then
        if self.selectedGuiObject then
            if self.selectedGuiObject:IsDescendantOf(PlayerGui) then
                GuiService.SelectedObject = self.selectedGuiObject
            end
        end

        GuiService.SelectedCoreObject = nil
    elseif self.selectedCoreGuiObject:IsDescendantOf(CoreGui) then
        GuiService.SelectedCoreObject = self.selectedCoreGuiObject
    else
        if self.selectedGuiObject then
            if self.selectedGuiObject:IsDescendantOf(PlayerGui) then
                GuiService.SelectedObject = self.selectedGuiObject
            end
        end

        GuiService.SelectedCoreObject = nil
    end

    self.selectedCoreGuiObject = nil
    self.selectedGuiObject = nil
end

function v1.didUpdate(a1, a2, a3) -- Line: 144; upvalues: GuiService (val)
    local isGamepad = a1.state.isGamepad and a1.props.promptType ~= nil
    local isGamepad_2 = a3.isGamepad and a2.promptType ~= nil

    if isGamepad ~= isGamepad_2 then
        if isGamepad then
            a1.selectedCoreGuiObject = GuiService.SelectedCoreObject
            a1.selectedGuiObject = GuiService.SelectedObject
            GuiService.SelectedObject = nil

            a1.focusController.captureFocus()

            return
        end

        a1.focusController.releaseFocus()

        if a1.state.isGamepad then
            a1:revertSelectedGuiObject()
        end
    end
end

function v1.willUnmount(a1) -- Line: 163
    if a1.state.isGamepad then
        a1:revertSelectedGuiObject()
    end
end

return RoactRodux.connect(
    function(a1) -- Line: 169
        return {promptType = a1.promptInfo.promptType}
    end,
    function(a1) -- Line: 175; upvalues: ScreenSizeUpdated (val)
        return {
            screenSizeUpdated = function(a1_2) -- Line: 177; upvalues: a1 (val), ScreenSizeUpdated (upval)
                return a1(ScreenSizeUpdated(a1_2))
            end,
        }
    end
)(v1)