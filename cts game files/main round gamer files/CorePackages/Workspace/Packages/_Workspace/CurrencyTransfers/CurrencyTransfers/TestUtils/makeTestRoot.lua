-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.TestUtils.makeTestRoot
-- Decompile time: 2.04 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local TransferContext = require(CurrencyTransfers.Contexts.TransferContext)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider

return function(a1)
    -- Line: 16
    -- upvalues: Localization (val), LocalizationService (val), React (val), LocalizationProvider (val)
    -- upvalues: FoundationProvider (val), Foundation (val), TransferContext (val)
    -- types: a1: table
    local u5 = Localization.new(LocalizationService.RobloxLocaleId)
    return function(a1_2)
        -- Line: 18
        -- upvalues: React (upval), LocalizationProvider (upval), u5 (val), FoundationProvider (upval)
        -- upvalues: Foundation (upval), TransferContext (upval), a1 (val)
        return React.createElement(
            LocalizationProvider,
            {localization = u5},
            {
                React.createElement(
                    FoundationProvider,
                    {colorMode = Foundation.Enums.ColorMode.Dark},
                    {
                        React.createElement(
                            TransferContext.Provider,
                            {value = a1.transferStore},
                            a1_2.children
                        ),
                    }
                ),
            }
        )
    end
end