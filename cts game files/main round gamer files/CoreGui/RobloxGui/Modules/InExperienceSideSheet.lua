-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InExperienceSideSheet
-- Decompile time: 1.90 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local TopBar = require(RobloxGui.Modules.TopBar)
local SideSheetTraversalButtonContainer = if not InExperienceSideSheet.Flags.FFlagMoveTraversalButtonToSideSheet then
    nil
else
    require(script.SideSheetTraversalButtonContainer)
local FIntSideSheetLoadBehavior = InExperienceSideSheet.Flags.FIntSideSheetLoadBehavior

local function createSideSheet()
    -- Line: 23
    -- upvalues: InExperienceSideSheet (val), VoiceStateContext (val), ChatSelector (val)
    -- upvalues: SideSheetTraversalButtonContainer (val), TopBar (val)
    return InExperienceSideSheet.createSideSheet(
        {VoiceStateContext.Provider},
        {ChatSelector = ChatSelector, TraversalButton = SideSheetTraversalButtonContainer},
        TopBar.store
    )
end

if FIntSideSheetLoadBehavior == InExperienceSideSheet.Constants.SideSheetLoadBehavior.Startup then
    return (createSideSheet())
end

InExperienceSideSheet.scheduleSideSheetCreation(createSideSheet)

return nil