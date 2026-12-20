-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Components.ModalBasedSelectorDialogController
-- Decompile time: 4.75 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(AbuseReportMenu.Components.Constants)
local ModalBaseSelectorDialog = require(AbuseReportMenu.Components.ModalBaseSelectorDialog)
local FFlagHideShortcutsOnReportDropdown = require(AbuseReportMenu.Flags.FFlagHideShortcutsOnReportDropdown)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isSpatial = nil
local UIManager = nil
local PanelType = nil

if isInExperienceUIVREnabled then
    isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
    local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
    UIManager = VrSpatialUi.UIManager
    PanelType = VrSpatialUi.Constants.PanelType
end

local u59 = {}

return {
    mountModalSelector = function(a1, a2, a3, a4, a5, a6)
        -- Line: 58
        -- upvalues: GuiService (val), isInExperienceUIVREnabled (val), isSpatial (ref), UIManager (ref)
        -- upvalues: PanelType (ref), u59 (val), CoreGui (val), Constants (val)
        -- upvalues: FFlagHideShortcutsOnReportDropdown (val), Roact (val), ModalBaseSelectorDialog (val)
        local Frame_2, ScreenGui
        local GuiInset = GuiService:GetGuiInset()

        if not isInExperienceUIVREnabled then
            if not u59.modalSelectorScreenGui then
                ScreenGui = Instance.new("ScreenGui")
                ScreenGui.Name = "ModalSelectorDialogGui"
                ScreenGui.DisplayOrder = 7
                ScreenGui.Enabled = true
                ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                ScreenGui.Parent = CoreGui:FindFirstChild(Constants.AbuseReportMenuPlaceholderFrame, true)
                u59.modalSelectorScreenGui = ScreenGui
                Frame_2 = Instance.new("Frame")
                Frame_2.BackgroundTransparency = 1
                Frame_2.Position = UDim2.new(0, 0, 0, -GuiInset.Y)
                Frame_2.Size = UDim2.new(1, 0, 1, GuiInset.Y)
                Frame_2.Parent = u59.modalSelectorScreenGui
                u59.modalSelectorFrame = Frame_2
            end
        elseif isSpatial() then
            local v1 = (UIManager.getInstance()):getPanelObject(PanelType.MoreMenu)
            local Frame = Instance.new("Frame")
            Frame.BackgroundTransparency = 1
            Frame.Position = UDim2.new(0, 0, 0, 0)
            Frame.Size = UDim2.new(1, 0, 1, 0)
            Frame.ZIndex = 10
            Frame.Parent = v1
            u59.modalSelectorFrame = Frame
        elseif not u59.modalSelectorScreenGui then
            ScreenGui = Instance.new("ScreenGui")
            ScreenGui.Name = "ModalSelectorDialogGui"
            ScreenGui.DisplayOrder = 7
            ScreenGui.Enabled = true
            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            ScreenGui.Parent = CoreGui:FindFirstChild(Constants.AbuseReportMenuPlaceholderFrame, true)
            u59.modalSelectorScreenGui = ScreenGui
            Frame_2 = Instance.new("Frame")
            Frame_2.BackgroundTransparency = 1
            Frame_2.Position = UDim2.new(0, 0, 0, -GuiInset.Y)
            Frame_2.Size = UDim2.new(1, 0, 1, GuiInset.Y)
            Frame_2.Parent = u59.modalSelectorScreenGui
            u59.modalSelectorFrame = Frame_2
        end

        if FFlagHideShortcutsOnReportDropdown and a6 ~= nil then
            a6()
        end

        u59.modalSelectorHandle = Roact.mount(
            Roact.createElement(
                ModalBaseSelectorDialog,
                {
                    isShown = true,
                    cellData = a3,
                    viewportHeight = a1,
                    viewportWidth = a2,
                    onSelect = a4,
                    onClose = a5,
                }
            ),
            u59.modalSelectorFrame,
            "ModalSelectorDialog"
        )
    end,
    unmountModalSelector = function() -- Line: 34; upvalues: u59 (val), Roact (val), isInExperienceUIVREnabled (val)
        if u59.modalSelectorHandle ~= nil then
            Roact.unmount(u59.modalSelectorHandle)

            u59.modalSelectorHandle = nil
        end

        if not isInExperienceUIVREnabled then
            if u59.modalSelectorScreenGui ~= nil then
                u59.modalSelectorFrame.Parent = nil
                u59.modalSelectorFrame = nil
                u59.modalSelectorScreenGui = nil
            end

            return
        end

        if u59.modalSelectorFrame ~= nil then
            u59.modalSelectorFrame.Parent = nil
            u59.modalSelectorFrame = nil
        end

        if u59.modalSelectorScreenGui == nil then
            return
        end

        u59.modalSelectorScreenGui = nil
    end,
}