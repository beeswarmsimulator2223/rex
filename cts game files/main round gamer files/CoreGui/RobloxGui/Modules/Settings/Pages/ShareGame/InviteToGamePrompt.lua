-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.InviteToGamePrompt
-- Decompile time: 5.79 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local Modules = RobloxGui.Modules
local Settings = Modules.Settings
local Constants = require(Modules.Settings.Pages.ShareGame.Constants)
local GameInviteEvents = require(CorePackages.Workspace.Packages.GameInvite).GameInviteEvents
local ShareGame = Settings.Pages.ShareGame
local FullModalShareGameComponent = require(ShareGame.Components.FullModalShareGameComponent)
local AppReducer = require(ShareGame.AppReducer)
local renderWithCoreScriptsStyleProvider = require(Modules.Common.renderWithCoreScriptsStyleProvider)
local InviteStore = require(ShareGame.InviteStore)
local GetFFlagEnableSharedInviteStore = require(Modules.Flags.GetFFlagEnableSharedInviteStore)
local GetFFlagAbuseReportAnalyticsHasLaunchData = require(Modules.Settings.Flags.GetFFlagAbuseReportAnalyticsHasLaunchData)
local u71 = {}
u71.__index = u71

function u71.new(a1) -- Line: 40; upvalues: u71 (val)
    local v1 = {isActive = false, mountTarget = a1}
    setmetatable(v1, u71)

    return v1
end

function u71.withSocialServiceAndLocalPlayer(a1, a2, a3) -- Line: 50
    a1.socialService = a2
    a1.localPlayer = a3

    return a1
end

function u71.withAnalytics(a1, a2) -- Line: 56
    a1.analytics = a2
    return a1
end

function u71.withRequestImpl(a1, a2) -- Line: 61
    a1.requestImpl = a2
    return a1
end

function u71:_createTree(a2, a3)
    -- Line: 66
    -- upvalues: GetFFlagEnableSharedInviteStore (val), InviteStore (val), Rodux (val), AppReducer (val)
    -- upvalues: renderWithCoreScriptsStyleProvider (val), Roact (val), FullModalShareGameComponent (val)
    -- types: self: table, a2: boolean, a3: table?
    return renderWithCoreScriptsStyleProvider({
        FullModalShareGame = Roact.createElement(
            FullModalShareGameComponent,
            {
                store = if not GetFFlagEnableSharedInviteStore() then
                    Rodux.Store.new(
                        AppReducer,
                        nil,
                        {Rodux.thunkMiddleware}
                    )
                else
                    InviteStore,
                isVisible = a2,
                analytics = self.analytics,
                promptMessage = a3 and a3.promptMessage,
                inviteUserId = a3 and a3.inviteUserId,
                inviteMessageId = a3 and a3.inviteMessageId,
                launchData = a3 and a3.launchData,
                isLoading = a3 and a3.isLoading,
                requestImpl = self.requestImpl,
                onAfterClosePage = function(a1) -- Line: 81; upvalues: self (val)
                    self:hide({})
                end,
            }
        ),
    })
end

function u71.show(a1, a2)
    -- Line: 95
    -- upvalues: Constants (val), GameInviteEvents (val), GetFFlagAbuseReportAnalyticsHasLaunchData (val), Roact (val)
    -- upvalues: ContextActionService (val)
    -- types: a1: table, a2: table?
    if a1.isActive then
        return
    end

    a1.isLoading = a2 and a2.isLoading
    a1.isActive = not a1.isLoading

    if a2 then
        local DeveloperSingle = if not a2.inviteUserId then
            Constants.Triggers.DeveloperMultiple
        else
            Constants.Triggers.DeveloperSingle
        local v1 = false

        if a2.launchData ~= nil then
            v1 = a2.launchData ~= ""
        end

        a1.analytics:sendEvent(
            DeveloperSingle,
            GameInviteEvents.ModalOpened,
            if not GetFFlagAbuseReportAnalyticsHasLaunchData() then nil else {isLaunchDataProvided = v1}
        )
    end

    if a1.instance then
        a1.instance = Roact.update(a1.instance, a1:_createTree(true, a2))
    else
        a1.instance = Roact.mount(a1:_createTree(true, a2), a1.mountTarget, "invitePrompt")
    end

    if a1.analytics and not a1.isLoading then
        a1.analytics:inputShareGameEntryPoint()
    end

    local ButtonB = Enum.KeyCode.ButtonB
    local Backspace = Enum.KeyCode.Backspace

    ContextActionService:BindCoreAction(
        "hideInvitePrompt",
        function(a1_2, a2, a3) -- Line: 124; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1:hide()
            end
        end,
        false,
        ButtonB,
        Backspace
    )
end

function u71:hide(a2) -- Line: 131; upvalues: Roact (val), ContextActionService (val), GuiService (val)
    if not self.isActive and not self.isLoading then
        return
    end

    self.isLoading = false
    self.isActive = false
    self.instance = Roact.update(self.instance, self:_createTree(false))

    if self.socialService and self.localPlayer then
        self.socialService:InvokeGameInvitePromptClosed(
            self.localPlayer,
            {}
        )
    end

    ContextActionService:UnbindCoreAction("hideInvitePrompt")

    GuiService.SelectedCoreObject = nil
    GuiService:RemoveSelectionGroup("invitePrompt")
end

function u71.destruct(a1) -- Line: 148; upvalues: Roact (val)
    if a1.instance then
        Roact.unmount(a1.instance)
    end
end

return u71