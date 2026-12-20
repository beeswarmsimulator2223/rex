-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.RoduxSquads
-- Decompile time: 0.79 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
return (require(SquadsCore.Parent.RoduxSquads)).config({keyPath = (require(SquadsCore.Common.Constants)).RODUX_KEY .. ".Squad"})