-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Hooks.useGiftRecipients
-- Decompile time: 6.14 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Gifting.Stores.createCanGiftStore)
require(Gifting.Models.FindRecipientsResponseModel)

local getCanGiftStore = require(Gifting.Stores.getCanGiftStore)
local itemGiftabilityCacheKey = require(Gifting.Stores.itemGiftabilityCacheKey)

require(Gifting.Types)

local DataStatus = DataHydration.DataStatus
local buildItemGiftabilityKey = itemGiftabilityCacheKey.buildItemGiftabilityKey
local u39 = {}
local u40 = {isLoading = false, isLoadingMore = false, hasFailed = false, recipients = {}}

local function buildItemsSignature(a1) -- Line: 64; upvalues: buildItemGiftabilityKey (val); types: a1: table?
    if a1 ~= nil and #a1 ~= 0 then
        local v1 = {}

        for i, j in a1 do
            table.insert(v1, (buildItemGiftabilityKey(j)))
        end

        return table.concat(v1, ",")
    end

    return nil
end

local function requestPages(a1, a2, a3, a4, a5) -- Line: 77; types: a2: table, a3: string, a4: table, a5: table
    local u5 = {}

    local function requestPage(a1_2)
        -- Line: 85
        -- upvalues: a5 (val), u5 (val), a2 (val), a3 (val), a1 (val)
        -- types: a1_2: string?
        local v1 = a5[#u5 + 1]

        if v1 ~= nil and v1.query.cursor == a1_2 then
            table.insert(u5, v1)
            return
        end

        local v2 = {items = a2, searchTerm = a3, cursor = a1_2}
        table.insert(
            u5,
            {query = v2, result = a1.getAndFetchRecipients(v2)}
        )
    end

    requestPage(nil)

    for i, j in a4 do
        requestPage(j)
    end

    return u5
end

local function createPagesSignal(a1) -- Line: 102; upvalues: Signals (val), DataStatus (val); types: a1: table
    return Signals.createComputed(function(a1_2) -- Line: 103; upvalues: a1 (val), DataStatus (upval)
        local v1, v2
        local v3 = {}
        local v4 = false
        local v5 = false
        local v6 = false
        local nextCursor = nil
        local v7 = nil
        local v8 = nil
        local v9 = a1_2

        for i, j in a1, v7, v8 do
            v1 = j.result.status(v9)
            v2 = j.result.data(v9)

            if v1 ~= DataStatus.NotReady then
                if v1 == DataStatus.Failed then
                    v6 = true
                end
            elseif i ~= 1 then
                v5 = true
            else
                v4 = true
            end

            if v2 ~= nil and v1 ~= DataStatus.Failed then
                for k, n in v2.recipients do
                    table.insert(v3, n)
                end
            end

            if i == #a1 then
                nextCursor = if v1 ~= DataStatus.Ready then
                    nil
                else
                    if v2 == nil then nil else v2.nextCursor
            end
        end

        return {
            recipients = v3,
            isLoading = v4,
            isLoadingMore = v5,
            hasFailed = v6,
            nextCursor = nextCursor,
        }
    end)
end

local u47 = Signals.createComputed(function() -- Line: 145; upvalues: u40 (val)
    return u40
end)

return function(a1, a2)
    -- Line: 150
    -- upvalues: getCanGiftStore (val), React (val), buildItemsSignature (val), u39 (val), requestPages (val), u47 (val)
    -- upvalues: createPagesSignal (val), SignalsReact (val), DataStatus (val)
    -- types: a1: table?, a2: string?
    local u4 = getCanGiftStore(false)
    local u5 = a2 or ""
    local v1, u10 = React.useState(nil)
    local u13 = buildItemsSignature(a1)
    local u19 = ("%*\000%*"):format(u13 or "", u5)
    local cursors = if v1 == nil then
        u39
    else
        if v1.searchKey ~= u19 then u39 else v1.cursors
    local u28 = React.useRef(a1)
    u28.current = a1
    local u32 = React.useRef(nil)
    local v2 = {u4, u13, u5, cursors}
    local u50 = React.useMemo(
        function()
            -- Line: 167
            -- upvalues: u28 (val), u13 (val), u32 (val), u19 (val), requestPages (upval), u4 (val), u5 (val)
            -- upvalues: cursors (val)
            local current = u28.current

            if current ~= nil and u13 ~= nil then
                local current_2 = u32.current
                local pages = if current_2 == nil then
                    {}
                else
                    if current_2.searchKey ~= u19 then {} else current_2.pages
                local v1 = requestPages(u4, current, u5, cursors, pages)
                u32.current = {searchKey = u19, pages = v1}

                return v1
            end

            return {}
        end,
        v2
    )
    local v3 = {u50}
    v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 179; upvalues: u50 (val), u47 (upval), createPagesSignal (upval)
                if #u50 == 0 then
                    return u47
                end

                return createPagesSignal(u50)
            end,
            v3
        ))
    )
    local nextCursor = v2.nextCursor
    local v4 = {nextCursor, cursors, u19}
    local v5 = React.useCallback(
        function() -- Line: 189; upvalues: nextCursor (val), cursors (val), u10 (val), u19 (val)
            if nextCursor == nil then
                return
            end

            local v1 = table.clone(cursors)
            table.insert(v1, nextCursor)
            u10({searchKey = u19, cursors = v1})
        end,
        v4
    )
    local v6 = {u4, u50}
    local v7 = React.useCallback(
        function() -- Line: 198; upvalues: u50 (val), DataStatus (upval), u4 (val)
            for i, j in u50 do
                if (j.result.status(false)) == DataStatus.Failed then
                    u4.getAndFetchRecipients(j.query)
                end
            end
        end,
        v6
    )

    return {
        recipients = v2.recipients,
        isLoading = v2.isLoading,
        isLoadingMore = v2.isLoadingMore,
        hasFailed = v2.hasFailed,
        hasMore = nextCursor ~= nil,
        loadMore = v5,
        retry = v7,
    }
end