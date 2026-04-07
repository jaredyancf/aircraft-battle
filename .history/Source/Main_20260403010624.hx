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
		bitmap.x = (stage.stageWidth - bitmap.width) / 2;
		bitmap.y = (stage.stageHeight - bitmap.height) / 2;
		bitmap2.x = (stage.stageWidth - bitmap2.width) / 4;
		bitmap2.y = (stage.stageHeight - bitmap2.height) / 4;
		// bitmap.scaleX = bitmap.scaleY = 0.5;
	}
}
