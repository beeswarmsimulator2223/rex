-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Test.TestContainer
-- Decompile time: 2.66 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local InspectAndBuyReducer = require(Parent_2.Reducers.InspectAndBuyReducer)
local Constants = require(Parent_2.Constants)
local CompactView = require(Parent_2.CompactView)
local WideView = require(Parent_2.WideView)
local renderWithCoreScriptsStyleProvider = require(Parent.Common.renderWithCoreScriptsStyleProvider)
local InspectAndBuyContext = require(Parent_2.Components.InspectAndBuyContext)
local v1 = Roact.Component:extend("TestContainer")

function v1.init(a1)
    -- Line: 23
    -- upvalues: Rodux (val), InspectAndBuyReducer (val), Constants (val), CompactView (val), WideView (val)
    local overrideStore = a1.props.overrideStore
        or Rodux.Store.new(
            InspectAndBuyReducer,
            {},
            {Rodux.thunkMiddleware}
        )
    a1.store = overrideStore
    a1.views = {}
    a1.views[Constants.View.Compact] = CompactView
    a1.views[Constants.View.Wide] = WideView
end

function v1.render(a1)
    -- Line: 33
    -- upvalues: Roact (val), InspectAndBuyContext (val), RoactRodux (val), renderWithCoreScriptsStyleProvider (val)
    local v1 = 0

    for i, j in a1.props[Roact.Children] do
        v1 = v1 + 1
    end

    assert(v1 > 0, "TestContainer: no children provided, nothing will be tested")

    return Roact.createElement(
        InspectAndBuyContext.Provider,
        {value = a1.views},
        {
            Roact.createElement(
                RoactRodux.StoreProvider,
                {store = a1.store},
                {
                    ThemeProvider = renderWithCoreScriptsStyleProvider({
                        InspectMenu = Roact.createElement(
                            "ScreenGui",
                            {},
                            a1.props[Roact.Children]
                        ),
                    }),
                }
            ),
        }
    )
end

return v1