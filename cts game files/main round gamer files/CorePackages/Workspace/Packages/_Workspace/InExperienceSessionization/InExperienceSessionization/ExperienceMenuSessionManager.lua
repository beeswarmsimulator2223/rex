-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSessionization.InExperienceSessionization.ExperienceMenuSessionManager
-- Decompile time: 12.53 ms

local SessionType = require(script.Parent.SessionType)
local u5 = {}
u5.__index = u5

function u5.new(a1) -- Line: 37; upvalues: u5 (val); types: a1: userdata?
    local v1 = setmetatable(
        {},
        u5
    )

    if not a1 then
        v1._sessionService = game:GetService("SessionService")
    else
        v1._sessionService = a1
    end

    v1._currentMenuTab = nil

    return v1
end

function u5._setMetadata(a1, a2, a3, a4) -- Line: 50; types: a1: table, a2: string, a3: string, a4: string
    a1._sessionService:SetMetadata(a2, a3, a4)
end

function u5.OpenExperienceMenu(a1, a2) -- Line: 54; upvalues: SessionType (val); types: a1: table, a2: table?
    a1._sessionService:SetSession(SessionType.StructuralIdentifier.Level2a, SessionType.StructuralIdentifier.ExperienceMenu, SessionType.Tag.level3.ExperienceMenu)

    if a2 then
        for k, v in pairs(a2) do
            a1._sessionService:SetMetadata(SessionType.StructuralIdentifier.ExperienceMenu, k, v)
        end
    end
end

function u5.CloseExperienceMenu(a1) -- Line: 67; upvalues: SessionType (val)
    a1:CloseOpenedMenuTab()
    a1._sessionService:RemoveSession(SessionType.StructuralIdentifier.ExperienceMenu)
end

function u5:CloseOpenedMenuTab() -- Line: 72
    if self._currentMenuTab then
        self._sessionService:RemoveSession(self._currentMenuTab)

        self._currentMenuTab = nil
    end
end

function u5:OpenPeopleTab(a2, a3)
    -- Line: 79
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.PeopleTab, SessionType.Tag.level3.PeopleTab)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.PeopleTab, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.PeopleTab
end

function u5:OpenSettingsTab(a2, a3)
    -- Line: 91
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.SettingsTab, SessionType.Tag.level3.SettingsTab)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.SettingsTab, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.SettingsTab
end

function u5:OpenCapturesTab(a2, a3)
    -- Line: 107
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.CapturesTab, SessionType.Tag.level3.CapturesTab)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.CapturesTab, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.CapturesTab
end

function u5:OpenReportTab(a2, a3)
    -- Line: 123
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.ReportTab, SessionType.Tag.level3.ReportTab)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.ReportTab, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.ReportTab
end

function u5:OpenHelpTab(a2, a3)
    -- Line: 135
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.HelpTab, SessionType.Tag.level3.HelpTab)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.HelpTab, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.HelpTab
end

function u5:OpenLeaveExperience(a2, a3)
    -- Line: 147
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.LeaveExperience, SessionType.Tag.level3.LeaveExperience)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.LeaveExperience, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.LeaveExperience
end

function u5:OpenResetCharacter(a2, a3)
    -- Line: 163
    -- upvalues: SessionType (val)
    -- types: self: table, a2: string?, a3: table?
    self._sessionService:SetSession(if not a2 then SessionType.StructuralIdentifier.ExperienceMenu else a2, SessionType.StructuralIdentifier.ResetCharacter, SessionType.Tag.level3.ResetCharacter)

    if a3 then
        for k, v in pairs(a3) do
            self._sessionService:SetMetadata(SessionType.StructuralIdentifier.ResetCharacter, k, v)
        end
    end

    self._currentMenuTab = SessionType.StructuralIdentifier.ResetCharacter
end

function u5.MenuSwitchToPage(a1, a2) -- Line: 179
    if a2 == nil then
        return
    end

    a1:CloseOpenedMenuTab()

    local Name = a2.Name

    if Name == "Players" then
        a1:OpenPeopleTab()
        return
    end

    if Name == "Page" then
        a1:OpenSettingsTab()
        return
    end

    if Name == "Captures" then
        a1:OpenCapturesTab()
        return
    end

    if Name == "ReportAbuseMenuNewContainerPage" then
        a1:OpenReportTab()
        return
    end

    if Name == "Help" then
        a1:OpenHelpTab()
        return
    end

    if Name == "LeaveGamePage" then
        a1:OpenLeaveExperience()
        return
    end

    if Name == "ResetCharacter" then
        a1:OpenResetCharacter()
    end
end

return u5