--------------------------------------------------------------------------------
--  Handler.......... : onInit
--  Author........... : 
--  Description...... : 
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
function MainAI.onInit (  )
--------------------------------------------------------------------------------
	
	--
	-- Write your code here, using 'this' as current AI instance.
	-- This handler is called once, at AI instance initialization.
	--
	
    hud.newTemplateInstance ( application.getCurrentUser ( ), "splash", "_" )
    
    this.sFileURI ( application.getCurrentUserEnvironmentVariable ( "S3DStartUpOptions.PackURI" ) )
    this.sConfURI ( application.getCurrentUserEnvironmentVariable ( "S3DStartUpOptions.ConfigURI" ) )
--------------------------------------------------------------------------------
end
--------------------------------------------------------------------------------
