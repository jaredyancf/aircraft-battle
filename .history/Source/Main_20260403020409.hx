package;

import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.display.Sprite;
import openfl.Assets;

class Main extends Sprite {
	public function new() {
		super();

		var bitmap = new Bitmap(Assets.getBitmapData("assets/rose.png"));
		this.addChild(bitmap);
		var bitmap2 = new Bitmap(Assets.getBitmapData("assets/openfl.png"));
		this.addChild(bitmap2);
		bitmap2.x =bitmap.width;
		bitmap.rotation = 45;
	}
}
