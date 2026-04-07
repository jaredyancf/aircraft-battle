package;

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

		bitmap = new Bitmap(Assets.getBitmapData("assets/rose.png"));
		this.addChild(bitmap);

		this.addEventListener(Event.ENTER_FRAME, onFrame);
		this.addEventListener(MouseEvent.CLICK, function(e:MouseEvent) {
			trace("cliceeeeeked  again", e.currentTarget);
		});
	}

	private function onFrame(e:Event):Void {
		bitmap.x++;
		bitmap.y++;
	}
}
