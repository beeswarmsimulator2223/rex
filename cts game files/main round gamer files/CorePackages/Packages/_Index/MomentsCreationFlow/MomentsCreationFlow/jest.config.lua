-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow["jest.config"]
-- Decompile time: 0.45 ms

local Parent = script.Parent
return {
    projects = {
        require(Parent.Components.Tests)["jest.config"],
        require(Parent.Thunks.Tests)["jest.config"],
        require(Parent.Utils.Tests)["jest.config"],
    },
}