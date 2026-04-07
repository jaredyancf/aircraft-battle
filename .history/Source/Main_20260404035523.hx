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

		bitmap = new Bitmap(Assets.getBitmapData("assets/logo.png"));	

	}

	
}
