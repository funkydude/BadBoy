
local _, t = ...

t.gnt = function(u, ...)
	local select, gmatch, tonumber, char, tconcat = select, string.gmatch, tonumber, string.char, table.concat
	local n = C_Map.GetMapInfo(u).parentMapID
	local chars = {}
	for i = 1, select("#", ...) do
		local tbl = {}
		local pos = 0
		local k = 0
		local offset = i + n
		local entry = select(i, ...)
		for tm, sep in gmatch(entry, "([^,%^]+)([,%^]?)") do
			k = k + 1
			chars[k] = char(tonumber(tm) - offset)
			if sep ~= "," then
				pos = pos + 1
				tbl[pos] = tconcat(chars, "", 1, k)
				k = 0
			end
		end
		t[i] = tbl
	end
	t.gnt = nil
end

local strfind = string.find
t.is = function(msg)
	local a = 0
	for i = 1, 4 do
		local list = t[i]
		local weight = i > 3 and 2 or i > 2 and 1 or 10
		for j = 1, #list do
			if strfind(msg, list[j]) then
				a = a + weight
			end
		end
	end
	if a <= 3 then
		local list = t[6]
		for j = 1, #list do
			if strfind(msg, list[j]) then
				a = a + 3
			end
		end
		if a <= 3 then
			return false
		end
		list = t[5]
		for j = 1, #list do
			if strfind(msg, list[j]) then
				a = a - 1
				if a <= 3 then
					return false
				end
			end
		end
		return true
	else
		local list = t[5]
		for j = 1, #list do
			if strfind(msg, list[j]) then
				a = a - 1
			end
		end
		if a > 3 then
			return true
		end
		list = t[6]
		for j = 1, #list do
			if strfind(msg, list[j]) then
				a = a + 3
				if a > 3 then
					return true
				end
			end
		end
		return false
	end
end
