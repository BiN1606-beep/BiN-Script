--[[
    the main thing, ya know
]]

local function GetModule (API)
    local module = {}

    local function NewDataType ()
        local me = {}

        return me
    end

    local scopes = {{
        kind = "normal",
        vectorUse = 0,
        skip = {},
        first = {},
        last = {},
        names = {
            dataType = {
                void = NewDataType()
            },
            expression = {},
            enum = {},
            namespace = {},
            class = {}
        }
    }}

    function module.Evaluate (tokens)
        
    end

    return module
end

return GetModule