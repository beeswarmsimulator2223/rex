-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.makeWrapWithProviders
-- Decompile time: 6.16 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local Style = require(Parent.Style)
local FoundationProvider = Foundation.FoundationProvider
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local CapturesContext = require(Parent_2.Context.CapturesContext)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local Constants = require(Parent_2.Constants)

require(Parent_2.Types)

return function(a1, a2)
    -- Line: 24
    -- upvalues: React (val), FoundationProvider (val), Foundation (val), Roact (val), RoactRodux (val)
    -- upvalues: CapturesPolicy (val), StyleProviderWithDefaultTheme (val), LocalizationProvider (val)
    -- upvalues: Localization (val), CapturesContext (val), Constants (val)
    local function u2(a1, a2) -- Line: 27; upvalues: React (upval); types: a1: string?, a2: table
        if not a1 then
            return a2
        end

        return React.createElement(
            "Folder",
            {Name = a1},
            a2
        )
    end

    return function(a1_2, a2_2, a3, a4, a5)
        -- Line: 37
        -- upvalues: React (upval), FoundationProvider (upval), Foundation (upval), Roact (upval), RoactRodux (upval)
        -- upvalues: a1 (val), CapturesPolicy (upval), StyleProviderWithDefaultTheme (upval)
        -- upvalues: LocalizationProvider (upval), Localization (upval), a2 (val), CapturesContext (upval), u2 (val)
        -- upvalues: Constants (upval)
        -- types: a3: table, a4: string?, a5: table?
        return Roact.mount(
            React.createElement(
                RoactRodux.StoreProvider,
                {store = a1},
                {
                    PolicyProvider = Roact.createElement(
                        CapturesPolicy.Provider,
                        {policy = {CapturesPolicy.Mapper}},
                        {
                            StyleProvider = React.createElement(
                                StyleProviderWithDefaultTheme,
                                {withDarkTheme = true},
                                {
                                    LocalizationProvider = Roact.createElement(
                                        LocalizationProvider,
                                        {
                                            localization = Localization.new(a2.LocalizationService.RobloxLocaleId),
                                        },
                                        {
                                            ContextProvider = Roact.createElement(
                                                CapturesContext.Provider,
                                                {value = a2_2},
                                                {Portal = Roact.createElement(
                                                    Roact.Portal,
                                                    {target = a1_2},
                                                    u2(
                                                        a4,
                                                        if not a5
                                                            or a5.withFoundationProvider ~= false then
                                                            {FoundationProvider = React.createElement(
                                                                FoundationProvider,
                                                                {colorMode = Foundation.Enums.ColorMode.Dark},
                                                                {a3}
                                                            )}
                                                        else
                                                            a3
                                                    )
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
            nil,
            Constants.ReactName
        )
    end
end