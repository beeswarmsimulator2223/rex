-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Capture.createGalleryCaptureSource
-- Decompile time: 9.88 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local FFlagMomentsCreationEntryOutcome = require(Moments.Flags.FFlagMomentsCreationEntryOutcome)
local FFlagMomentsCreationGalleryExitAnalytics = (require(Parent.MomentsCommon)).Flags.FFlagMomentsCreationGalleryExitAnalytics
local FFlagMyStatsMediaSelector = SharedFlags.FFlagMyStatsMediaSelector

local function isCaptureEligible(a1) -- Line: 52
    if a1.CaptureType == Enum.CaptureType.Video
        and a1.TimeLength ~= nil
        and a1.TimeLength < 1 then
        return false
    end

    return true
end

return function(a1, a2, a3)
    -- Line: 85
    -- upvalues: Signals (val), FFlagMomentsCreationGalleryExitAnalytics (val), FFlagMyStatsMediaSelector (val)
    -- upvalues: FFlagMomentsCreationEntryOutcome (val)
    -- types: a1: table?, a2: function?, a3: table?
    local CaptureService = a1

    if not CaptureService then
        CaptureService = game:GetService("CaptureService")
    end

    local u11 = a3

    if not u11 then
        u11 = {}
    end

    local u15, u16 = Signals.createSignal({})
    local v1, u21 = Signals.createSignal(false)
    local u30 = nil
    local u31 = nil

    if FFlagMomentsCreationGalleryExitAnalytics then
        local v2, v3 = Signals.createSignal(0)
        u30 = v2
        u31 = v3
    end

    local u32 = nil

    local function appendCurrentPage()
        -- Line: 105
        -- upvalues: u15 (val), u32 (ref), u16 (val), FFlagMomentsCreationGalleryExitAnalytics (upval), u30 (ref)
        -- upvalues: u31 (ref), u21 (val)
        local v1 = table.clone(u15(false))

        for i, j in u32:GetCurrentPage() do
            if if j.CaptureType ~= Enum.CaptureType.Video then
                true
            else
                if j.TimeLength == nil then true else not (j.TimeLength < 1) then
                table.insert(v1, j)
            end
        end

        u16(v1)

        if FFlagMomentsCreationGalleryExitAnalytics and u30 ~= nil and u31 ~= nil then
            u31((u30(false)) + #u32:GetCurrentPage())
        end

        u21(u32.IsFinished == true)
    end

    local function fetchInitial()
        -- Line: 119
        -- upvalues: CaptureService (val), FFlagMyStatsMediaSelector (upval), u11 (val), u32 (ref), u21 (val), a2 (val)
        -- upvalues: FFlagMomentsCreationEntryOutcome (upval), appendCurrentPage (val), u15 (val)
        -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval), u30 (ref)
        task.spawn(function()
            -- Line: 120
            -- upvalues: CaptureService (upval), FFlagMyStatsMediaSelector (upval), u11 (upval), u32 (upval)
            -- upvalues: u21 (upval), a2 (upval), FFlagMomentsCreationEntryOutcome (upval), appendCurrentPage (upval)
            -- upvalues: u15 (upval), FFlagMomentsCreationGalleryExitAnalytics (upval), u30 (upval)
            local success, err = pcall(function()
                -- Line: 121
                -- upvalues: CaptureService (upval), FFlagMyStatsMediaSelector (upval), u11 (upval), u32 (upval)
                local v1, v2 = CaptureService:ReadCapturesFromGalleryAsync(
                    if not FFlagMyStatsMediaSelector then {} else u11,
                    true
                )
                u32 = v2

                return v1
            end)

            if success and u32 ~= nil and err == Enum.ReadCapturesFromGalleryResult.Success then
                appendCurrentPage()

                if a2 ~= nil then
                    a2(u15(false), true, nil, if not FFlagMomentsCreationGalleryExitAnalytics then nil else if u30 == nil then nil else u30(false))
                end

                return
            end

            u32 = nil
            u21(true)

            if a2 ~= nil then
                a2(
                    {},
                    false,
                    if not FFlagMomentsCreationEntryOutcome then nil else if not success then "read_error" else if err ~= Enum.ReadCapturesFromGalleryResult.NeedPermission then "read_error" else "permission_denied"
                )
            end
        end)
    end

    task.spawn(function()
        -- Line: 120
        -- upvalues: CaptureService (val), FFlagMyStatsMediaSelector (upval), u11 (val), u32 (ref), u21 (val), a2 (val)
        -- upvalues: FFlagMomentsCreationEntryOutcome (upval), appendCurrentPage (val), u15 (val)
        -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval), u30 (ref)
        local success, err = pcall(function()
            -- Line: 121
            -- upvalues: CaptureService (upval), FFlagMyStatsMediaSelector (upval), u11 (upval), u32 (upval)
            local v1, v2 = CaptureService:ReadCapturesFromGalleryAsync(
                if not FFlagMyStatsMediaSelector then {} else u11,
                true
            )
            u32 = v2

            return v1
        end)

        if success and u32 ~= nil and err == Enum.ReadCapturesFromGalleryResult.Success then
            appendCurrentPage()

            if a2 ~= nil then
                a2(u15(false), true, nil, if not FFlagMomentsCreationGalleryExitAnalytics then nil else if u30 == nil then nil else u30(false))
            end

            return
        end

        u32 = nil
        u21(true)

        if a2 ~= nil then
            a2(
                {},
                false,
                if not FFlagMomentsCreationEntryOutcome then nil else if not success then "read_error" else if err ~= Enum.ReadCapturesFromGalleryResult.NeedPermission then "read_error" else "permission_denied"
            )
        end
    end)

    return {
        getCaptures = u15,
        getIsFinished = v1,
        getTotalCaptureCount = u30,
        fetchMore = function() -- Line: 162; upvalues: u32 (ref), appendCurrentPage (val)
            if u32 ~= nil and u32.IsFinished ~= true then
                task.spawn(function() -- Line: 166; upvalues: u32 (upval), appendCurrentPage (upval)
                    if not pcall(function() -- Line: 167; upvalues: u32 (upval)
                        u32:AdvanceToNextPageAsync()
                    end) then
                        return
                    end

                    appendCurrentPage()
                end)
            end
        end,
    }
end