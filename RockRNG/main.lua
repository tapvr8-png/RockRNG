--smooths imgs and text
love.graphics.setDefaultFilter("nearest", "nearest")
    


function love.load() -- <-- LÖVE built-in
    -- Normal Lua inside!
    
    rockimg = {
		
		common = love.graphics.newImage("sprites/pixil-frame-0.png"),
		uncommon = love.graphics.newImage("sprites/pixil-frame-0 (1).png"),
		rare = love.graphics.newImage("sprites/pixil-frame-0 (2).png"),
		ledgendary = love.graphics.newImage("sprites/pixil-frame-0 (6).png")
	
	}
	
    
    
    
    
    
    
    --just sets up the title and size of the window
    love.window.setTitle("RockRng")
    love.window.setMode(1920, 1080)
    --inventory of the rocks in the seceltion
    rocks = {"Common Rock",
			"Common Rock",
			"Common Rock",
			"Common Rock",
			"Common Rock",
			"Uncommon Rock",
			"Uncommon Rock",
			"Rare Rock",
			"Legendary Rock"}
			
    currentRock = "Press ENTER"
    rolls = 0
end

function love.keypressed(key) -- <-- LÖVE built-in
    -- Normal Lua inside!
    if key == "return" then
		-- randomInded is connected to math.radom and that is connected to the "inventory" or the storage of the rocks and the one grabs only 1 of them but being random from that math.random
        local randomIndex = love.math.random(1, #rocks)
        --currentRock  is connected the inventory of rocks, but inside of the brakets is randomIndex and that was connected to the rocks but randomized, so short story it is sizing things down into one variable
        currentRock = rocks[randomIndex]
        
        --In order to add the value you got to equal it before adding
        rolls = rolls + 1
        
    end
end

function love.draw() 
	-- <-- LÖVE built-in
    -- LÖVE built-in to show your normal Lua variable!
    
    --sets the background colour
    love.graphics.clear(0.025, 0.025, 0.025)
    
    
    
    
    
    
    --this just lools and see what rock you got and changes the colour of the text
    if currentRock == "Common Rock" then
		love.graphics.setColor(1, 1, 1)
		love.graphics.draw(rockimg.common, 700, 300, 0, 8, 8)
		
	elseif currentRock == "Uncommon Rock" then
		love.graphics.setColor(0, 2, 1)
		love.graphics.draw(rockimg.uncommon, 700, 300, 0, 8, 8)
		
	elseif currentRock == "Rare Rock" then
		love.graphics.setColor(0, 0.8, 1)
		love.graphics.draw(rockimg.rare, 700, 300, 0, 8, 8)
		
	elseif currentRock == "Legendary Rock" then
		love.graphics.setColor(1, 0.8, 0)
		love.graphics.draw(rockimg.ledgendary, 700, 450
		, 0, 8, 8)
		
	else
		love.graphics.setColor(1, 1, 1)
	end
    
    
    
    
    -- just prints the rocks you get and also prints the amount of rolls you've got
    love.graphics.print(currentRock, 750, 400, 0, 5, 5)
    
    
    
    love.graphics.print("rolls: " .. rolls, 20, 20, 0, 2, 2)
    
end
