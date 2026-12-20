-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiOptionSelectorFeed
-- Decompile time: 12.12 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiVerticalFeed = (require(Parent.SduiSharedContent)).SduiVerticalFeed
local OptionSelectorFeedContext = require(script.Parent.OptionSelectorFeedContext)
local u24 = {}

local function isVisible(a1) -- Line: 27; types: a1: userdata
    local Parent = a1

    while Parent do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("LayerCollector") and not Parent.Enabled then
            return false
        end

        Parent = Parent.Parent
    end

    return a1.Parent ~= nil
end

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: React (val), u24 (val), SduiCoreSystem (val), Promise (val), isVisible (val)
    -- upvalues: OptionSelectorFeedContext (val), SduiVerticalFeed (val)
    local v1 = React.useRef(nil)
    local u6 = a1.scrollingFrameRef or v1
    local u10 = React.useRef(false)
    local u14 = React.useRef(0)
    local u18 = React.useRef(false)
    local u22, u23 = React.useState(0)
    local v2, u28 = React.useState(u24)
    local optionId = v2.optionId
    local pendingFeedItems = a1.pendingFeedItems
    local u35 = false

    if pendingFeedItems ~= nil then
        u35 = #pendingFeedItems > 0
    end

    local u39 = a1.resetScrollOnSelection == true
    local sduiContext = a1.sduiContext

    React.useLayoutEffect(
        function() -- Line: 55; upvalues: u18 (val)
            u18.current = true
            return function() -- Line: 57; upvalues: u18 (upval)
                u18.current = false
            end
        end,
        {}
    )

    local v3 = {u39, u35, sduiContext}
    local u67 = React.useCallback(
        function(a1, a2)
            -- Line: 62
            -- upvalues: u10 (val), sduiContext (val), SduiCoreSystem (upval), Promise (upval), u14 (val), u35 (val)
            -- upvalues: u28 (val), u18 (val), u39 (val), u23 (val), u24 (upval)
            -- types: a1: function, a2: string?
            if u10.current then
                return nil
            end

            u10.current = true
            local success, err = pcall(a1)

            if not success then
                u10.current = false
                sduiContext.dependencies.logger.reportError(
                    SduiCoreSystem.SduiErrors.SduiErrorType.FailedToExecuteAction,
                    {
                        name = SduiCoreSystem.SduiComponentType.OptionSelectorFeed,
                        message = SduiCoreSystem.SduiParseHelpers.stringifyValue(err),
                    },
                    sduiContext.appPage
                )

                return nil
            end

            if not Promise.is(err) then
                u10.current = false
                return err
            end

            u14.current = u14.current + 1
            local current = u14.current

            if u35 and a2 then
                u28({optionId = a2})
            end

            err:andThen(
                function(a1) -- Line: 86; upvalues: u18 (upval), u39 (upval), u23 (upval), current (val)
                    if u18.current and u39 and a1 ~= nil and a1 ~= false then
                        u23(current)
                    end
                end,
                function() -- Line: 90
                end
            )

            err:finally(function()
                -- Line: 91
                -- upvalues: u10 (upval), u18 (upval), u35 (upval), a2 (val), u28 (upval), u24 (upval)
                u10.current = false

                if u18.current and u35 and a2 then
                    u28(u24)
                end
            end)

            return err
        end,
        v3
    )
    local v4 = {u6}
    local u75 = React.useCallback(
        function() -- Line: 100; upvalues: u6 (val), isVisible (upval)
            local current = u6.current

            if current and isVisible(current) then
                current.CanvasPosition = Vector2.zero
            end
        end,
        v4
    )
    local v5 = {u22, u39, u75, optionId}

    React.useLayoutEffect(
        function() -- Line: 107; upvalues: optionId (val), u22 (val), u39 (val), u14 (val), u75 (val)
            if optionId == nil and u22 ~= 0 and u39 and u14.current == u22 then
                u75()
            end
        end,
        v5
    )

    v5 = {optionId, u75}
    React.useEffect(
        function() -- Line: 114; upvalues: optionId (val), u75 (val)
            if optionId then
                u75()
            end
        end,
        v5
    )

    v3 = table.clone(a1)
    v3.ownedScrollingFrameRef = v1

    if optionId and u35 then
        v3.loadingFeedItems = pendingFeedItems
        v3.onScrollToEnd = nil
        v3.gapAfterFirstFeedItem = a1.pendingGapAfterFirstFeedItem
    end

    return React.createElement(
        OptionSelectorFeedContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 127; upvalues: u67 (val), optionId (val)
                    return {activate = u67, pendingOption = optionId}
                end,
                {u67, optionId}
            ),
        },
        React.createElement(SduiVerticalFeed, v3)
    )
end)