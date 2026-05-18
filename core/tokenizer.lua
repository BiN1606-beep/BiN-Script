--[[
    cut up strings type shift
]]

local function GetModule (API)
    local module = {}

    local WS    = API.stageData.tokenize.whitespace
    local CHARS = API.stageData.tokenize.compound_chars

    function module.Tokenize (str)
        local tokens = {}
        local positions = {}

        local i = 1
        local line = 1
        local col = 1

        local function Peek(n)
            n = n or 0
            return str:sub(i+n, i+n)
        end

        local function Advance (n)
            n = n or 1
            for _ = 1, n do
                local c = str:sub(i, i)
                if c == "\n" then
                    line = line + 1
                    col = 1
                else
                    col = col + 1
                end
                i = i + 1
            end
        end

        local function AddToken (value, startLine, starCol)
            table.insert(tokens, value)
            table.insert(positions, {
                line = startLine,
                col = starCol
            })
        end

        while i <= #str do
            local c = Peek()

            if WS[c] then
                Advance()

            elseif c == '"' or c == "'" then
                local quote = c
                local startLine, startCol = line, col
                
                Advance()

                local start = i
                while Peek() ~= quote and Peek() ~= "" do
                    Advance()
                end

                local value = str:sub(start, i-1)

                AddToken(value, startLine, startCol)

            elseif c:match("[%w_]") then
                local startLine, starCol = line, col
                local start = i

                while Peek():match("[%w_]") do
                    Advance();
                end

                local value = str:sub(start, i-1)
                AddToken(value, startLine, starCol)

            else
                local startLine, starCol = line, col

                local three = str:sub(i, i+2)
                local two = str:sub(i, i+1)

                if CHARS[three] then
                    AddToken(three, startLine, starCol)
                    Advance(3)
                elseif CHARS[two] then
                    AddToken(two, startLine, starCol)
                    Advance(2)
                else
                    AddToken(c, startLine, starCol)
                    Advance()
                end
            end

        end

        return tokens, positions
    end

    return module
end

return GetModule