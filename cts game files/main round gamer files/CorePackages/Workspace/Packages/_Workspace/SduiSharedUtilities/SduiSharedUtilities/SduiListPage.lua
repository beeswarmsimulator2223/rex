-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiListPage
-- Decompile time: 2.84 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local AppPageShell = require(Parent.AppPageShell)
require(Parent.SduiCoreSystem)
require(SduiSharedUtilities.SduiIntegrationTypes)

local useComponentConfig = require(SduiSharedUtilities.hooks.useComponentConfig)
local useSduiPageListContent = require(SduiSharedUtilities.hooks.useSduiPageListContent)
local u29 = {}

return function(a1)
    -- Line: 46
    -- upvalues: useComponentConfig (val), React (val), u29 (val), useSduiPageListContent (val), AppPageShell (val)
    -- types: a1: table
    local configKey = a1.configKey
    local v1 = useComponentConfig(configKey, a1.contentIdentifier)
    local v2 = React.useRef(nil)

    if v2.current == nil and v1 ~= nil then
        v2.current = if a1.listContent == nil then false else a1.listContent
    end

    local current = v2.current
    local v3 = if current == nil then u29[configKey] else current
    local v4 = useSduiPageListContent({
        listContent = if type(v3) ~= "table" then nil else v3,
        rootConfig = v1,
        configKey = configKey,
        sduiContext = a1.sduiContext,
        localAnalyticsData = a1.localAnalyticsData,
        refreshSignal = a1.refreshSignal,
        defaultFocusRef = a1.defaultFocusRef,
    })

    if current ~= nil then
        u29[configKey] = if v4 == nil then
            false
        else
            if type(current) ~= "table" then false else current
    end

    local pageProps = a1.pageProps

    if v4 ~= nil then
        pageProps = table.clone(pageProps)
        pageProps.contentConfig = v4
    end

    local v5 = React.createElement(AppPageShell.Page, pageProps)

    return React.createElement(
        React.Fragment,
        nil,
        if v4 == nil then {Scroll = v5} else {List = v5}
    )
end