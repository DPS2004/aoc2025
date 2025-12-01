local inputFile = io.open('input.txt')

local zeroes = 0
local passedZeroes = 0
local dial = 50

for line in inputFile:lines() do
	print('-----'..line..'-----')
	local n = tonumber(string.sub(line,2,-1))
	if string.sub(line,1,1) == 'L' then
		if dial == 0 then
			print('skipping next passed 0')
			passedZeroes = passedZeroes - 1
		end
		dial = dial - n
		if dial%100 == 0 then
			print('nvm lol')
			passedZeroes = passedZeroes + 1
		end
	else
		dial = dial + n
	end
	print(dial .. ' ('..(dial%100)..')')
	passedZeroes = passedZeroes + math.abs(math.floor(dial/100))
	print(math.abs(math.floor(dial/100)) .. ' passed 0s')
	dial = dial % 100
	if dial == 0 then
		--print('ended at 0')
		zeroes = zeroes + 1
	end
end

print(zeroes)
print(passedZeroes)