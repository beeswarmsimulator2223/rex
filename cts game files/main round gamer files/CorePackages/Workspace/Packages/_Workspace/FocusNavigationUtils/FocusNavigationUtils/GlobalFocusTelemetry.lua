-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.GlobalFocusTelemetry
-- Decompile time: 6.84 ms

local TelemetryService = game:GetService("TelemetryService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local u15 = {
    eventName = "GlobalAutoFocusFailureCounter",
    throttlingPercentage = 10000,
    description = "Records the number of times we detect global autofocus failing. If focus is re-gained, this re-enables the app to increment the counter again.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 6, 17},
}
local u22 = {
    eventName = "GlobalAutoFocusRecoveryCounter",
    throttlingPercentage = 10000,
    description = "Records the number of times we detect global autofocus recovery. If focus is regained then and lost again, this re-enables the app to increment the counter again.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 6, 17},
}
local u29 = {
    eventName = "GlobalAutoFocusFailureEvent",
    throttlingPercentage = 10000,
    description = "Records data associated with global autofocus failing. If focus is re-gained, this re-enables the app to send another event.",
    backends = {"Points"},
    lastUpdated = {26, 6, 17},
}

return {
    sendAutoFocusFailureCounter = function(a1) -- Line: 29; upvalues: TelemetryService (val), u15 (val); types: a1: table
        TelemetryService:LogCounter(
            u15,
            {
                customFields = {FailureReason = if #a1 ~= 0 then "FocusingTargetFailed" else "NoFocusTargets"},
            }
        )
    end,
    sendAutoFocusRecoveryCounter = function() -- Line: 38; upvalues: TelemetryService (val), u22 (val), RunService (val)
        TelemetryService:LogCounter(u22)

        if RunService:IsStudio() then
            warn("[GlobalFocusTelemetry] Global autofocus recovered")
        end
    end,
    sendAutoFocusFailureEvent = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 45
        -- upvalues: GuiService (val), TelemetryService (val), u29 (val), RunService (val)
        -- types: a1: userdata?, a2: table, a3: table, a4: table, a5: string?, a6: string?, a7: string?
        local upper, v1, v2, v3, v4, v5, v6
        local v7 = {
            SelectedCoreObject = if not GuiService.SelectedCoreObject then
                "nil"
            else
                GuiService.SelectedCoreObject:GetFullName(),
        }
        v7.SelectedObject = if not GuiService.SelectedObject then
            "nil"
        else
            GuiService.SelectedObject:GetFullName()
        v7.FocusedGuiObject = if not a1 then "nil" else a1:GetFullName()
        v7.OverlayType = a7
        v7.PrevRoute = a5
        v7.CurrentRoute = a6

        if not a2 then
            v4, v5 = a3, a4
        else
            v6 = nil
            v1 = nil
            v4, v5 = a3, a4

            for i, j in a2, v6, v1 do
                v2 = "PrevFocusTarget" .. i
                v7[v2] = if not j then "nil" else j:GetFullName()
            end
        end

        v6 = nil
        v1 = nil

        for k, n in v4, v6, v1 do
            v2 = "FocusTarget" .. k
            v7[v2] = if not n then "nil" else n:GetFullName()
        end

        if v5.moderationOverlay then
            v7.FocusPriority = "ModerationOverlay"
        elseif v5.centralOverlay then
            v7.FocusPriority = "CentralOverlay"
        elseif v5.contextualMenu then
            v7.FocusPriority = "ContextualMenu"
        elseif v5.popUp then
            v7.FocusPriority = "PopUp"
        elseif v5.peekView then
            v7.FocusPriority = "PeekView"
        elseif v5.routerView then
            v7.FocusPriority = "RouterView"
        elseif v5.subRouterView then
            v7.FocusPriority = "SubRouterView"
        elseif v5.globalNavBar then
            v7.FocusPriority = "GlobalNavBar"
        elseif v5.searchBar then
            v7.FocusPriority = "SearchBar"
        elseif v5.auxiliaryView then
            v7.FocusPriority = "AuxiliaryView"
        elseif v5.headerView then
            v7.FocusPriority = "HeaderView"
        end

        for k2, v in pairs(v5) do
            upper = string.upper
            v3 = "FocusSurface_" .. (k2:gsub("^%l", upper))
            v7[v3] = if not v then "nil" else v:GetFullName()
        end

        TelemetryService:LogEvent(
            u29,
            {
                customFields = v7,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
            }
        )

        if RunService:IsStudio() then
            warn("[GlobalFocusTelemetry] Global Auto Focus Failed:", v7)
        end
    end,
}