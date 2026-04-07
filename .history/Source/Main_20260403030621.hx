package;

import openfl.events.Event;
import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.display.Sprite;
import openfl.Assets;

class Main extends Sprite {
	var bitmap:Bitmap;

	public function new() {
		super();

		bitmap = new Bitmap(Assets.getBitmapData("assets/rose.png"));
		this.addChild(bitmap);

		this.addEventListener(Event.ENTER_FRAME, onFrame);
	}

	private function onFrame(e:Event):Void {
		if (bitmap.x > 400)
			bitmap.x--;
		else  if (bitmap.x < 0)
			bitmap.x++;
			bitmap.x++;
	}
}
