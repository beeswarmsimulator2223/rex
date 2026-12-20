-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox
-- Decompile time: 2.41 ms

local FFlagViewRecyclerReact084 = require(script.Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script.Flags).FFlagViewRecyclerReact08

return table.freeze({
    createRecyclingScope = (require(script.RobloxAdapter.createRecyclingScope)).create,
    createVirtualizer = require(script.RobloxAdapter.createVirtualizer),
    ChatPreset = (require(script.Parent.ViewRecycler)).ChatPreset,
    HostPresentationPhase = require(script.RobloxAdapter.HostPresentationPhase),
    ReparentableHost = require(script.RobloxAdapter.ReparentableHost),
    SlotGeometry = require(script.RobloxAdapter.SlotGeometry),
    ViewportCoordinator = require(script.RobloxAdapter.ViewportCoordinator),
    Internal = table.freeze({
        ScrollbarOverlay = require(script.RobloxAdapter.ScrollbarOverlay),
        VacantHosts = if not FFlagViewRecyclerReact084 then nil else (require(script.RobloxAdapter.VacantHosts)),
        AttachedViewportOverlay = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                (require(script.RobloxAdapter.AttachedViewportOverlay))
            else
                nil
        else
            nil,
        CanvasItemPlacer = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                (require(script.RobloxAdapter.CanvasItemPlacer))
            else
                nil
        else
            nil,
        HostPlacement = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                (require(script.RobloxAdapter.HostPlacement))
            else
                nil
        else
            nil,
        ScrollHost = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then (require(script.RobloxAdapter.ScrollHost)) else nil
        else
            nil,
    }),
    ["jest.config"] = script["jest.config"],
    MeasurementBatcher = if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then
            (require(script.RobloxAdapter.MeasurementBatcher))
        else
            nil
    else
        nil,
    Measurer = if not FFlagViewRecyclerReact084 then
        if not FFlagViewRecyclerReact08 then (require(script.RobloxAdapter.Measurer)) else nil
    else
        nil,
})