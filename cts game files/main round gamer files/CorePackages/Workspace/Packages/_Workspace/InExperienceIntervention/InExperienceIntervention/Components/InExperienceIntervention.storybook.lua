-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components["InExperienceIntervention.storybook"]
-- Decompile time: 4.18 ms

local Parent = script:FindFirstAncestor("InExperienceIntervention").Parent
local UIBlox = require(Parent.UIBlox)

UIBlox.init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local React = require(Parent.React)
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local LayerCollectorProvider = UIBlox.Core.Layout.LayerCollector.LayerCollectorProvider
local Signal = (require(Parent.AppCommonLib)).Signal

local function MockProviders(a1)
    -- Line: 28
    -- upvalues: FoundationProvider (val), StyleProviderWithDefaultTheme (val), LocalizationProvider (val), Signal (val)
    -- upvalues: LayerCollectorProvider (val), React (val), ProviderContainer (val)
    local v1 = {}
    table.insert(
        v1,
        {class = FoundationProvider, props = {}}
    )

    table.insert(
        v1,
        {
            class = StyleProviderWithDefaultTheme,
            props = {withDarkTheme = true, withUiModeSupport = false},
        }
    )

    table.insert(
        v1,
        {
            class = LocalizationProvider,
            props = {
                localization = {
                    Format = function(a1, a2) -- Line: 48; types: a2: string
                        return a2
                    end,
                    changed = Signal.new(),
                },
            },
        }
    )

    table.insert(
        v1,
        {class = LayerCollectorProvider, props = {}}
    )

    return React.createElement(
        ProviderContainer,
        {providers = v1},
        a1.children
    )
end

return {
    roact = Roact,
    mapStory = function(a1) -- Line: 68; upvalues: Roact (val), MockProviders (val), Cryo (val)
        return function(a1_2) -- Line: 69; upvalues: Roact (upval), MockProviders (upval), a1 (val), Cryo (upval)
            return Roact.createElement(
                MockProviders,
                {},
                {
                    story = Roact.createElement(
                        a1,
                        Cryo.Dictionary.union(
                            a1_2 and a1_2.definition and a1_2.definition.props or {},
                            a1_2
                        )
                    ),
                }
            )
        end
    end,
}