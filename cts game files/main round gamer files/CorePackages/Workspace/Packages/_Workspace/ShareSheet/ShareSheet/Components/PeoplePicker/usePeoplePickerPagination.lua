-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.usePeoplePickerPagination
-- Decompile time: 20.18 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)

require(ShareSheet.Types)

local ShareSheetConstants = require(ShareSheet.ShareSheetConstants)
local u16 = ShareSheetConstants.FIntShareSheetPeoplePickerLoadMoreThresholdWindowHundredthsPercent / 10000

local function isViewportNearEnd(a1, a2, a3)
    -- Line: 37
    -- upvalues: u16 (val)
    -- types: a1: number, a2: number, a3: number
    if a2 <= 0 then
        return false
    end

    local v1 = a1 + a2

    return a3 - a2 * u16 <= v1
end

local function isViewportUnderfilled(a1, a2) -- Line: 47; types: a1: number, a2: number
    local v1 = false

    if a1 > 0 then
        v1 = a2 <= a1
    end

    return v1
end

return function(a1) -- Line: 51; upvalues: ShareSheetConstants (val), React (val), u16 (val); types: a1: table
    local u51
    local isPeoplePickerDisplayed = a1.isPeoplePickerDisplayed
    local listResult = a1.listResult
    local isFetchingNextPage = listResult.isFetchingNextPage
    local v1 = listResult.nextPageToken ~= nil
    local v2 = a1.isEligibilityLoading or isFetchingNextPage
    local u24 = not v2
        and v1
            and a1.conversationCount < ShareSheetConstants.FIntShareSheetPeoplePickerMaxConversations
        and listResult.nextPageToken
        or ""
    local u28 = React.useRef(nil)
    local u32 = React.useRef(nil)
    local useCallback = React.useCallback
    local v3 = {u24, a1.loadMore}
    local u42 = useCallback(
        function() -- Line: 64; upvalues: u24 (val), u28 (val), a1 (val)
            if u24 ~= "" and u28.current ~= u24 then
                u28.current = u24
                a1.loadMore(u24)
            end
        end,
        v3
    )
    local u46 = React.useRef({scrollOffset = 0})
    v3, u51 = React.useState(nil)
    local u56 = React.useCallback(
        function() -- Line: 78; upvalues: u32 (val), u16 (upval), u46 (val)
            local current = u32.current

            if current then
                local Y = current.CanvasPosition.Y
                local Y_2 = current.AbsoluteWindowSize.Y
                local Y_3 = current.AbsoluteCanvasSize.Y

                if Y_2 <= 0 then
                    return false
                end

                local v1 = Y + Y_2

                return Y_3 - Y_2 * u16 <= v1
            end

            local current_2 = u46.current

            if current_2.viewportLength ~= nil and current_2.contentLength ~= nil then
                local scrollOffset = current_2.scrollOffset
                local viewportLength = current_2.viewportLength
                local contentLength = current_2.contentLength

                if viewportLength <= 0 then
                    return false
                end

                local v2 = scrollOffset + viewportLength

                return contentLength - viewportLength * u16 <= v2
            end

            return false
        end,
        {}
    )
    local v4 = {isPeoplePickerDisplayed, u42}
    local u66 = React.useCallback(
        function() -- Line: 95; upvalues: u46 (val), isPeoplePickerDisplayed (val), u42 (val)
            local current = u46.current

            if isPeoplePickerDisplayed
                and current.viewportLength ~= nil
                and current.contentLength ~= nil then
                local viewportLength = current.viewportLength
                local v1 = false

                if viewportLength > 0 then
                    v1 = current.contentLength <= viewportLength
                end

                if v1 then
                    u42()
                end
            end
        end,
        v4
    )
    local v5 = {u66}
    local v6 = React.useCallback(
        function(a1) -- Line: 106; upvalues: u46 (val), u66 (val); types: a1: number
            u46.current.contentLength = a1
            u66()
        end,
        v5
    )
    local v7 = {isPeoplePickerDisplayed, u56}
    v4 = React.useCallback(
        function(a1)
            -- Line: 110
            -- upvalues: u46 (val), isPeoplePickerDisplayed (val), u56 (val), u28 (val)
            -- types: a1: number
            u46.current.scrollOffset = a1

            if not isPeoplePickerDisplayed then
                return
            end

            if not u56() then
                u28.current = nil
            end
        end,
        v7
    )
    local v8 = {u66}
    v5 = React.useCallback(
        function(a1) -- Line: 119; upvalues: u46 (val), u51 (val), u16 (upval), u66 (val); types: a1: userdata
            u46.current.viewportLength = a1.Y
            u51(a1.Y * u16)
            u66()
        end,
        v8
    )
    v7 = React.useCallback(
        function(a1) -- Line: 124; upvalues: u32 (val); types: a1: userdata?
            u32.current = a1
        end,
        {}
    )
    local v9 = {isPeoplePickerDisplayed, u66}

    React.useEffect(
        function() -- Line: 129; upvalues: isPeoplePickerDisplayed (val), u28 (val), u66 (val)
            if not isPeoplePickerDisplayed then
                u28.current = nil
                return
            end

            local u3 = false
            task.defer(function() -- Line: 135; upvalues: u3 (ref), u66 (upval)
                if not u3 then
                    u66()
                end
            end)

            return function() -- Line: 140; upvalues: u3 (ref)
                u3 = true
            end
        end,
        v9
    )

    v8 = {isLoading = v2}
    local v10 = {endReachedThreshold = v3, scrollingFrameRef = v7, onContentLengthChanged = v6}
    v10.onEndReached = if not isPeoplePickerDisplayed then nil else if u24 == "" then nil else u42
    v10.onScrollOffsetChanged = v4
    v10.onViewportChanged = v5
    v8.paginationProps = v10

    return v8
end