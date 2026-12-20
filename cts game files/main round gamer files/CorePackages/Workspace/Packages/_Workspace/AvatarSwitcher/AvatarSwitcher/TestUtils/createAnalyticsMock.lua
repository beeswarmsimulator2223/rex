-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.TestUtils.createAnalyticsMock
-- Decompile time: 1.66 ms

local Parent = (script:FindFirstAncestor("AvatarSwitcher")).Parent
local jest = require(Parent.Dev.JestGlobals).jest

return function() -- Line: 7; upvalues: jest (val)
    local v1 = jest.fn()
    return {
        addUnifiedEventLogging = v1,
        sendAXCounterV2 = jest.fn(),
        useUnifiedEventListener = {useUnifiedEventListenerInExperience = jest.fn()},
        UnifiedEventLogEnums = {MarketplaceUnifiedAction = {UI_ELEMENT_CLICK = "UI_ELEMENT_CLICK"}},
    }, v1
end