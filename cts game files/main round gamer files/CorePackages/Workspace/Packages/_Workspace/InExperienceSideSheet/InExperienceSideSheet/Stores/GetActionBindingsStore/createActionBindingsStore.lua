-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Stores.GetActionBindingsStore.createActionBindingsStore
-- Decompile time: 9.12 ms

local ContextActionService = game:GetService("ContextActionService")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Signals = require(Parent.Signals)
local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local Enums = require(InExperienceSideSheet.Common.Enums)
local GetIntegrationsStore = require(InExperienceSideSheet.Stores.GetIntegrationsStore)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local Flags = require(InExperienceSideSheet.Flags)
local SharedFlags = require(Parent.SharedFlags)
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = (require(Parent.PioneerUtils)).isPioneerLaunch

local function createActionBinding(a1) -- Line: 40; upvalues: Signals (val); types: a1: table?
    local v1, v2 = Signals.createSignal(true)
    local v3, v4 = Signals.createSignal(function() -- Line: 42
        return function() -- Line: 43
        end
    end)

    return {
        keyCodes = a1,
        getOnActivated = v3,
        setOnActivated = v4,
        getIsEnabled = v1,
        setIsEnabled = v2,
    }
end

return function()
    -- Line: 55
    -- upvalues: Enums (val), createActionBinding (val), FFlagShowSwitchServerButton (val), isPioneerLaunch (val)
    -- upvalues: Signals (val), GetIntegrationsStore (val), FFlagSideSheetOpenPeoplePage (val)
    -- upvalues: closePeoplePageOpenedWithSideSheet (val), toggleSideSheet (val), SidesheetAnalytics (val)
    -- upvalues: AnalyticsConstants (val), getSideSheetVisibility (val), ContextActionService (val)
    local u0 = {}
    u0[Enums.ActionBinding.Leave] = (createActionBinding({Enum.KeyCode.L, Enum.KeyCode.ButtonX}))
    u0[Enums.ActionBinding.Respawn] = (createActionBinding({Enum.KeyCode.R, Enum.KeyCode.ButtonY}))

    if FFlagShowSwitchServerButton or isPioneerLaunch() then
        u0[Enums.ActionBinding.SwitchServer] = (createActionBinding(nil))
    end

    local u31 = Signals.createEffect(function(a1)
        -- Line: 65
        -- upvalues: GetIntegrationsStore (upval), u0 (val), FFlagSideSheetOpenPeoplePage (upval)
        -- upvalues: closePeoplePageOpenedWithSideSheet (upval), toggleSideSheet (upval), SidesheetAnalytics (upval)
        -- upvalues: AnalyticsConstants (upval)
        local v1

        for i, j in (GetIntegrationsStore(a1).getSessionActionIntegrations(a1)) do
            v1 = u0[j.id]

            if v1 then
                v1.setOnActivated(function()
                    -- Line: 73
                    -- upvalues: j (val), FFlagSideSheetOpenPeoplePage (upval)
                    -- upvalues: closePeoplePageOpenedWithSideSheet (upval), toggleSideSheet (upval)
                    -- upvalues: SidesheetAnalytics (upval), AnalyticsConstants (upval)
                    return function()
                        -- Line: 74
                        -- upvalues: j (upval), FFlagSideSheetOpenPeoplePage (upval)
                        -- upvalues: closePeoplePageOpenedWithSideSheet (upval), toggleSideSheet (upval)
                        -- upvalues: SidesheetAnalytics (upval), AnalyticsConstants (upval)
                        j.activated()

                        if FFlagSideSheetOpenPeoplePage then
                            closePeoplePageOpenedWithSideSheet()
                        end

                        toggleSideSheet(false)
                        SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.ItemSelected)
                    end
                end)
            end
        end
    end)
    local u35 = Signals.createEffect(function(a1)
        -- Line: 88
        -- upvalues: getSideSheetVisibility (upval), u0 (val), isPioneerLaunch (upval)
        -- upvalues: FFlagShowSwitchServerButton (upval), ContextActionService (upval)
        local keyCodes, v1, v2

        if not getSideSheetVisibility(a1) then
            for i in u0 do
                ContextActionService:UnbindCoreAction(i)
            end

            return
        end

        local v3 = nil
        local v4 = nil
        local v5 = a1

        for j, k in u0, v3, v4 do
            if isPioneerLaunch() then
                if k.keyCodes ~= nil then
                    if not k.getIsEnabled(v5) then
                        ContextActionService:UnbindCoreAction(j)
                    else
                        v2 = ContextActionService
                        keyCodes = k.keyCodes
                        v1 = unpack(keyCodes)

                        v2:BindCoreAction(
                            j,
                            function(a1, a2, a3) -- Line: 95; upvalues: k (val)
                                if a2 == Enum.UserInputState.Begin then
                                    k.getOnActivated()()
                                end
                            end,
                            false,
                            v1
                        )
                    end
                end
            elseif not FFlagShowSwitchServerButton or k.keyCodes ~= nil then
                if not k.getIsEnabled(v5) then
                    ContextActionService:UnbindCoreAction(j)
                else
                    v2 = ContextActionService
                    keyCodes = k.keyCodes
                    v1 = unpack(keyCodes)

                    v2:BindCoreAction(
                        j,
                        function(a1, a2, a3) -- Line: 95; upvalues: k (val)
                            if a2 == Enum.UserInputState.Begin then
                                k.getOnActivated()()
                            end
                        end,
                        false,
                        v1
                    )
                end
            end
        end
    end)

    return {
        sessionActionBindings = u0,
        cleanUp = function() -- Line: 115; upvalues: u35 (val), u31 (val)
            u35()
            u31()
        end,
    }
end