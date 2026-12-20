-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground
-- Decompile time: 0.51 ms

local DisplayBackground = require(script.Components.DisplayBackground)
return {
    EditProfileBackgroundPage = require(script.Components.EditProfileBackgroundPage),
    DisplayBackground = DisplayBackground,
    BackgroundUtils = require(script.Common.BackgroundUtils),
    AvatarModelPrefetch = require(script.Common.AvatarModelPrefetch),
    ["jest.config"] = script["jest.config"],
    ["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
    installReducer = require(script.installReducer),
    Analytics = require(script.Analytics),
}