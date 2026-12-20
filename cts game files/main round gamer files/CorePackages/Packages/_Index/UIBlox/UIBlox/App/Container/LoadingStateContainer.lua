-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.LoadingStateContainer
-- Decompile time: 1.80 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local RetrievalStatus = require(Parent.App.Loading.Enum.RetrievalStatus)
local LoadingStatePage = require(Parent.App.Container.LoadingStatePage)
local FailedStatePage = require(Parent.App.Container.FailedStatePage)
local v1 = Roact.PureComponent:extend("LoadingStateContainer")
v1.validateProps = t.strictInterface({
    dataStatus = RetrievalStatus.isEnumValue,
    renderOnLoaded = t.callback,
    renderOnFailed = t.optional(t.callback),
    onRetry = t.optional(t.callback),
    renderOnLoading = t.optional(t.callback),
    renderOnEmpty = t.optional(t.callback),
})

function v1.init(a1)
    -- Line: 30
    -- upvalues: RetrievalStatus (val), Roact (val), LoadingStatePage (val), FailedStatePage (val)
    local v1 = {}

    v1[RetrievalStatus.NotStarted] = function()
        -- Line: 32
        -- upvalues: a1 (val), Roact (upval), LoadingStatePage (upval)
        if a1.props.renderOnEmpty then
            return a1.props.renderOnEmpty()
        end

        if a1.props.renderOnLoading then
            return a1.props.renderOnLoading()
        end

        return Roact.createElement(LoadingStatePage)
    end

    v1[RetrievalStatus.Fetching] = function() -- Line: 43; upvalues: a1 (val), Roact (upval), LoadingStatePage (upval)
        if a1.props.renderOnLoading then
            return a1.props.renderOnLoading()
        end

        return Roact.createElement(LoadingStatePage)
    end

    v1[RetrievalStatus.Failed] = function() -- Line: 50; upvalues: a1 (val), Roact (upval), FailedStatePage (upval)
        if a1.props.renderOnFailed then
            return a1.props.renderOnFailed()
        end

        return Roact.createElement(
            FailedStatePage,
            {onRetry = a1.props.onRetry}
        )
    end

    v1[RetrievalStatus.Done] = function() -- Line: 59; upvalues: a1 (val)
        return a1.props.renderOnLoaded()
    end

    a1.statePages = v1
end

function v1.render(a1) -- Line: 65
    return a1.statePages[a1.props.dataStatus]()
end

return v1