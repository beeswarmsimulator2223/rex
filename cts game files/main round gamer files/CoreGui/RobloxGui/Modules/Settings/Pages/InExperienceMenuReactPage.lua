-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.InExperienceMenuReactPage
-- Decompile time: 2.27 ms

local CorePackages = game:GetService("CorePackages")
local SettingsShowSignal = (require(CorePackages.Workspace.Packages.CoreScriptsCommon)).SettingsShowSignal
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Parent = script.Parent.Parent
local EnumReactPage = require(Parent.EnumReactPage)
local PortalWithFoundationStylelink = require(Parent.Components.PortalWithFoundationStylelink)
local ReactPageSignal = require(Parent.ReactPageSignal)
local TraversalHistoryPage = (require(Parent.Components.Traversal)).TraversalHistoryPage

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 25
        -- upvalues: ReactPageSignal (val), SignalsReact (val), EnumReactPage (val), React (val)
        -- upvalues: TraversalHistoryPage (val), SettingsShowSignal (val), PortalWithFoundationStylelink (val)
        -- types: a1: table
        local u8 = SignalsReact.useSignalState((ReactPageSignal(false)).currentReactPage)
        local v1 = nil

        if u8 == EnumReactPage.TraversalHistory then
            v1 = React.createElement(TraversalHistoryPage)
        end

        local v2 = {u8}
        React.useEffect(
            function() -- Line: 34; upvalues: u8 (val), a1 (val)
                if not u8 then
                    return
                end

                a1.onMount()

                return a1.onUnmount
            end,
            v2
        )

        React.useEffect(
            function() -- Line: 42; upvalues: SettingsShowSignal (upval), a1 (val)
                local u4 = SettingsShowSignal:connect(function(a1_2) -- Line: 43; upvalues: a1 (upval)
                    if not a1_2 then
                        a1.onUnmount()
                    end
                end)
                return function() -- Line: 48; upvalues: u4 (val)
                    u4:Disconnect()
                end
            end,
            {}
        )

        return React.createElement(
            PortalWithFoundationStylelink,
            {parent = a1.mountTo},
            {Page = v1}
        )
    end)
)