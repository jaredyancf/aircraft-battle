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
	var plane:Plane;

	public function new() {
		super();
		// plane = new Plane();
		// this.addChild(plane);
		// this.addEventListener(Event.ENTER_FRAME, onFrame);

		this.graphics.beginFill(0xFF0000);
		this.graphics.drawRect(0, 0, 50, 50);
		this.graphics.endFill();
	}

	private function onFrame(e:Event) {
		// this.x++;
		plane.x++;
	}
}
