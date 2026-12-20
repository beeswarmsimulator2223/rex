-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.TestHelpers.createTreeWithProviders
-- Decompile time: 3.10 ms

local Parent = script:FindFirstAncestor("UserRelationshipModals").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RoactRodux = require(Parent.RoactRodux)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Rodux = require(Parent.Rodux)
local mockLocalization = require(script.Parent.mockLocalization)

return function(a1, a2)
    -- Line: 12
    -- upvalues: Rodux (val), React (val), LocalizationProvider (val), mockLocalization (val), Foundation (val)
    -- upvalues: RoactRodux (val)
    -- types: a2: table?
    local store

    if a2 == nil then
        local new = Rodux.Store.new
        local v1 = {Rodux.thunkMiddleware}
        store = new(
            function() -- Line: 15
                return {UserRelationshipModals = {LocalUserId = 456, NetworkStatus = {}}}
            end,
            {},
            v1
        )
    else
        store = a2.store
    end

    return React.createElement(
        LocalizationProvider,
        {localization = mockLocalization},
        {
            Provider = React.createElement(
                Foundation.FoundationProvider,
                {colorMode = "Dark", preferences = {reducedMotion = true}},
                {
                    React.createElement(
                        RoactRodux.StoreProvider,
                        {store = store},
                        {component = a1}
                    ),
                }
            ),
        }
    )
end