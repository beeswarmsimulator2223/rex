-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.mountTeamCreateViewer
-- Decompile time: 2.66 ms

local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local FFlagBuildExperienceWorldJoystick = require(Parent.SharedFlags).FFlagBuildExperienceWorldJoystick
local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
local createTeamCreateFreeCamera = require(BuildExperience.createTeamCreateFreeCamera)
local createWorldTouchInput = require(BuildExperience.WorldTouchControls.createWorldTouchInput)
local mountChatSheet = require(BuildExperience.mountChatSheet)
local mountLibrary = require(BuildExperience.mountLibrary)
local mountWorldTouchControls = require(BuildExperience.mountWorldTouchControls)
local u44 = false
local u45 = false

return function(a1, a2)
    -- Line: 21
    -- upvalues: u44 (ref), BuildModeLaunch (val), mountLibrary (val), u45 (ref), StarterGui (val)
    -- upvalues: FFlagBuildExperienceWorldJoystick (val), createWorldTouchInput (val), createTeamCreateFreeCamera (val)
    -- upvalues: GetLibraryStore (val), RunService (val), mountChatSheet (val), mountWorldTouchControls (val)
    -- types: a1: number, a2: userdata?
    if not u44 then
        u44 = true
        BuildModeLaunch:applyViewerTheme()
        mountLibrary(nil, BuildModeLaunch:getChatSessionId(a1))
    end

    if a2 ~= nil and not u45 then
        u45 = true
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

        local v1 = if not FFlagBuildExperienceWorldJoystick then nil else createWorldTouchInput()
        RunService.RenderStepped:Connect((if v1 == nil then createTeamCreateFreeCamera(workspace.CurrentCamera, a2, GetLibraryStore()) else createTeamCreateFreeCamera(workspace.CurrentCamera, a2, GetLibraryStore(), nil, nil, v1)).step)
        mountChatSheet()

        if v1 ~= nil then
            mountWorldTouchControls(v1)
        end
    end
end