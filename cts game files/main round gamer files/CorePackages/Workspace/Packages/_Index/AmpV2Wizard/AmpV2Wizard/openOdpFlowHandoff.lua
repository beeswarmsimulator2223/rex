-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.openOdpFlowHandoff
-- Decompile time: 2.88 ms

local Parent = script.Parent.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRodux = require(Parent.NavigationRodux)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = (require(Parent.RobloxAppNavigation)).NavigationCommands

return function(a1)
    -- Line: 8
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationRodux (val), NavigationCommands (val)
    return function(a1_2)
        -- Line: 9
        -- upvalues: AppPage (upval), a1 (val), FFlagSignalsNavP3Dispatch (upval), NavigationRodux (upval)
        -- upvalues: NavigationCommands (upval)
        local v1 = {name = AppPage.AmpV2Wizard, extraProps = a1}
        local v2 = if not FFlagSignalsNavP3Dispatch then
            NavigationRodux.Selectors.selectCurrentLegacyPage(a1_2:getState())
        else
            NavigationRodux.GetLegacyNavigationStore(false).getCurrentPage(false)
        local extraProps = v2.extraProps
        local odpSessionId = if not a1.flow then
            nil
        else
            if a1.flow.name ~= "OdpCheckpointResume" then
                nil
            else
                a1.flow.props.odpSessionId

        if odpSessionId
            and v2.name == AppPage.AmpV2Wizard
            and extraProps
            and extraProps.flow
            and extraProps.flow.name == "OdpCheckpointResume"
            and extraProps.flow.props.odpSessionId == odpSessionId then
            return
        end

        local v3 = v2.name == AppPage.GenericWebPage

        if FFlagSignalsNavP3Dispatch then
            if v3 then
                NavigationCommands.fromWebView(NavigationCommands.fromLegacyPage(v1), true)
                return
            end

            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), true)

            return
        end

        if v3 then
            a1_2:dispatch((NavigationRodux.Thunks.NavigateFromWebView(v1, true)))
            return
        end

        a1_2:dispatch((NavigationRodux.Thunks.NavigateDown(v1, true)))
    end
end