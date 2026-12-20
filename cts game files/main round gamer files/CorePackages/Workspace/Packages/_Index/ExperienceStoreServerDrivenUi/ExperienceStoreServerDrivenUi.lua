-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi
-- Decompile time: 0.66 ms

return {
    DevStoreSeeAllPage = function() -- Line: 9
        return require(script.Components.DevStoreSeeAllPage)
    end,
    GameItemDetailsPage = function() -- Line: 12
        return require(script.Components.GameItemDetailsPage)
    end,
    SduiVirtualGameItemText = require(script.Components.SduiVirtualGameItemText),
    navigateToDevStoreSeeAll = function(...) -- Line: 16
        return require(script.Navigation.navigateToDevStoreSeeAll)(...)
    end,
    registerExperienceStoreActions = require(script.Actions.registerExperienceStoreActions),
    registerExperienceStoreComponents = require(script.System.registerExperienceStoreComponents),
    ["jest.config"] = script["jest.config"],
}