package;

import game.Plane;
import openfl.ui.Mouse;
import openfl.events.MouseEvent;
import openfl.events.Event;
import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.display.Sprite;
import openfl.Assets;

class Main extends Sprite {
	var bitmap:Bitmap;

	public function new() {
		super();
		this.addChild(new Plane());
		this.addEventListener(Event.ENTER_FRAME, onFrame);

	}



	function name() {
		
	}onFrame(e:Event) {
		this.rotation += 0.5;
	}

	
}
