-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon["jest.config"]
-- Decompile time: 0.57 ms

local Parent = script.Parent
return {
    projects = {
        require(Parent.Components.Tests)["jest.config"],
        require(Parent.Hooks.Tests)["jest.config"],
        require(Parent.Utils.Tests)["jest.config"],
    },
}