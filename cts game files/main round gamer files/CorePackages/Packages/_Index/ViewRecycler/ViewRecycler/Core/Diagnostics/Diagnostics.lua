-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Diagnostics.Diagnostics
-- Decompile time: 0.61 ms

return table.freeze({
    EventKind = table.freeze({
        RangeChanged = "rangeChanged",
        PoolChanged = "poolChanged",
        ItemViewsSynchronized = "itemViewsSynchronized",
        MeasurementsProcessingStarted = "measurementsProcessingStarted",
        MeasurementsProcessed = "measurementsProcessed",
        ScrollCorrection = "scrollCorrection",
    }),
    PoolAction = table.freeze({Create = "create", Acquire = "acquire", Release = "release", Evict = "evict"}),
    RangeKind = table.freeze({Visible = "visible", Rendered = "rendered"}),
    ScrollCorrectionSource = table.freeze({
        Data = "data",
        Measurement = "measurement",
        ProgrammaticScroll = "programmaticScroll",
        Policy = if not (require((script:FindFirstAncestor("ViewRecycler")).Flags)).FFlagViewRecyclerReact084 then
            nil
        else
            "policy",
    }),
})