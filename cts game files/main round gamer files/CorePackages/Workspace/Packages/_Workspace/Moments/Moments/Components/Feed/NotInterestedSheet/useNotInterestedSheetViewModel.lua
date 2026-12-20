-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.NotInterestedSheet.useNotInterestedSheetViewModel
-- Decompile time: 6.17 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useFeed = require(script.Parent.Parent.FeedContext).useFeed
local SignalActionType = require(Moments.Enums.SignalActionType)

require(Moments.Analytics.RecommendationContentType)

local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)

return function(a1)
    -- Line: 36
    -- upvalues: useFeed (val), React (val), SignalsReact (val), makeRecommendationAttribution (val)
    -- upvalues: SignalActionType (val)
    -- types: a1: table
    local u2 = useFeed()
    local v1, u7 = React.useState(false)
    local u11, v2 = React.useState("")
    local u23 = SignalsReact.useSignalState(u2.getStatus) == "LimitReached"

    if not u23 then
        u23 = not u2.isActiveFeed
    end

    local setNotInterestedSheetOpen = u2.setNotInterestedSheetOpen
    local onClose = a1.onClose
    local v3 = {u23, onClose, setNotInterestedSheetOpen}

    React.useEffect(
        function() -- Line: 45; upvalues: u23 (val), onClose (val), setNotInterestedSheetOpen (val)
            if u23 then
                onClose()
                return
            end

            if setNotInterestedSheetOpen == nil then
                return nil
            end

            setNotInterestedSheetOpen(true)

            return function() -- Line: 52; upvalues: setNotInterestedSheetOpen (upval)
                setNotInterestedSheetOpen(false)
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {u2, a1.moment, a1.contentType}
    local u45 = useCallback(
        function(a1_2, a2)
            -- Line: 59
            -- upvalues: makeRecommendationAttribution (upval), a1 (val), u2 (val), SignalActionType (upval)
            -- types: a1_2: string, a2: string?
            local u9 = makeRecommendationAttribution(a1.moment.recommendationMetadata, nil, a1.contentType)

            if u9 == nil then
                return
            end

            local success, err = pcall(function()
                -- Line: 64
                -- upvalues: u2 (upval), SignalActionType (upval), u9 (val), a1_2 (val), a2 (val)
                u2.logAction(
                    SignalActionType.NotInterested,
                    u9,
                    {notInterestedCategory = a1_2, notInterestedComment = a2}
                )
            end)

            if not success then
                warn("Failed to log NotInterested action event", err)
                return
            end

            u2.removeCurrentItem()
        end,
        v3
    )
    local v4 = {u45, onClose}
    local v5 = React.useCallback(
        function(a1) -- Line: 77; upvalues: u7 (val), u45 (val), onClose (val); types: a1: string
            if a1 == "other" then
                u7(true)
                return
            end

            u45(a1, nil)
            onClose()
        end,
        v4
    )
    local v6 = {u45, u11, onClose}
    v3 = React.useCallback(
        function() -- Line: 86; upvalues: u11 (val), u45 (val), onClose (val)
            u45("other", if u11 == "" then nil else u11)
            onClose()
        end,
        v6
    )

    if u23 then
        return nil
    end

    return {
        showOtherFeedback = v1,
        otherText = u11,
        onClose = onClose,
        onSelectOption = v5,
        onOtherTextChanged = v2,
        onSubmitOther = v3,
    }
end