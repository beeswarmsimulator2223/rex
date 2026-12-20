-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.OpenFiatPurchasePage
-- Decompile time: 1.33 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2)
    -- Line: 12
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: AppPage (upval), a1 (val), a2 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
        -- upvalues: NavigateDown (upval)
        local v1 = {
            name = AppPage.GenericWebPage,
            detail = a1,
            extraProps = {titleKey = "Feature.PaidAccessPurchases.Webview.Title.Checkout", onClose = a2},
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1_2:dispatch((NavigateDown(v1)))
    end
end