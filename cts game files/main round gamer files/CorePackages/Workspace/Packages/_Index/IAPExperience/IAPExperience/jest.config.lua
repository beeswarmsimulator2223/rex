-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience["jest.config"]
-- Decompile time: 0.97 ms

local Parent = script.Parent.Parent
local JestConfigs = require(Parent.Dev.JestConfigs)

return {
    displayName = "IAPExperience",
    testMatch = {
        "**/*.test",
        "!**/EconomicRestriction/**",
        "!**/Generic/DiscountRow.test",
        "!**/Generic/DiscountSummary.test",
        "!**/Generic/PriceLineItem.test",
        "!**/Generic/PriceSummary.test",
        "!**/Generic/PriceSummaryV2.test",
        "!**/Generic/UnifiedProductDetails.test",
    },
    setupFilesAfterEnv = {
        JestConfigs.setupFiles.UIBloxInitializer,
        JestConfigs.setupFiles.createPromiseRejectionHandler(),
        JestConfigs.setupFiles.RetryTimes,
    },
}