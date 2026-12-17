local URL = "https://raw.githubusercontent.com/leangtg123-art/based-hub-buildai/main/BasedHub.lua"

local source
local ok, result = pcall(function() return game:HttpGet(URL) end)
if ok and type(result) == "string" and #result > 0 then source = result end

if not source then
  local req = (type(request) == "function" and request)
    or (type(http_request) == "function" and http_request)
    or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
  if req then
    local good, res = pcall(req, { Url = URL, Method = "GET" })
    if good and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then source = res.Body end
  end
end

if not source then error("BASED Hub: could not download BasedHub.lua") end

local chunk, problem = loadstring(source, "=BasedHub")
if not chunk then error("BASED Hub: compile error: " .. tostring(problem)) end
return chunk()
